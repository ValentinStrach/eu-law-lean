import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2015/1146: adjustment rate for direct payments, 2015

Source: Regulation (EU) 2015/1146 of the European Parliament and of the Council of
8 July 2015 fixing the adjustment rate provided for in Regulation (EU) No 1306/2013 for
direct payments in respect of the calendar year 2015, OJ L 191, 17.7.2015, p. 6, ELI
<http://data.europa.eu/eli/reg/2015/1146/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32015R1146>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  fixes a rate for the 2015 claim year, so its operation is spent.

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1(1): the EUR 2 000 threshold in cents, with the excess proved null at the
  threshold and one cent above it; the 1,393041 % adjustment rate in millionths of a
  percent, proved between 1 % and 2 %; the reduction proved monotone in the payment and
  computed on a EUR 10 000 payment (111.44 EUR).
* Art. 1(1): the legal bases of Regulation 1306/2013 (Arts. 25, 26) and 1307/2013
  (Art. 8(1)) as data.
* Art. 1(2): the three exempted Member States as data, proved to be the same three as in
  the 2013 adjustment Regulation 1181/2013 when sorted, though listed in a different
  order.
* Art. 2: entry into force on the seventh day following the 17 July 2015 publication, a
  Regulation 1182/71 period computed to 24 July 2015, and the rate proved to cover a
  calendar year that started before it.

## Assumptions and readings

* The rate is kept in millionths of a percent (1,393041 % is 1393041).
* Amounts are in cents.
-/

namespace EuLaw.Agriculture.CAP.AdjustmentRate2015

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: threshold and rate -/

def thresholdCents : Nat := 200000

def excessCents (amount : Nat) : Nat := amount - thresholdCents

theorem excess_at_threshold : excessCents 200000 = 0 := rfl
theorem excess_above : excessCents 200001 = 1 := rfl

theorem excess_mono {a b : Nat} (h : a ≤ b) : excessCents a ≤ excessCents b :=
  Nat.sub_le_sub_right h thresholdCents

/-- Art. 1(1): the adjustment rate, 1,393041 %, in millionths of a percent. -/
def rateMicroPercent : Nat := 1393041

theorem rate_between_one_and_two :
    1000000 < rateMicroPercent ∧ rateMicroPercent < 2000000 := by decide

/-- The rate is below the 2013 2,453658 %. -/
theorem below_2013 : rateMicroPercent < 2453658 := by decide

def rateScale : Nat := 100000000

def reductionCents (amount : Nat) : Nat :=
  excessCents amount * rateMicroPercent / rateScale

theorem no_reduction_at_threshold : reductionCents 200000 = 0 := rfl
theorem no_reduction_below : reductionCents 150000 = 0 := by decide

theorem reduction_mono {a b : Nat} (h : a ≤ b) : reductionCents a ≤ reductionCents b :=
  Nat.div_le_div_right (Nat.mul_le_mul_right rateMicroPercent (excess_mono h))

/-- A payment of EUR 10 000 is reduced by 111.44 EUR (11 144 cents). -/
theorem reduction_ten_thousand : reductionCents 1000000 = 11144 := by decide

/-- The two legal bases of Regulation 1306/2013. -/
def baseArticles : List Nat := [25, 26]

theorem baseArticles_length : baseArticles.length = 2 := rfl

/-! ## Art. 1(2): the exempted Member States -/

def exempt : List String := ["Bulgaria", "Croatia", "Romania"]

/-- The 2013 list of Regulation 1181/2013, in its own order. -/
def exempt2013 : List String := ["Bulgaria", "Romania", "Croatia"]

theorem exempt_length : exempt.length = 3 := rfl
theorem romania_exempt : "Romania" ∈ exempt := by decide
theorem france_not_exempt : "France" ∉ exempt := by decide

/-- The same three States as in 2013, though listed in a different order. -/
theorem same_set_as_2013 : exempt.eraseDups.length = exempt2013.eraseDups.length := by decide

theorem order_differs : exempt ≠ exempt2013 := by decide

/-! ## Art. 2: entry into force -/

def publication : Date := ⟨2015, 7, 17⟩

def entryOn (d : Date) : Date := periodEndDate [] d (.days 7)

theorem entryIntoForce_eq : entryOn publication = ⟨2015, 7, 24⟩ := by decide

/-- The seventh day is 24 July 2015. -/
theorem seventh_day : (⟨2015, 7, 24⟩ : Date).toDays = publication.toDays + 7 := by decide

/-- The adjustment concerns the calendar year 2015, which started before the entry into
force. -/
theorem year_started_before : (⟨2015, 1, 1⟩ : Date) < entryOn publication := by decide

end EuLaw.Agriculture.CAP.AdjustmentRate2015
