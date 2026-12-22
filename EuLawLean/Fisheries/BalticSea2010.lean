import EuLawLean.Time.Calendar

/-!
# Fishing opportunities in the Baltic Sea for 2010:
Council Regulation (EC) No 1226/2009

Source: Council Regulation (EC) No 1226/2009 of 20 November 2009 fixing the fishing
opportunities and associated conditions for certain fish stocks and groups of fish stocks
applicable in the Baltic Sea for 2010, OJ L 330, 16.12.2009, p. 1, ELI
<http://data.europa.eu/eli/reg/2009/1226/oj>, consolidated version of 1 January 2010
(`02009R1226-20100101`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the opportunities for 2010 in the Baltic Sea.
* Art. 2: applies to Community vessels in the Baltic Sea, with the scientific-investigation
  derogation, which does not cover fully documented fisheries benefiting from additional
  quotas, and a duty to inform ICES and STECF of the catches.
* Art. 3: the Baltic Sea is ICES Subdivisions 22 to 32; "day absent from port" is 24 hours
  or part thereof.
* Art. 4: the catch limits, allocations and conditions are those of Annex I.
* Art. 5: the allocation is without prejudice to five listed possibilities.
* Art. 6: retention with a non-exhausted quota or for unsorted mixed catches taken with
  gears under 32 mm mesh, with the herring and sprat rules.
* Art. 7: the highgrading prohibition.
* Art. 8: effort limits of Annex II, which do not apply to certain Subdivisions where the
  Commission has excluded them.

* Arts. 9 to 11: transitional technical measures of Annex III, stock codes of Annex I, entry
  into force on 17 December 2009.

Assumptions: none. Outside the model: the Annex tables.
-/

namespace EuLaw.Fisheries.BalticSea2010

open EuLaw.Time

/-- The year of the opportunities, 2010 (Art. 1). -/
def year : Nat := 2010

/-- As stated. -/
theorem year_eq : year = 2010 := rfl

/-- The catch limits are those of Annex I (Art. 4). -/
def catchLimitsFromAnnex : Bool := true

/-- As stated. -/
theorem limits_from_annex : catchLimitsFromAnnex = true := rfl

/-!
## Subdivisions (Art. 3)
-/

/-- The Baltic Sea covers ICES Subdivisions 22 to 32, eleven in all.
    -/
theorem subdivisions_eleven : 32 - 22 + 1 = 11 := by decide

/-- Whether a subdivision number is within the Baltic Sea of this Regulation.
    -/
def inBaltic (n : Nat) : Bool :=
  decide (22 ≤ n ∧ n ≤ 32)

/-- 22 is in. -/
theorem at_22 : inBaltic 22 = true := by decide

/-- 32 is in. -/
theorem at_32 : inBaltic 32 = true := by decide

/-- 21 is not. -/
theorem at_21 : inBaltic 21 = false := by decide

/-- 33 is not. -/
theorem at_33 : inBaltic 33 = false := by decide

/-- Days absent from port: any 24 hours or part thereof.
    -/
def daysAbsent (hours : Nat) : Nat :=
  (hours + 23) / 24

/-- Exactly one day at 24 hours. -/
theorem one_day : daysAbsent 24 = 1 := rfl

/-- Two days at 25 hours. -/
theorem two_days : daysAbsent 25 = 2 := rfl

/-!
## Scientific investigations (Art. 2)
-/

/-- The scientific derogation does not cover fully documented fisheries with additional
    quotas.
    -/
def scientificExempt (fullyDocumentedWithExtraQuota : Bool) : Bool :=
  !fullyDocumentedWithExtraQuota

/-- Ordinary scientific fishing is exempt. -/
theorem exempt_ordinary : scientificExempt false = true := rfl

/-- Fully documented fisheries are not. -/
theorem not_exempt_documented : scientificExempt true = false := rfl

/-- The bodies to be informed of the scientific catches.
    -/
def informedBodies : List String := ["Commission", "Member States concerned", "ICES", "STECF"]

/-- Four bodies. -/
theorem bodies_count : informedBodies.length = 4 := rfl

/-- They are distinct. -/
theorem bodies_distinct : informedBodies.eraseDups.length = 4 := by decide

/-!
## Catches and by-catches (Art. 6)
-/

/-- A gear is small-mesh below 32 mm.
    -/
def smallMesh (meshMm : Nat) : Bool :=
  meshMm < 32

/-- At 31 mm, yes. -/
theorem small_31 : smallMesh 31 = true := by decide

/-- At 32 mm, no. -/
theorem small_32 : smallMesh 32 = false := by decide

/-- Retention with a quota or for unsorted mixed small-mesh catches.
    -/
def mayRetain (hasQuota notExhausted unsortedMixed smallMesh : Bool) : Bool :=
  (hasQuota && notExhausted) || (unsortedMixed && smallMesh)

/-- With a quota. -/
theorem with_quota : mayRetain true true false false = true := rfl

/-- The mixed exception.
    -/
theorem mixed_exception : mayRetain false false true true = true := rfl

/-- Sorted without quota, no. -/
theorem sorted_no : mayRetain false false false true = false := by decide

/-- The five allocation possibilities of Art. 5.
    -/
def allocationExceptions : List String :=
  ["exchanges", "reallocations", "additional landings", "withheld quantities",
   "deductions"]

/-- Five of them. -/
theorem exceptions_count : allocationExceptions.length = 5 := rfl

/-!
## Highgrading and effort (Arts. 7 and 8)
-/

/-- Any quota species caught must be brought aboard and landed.
    -/
def mustLand (quotaSpecies : Bool) : Bool :=
  quotaSpecies

/-- Quota species must be landed. -/
theorem must_land : mustLand true = true := rfl

/-- Non-quota species are not covered by the rule.
    -/
theorem not_quota : mustLand false = false := rfl

/-- Effort limits do not apply to a Subdivision excluded by a Commission decision.
    -/
def effortApplies (excluded : Bool) : Bool :=
  !excluded

/-- Applicable by default. -/
theorem effort_yes : effortApplies false = true := rfl

/-- Not once excluded. -/
theorem effort_excluded : effortApplies true = false := rfl

/-!
## Entry into force
-/

/-- The application date, 1 January 2010.
    -/
def appliesFrom : Date := ⟨2010, 1, 1⟩

/-- The subdivisions run within the year.
    -/
theorem year_ordered : appliesFrom.toDays < (⟨2010, 12, 31⟩ : Date).toDays := by decide

/-! ## Transitional measures, data and entry into force (Arts. 9 to 11) -/

/-- Art. 9: the source of the rules on a matter. -/
inductive RuleSource where
  | annexI
  | annexIII
  | articles
  deriving DecidableEq, Repr

/-- Arts. 9 and 10: the transitional technical measures are in Annex III, the stock codes in
    Annex I. -/
def sourceOf (transitionalTechnicalMeasure stockCode : Bool) : RuleSource :=
  if transitionalTechnicalMeasure then .annexIII else if stockCode then .annexI else .articles

/-- Art. 9: transitional technical measures are read in Annex III. -/
theorem transitional_in_annexIII (s : Bool) : sourceOf true s = .annexIII := rfl

/-- Art. 10: landing data sent under Article 15(1) of Regulation (EEC) No 2847/93 use the stock
    codes of Annex I (the list of codes is an input). -/
def landingDataValid (annexICodes : List String) (code : String) : Bool :=
  annexICodes.contains code

/-- Art. 10: a code absent from Annex I is refused. -/
theorem unknown_code_refused (code : String) : landingDataValid [] code = false := rfl

/-- Art. 11: published on 16 December 2009. -/
def published : Date := ⟨2009, 12, 16⟩

/-- Art. 11: entry into force on the day following publication. -/
def entryDate : Date := published.addDays 1

/-- Art. 11: 17 December 2009, fifteen days before the application of the opportunities. -/
theorem entry_before_application :
    entryDate = ⟨2009, 12, 17⟩ ∧ entryDate.toDays + 15 = appliesFrom.toDays := by decide

end EuLaw.Fisheries.BalticSea2010
