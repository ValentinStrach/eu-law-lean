import EuLawLean.Time.Calendar

/-!
# Directive 72/160/EEC: cessation of farming and reallocation of agricultural area

Source: Council Directive 72/160/EEC of 17 April 1972 concerning measures to encourage the
cessation of farming and the reallocation of utilised agricultural area for the purposes of
structural improvement, consolidated version of 1 January 1985 (`01972L0160-19850101`),
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/01972L0160-19850101>) on
17 December 2026.

## Legal status on 17 December 2026

* The common measures of the Directive were time-limited (Art. 7: until 30 September 1985 as
  amended); the consolidated text used here is the one in force on 1 January 1985.

## Provisions modelled

* Art. 2(1)(a): the annuity age band, 55 to 65, with all four boundaries proved (54 and 66
  refused, 55 and 65 accepted); the annual caps, 900 units of account for a married farmer,
  600 for a single one and 600 for workers, proved ordered.
* Art. 2(1)(a): the cases of the first five years, the small-farm case needing a working
  agricultural population strictly above 15 % AND a farm of at most 15 hectares (each boundary
  proved) and the disability case needing strictly more than 50 %.
* Art. 2(1)(b): the premium is not eligible for EAGGF assistance while the annuity is.
* Art. 3(b): main occupation, at least five years in agriculture, at least 50 % of working
  hours and at least 50 % of earned income, each proved necessary, and the spouse exception to
  the five-year condition.
* Art. 5(1): at least 85 % of the released area must be reallocated or withdrawn from
  agricultural use, the boundary proved.

## Assumptions and readings

* "Aged between fifty-five and sixty-five" is read as both ends included; the text does not
  settle it, so the band is stated as a closed interval and every boundary is a theorem.
* Percentages are given in basis points (15 % is 1500) and hectares and years are naturals.
* The units of account are counted as plain naturals.
* Not modelled: Art. 1 (framework), Art. 3(a), (c), (d) (definitions of farmer, workers, ceased
  farming), Art. 4 (debarring), Art. 5(2), (3) (fallback and land agencies), Arts. 6 to 18
  (financing, committee, final provisions).
-/

namespace EuLaw.Agriculture.CessationOfFarming

open EuLaw.Time

/-! ## Art. 2(1)(a): the annuity -/

/-- Art. 2(1)(a): lower age limit. -/
def minAge : Nat := 55

/-- Art. 2(1)(a): upper age limit. -/
def maxAge : Nat := 65

/-- Art. 2(1)(a): the annuity age band, both ends included. -/
def annuityAge (age : Nat) : Bool :=
  decide (minAge ≤ age ∧ age ≤ maxAge)

/-- 54 is too young. -/
theorem age_54_refused : annuityAge 54 = false := by decide

/-- 55 is old enough. -/
theorem age_55_accepted : annuityAge 55 = true := by decide

/-- 65 is still old enough. -/
theorem age_65_accepted : annuityAge 65 = true := by decide

/-- 66 is too old. -/
theorem age_66_refused : annuityAge 66 = false := by decide

/-- Art. 2(1)(a): annual cap, 900 units of account for a married farmer, 600 for a single one. -/
def annuityCap (married : Bool) : Nat :=
  if married then 900 else 600

/-- Marriage raises the cap. -/
theorem married_higher : annuityCap false < annuityCap true := by decide

/-- Art. 2(1)(c): the cap for hired or family workers, one annuity of 600 per farm. -/
def workerAnnuityCap : Nat := 600

/-- A worker's cap equals a single farmer's. -/
theorem worker_cap_eq_single : workerAnnuityCap = annuityCap false := rfl

/-- And is below a married farmer's. -/
theorem worker_cap_below_married : workerAnnuityCap < annuityCap true := by decide

/-- Art. 2(1)(a), first five years, case (i): the Member State's working agricultural
    population must EXCEED 15 % and the farm must not exceed 15 hectares. -/
def smallFarmCase (workingPopulationBp farmHa : Nat) : Bool :=
  decide (1500 < workingPopulationBp) && decide (farmHa ≤ 15)

/-- Exactly 15 % is not "more than 15 %". -/
theorem exactly_15_pct_not_enough : smallFarmCase 1500 10 = false := by decide

