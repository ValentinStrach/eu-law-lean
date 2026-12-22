import EuLawLean.Time.Calendar

/-!
# Fishing opportunities in the Baltic Sea for 2008:
Council Regulation (EC) No 1404/2007

Source: Council Regulation (EC) No 1404/2007 of 18 December 2007 fixing the fishing
opportunities and associated conditions for certain fish stocks and groups of fish stocks
applicable in the Baltic Sea for 2008, OJ L 344, 28.12.2007, p. 51, ELI
<http://data.europa.eu/eli/reg/2007/1404/oj>, consolidated version of 24 June 2008
(`02007R1404-20080624`), retrieved from CELLAR.

Checked figures and rules:
* Art. 2: applies to Community vessels and third-country vessels in the Baltic Sea, except
  purely scientific investigations authorised and notified in advance.
* Art. 3: the Baltic Sea is ICES Divisions IIIb, IIIc and IIId; "day absent from port" is a
  continuous period of 24 hours or part thereof.
* Art. 5: the allocation is without prejudice to five listed possibilities.
* Art. 6: catches may be retained only with a non-exhausted quota, except unsorted mixed
  catches of species other than herring and sprat taken with gears under 32 mm mesh;
  unsorted catches containing herring or sprat may not be landed once the quota is
  exhausted.
* Art. 7: effort limits in Annex II.
* Art. 8: transitional technical measures in Annex III.
* Art. 10: entry into force on publication, application from 1 January 2008.

* Arts. 1, 4 and 9: subject matter, catch limits and stock codes of Annex I.

Assumptions: none. Outside the model: the Annex I to III tables.
-/

namespace EuLaw.Fisheries.BalticSea2008

open EuLaw.Time

/-!
## Definitions (Art. 3)
-/

/-- The three ICES divisions making up the Baltic Sea.
    -/
def balticDivisions : List String := ["IIIb", "IIIc", "IIId"]

/-- Three divisions. -/
theorem divisions_count : balticDivisions.length = 3 := rfl

/-- They are distinct. -/
theorem divisions_distinct : balticDivisions.eraseDups.length = 3 := by decide

/-- Days absent from port: any 24 hours or part thereof.
    -/
def daysAbsent (hours : Nat) : Nat :=
  (hours + 23) / 24

/-- No absence, no day. -/
theorem zero_hours : daysAbsent 0 = 0 := rfl

/-- One hour counts as one day.
    -/
theorem one_hour : daysAbsent 1 = 1 := rfl

/-- Exactly 24 hours is one day.
    -/
theorem one_day : daysAbsent 24 = 1 := rfl

/-- One hour more is a second day.
    -/
theorem one_more : daysAbsent 25 = 2 := rfl

/-- Two full days.
    -/
theorem two_days : daysAbsent 48 = 2 := rfl

/-!
## Landing conditions (Art. 6)
-/

/-- A gear is a small-mesh one below 32 mm.
    -/
def smallMesh (meshMm : Nat) : Bool :=
  meshMm < 32

/-- At 31 mm, yes. -/
theorem small_31 : smallMesh 31 = true := by decide

/-- At 32 mm, no. -/
theorem small_32 : smallMesh 32 = false := by decide

/-- Catches may be retained with a non-exhausted quota, or as unsorted mixed catches of
    non-herring and non-sprat species taken with small-mesh gears.
    -/
def mayRetain (hasQuota notExhausted unsortedMixed smallMesh : Bool) : Bool :=
  (hasQuota && notExhausted) || (unsortedMixed && smallMesh)

/-- With a quota.
    -/
theorem with_quota : mayRetain true true false false = true := rfl

/-- As unsorted small-mesh catches.
    -/
theorem mixed_exception : mayRetain false false true true = true := rfl

/-- Without quota, sorted, no.
    -/
theorem sorted_no_quota : mayRetain false false false true = false := by decide

/-- Without quota, unsorted but large mesh, no.
    -/
theorem large_mesh_no : mayRetain false false true false = false := by decide

/-- Unsorted catches containing herring or sprat may not be landed once the quota is
    exhausted.
    -/
def mayLandUnsorted (quotaExhausted : Bool) : Bool :=
  !quotaExhausted

/-- Before exhaustion, yes. -/
theorem before_exhaustion : mayLandUnsorted false = true := rfl

/-- After, no. -/
theorem after_exhaustion : mayLandUnsorted true = false := rfl

/-!
## Entry into force (Art. 10)
-/

/-- The application date, 1 January 2008.
    -/
def appliesFrom : Date := ⟨2008, 1, 1⟩

/-- The end of the year.
    -/
def yearEnd : Date := ⟨2008, 12, 31⟩

/-- The year is ordered.
    -/
theorem year_ordered : appliesFrom.toDays < yearEnd.toDays := by decide

/-! ## Subject matter, catch limits and data (Arts. 1, 4 and 9) -/

/-- Art. 1: the Regulation fixes opportunities for the year 2008 only, in the Baltic Sea. -/
def fixesOpportunity (year : Nat) (inBalticSea : Bool) : Bool :=
  decide (year = 2008) && inBalticSea

/-- Art. 1: neither 2007 nor 2009 is covered. -/
theorem only_2008 :
    fixesOpportunity 2007 true = false ∧ fixesOpportunity 2008 true = true ∧
      fixesOpportunity 2009 true = false := by decide

/-- Art. 4: one Annex I entry, a catch limit with its allocation among Member States and the
    additional conditions of Article 2 of Regulation (EC) No 847/96 (figures are inputs). -/
structure CatchLimit where
  stockCode : String
  allocations : List (String × Nat)
  communityLimit : Nat
  deriving Repr

/-- Art. 4: the sum of the national allocations. -/
def CatchLimit.allocated (c : CatchLimit) : Nat := (c.allocations.map Prod.snd).foldr (· + ·) 0

/-- Art. 4: an allocation is consistent when it does not exceed the Community limit. -/
def CatchLimit.consistent (c : CatchLimit) : Bool := decide (c.allocated ≤ c.communityLimit)

/-- Art. 4: within a consistent entry, the first Member State listed never has more than the
    Community limit. -/
theorem first_share_le_limit (s m : String) (q l : Nat) (r : List (String × Nat))
    (h : (CatchLimit.mk s ((m, q) :: r) l).consistent = true) : q ≤ l := by
  have h' := of_decide_eq_true h
  simp [CatchLimit.allocated] at h'
  omega

/-- Art. 9: landing data sent under Article 15(1) of Regulation (EEC) No 2847/93 use the stock
    codes of Annex I (the list of codes is an input). -/
def landingDataValid (annexICodes : List String) (code : String) : Bool :=
  annexICodes.contains code

/-- Art. 9: a code absent from Annex I is refused. -/
theorem unknown_code_refused (code : String) : landingDataValid [] code = false := rfl

end EuLaw.Fisheries.BalticSea2008
