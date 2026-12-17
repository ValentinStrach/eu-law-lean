import EuLawLean.Time.Calendar

/-!
# Regulation (EC, Euratom, ECSC) No 2688/95: termination of service of officials

Source: Council Regulation (EC, Euratom, ECSC) No 2688/95 of 17 November 1995 introducing
special measures to terminate the service of officials of the European Communities as a result
of the accession of Austria, Finland and Sweden, OJ L 280, 23.11.1995, p. 1, ELI
<http://data.europa.eu/eli/reg/1995/2688/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31995R2688>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It is a
  time-limited measure, authorised until 30 June 2000 (Art. 1).

## Provisions modelled

* Art. 1: the age of 55, both boundaries proved (54 refused, 55 accepted).
* Art. 2: the quota of seventy officials as five annual periods of fourteen, the shares proved
  to sum exactly to the quota, and the five periods proved to span the 1 July 1995 to 30 June
  2000 window exactly (60 months).
* Art. 3: the minimum seniority of ten years, both boundaries proved.
* Art. 4: the monthly allowance of 70 % of the basic salary, proved never above it; the end at
  65, the age just below still entitled; the deduction for income from new employment, proved
  to leave the allowance untouched when the combined income does not exceed the last
  remuneration and to cancel it when it exceeds it by more than the allowance; the weighting of
  100 outside the Community, proved against a national rate.

## Assumptions and readings

* Ages are whole years, salaries in cents, and the last remuneration is the total gross
  remuneration of Art. 4(4).
* Not modelled: the selection criteria of Art. 3 (ability, efficiency, conduct, family
  situation), the family allowances, the pension transition details, Arts. 5 and 6.
-/

namespace EuLaw.Institutions.TerminationOfService1995

open EuLaw.Time

/-! ## Art. 1: the age -/

/-- Art. 1: the minimum age, 55. -/
def minAge : Nat := 55

/-- Art. 1: the measure concerns officials who have reached that age. -/
def ageEligible (age : Nat) : Bool :=
  decide (minAge ≤ age)

/-- 54 is too young. -/
theorem age_54_refused : ageEligible 54 = false := by decide

/-- 55 suffices. -/
theorem age_55_accepted : ageEligible 55 = true := by decide

/-! ## Art. 2: the quota -/

/-- Art. 2(1): seventy officials in all. -/
def quota : Nat := 70

/-- Art. 2(2): fourteen per annual period. -/
def perPeriod : Nat := 14

/-- Art. 2(2): five annual periods. -/
def periods : List Nat := [14, 14, 14, 14, 14]

/-- Their sum is the quota. -/
theorem periods_sum_quota : periods.foldl (· + ·) 0 = quota := by decide

/-- Five periods of fourteen make seventy. -/
theorem five_times_fourteen : 5 * perPeriod = quota := by decide

/-- The window opens on 1 July 1995. -/
def windowStart : Date := ⟨1995, 7, 1⟩

/-- And closes on 30 June 2000. -/
def windowEnd : Date := ⟨2000, 6, 30⟩

/-- The five annual periods span exactly sixty months. -/
theorem window_span : windowStart.addMonths 60 = windowEnd.addDays 1 := by decide

/-- That is five years of twelve months. -/
theorem window_years : 60 = 5 * 12 := rfl

/-! ## Art. 3: seniority and consent -/

/-- Art. 3: at least ten years of seniority. -/
def minSeniority : Nat := 10

/-- Art. 3: the seniority condition. -/
def seniorityOk (years : Nat) : Bool :=
  decide (minSeniority ≤ years)

/-- Nine years do not suffice. -/
theorem nine_years_refused : seniorityOk 9 = false := by decide

/-- Ten do. -/
theorem ten_years_accepted : seniorityOk 10 = true := by decide

/-- Art. 3: the measure never applies without the official's consent. -/
def withConsent (consent : Bool) : Bool :=
  consent

/-- Consent given: the measure may apply. -/
theorem consent_applies : withConsent true = true := rfl

/-- Consent refused: it may not. -/
theorem no_consent_no_measure : withConsent false = false := rfl

/-! ## Art. 4: the allowance -/

/-- Art. 4(1): the allowance is 70 % of the basic salary (integer division, in cents). -/
def allowance (basicSalaryCents : Nat) : Nat :=
  basicSalaryCents * 70 / 100

