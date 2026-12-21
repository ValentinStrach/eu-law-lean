import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Guinea-Bissau Protocol: Regulation (EU) No 1210/2014

Source: Council Regulation (EU) No 1210/2014 of 16 October 2014 on the allocation of the
fishing opportunities under the Protocol setting out the fishing opportunities and
financial contribution provided for in the Fisheries Partnership Agreement between the
European Community and the Republic of Guinea-Bissau, OJ L 328, 13.11.2014, p. 33, CELEX
32014R1210, ELI <https://eur-lex.europa.eu/eli/reg/2014/1210/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32014R1210).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  (a) freezer shrimp trawlers, in GRT: Spain 2500, Greece 140, Portugal 1060, total 3700;
  (b) freezer fin-fish and cephalopod trawlers, in GRT: Spain 2900, Italy 375,
  Greece 225, total 3500;
  (c) freezer tuna seiners and longliners: Spain 14 vessels, France 12, Portugal 2, total 28;
  (d) pole-and-line tuna vessels: Spain 9, France 3, total 12.
  The two GRT categories total 7200 and the two vessel categories 40 vessels. Greece is
  allocated in both trawler categories, Italy only in the second, Spain in all four.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): where applications do not cover the opportunities, other Member States may
  apply under Art. 10 of Regulation 1006/2008.
* Art. 1(4): the deadline to confirm non-utilisation is 10 working days from the day the
  Commission informs the Member States, modelled as two full working weeks, from a Monday
  proved to span fourteen calendar days.
* Art. 2: entry into force on 14 November 2014, the day after the 13 November 2014
  publication, with application from the signing date of the Protocol (not stated in the
  Regulation, so kept as a parameter), proved to make the application retroactive when the
  signature precedes publication.

Assumptions:
* GRT and vessel counts are kept in separate tables so the units cannot be mixed.
* A Member State can be allocated in several categories.
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure, the signing date of the Protocol.
-/

namespace EuLaw.Fisheries.GuineaBissauAllocation2014

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the GRT categories -/

/-- The two GRT categories of Art. 1(1)(a) and (b). -/
inductive GrtCategory where
  | shrimpTrawlers
  | finFishTrawlers
  deriving DecidableEq, Repr

/-- One GRT line. -/
structure GrtRow where
  memberState : String
  category : GrtCategory
  grt : Nat
  deriving Repr

/-- Art. 1: the six GRT lines. -/
def grtRows : List GrtRow :=
  [⟨"Spain", .shrimpTrawlers, 2500⟩, ⟨"Greece", .shrimpTrawlers, 140⟩,
    ⟨"Portugal", .shrimpTrawlers, 1060⟩, ⟨"Spain", .finFishTrawlers, 2900⟩,
    ⟨"Italy", .finFishTrawlers, 375⟩, ⟨"Greece", .finFishTrawlers, 225⟩]

/-- The GRT for a category. -/
def grtFor (cat : GrtCategory) : Nat :=
  ((grtRows.filter (fun r => r.category == cat)).map (·.grt)).foldl (· + ·) 0

/-- Art. 1(a): the shrimp trawler lines total 3700 GRT (2500 + 140 + 1060).
    -/
theorem shrimp_grt : grtFor .shrimpTrawlers = 3700 := by decide

/-- Art. 1(b): the fin-fish and cephalopod trawler lines total 3500 GRT (2900 + 375 + 225).
    -/
theorem finFish_grt : grtFor .finFishTrawlers = 3500 := by decide

/-- Art. 1: 7200 GRT in all.
    -/
theorem grt_total : grtFor .shrimpTrawlers + grtFor .finFishTrawlers = 7200 := by decide

/-- Art. 1: the shrimp trawler tonnage exceeds the fin-fish one by 200 GRT.
    -/
theorem shrimp_exceeds_finFish : grtFor .finFishTrawlers + 200 = grtFor .shrimpTrawlers := by
  decide

/-! ## Art. 1: the vessel categories -/

/-- The two vessel categories of Art. 1(1)(c) and (d). -/
inductive VesselCategory where
  | tunasAndLongliners
  | poleAndLine
  deriving DecidableEq, Repr

/-- One vessel line. -/
structure VesselRow where
  memberState : String
  category : VesselCategory
  vessels : Nat
  deriving Repr

