import EuLawLean.Time.Reg1182_71

/-!
# Directive 72/159/EEC: modernization of farms

Source: Council Directive 72/159/EEC of 17 April 1972 on the modernization of farms, OJ L 96,
23.4.1972, p. 9, ELI <http://data.europa.eu/eli/dir/1972/159/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31972L0159>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (no consolidated CELEX at that date).
* Art. 25: transposition within one year of notification.

## Provisions modelled

* Art. 11(1): the 70 % accounts threshold, strictly more than 70 % exempting a Member State
  from the incentive system (7 000 basis points refused, 7 001 exempt), the 450 unit aid and
  the four-year minimum.
* Art. 14(2): aids on other farms only if the interest remaining payable is at least 5 % per
  year, the boundary proved (4.99 % refused, 5 % allowed).
* Art. 16: the ten-year estimate, the five-year re-examination proved to fall within it, and
  the 432 million units of account.
* Art. 21(1) and Art. 22(1): the reimbursement application before 1 July of the following year,
  and the annual report before 1 August, proved after it.
* Art. 23: the Luxembourg window up to 31 December 1975, that day included and the next
  excluded.
* Art. 25: transposition within one year of notification, as a Regulation 1182/71 period,
  computed on a concrete notification date and bounded below by twelve months.

## Assumptions and readings

* Percentages are in basis points; units of account are plain naturals.
* Not modelled: Arts. 2 to 10, 12, 13, 14(1), (3), 15 and 17 to 20, 24 and 26 (definitions,
  development plan, group aids, financing and committee procedure).
-/

namespace EuLaw.Agriculture.FarmModernisation

open EuLaw.Time

/-! ## Art. 11(1): accounts -/

/-- Art. 11(1): the share of main-occupation farms keeping accounts above which the incentive
    system is not required, as a percentage. -/
def accountsExemptionPct : Nat := 70

/-- Art. 11(1): more than 70 % exempts the Member State. -/
def accountsExempt (shareBp : Nat) : Bool :=
  decide (accountsExemptionPct * 100 < shareBp)

/-- Exactly 70 % does not exempt. -/
theorem exactly_70_not_exempt : accountsExempt 7000 = false := by decide

/-- 70.01 % does. -/
theorem above_70_exempt : accountsExempt 7001 = true := by decide

/-- Art. 11(1): the aid to farmers keeping accounts, 450 units of account. -/
def accountsAid : Nat := 450

/-- Art. 11(1): spread over at least the first four years. -/
def minimumYears : Nat := 4

/-- The minimum number of years is positive. -/
theorem years_positive : 0 < minimumYears := by decide

/-! ## Art. 14(2): interest floor -/

/-- Art. 14(2): the minimum interest remaining payable, in basis points, 5 % per year. -/
def minInterestBp : Nat := 500

/-- Art. 14(2): aid to other farms only with at least 5 % of interest remaining payable. -/
def aidAllowedOtherFarms (remainingInterestBp : Nat) : Bool :=
  decide (minInterestBp ≤ remainingInterestBp)

/-- 4.99 % is not enough. -/
theorem below_5_refused : aidAllowedOtherFarms 499 = false := by decide

/-- Exactly 5 % is. -/
theorem at_5_allowed : aidAllowedOtherFarms 500 = true := by decide

/-! ## Art. 16: duration and estimate -/

/-- Art. 16(1): ten years estimated. -/
def estimatedYears : Nat := 10

/-- Art. 16(2): the common measures are re-examined five years after the Directive takes
    effect. -/
def reexaminationYear : Nat := 5

/-- The re-examination falls within the estimated duration. -/
theorem reexamination_within : reexaminationYear < estimatedYears := by decide

/-- Art. 16(3): the EAGGF contribution for the first five years, 432 million units of account. -/
def estimatedContribution : Nat := 432000000

/-! ## Arts. 21(1), 22(1): deadlines -/

/-- Art. 21(1): reimbursement applications before 1 July of the following year. -/
def applicationDeadline (year : Nat) : Date :=
  ⟨year + 1, 7, 1⟩

/-- Art. 22(1): the annual report examined before 1 August. -/
def reportDeadline (year : Nat) : Date :=
  ⟨year, 8, 1⟩

/-- The 2026 report comes after the 1 July 2026 deadline for 2025 expenditure. -/
theorem report_after_application : applicationDeadline 2025 < reportDeadline 2026 := by decide

/-! ## Art. 23: Luxembourg -/

/-- Art. 23: Luxembourg may keep its national measures until 31 December 1975 at the latest. -/
def luxembourgEnd : Date := ⟨1975, 12, 31⟩

/-- Art. 23: the measures may be kept up to that date. -/
def luxembourgMayKeep (d : Date) : Bool :=
  decide (d ≤ luxembourgEnd)

/-- The last day counts. -/
theorem luxembourg_last_day : luxembourgMayKeep ⟨1975, 12, 31⟩ = true := by decide

/-- The day after does not. -/
theorem luxembourg_day_after : luxembourgMayKeep ⟨1976, 1, 1⟩ = false := by decide

/-! ## Art. 25: transposition -/

/-- Art. 25: one year from notification (a Regulation 1182/71 period of years, holidays are a
    parameter). -/
def transpositionDeadline (hol : List Date) (notified : Date) : Nat :=
  Reg1182_71.periodEnd hol notified (.years 1)

/-- The deadline never falls before twelve months after the notification. -/
theorem lastDay_le_transpositionDeadline (hol : List Date) (d : Date) :
    (d.addMonths 12).toDays ≤ transpositionDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.years 1)

/-- Notified on 17 April 1972, the period ends on 17 April 1973 (a Tuesday, no holidays). -/
theorem transposition_example :
    transpositionDeadline [] ⟨1972, 4, 17⟩ = (⟨1973, 4, 17⟩ : Date).toDays := by decide

end EuLaw.Agriculture.FarmModernisation