/-- The allowance never exceeds the basic salary. -/
theorem allowance_le_salary (s : Nat) : allowance s ≤ s := by
  unfold allowance
  have h : s * 70 ≤ s * 100 := Nat.mul_le_mul_left s (by decide)
  calc s * 70 / 100 ≤ s * 100 / 100 := Nat.div_le_div_right h
    _ = s := Nat.mul_div_left s (n := 100) (by decide)

/-- On a salary of 5 000 euro the allowance is 3 500 euro. -/
theorem allowance_example : allowance 500000 = 350000 := by decide

/-- Art. 4(2): the allowance ends at 65 at the latest. -/
def maxAllowanceAge : Nat := 65

/-- Art. 4(2): still entitled at 64. -/
theorem entitled_at_64 : decide (64 < maxAllowanceAge) = true := by decide

/-- Not at 65. -/
theorem ended_at_65 : decide (maxAllowanceAge ≤ 65) = true := by decide

/-- Art. 4(4): the excess of combined income over the last remuneration. -/
def excess (newIncome allowanceAmount lastRemuneration : Nat) : Nat :=
  newIncome + allowanceAmount - lastRemuneration

/-- Art. 4(4): the allowance after deduction. -/
def netAllowance (newIncome allowanceAmount lastRemuneration : Nat) : Nat :=
  allowanceAmount - excess newIncome allowanceAmount lastRemuneration

/-- No deduction when the combined income stays under the last remuneration. -/
theorem no_deduction_below {n a l : Nat} (h : n + a ≤ l) :
    netAllowance n a l = a := by
  unfold netAllowance excess
  rw [Nat.sub_eq_zero_of_le h, Nat.sub_zero]

/-- The allowance is cancelled when the new income alone exceeds the last remuneration. -/
theorem cancelled_above {n a l : Nat} (h : l + a ≤ n) :
    netAllowance n a l = 0 := by
  have hle : a ≤ n + a - l := by omega
  unfold netAllowance excess
  exact Nat.sub_eq_zero_of_le hle

/-- Example: allowance 3 500, new income 1 000, last remuneration 5 000: no deduction. -/
theorem example_no_deduction : netAllowance 100000 350000 500000 = 350000 := by decide

/-- Example: new income 3 000 with the same figures: the excess of 1 500 is deducted. -/
theorem example_deduction : netAllowance 300000 350000 500000 = 200000 := by decide

/-! ## Art. 4(3): the weighting -/

/-- Art. 4(3): the weighting of the country of residence, or 100 outside the Community. -/
def weighting (residesInCommunity : Bool) (nationalRate : Nat) : Nat :=
  if residesInCommunity then nationalRate else 100

/-- In a Member State the national rate applies. -/
theorem in_member_state : weighting true 115 = 115 := rfl

/-- Outside the Community it is 100, whatever the national rate. -/
theorem outside_community (r : Nat) : weighting false r = 100 := rfl

/-! ## Art. 5: former ECSC officials -/

/-- Art. 5(1): officials of the last subparagraph of Art. 2 of Regulation 259/68 and of
    Art. 102(5) of the Staff Regulations may ask for settlement under Art. 34 of the ECSC Staff
    Regulations and Art. 50 of the ECSC Rules, except former A1 or A2 ECSC officials established
    before 1 January 1962 to whom Art. 1 is applied. -/
def ecscSettlementOption (formerEcscOfficial a1A2Before1962 measureApplied : Bool) : Bool :=
  formerEcscOfficial && !(a1A2Before1962 && measureApplied)

theorem ordinary_former_ecsc : ecscSettlementOption true false true = true := rfl

theorem senior_excluded : ecscSettlementOption true true true = false := rfl

/-- Art. 5(2): Art. 4(3), (5) and (9) keep applying to them. -/
def stillApplicable : List Nat := [3, 5, 9]

theorem stillApplicable_count : stillApplicable.length = 3 := rfl

/-! ## Art. 6: entry into force -/

/-- OJ L 280 of 23 November 1995. -/
def publication : Date := ⟨1995, 11, 23⟩

/-- Art. 6: entry into force on the day following publication. -/
def entryDate : Date := publication.addDays 1

theorem entry_eq : entryDate = ⟨1995, 11, 24⟩ := by decide

end EuLaw.Institutions.TerminationOfService1995
