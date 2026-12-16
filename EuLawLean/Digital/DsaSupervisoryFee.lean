import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Supervisory fees of the very large online platforms: Commission Delegated
Regulation (EU) 2023/1127

Source: Commission Delegated Regulation (EU) 2023/1127 of 2 March 2023 supplementing
Regulation (EU) 2022/2065 with regard to the methodologies and procedures for calculating
the supervisory fees payable by providers of designated services, OJ L 149, 9.6.2023,
p. 16, ELI <http://data.europa.eu/eli/reg_del/2023/1127/oj>, original text, retrieved from
CELLAR.

Checked figures and rules:
* Art. 1: the designated service (a very large online platform or search engine,
  Art. 33(4) of Regulation 2022/2065), its provider, and the basic amount.
* Art. 2: the Commission estimates in year n the overall annual costs of the supervisory
  tasks of Art. 43(2) for year n+1, and that estimate is the basis of the fees charged in
  year n: the fees are fully charged on the providers.
* Art. 4: the basic amount per designated service is the share of the estimated costs
  proportionate to the average monthly active recipients, through the coefficient U of
  Annex II (in millions, rounded down to the nearest hundred thousand), and to the
  period of designation, through the coefficient T (days designated over the days of
  the year).
* Art. 5(2): the overall supervisory fee of a provider may not exceed the maximum
  overall limit of 0,05 % of its worldwide profit of the preceding financial year,
  consolidated where applicable.
* Recital: under Art. 43(5) of Regulation 2022/2065, no provider pays more than 0,05 %
  of its annual worldwide net income.
* Art. 99(2) of Regulation 2018/1046, by reference: default interest is the ECB
  refinancing rate increased by 3,5 percentage points.
* Art. 3: the annual identification of the designated services subject to the fees.
* Art. 6: the yearly procedure determining the individual fees.
* Art. 7: the payment modalities and the financial consequences of non-payment,
  including the default interest above.
* Art. 8: the reporting of the incurred costs and of the fees charged, the basis of the
  deficit or surplus adjustment of Art. 2(3).
* Art. 9: the transitional provisions.
* Art. 10: entry into force on the twentieth day following publication (OJ of
  9 June 2023, so 29 June 2023).

Assumptions: amounts in cents, rates in basis points (0,05 % as 5 basis points). Not
modelled: the Annex I cost items and Annex II coefficients themselves.
-/

namespace EuLaw.Digital.DsaSupervisoryFee

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The cost basis (Art. 2) -/

/-- Art. 2(1): the costs estimated for year n+1 are charged in year n. -/
def costYear (feeYear : Nat) : Nat := feeYear + 1

/-- Art. 2(1): the costs estimated for 2025 are charged in 2024. -/
theorem cost_year_example : costYear 2024 = 2025 := rfl

/-- Art. 2(1): the cost year is always one after the fee year. -/
theorem cost_year_ahead (n : Nat) : n < costYear n := by
  unfold costYear
  omega

/-- Art. 2(3): a deficit of year n is added to the costs charged in year n+1. -/
def adjustedCosts (estimated incurred : Nat) : Nat :=
  if incurred ≤ estimated then estimated else estimated + (incurred - estimated)

/-- Art. 2(3): a deficit raises the amount charged. -/
theorem deficit_raises : adjustedCosts 1000 1200 = 1200 := by decide

/-- Art. 2(3): a surplus leaves the estimated amount (the surplus being taken into account
    separately). -/
theorem surplus_kept : adjustedCosts 1000 800 = 1000 := by decide

/-! ## Basic amount coefficients (Art. 4) -/

/-- Art. 4(2): the recipient count is rounded down to the nearest hundred thousand. -/
def round100k (n : Nat) : Nat := n / 100000 * 100000

/-- Art. 4(2): a count of 2 734 567 rounds down to 2 700 000. -/
theorem rounding_example : round100k 2734567 = 2700000 := by decide

/-- Art. 4(2): the rounding never exceeds the count. -/
theorem rounding_le (n : Nat) : round100k n ≤ n := by
  unfold round100k
  exact Nat.div_mul_le_self n 100000

/-- Art. 4(2): the rounding never loses a full hundred thousand. -/
theorem rounding_close (n : Nat) : n - round100k n < 100000 := by
  unfold round100k
  have h := Nat.div_add_mod n 100000
  have hlt := Nat.mod_lt n (show 0 < 100000 by decide)
  omega

/-- Art. 4(3): the designation coefficient T in basis points, days designated over the
    days of the year. -/
def designationBp (days yearDays : Nat) : Nat := days * 10000 / yearDays

/-- Art. 4(3): a service designated the whole year has the full coefficient. -/
theorem full_year : designationBp 365 365 = 10000 := by decide

/-- Art. 4(3): no designation, no coefficient. -/
theorem no_days : designationBp 0 365 = 0 := by decide

/-- Art. 4(3): the coefficient grows with the days of designation. -/
theorem designation_mono (a b : Nat) (h : a ≤ b) (yd : Nat) :
    designationBp a yd ≤ designationBp b yd := by
  unfold designationBp
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 4(3): in a leap year the same days give a lower coefficient. -/
theorem leap_lower : designationBp 182 366 < designationBp 182 365 := by decide

/-! ## The maximum overall limit (Art. 5) -/

/-- Art. 5(2): the maximum overall limit, 0,05 % in basis points. -/
def capBp : Nat := 5

/-- Art. 5(2): the limit on an amount, in cents. -/
def feeCap (baseCents : Nat) : Nat := baseCents * capBp / 10000

/-- Art. 5(2): on a profit of EUR 10 000 000, the cap is EUR 5 000. -/
theorem cap_example : feeCap 1000000000 = 500000 := by decide

/-- Art. 5(2): a fee at the cap is allowed. -/
def withinCap (feeCents baseCents : Nat) : Bool := decide (feeCents ≤ feeCap baseCents)

/-- Art. 5(2): exactly at the cap, allowed. -/
theorem cap_boundary : withinCap 500000 1000000000 = true := by decide

/-- Art. 5(2): one cent above, not. -/
theorem cap_exceeded : withinCap 500001 1000000000 = false := by decide

/-- Art. 5(2) and recital: the same 0,05 % limit applies to the net income for the
    economic-capacity ceiling. -/
theorem capacity_same_bp (netIncome : Nat) : feeCap netIncome = netIncome * 5 / 10000 := rfl

/-- Art. 5(2): the cap is monotone in the base. -/
theorem cap_mono (a b : Nat) (h : a ≤ b) : feeCap a ≤ feeCap b := by
  unfold feeCap
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-! ## Interest (Art. 99(2) of Regulation 2018/1046) -/

/-- The default interest rate, the ECB refinancing rate plus 3,5 points, in basis
    points. -/
def defaultInterestBp (ecbRateBp : Nat) : Nat := ecbRateBp + 350

/-- The default interest is above the ECB rate. -/
theorem interest_above_ecb (r : Nat) : r < defaultInterestBp r := by
  unfold defaultInterestBp
  omega

/-- At an ECB rate of 4 %, the default interest is 7,5 %. -/
theorem interest_example : defaultInterestBp 400 = 750 := rfl

/-! ## Entry into force (Art. 10) -/

/-- Art. 10: publication in the Official Journal on 9 June 2023. -/
def published : Date := ⟨2023, 6, 9⟩

/-- Art. 10: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 10: entry into force is twenty days after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 10: the Regulation entered into force on 29 June 2023. -/
theorem entry_eq : entryDate = ⟨2023, 6, 29⟩ := by decide

end EuLaw.Digital.DsaSupervisoryFee