/-- Above 15 % with a small farm: eligible. -/
theorem above_15_pct : smallFarmCase 1501 10 = true := by decide

/-- Exactly 15 hectares is small enough. -/
theorem farm_15_ha : smallFarmCase 2000 15 = true := by decide

/-- 16 hectares is not. -/
theorem farm_16_ha : smallFarmCase 2000 16 = false := by decide

/-- Art. 2(1)(a), case (iii): more than 50 % disabled. -/
def disabilityCase (disabilityPct : Nat) : Bool :=
  decide (50 < disabilityPct)

/-- 50 % is not enough. -/
theorem half_disabled_not_enough : disabilityCase 50 = false := by decide

/-- 51 % is. -/
theorem disabled_over_half : disabilityCase 51 = true := by decide

/-! ## Art. 2(1)(b) and (2): premium against annuity -/

/-- Art. 2(1)(b), (2): the premium is not eligible for EAGGF assistance, the annuity is. -/
def assistanceEligible (isPremium : Bool) : Bool :=
  !isPremium

/-- The premium is not eligible. -/
theorem premium_not_eligible : assistanceEligible true = false := rfl

/-- The annuity is. -/
theorem annuity_eligible : assistanceEligible false = true := rfl

/-! ## Art. 3(b): main occupation -/

/-- Art. 3(b): at least five years in agriculture, at least 50 % of working hours and at least
    50 % of earned income, in basis points for the shares. -/
def mainOccupation (yearsInAgriculture workingHoursBp earnedIncomeBp : Nat) : Bool :=
  decide (5 ≤ yearsInAgriculture) && decide (5000 ≤ workingHoursBp) &&
    decide (5000 ≤ earnedIncomeBp)

/-- Four years are not enough. -/
theorem four_years : mainOccupation 4 10000 10000 = false := by decide

/-- Five years, half the hours and half the income: enough. -/
theorem five_years_half : mainOccupation 5 5000 5000 = true := by decide

/-- Just under half the hours: not enough. -/
theorem under_half_hours : mainOccupation 5 4999 10000 = false := by decide

/-- Just under half the income: not enough. -/
theorem under_half_income : mainOccupation 5 10000 4999 = false := by decide

/-- Each of the three conditions is necessary. -/
theorem needs_every_condition (y h i : Nat) (hy : mainOccupation y h i = true) :
    y ≥ 5 ∧ h ≥ 5000 ∧ i ≥ 5000 := by
  simp only [mainOccupation, Bool.and_eq_true, decide_eq_true_eq] at hy
  exact ⟨hy.1.1, hy.1.2, hy.2⟩

/-- Art. 3(b): the five-year condition, with the exception for the spouse's decease case where
    the spouse satisfied it. -/
def fiveYearCondition (ownYears spouseYears : Nat) (spouseCase : Bool) : Bool :=
  decide (5 ≤ ownYears) || (spouseCase && decide (5 ≤ spouseYears))

/-- Own five years suffice. -/
theorem own_five_years : fiveYearCondition 5 0 false = true := by decide

/-- Four years without the spouse case do not. -/
theorem four_years_without_spouse : fiveYearCondition 4 5 false = false := by decide

/-- Four own years pass when the spouse case applies and the spouse had five. -/
theorem four_years_with_spouse : fiveYearCondition 4 5 true = true := by decide

/-- But not when the spouse had only four. -/
theorem four_years_spouse_four : fiveYearCondition 4 4 true = false := by decide

/-! ## Art. 5(1): reallocation of the released area -/

/-- Art. 5(1): the minimum share of the released area that must be leased, conveyed or
    permanently withdrawn, as a percentage. -/
def reallocationPct : Nat := 85

/-- Art. 5(1): a share of the released area in basis points meets the minimum. -/
def reallocationOk (shareBp : Nat) : Bool :=
  decide (reallocationPct * 100 ≤ shareBp)

/-- 85 % meets it. -/
theorem eighty_five_ok : reallocationOk 8500 = true := by decide

/-- 84.99 % does not. -/
theorem below_85_not_ok : reallocationOk 8499 = false := by decide

end EuLaw.Agriculture.CessationOfFarming