/-- Art. 1: the five vessel lines. -/
def vesselRows : List VesselRow :=
  [⟨"Spain", .tunasAndLongliners, 14⟩, ⟨"France", .tunasAndLongliners, 12⟩,
    ⟨"Portugal", .tunasAndLongliners, 2⟩, ⟨"Spain", .poleAndLine, 9⟩,
    ⟨"France", .poleAndLine, 3⟩]

/-- The vessels for a category. -/
def vesselsFor (cat : VesselCategory) : Nat :=
  ((vesselRows.filter (fun r => r.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(c): the tuna seiner and longliner lines total 28 vessels (14 + 12 + 2).
    -/
theorem tuna_vessels : vesselsFor .tunasAndLongliners = 28 := by decide

/-- Art. 1(d): the pole-and-line lines total 12 vessels (9 + 3).
    -/
theorem pole_vessels : vesselsFor .poleAndLine = 12 := by decide

/-- Art. 1: 40 vessels in all.
    -/
theorem vessel_total : vesselsFor .tunasAndLongliners + vesselsFor .poleAndLine = 40 := by
  decide

/-- The vessels of one Member State in one category. -/
def allocatedVessels (cat : VesselCategory) (ms : String) : Nat :=
  ((vesselRows.filter (fun r => r.category == cat && r.memberState == ms))
    |>.map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: Spain is allocated in both vessel categories.
    -/
theorem spain_vessels_both :
    allocatedVessels .tunasAndLongliners "Spain" = 14 ∧
      allocatedVessels .poleAndLine "Spain" = 9 := by
  decide

/-- The total vessels for one Member State. -/
def stateVessels (ms : String) : Nat :=
  ((vesselRows.filter (fun r => r.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: Spain gets 23 vessels (14 + 9).
    -/
theorem spain_vessels : stateVessels "Spain" = 23 := by decide

/-- Art. 1: France gets 15 vessels (12 + 3).
    -/
theorem france_vessels : stateVessels "France" = 15 := by decide

/-- Art. 1: Portugal gets 2 vessels.
    -/
theorem portugal_vessels : stateVessels "Portugal" = 2 := by decide

/-- Art. 1: the three Member States' shares add up to the vessel total.
    -/
theorem vessels_add_up :
    stateVessels "Spain" + stateVessels "France" + stateVessels "Portugal" = 40 := by decide

/-- Art. 1: Spain holds the majority of the vessels.
    -/
theorem spain_vessels_majority : 40 < 2 * stateVessels "Spain" := by decide

/-! ## Art. 1(4): the confirmation deadline -/

/-- Art. 1(4): the deadline to confirm non-utilisation, in working days from the
    Commission's information. -/
def confirmationDeadlineWorkingDays : Nat := 10

/-- Art. 1(4): ten working days are two full working weeks.
    -/
theorem deadline_two_weeks : confirmationDeadlineWorkingDays = 2 * 5 := by decide

/-- Art. 1(4): the deadline of ten working days, from a Monday: fourteen calendar days.
    -/
theorem deadline_span :
    addWorkingDays [] (⟨2000, 1, 3⟩ : Date).toDays 10 = (⟨2000, 1, 17⟩ : Date).toDays := by
  decide

/-- Art. 1(3): other Member States may apply where the opportunities are not covered.
    -/
def otherMemberStateMayApply (covered : Bool) : Bool := !covered

/-- Art. 1(3): under-applied opportunities open the fallback.
    -/
theorem uncovered_allows : otherMemberStateMayApply false = true := rfl

/-- Art. 1(3): fully covered opportunities do not.
    -/
theorem covered_blocks : otherMemberStateMayApply true = false := rfl

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 328, 13.11.2014, p. 33).
    -/
def published : Date := ⟨2014, 11, 13⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 14 November 2014.
    -/
theorem entered : entryOn published = ⟨2014, 11, 14⟩ := by decide

/-- Art. 2: application from the signing date of the Protocol, kept as a parameter.
    -/
def appliesFrom (signature : Date) : Date := signature

/-- Art. 2: the application date is the signature date itself.
    -/
theorem appliesFrom_eq (signature : Date) : appliesFrom signature = signature := rfl

/-- Art. 2: a signature before the publication makes the application retroactive. -/
theorem retroactive (signature : Date) (h : signature.toDays < published.toDays) :
    appliesFrom signature < entryOn published := by
  unfold appliesFrom
  have h1 : published.toDays < (entryOn published).toDays := by
    rw [entryOn_offset]
    omega
  exact Nat.lt_trans h h1

end EuLaw.Fisheries.GuineaBissauAllocation2014
