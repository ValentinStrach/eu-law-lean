import EuLawLean.Time.Calendar

/-!
# Regulation (ECSC, EEC, Euratom) No 1860/76: staff of the European Foundation

Source: Regulation (ECSC, EEC, Euratom) No 1860/76 laying down the Conditions of Employment of
Staff and the Staff Regulations applicable to the European Foundation for the Improvement of
Living and Working Conditions, consolidated version of 15 March 1987
(`01976R1860-19870315`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/01976R1860-19870315>) on 17 December 2026, 71
articles.

## Legal status on 17 December 2026

* In force, as amended (the consolidated text used here).

## Provisions modelled (a verified subset)

* Art. 28: annual leave of not less than 24 and not more than 30 working days per calendar
  year, both boundaries proved and the band's width computed.
* Art. 29: maternity leave starting six weeks before the expected confinement and ending ten
  weeks after it, proved to make exactly the sixteen-week minimum, with the dates computed
  forward from an example start (20 April 2026 to 1 June 2026, then to 10 August 2026).
* Art. 30: the medical certificate, required only when the absence lasts more than three days,
  the boundary proved (three days no, four yes).
* Art. 36: on a staff member's death the full remuneration continues to the end of the third
  month after the month of death, computed for a death on 10 April 2026 (to 31 July 2026).

## Assumptions and readings

* Weeks are counted as whole weeks of seven days; the confinement date is the one on the
  certificate.
* Not modelled: remuneration, pensions, family allowances, discipline, appeals, the annexes
  and the other articles.
-/

namespace EuLaw.Institutions.FoundationStaff1976

open EuLaw.Time

/-! ## Art. 28: annual leave -/

/-- The minimum, 24 working days. -/
def minLeaveDays : Nat := 24

/-- The maximum, 30 working days. -/
def maxLeaveDays : Nat := 30

/-- A number of days is in the band when between the two. -/
def inLeaveBand (days : Nat) : Bool :=
  decide (minLeaveDays ≤ days ∧ days ≤ maxLeaveDays)

/-- Twenty-four is in. -/
theorem twenty_four_in : inLeaveBand 24 = true := by decide

/-- Twenty-three is out. -/
theorem twenty_three_out : inLeaveBand 23 = false := by decide

/-- Thirty is in. -/
theorem thirty_in : inLeaveBand 30 = true := by decide

/-- Thirty-one is out. -/
theorem thirty_one_out : inLeaveBand 31 = false := by decide

/-- The band is six days wide. -/
theorem band_width : maxLeaveDays - minLeaveDays = 6 := by decide

/-! ## Art. 29: maternity leave -/

/-- Six weeks before the expected confinement. -/
def weeksBefore : Nat := 6

/-- Ten weeks after it. -/
def weeksAfter : Nat := 10

/-- The minimum total, sixteen weeks. -/
def minMaternityWeeks : Nat := 16

/-- The minimum is exactly the sum of the two parts. -/
theorem maternity_total : weeksBefore + weeksAfter = minMaternityWeeks := rfl

/-- Six weeks are forty-two days. -/
theorem before_days : weeksBefore * 7 = 42 := rfl

/-- Ten weeks are seventy days. -/
theorem after_days : weeksAfter * 7 = 70 := rfl

/-- The whole span is 112 days, sixteen weeks. -/
theorem span_days : 42 + 70 = minMaternityWeeks * 7 := by decide

/-- For a confinement on 1 June 2026, the six weeks before start on 20 April 2026. -/
theorem start_example : (⟨2026, 4, 20⟩ : Date).addDays 42 = ⟨2026, 6, 1⟩ := by decide

/-- And the ten weeks after end on 10 August 2026. -/
theorem end_example : (⟨2026, 6, 1⟩ : Date).addDays 70 = ⟨2026, 8, 10⟩ := by decide

/-! ## Art. 30: sick leave and the medical certificate -/

/-- A certificate is required when the absence lasts more than three days. -/
def certificateRequired (absenceDays : Nat) : Bool :=
  decide (3 < absenceDays)

/-- Three days: not required. -/
theorem three_days_no : certificateRequired 3 = false := by decide

/-- Four days: required. -/
theorem four_days_yes : certificateRequired 4 = true := by decide

/-! ## Art. 36: continuation after a death -/

/-- A death on 10 April 2026: the third month after April is July. -/
theorem third_month : (⟨2026, 4, 10⟩ : Date).addMonths 3 = ⟨2026, 7, 10⟩ := by decide

/-- The remuneration is paid to the end of that month, 31 July 2026. -/
theorem end_of_third_month : (⟨2026, 7, 10⟩ : Date).addDays 21 = ⟨2026, 7, 31⟩ := by decide

/-- So the continuation runs from the death to 31 July 2026. -/
theorem continuation_end : (⟨2026, 4, 10⟩ : Date) < ⟨2026, 7, 31⟩ := by decide

end EuLaw.Institutions.FoundationStaff1976
