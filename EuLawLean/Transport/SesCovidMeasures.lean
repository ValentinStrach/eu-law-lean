import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Exceptional SES performance-scheme measures for RP3: Regulation (EU) 2020/1627

Source: Commission Implementing Regulation (EU) 2020/1627 of 3 November 2020 on exceptional
measures for the third reference period (2020-2024) of the single European sky performance and
charging scheme due to the COVID-19 pandemic, OJ L 366, 4.11.2020, p. 7, CELEX 32020R1627,
ELI <https://eur-lex.europa.eu/eli/reg_impl/2020/1627/oj>, retrieved from CELLAR on
16 December 2026 (never consolidated; the CELEX text carries version 32020R1627).

Checked figures and rules:
* Art. 1: the exceptional measures for RP3 of the performance and charging scheme of
  Implementing Regulation 2019/317, whose rules apply unless this Regulation provides
  otherwise.
* Art. 2: revised Union-wide performance targets set by 1 May 2021, with the national
  supervisory authorities providing cost data and traffic forecasts by 15 December 2020.
* Art. 3: draft performance plans submitted by 1 October 2021, the capacity incentive
  schemes covering only the calendar years 2022 to 2024, and the revised draft Network
  Performance Plan by 1 October 2021.
* Art. 5: the calendar years 2020 and 2021 treated as a single period for the adjustments,
  which are made in 2023 and 2024, and the RP3 adjustments spread equally over 5 calendar
  years, extendable to a maximum of 7 where the effect would be disproportionate.
* Art. 6: air navigation service providers reporting to the national supervisory authority
  by 15 December 2020 on the COVID-19 impact.
* Art. 7: entry into force on the day following publication (OJ of 4 November 2020, so
  5 November 2020).

Assumptions:
- The derogations are Booleans: the exceptional rule applies where one is provided.
- Years are natural numbers.
- Dates are calendar days.

Not modelled: the detailed charging adjustments of Art. 5 beyond the spread and the periods.
-/

namespace EuLaw.Transport.SesCovidMeasures

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: structure of the derogations -/

/-- Art. 1: the rule of Regulation 2019/317 applies unless the exception is provided. -/
def applicableRule (exception : Bool) (baseRule exceptionalRule : Bool) : Bool :=
  if exception then exceptionalRule else baseRule

/-- Without an exception, the base rule. -/
theorem base_rule : applicableRule false true false = true := rfl

/-- With one, the exceptional rule. -/
theorem exceptional_rule : applicableRule true true false = false := rfl

/-! ## The reference period and the dates -/

/-- The third reference period runs from 2020 to 2024, five years. -/
def rp3Years : Nat := 5

/-- 2024 minus 2020 plus one is five. -/
theorem rp3_length : 2024 - 2020 + 1 = rp3Years := rfl

/-- Art. 2(2): the data deadline, 15 December 2020. -/
def dataDeadline : Date := ⟨2020, 12, 15⟩

/-- Art. 2(1): the revised targets date, 1 May 2021. -/
def revisedTargets : Date := ⟨2021, 5, 1⟩

/-- Art. 3(1): the draft plans date, 1 October 2021. -/
def draftPlans : Date := ⟨2021, 10, 1⟩

/-- The three dates are strictly increasing. -/
theorem dates_ordered :
    dataDeadline.toDays < revisedTargets.toDays ∧
      revisedTargets.toDays < draftPlans.toDays := by
  decide

/-! ## Art. 3: incentive schemes -/

/-- Art. 3(3)(a): the capacity incentive schemes cover only 2022 to 2024. -/
def incentiveYears : List Nat := [2022, 2023, 2024]

/-- Three years. -/
theorem incentive_count : incentiveYears.length = 3 := rfl

/-- Art. 3(3)(a): 2021 is excluded. -/
theorem not_2021 : (2021 ∈ incentiveYears) = false := by decide

/-- Art. 3(3)(a): 2022 is included. -/
theorem is_2022 : (2022 ∈ incentiveYears) = true := by decide

/-! ## Art. 4: the DUC indicator -/

/-- Art. 4(1): the DUC indicator for 2020 and 2021 is a single combined value. -/
def combinedYears : List Nat := [2020, 2021]

/-- Two years are combined. -/
theorem combined_count : combinedYears.length = 2 := rfl

/-- Art. 4(1): the average DUC is a ratio of totals, costs over service units. -/
def averageDuc (costs serviceUnits : Nat) : Nat := costs / serviceUnits

/-- Art. 4(1): a hundred of costs for ten units gives ten. -/
theorem duc_ten : averageDuc 100 10 = 10 := rfl

/-- Art. 4(1): with twice the units, the average is halved. -/
theorem duc_halves : averageDuc 100 20 = 5 := rfl

/-! ## Art. 5: the adjustments -/

/-- Art. 5(1): the two years 2020 and 2021 form a single period. -/
def singlePeriodYears : Nat := 2

/-- Art. 5(1): the years 2020 and 2021 are two. -/
theorem single_period_length : 2021 - 2020 + 1 = singlePeriodYears := rfl

/-- Art. 5(1): the adjustments are made in the calendar years 2023 and 2024. -/
def adjustmentYears : List Nat := [2023, 2024]

/-- Two adjustment years. -/
theorem adjustment_count : adjustmentYears.length = 2 := rfl

/-- Art. 5(4): the RP3 adjustments are spread over five years. -/
def spreadYears : Nat := 5

/-- Art. 5(5): extendable to at most seven. -/
def maxSpreadYears : Nat := 7

/-- The ordinary spread is shorter than the maximum. -/
theorem spread_below_max : spreadYears < maxSpreadYears := by decide

/-- Art. 5(5): the extension is possible only where the effect would be disproportionate.
    -/
def extensionAllowed (disproportionate : Bool) : Bool := disproportionate

/-- Without a disproportionate effect, no extension. -/
theorem no_extension_without_reason : extensionAllowed false = false := rfl

/-- Art. 5(5): the extra years are at most two. -/
theorem extra_years : maxSpreadYears - spreadYears = 2 := rfl

/-! ## Art. 6: the operator report -/

/-- Art. 6(1): the report on COVID-19 measures is submitted by 15 December 2020 (the same
    date as the data deadline of Art. 2(2) for the authorities). -/
theorem same_deadline : dataDeadline.toDays = (⟨2020, 12, 15⟩ : Date).toDays := rfl

/-- Art. 6(1): the report is submitted to the national supervisory authority. -/
def reportToNsa (nsa : Bool) : Bool := nsa

/-! ## Art. 7: entry into force -/

/-- Publication in the Official Journal (OJ L 366, 4.11.2020, p. 7). -/
def published : Date := ⟨2020, 11, 4⟩

/-- Art. 7: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- One day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Entry into force on 5 November 2020. -/
theorem inForce_day : inForce.toDays = (⟨2020, 11, 5⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- The data deadline comes after entry into force. -/
theorem deadline_after_entry : inForce.toDays < dataDeadline.toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Transport.SesCovidMeasures
