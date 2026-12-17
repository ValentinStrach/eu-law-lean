import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2008/119/EC: protection of calves

Source: Council Directive 2008/119/EC of 18 December 2008 laying down minimum standards
for the protection of calves (codified version), OJ L 10, 15.1.2009, p. 7, consolidated
text 02008L0119-20191214 (ELI: <https://eur-lex.europa.eu/eli/dir/2008/119/2019-12-14>)
retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02008L0119-20191214>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (14 December 2019).

## Provisions modelled (Art. 1 to Art. 14, partly)

* Art. 1: the rearing/fattening confinement scope, with the Art. 2(1) calf age limit.
* Art. 2(1): an exact calendar-month anniversary at day precision; the competent
  authority definition in Art. 2(2) is not modelled.
* Art. 3(1)(a): the eight-week limit, the qualified veterinary exception, the pen
  dimensions (exact scaled comparison and ceiling in whole centimetres), and the
  separate sick-animal exception to the wall/contact requirements.
* Art. 3(1)(b): the group space allowance by live weight, exact in tenths of a square
  metre, with boundary and monotonicity proofs and an unobstructed-area check.
* Art. 3(1) and (2): shared applicability for individual and group housing,
  including the two exceptions and the 1998/2006 transitional dates.
* Art. 6: the Commission report deadline of 1 January 2006.
* Art. 7(3): the annual Member State report deadline of 31 August.
* Arts. 4, 5 and 8: the Annex I obligations, amendment and import certificate are
  referenced only, not executable checks.
* Arts. 10 to 14: committee and three-month period, stricter national rules and
  Commission notification, repeal, entry into force and addressees (retained from
  the existing completion).

## Assumptions and readings

* Inputs require valid calendar dates and measurements in the stated units.
  Housing checks are conditional on Art. 1/2 scope; age is checked at day
  precision, not by rounding down completed weeks or months.
* The qualified veterinary certificate attests that health or behaviour requires
  isolation for treatment. It is not a general exemption from pen dimensions.
* The Art. 3 exceptions do not disapply Art. 4/Annex I. Detailed annex obligations,
  import certification, reporting contents and the actual content of stricter national
  provisions permitted by Art. 11 are not modelled.
-/

namespace EuLaw.Agriculture.Calves2008

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2: the definition of a calf -/

/-- Art. 2(1), integer samples only: a calf is a bovine up to six months old.
Do not pass completed (rounded-down) months to this helper. -/
def isCalf (months : Nat) : Bool := decide (months ≤ 6)

theorem calf_at_six : isCalf 6 = true := by decide
theorem not_calf_at_seven : isCalf 7 = false := by decide
theorem newborn_is_calf : isCalf 0 = true := by decide

/-- Art. 2(1) at calendar-day precision. Dates must be valid; the six-month
anniversary uses the project's calendar-month addition (clamping month ends). -/
def isCalfOn (birth onDate : Date) : Bool :=
  decide (birth ≤ onDate) && decide (onDate ≤ birth.addMonths 6)

/-- Art. 1 and Art. 2(1): bovine calf confined for rearing or fattening. -/
def directiveScopeApplies (bovine confinedForRearingOrFattening : Bool)
    (birth onDate : Date) : Bool :=
  bovine && confinedForRearingOrFattening && isCalfOn birth onDate

/-! ## Art. 3(1)(a): the individual pen -/

/-- The age condition at exact whole-week samples only. Do not pass completed
(rounded-down) weeks. The certificate must attest a need for isolation for
treatment because of health or behaviour. See `individualPenAllowedDays`. -/
def individualPenAllowed (weeks : Nat) (vetCertificate : Bool) : Bool :=
  decide (weeks ≤ 8) || vetCertificate

theorem eight_weeks_allowed : individualPenAllowed 8 false = true := by decide
theorem nine_weeks_refused : individualPenAllowed 9 false = false := by decide
theorem nine_weeks_with_certificate : individualPenAllowed 9 true = true := by decide

/-- Art. 3(1)(a), age condition at day precision; 8 weeks = 56 days.
The certificate is qualified as above, not merely present. -/
def individualPenAllowedDays (ageDays : Nat) (vetTreatmentCertificate : Bool) : Bool :=
  decide (ageDays ≤ 56) || vetTreatmentCertificate

theorem individual_age_iff (d : Nat) (cert : Bool) :
    individualPenAllowedDays d cert = true ↔ d ≤ 56 ∨ cert = true := by
  cases cert <;> simp [individualPenAllowedDays]

/-- Exact minimum in tenths of a centimetre for an integer body length in cm. -/
def minPenLengthTenthsCm (bodyCm : Nat) : Nat := bodyCm * 11

/-- Minimum in whole centimetres: ceiling of 11/10 times the body length. -/
def minPenLength (bodyCm : Nat) : Nat := (bodyCm * 11 + 9) / 10

theorem pen_length_sample : minPenLength 100 = 110 := by decide
theorem pen_length_rounds_up : minPenLength 95 = 105 := by decide

/-- Characterisation of the least compliant whole-centimetre length. -/
theorem pen_length_ceil_iff (b p : Nat) :
    minPenLength b ≤ p ↔ b * 11 ≤ p * 10 := by
  unfold minPenLength
  omega

/-- The exact fixed-point value and the whole-cm ceiling agree on compliance. -/
theorem pen_length_exact_ceil_iff (b p : Nat) :
    minPenLength b ≤ p ↔ minPenLengthTenthsCm b ≤ p * 10 := by
  simpa [minPenLengthTenthsCm] using pen_length_ceil_iff b p

/-- The ceiling never falls below the legal minimum. -/
theorem pen_length_sound (b : Nat) : b * 11 ≤ minPenLength b * 10 :=
  (pen_length_ceil_iff b (minPenLength b)).mp (Nat.le_refl _)

/-- The excess over the exact minimum is strictly less than a centimetre. -/
theorem pen_length_ceiling_error (b : Nat) :
    minPenLength b * 10 < b * 11 + 10 := by
  unfold minPenLength
  omega

/-- The minimum length is never shorter than the body (weaker corollary). -/
theorem pen_length_ge (b : Nat) : b ≤ minPenLength b := by
  have h := pen_length_sound b
  omega

/-- Exact legal comparison. Both inputs must use the same length unit (e.g. mm).
No division or premature rounding of the measurements. -/
def penLengthMeetsMinimum (bodyLength penLength : Nat) : Bool :=
  decide (bodyLength * 11 ≤ penLength * 10)

theorem pen_length_check_iff (b p : Nat) :
    penLengthMeetsMinimum b p = true ↔ b * 11 ≤ p * 10 := by
  simp [penLengthMeetsMinimum]

/-- Width is compared with the standing height at the withers; body length is
measured from the nose tip to the caudal edge of the pin bone. All in mm. -/
def penDimensionsMeetMinimum (bodyMm withersMm penLengthMm penWidthMm : Nat) : Bool :=
  penLengthMeetsMinimum bodyMm penLengthMm && decide (withersMm ≤ penWidthMm)

theorem pen_dimensions_iff (b w l p : Nat) :
    penDimensionsMeetMinimum b w l p = true ↔ b * 11 ≤ l * 10 ∧ w ≤ p := by
  simp [penDimensionsMeetMinimum, penLengthMeetsMinimum]

/-- Separate exception for pens used to isolate sick animals. Otherwise walls
must be perforated and allow direct visual AND tactile contact. -/
def individualPenWallsAllowed
    (sickIsolation perforatedWalls visualContact tactileContact : Bool) : Bool :=
  sickIsolation || (perforatedWalls && visualContact && tactileContact)

theorem individual_walls_iff (sick perforated visual tactile : Bool) :
    individualPenWallsAllowed sick perforated visual tactile = true ↔
      sick = true ∨ (perforated = true ∧ visual = true ∧ tactile = true) := by
  simp [individualPenWallsAllowed, and_assoc]

/-- Substantive Art. 3(1)(a) conditions, once Art. 3 applies.
The age and wall exceptions never waive the dimension checks. -/
def individualPenRequirementsMet (ageDays bodyMm withersMm penLengthMm penWidthMm : Nat)
    (vetTreatmentCertificate sickIsolation perforatedWalls visualContact tactileContact :
      Bool) : Bool :=
  individualPenAllowedDays ageDays vetTreatmentCertificate &&
    penDimensionsMeetMinimum bodyMm withersMm penLengthMm penWidthMm &&
    individualPenWallsAllowed sickIsolation perforatedWalls visualContact tactileContact

theorem individual_pen_requirements_iff (d b w l p : Nat)
    (cert sick perforated visual tactile : Bool) :
    individualPenRequirementsMet d b w l p cert sick perforated visual tactile = true ↔
      individualPenAllowedDays d cert = true ∧
      penDimensionsMeetMinimum b w l p = true ∧
      individualPenWallsAllowed sick perforated visual tactile = true := by
  simp [individualPenRequirementsMet, and_assoc]

/-! ## Art. 3(1)(b): the group space allowance -/

/-- The space allowance in tenths of a square metre by live weight in kg. -/
def spaceTenths (kg : Nat) : Nat :=
  if kg < 150 then 15 else if kg < 220 then 17 else 18

/-- Every boundary checked on both sides. -/
theorem space_boundaries :
    spaceTenths 0 = 15 ∧ spaceTenths 149 = 15 ∧ spaceTenths 150 = 17 ∧
    spaceTenths 219 = 17 ∧ spaceTenths 220 = 18 ∧ spaceTenths 1000 = 18 := by decide

/-- The allowance never falls across the three sampled weights. -/
theorem space_ordered : spaceTenths 100 ≤ spaceTenths 200 ∧ spaceTenths 200 ≤ spaceTenths 300 := by
  decide

/-- Universal monotonicity, not just three samples. -/
theorem space_mono (a b : Nat) (h : a ≤ b) : spaceTenths a ≤ spaceTenths b := by
  by_cases ha : a < 150 <;> by_cases hb : b < 150 <;>
    by_cases ha' : a < 220 <;> by_cases hb' : b < 220 <;>
    simp [spaceTenths, ha, hb, ha', hb'] <;> omega

/-- For measurements in grams, flooring to kg preserves these integer thresholds. -/
def spaceTenthsFromGrams (grams : Nat) : Nat := spaceTenths (grams / 1000)

theorem space_grams_spec (g : Nat) :
    spaceTenthsFromGrams g = (if g < 150000 then 15 else if g < 220000 then 17 else 18) := by
  have h150 : g / 1000 < 150 ↔ g < 150000 := by omega
  have h220 : g / 1000 < 220 ↔ g < 220000 := by omega
  simp [spaceTenthsFromGrams, spaceTenths, h150, h220]

/-- Check the unobstructed space available to this calf, not the gross floor
area of the pen. 1/10 m² = 1000 cm². -/
def groupSpaceMeetsMinimum (liveWeightGrams freeAreaCm2 : Nat) : Bool :=
  decide (spaceTenthsFromGrams liveWeightGrams * 1000 ≤ freeAreaCm2)

/-! ## Art. 3(1): the exceptions -/

/-- Shared condition for BOTH individual and group housing rules.
The count concerns the whole holding. The mother exception requires suckling. -/
def article3ConditionsApply (holdingCalves : Nat) (withMotherForSuckling : Bool) : Bool :=
  decide (6 ≤ holdingCalves) && !withMotherForSuckling

theorem article3_conditions_iff (n : Nat) (suckling : Bool) :
    article3ConditionsApply n suckling = true ↔ 6 ≤ n ∧ suckling = false := by
  cases suckling <;> simp [article3ConditionsApply]

/-- Compatibility helper for the group space rule, ignoring transitional dates.
`withMother` means kept with the mother for suckling, not mere co-location. -/
def spaceRuleApplies (holdingCalves : Nat) (withMother : Bool) : Bool :=
  article3ConditionsApply holdingCalves withMother

theorem five_calves_exempt : spaceRuleApplies 5 false = false := by decide
theorem six_calves_covered : spaceRuleApplies 6 false = true := by decide
theorem suckling_exempt : spaceRuleApplies 100 true = false := by decide

/-! ## Art. 3(2): the dates -/

theorem date_order : (⟨1998, 1, 1⟩ : Date) < ⟨2006, 12, 31⟩ := by decide

/-- Start of the transitional holding regime. -/
def qualifyingHoldingsFrom : Date := ⟨1998, 1, 1⟩

/-- From 31 December 2006 the provisions apply to all holdings, subject to the
exceptions in Art. 3(1). -/
def allHoldingsFrom : Date := ⟨2006, 12, 31⟩

/-- For a date in the transitional period, the caller must establish that the
holding falls in the new/rebuilt/brought-into-use category in Art. 3(1), at that date.
The historical thresholds are those carried forward by the codified directive. -/
def article3HoldingCoveredOn (onDate : Date) (qualifyingHolding : Bool) : Bool :=
  decide (allHoldingsFrom ≤ onDate) ||
    (decide (qualifyingHoldingsFrom ≤ onDate) && qualifyingHolding)

/-- Applicability of both Art. 3(1)(a) and (b), conditional on Art. 1/2 scope. -/
def article3AppliesOn (onDate : Date) (qualifyingHolding : Bool)
    (holdingCalves : Nat) (withMotherForSuckling : Bool) : Bool :=
  article3HoldingCoveredOn onDate qualifyingHolding &&
    article3ConditionsApply holdingCalves withMotherForSuckling

theorem article3_applicability_iff (d : Date) (qualifying : Bool) (n : Nat) (suckling : Bool) :
    article3AppliesOn d qualifying n suckling = true ↔
      (allHoldingsFrom ≤ d ∨ (qualifyingHoldingsFrom ≤ d ∧ qualifying = true)) ∧
      6 ≤ n ∧ suckling = false := by
  cases qualifying <;> cases suckling <;>
    simp [article3AppliesOn, article3HoldingCoveredOn, article3ConditionsApply]

/-- Evaluate an Art. 3 requirement subject to applicability. True when exempt
means no failure of this requirement, NOT compliance with the entire directive. -/
def article3RequirementMet (applies requirementsMet : Bool) : Bool :=
  !applies || requirementsMet

theorem exempt_requirement (r : Bool) : article3RequirementMet false r = true := by
  rfl

theorem applicable_requirement (r : Bool) : article3RequirementMet true r = r := by
  rfl

/-- Art. 6: the Commission report is due by 1 January 2006. -/
def reportDeadline : Date := ⟨2006, 1, 1⟩

theorem report_before_universal : reportDeadline < allHoldingsFrom := by decide

/-! ## Art. 7: the annual reports -/

/-- Art. 7(3): Member States report by 31 August each year on the previous year.
-/
def annualReportDeadline (year : Nat) : Date := ⟨year, 8, 31⟩

def inTime (deadline d : Date) : Bool := decide (d.toDays ≤ deadline.toDays)

theorem report_in_time : inTime (annualReportDeadline 2000) ⟨2000, 8, 31⟩ = true := by decide
theorem report_late : inTime (annualReportDeadline 2000) ⟨2000, 9, 1⟩ = false := by decide

/-! ## Completion: Arts. 10 to 14 -/

/-- Art. 10(1)-(2): the Commission is assisted by the Standing Committee on the
Food Chain and Animal Health (Art. 58 of Regulation 178/2002); Arts. 5 and 7 of
Decision 1999/468/EC apply and the period of Art. 5(6) is three months. -/
def committee : String := "Standing Committee on the Food Chain and Animal Health"
def art5_6PeriodMonths : Nat := 3

/-- Art. 11: Member States may keep or apply stricter national provisions for the
protection of calves, provided they inform the Commission. -/
def stricterNationalRuleAllowed (stricter informedCommission : Bool) : Bool :=
  stricter && informedCommission

theorem stricter_needs_information : stricterNationalRuleAllowed true false = false := by decide

/-- Art. 12: Directive 91/629/EEC is repealed; references to it are read as
references to this Directive per the correlation table in Annex III. -/
def repealed : String := "Directive 91/629/EEC"

/-- Art. 13: entry into force on the twentieth day following publication
(OJ L 10, 15.1.2009). -/
def publication : Date := ⟨2009, 1, 15⟩
def entersIntoForce : Date := entryIntoForce publication (some .twentiethDay)

theorem in_force_4_february_2009 : entersIntoForce = ⟨2009, 2, 4⟩ := by decide

/-- Art. 14: the Directive is addressed to the Member States. -/
def addressedToMemberStates : Bool := true

end EuLaw.Agriculture.Calves2008
