import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments

/-!
# Contributions to the administrative expenditures of the Single Resolution Board:
Commission Delegated Regulation (EU) 2017/2361

Source: Commission Delegated Regulation (EU) 2017/2361 of 14 September 2017 on the final
system of contributions to the administrative expenditures of the Single Resolution Board,
OJ L 337, 19.12.2017, p. 6, ELI <http://data.europa.eu/eli/reg_del/2017/2361/oj>,
consolidated version of 26 March 2021 (`02017R2361-20210326`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the final system of contributions, their payment, the registration and reporting
  rules, and the recalculation for the provisional period.
* Art. 2(4): the provisional period runs from 19 August 2014 to 31 December 2017.
* Art. 3: the total annual contributions are set so that Part I of the Board's budget is
  balanced.
* Art. 4(1): 95 % of the total is allocated to the significant entities and groups and 5 %
  to the less significant ones.
* Art. 4a: advance instalments of up to 75 % of the annual contributions, in proportion to
  the previous year, deducted from the individual contribution.
* Art. 5(5): a calculation error is corrected, but no recalculation is made more than five
  years after the end of the financial year of the error.
* Art. 6: the ECB provides the data within five working days of the fee notices and no
  later than 7 July, with the data hierarchy ECB, national competent authority,
  contribution debtor and the Board's assumptions.
* Art. 7: part-year scope counted in full months, a status change taken at the last day of
  the month.
* Arts. 8 to 17: payment, enforcement and final provisions, not modelled here.

Assumptions: shares in basis points. Not modelled: the detailed fee factors of Regulation
1163/2014 and Arts. 8 to 17 (payment deadlines and enforcement), which keep the act
partial.
-/

namespace EuLaw.Banking.SRBContributions

open EuLaw.Time EuLaw.Institutions.AccessToDocuments

/-! ## The provisional period (Art. 2) -/

/-- The start of the provisional period, 19 August 2014. -/
def provisionalStart : Date := ⟨2014, 8, 19⟩

/-- Its end, 31 December 2017. -/
def provisionalEnd : Date := ⟨2017, 12, 31⟩

/-- The period is ordered. -/
theorem provisional_ordered : provisionalStart.toDays < provisionalEnd.toDays := by decide

/-- It lasts more than three years. -/
theorem provisional_over_three_years :
    (⟨2017, 8, 19⟩ : Date).toDays < provisionalEnd.toDays := by decide

/-! ## The total (Art. 3) -/

/-- The budget is balanced when the contributions raised equal the expenditures. -/
def balanced (raised expenditures : Nat) : Bool :=
  raised = expenditures

/-- Exactly covered, balanced. -/
theorem exact_balanced : balanced 100 100 = true := by decide

/-- Over-raised, not balanced. -/
theorem over_not_balanced : balanced 101 100 = false := by decide

/-- Under-raised, not balanced either. -/
theorem under_not_balanced : balanced 99 100 = false := by decide

/-! ## Allocation of the total (Art. 4) -/

/-- The share of the significant entities and groups, 95 %. -/
def significantShareBp : Nat := 9500

/-- The share of the less significant ones, 5 %. -/
def lessSignificantShareBp : Nat := 500

/-- The two shares make the whole. -/
theorem shares_sum : significantShareBp + lessSignificantShareBp = 10000 := rfl

/-- The significant share is the larger. -/
theorem significant_larger : lessSignificantShareBp < significantShareBp := by decide

/-! ## Advance instalments (Art. 4a) -/

/-- An advance is within the cap when it does not exceed 75 % of the annual amount. -/
def advanceWithinCap (advance annual : Nat) : Bool :=
  decide (advance * 100 ≤ annual * 75)

/-- 75 % exactly is within the cap. -/
theorem advance_at_cap : advanceWithinCap 7500 10000 = true := by decide

/-- One more unit is not. -/
theorem advance_above_cap : advanceWithinCap 7501 10000 = false := by decide

/-- A null advance is always within. -/
theorem advance_zero (annual : Nat) : advanceWithinCap 0 annual = true := by
  unfold advanceWithinCap
  simp

/-! ## Error correction (Art. 5) -/

/-- The correction is allowed up to five years after the end of the year of the error. -/
def withinCorrectionLimit (errorYear nowYear : Nat) : Bool :=
  nowYear ≤ errorYear + 5

/-- In the fifth year, still allowed. -/
theorem fifth_year_allowed : withinCorrectionLimit 2015 2020 = true := by decide

/-- In the sixth, not. -/
theorem sixth_year_refused : withinCorrectionLimit 2015 2021 = false := by decide

/-- Whether the contribution is increased after the recalculation (else decreased). -/
def increased (paid recalculated : Nat) : Bool :=
  paid < recalculated

/-- An increase. -/
theorem increased_example : increased 100 150 = true := by decide

/-- A decrease. -/
theorem decreased_example : increased 150 100 = false := by decide

/-- No change. -/
theorem no_change : increased 100 100 = false := by decide

/-! ## Data (Art. 6) -/

/-- The backstop date for the ECB data, 7 July of the year. -/
def latestDataDate (year : Nat) : Date := ⟨year, 7, 7⟩

/-- The deadline in 2025. -/
theorem latest_2025 : latestDataDate 2025 = ⟨2025, 7, 7⟩ := rfl

/-- The five working days after the fee notices are at least five calendar days. -/
theorem five_working_days (notices : Date) :
    notices.toDays + 5 ≤ addWorkingDays [] notices.toDays 5 :=
  le_addWorkingDays [] notices.toDays 5

/-- The data hierarchy: the sources in order of fallback. -/
def dataSources : List String :=
  ["ECB", "national competent authority", "contribution debtor", "Board's assumptions"]

/-- Four levels. -/
theorem dataSources_count : dataSources.length = 4 := rfl

/-! ## Scope during the year (Art. 7) -/

/-- The months of a financial year. -/
def monthsInYear (m : Nat) : Bool :=
  m ≤ 12

/-- A full year is 12 months. -/
theorem twelve_months : monthsInYear 12 = true := by decide

/-- Thirteen months in a year is impossible. -/
theorem thirteen_not : monthsInYear 13 = false := by decide

/-- A part-year of six months is within the year. -/
theorem half_year : monthsInYear 6 = true := by decide

end EuLaw.Banking.SRBContributions
