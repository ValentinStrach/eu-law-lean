import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 1181/2013: adjustment rate to direct payments for 2013

Source: Council Regulation (EU) No 1181/2013 of 19 November 2013 fixing an adjustment rate
to direct payments provided for in Council Regulation (EC) No 73/2009 in respect of
calendar year 2013 and repealing Commission Implementing Regulation (EU) No 964/2013,
OJ L 313, 22.11.2013, p. 13, ELI <http://data.europa.eu/eli/reg/2013/1181/oj>, text
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/32013R1181>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  fixes an adjustment for the single calendar year 2013, so its operation is spent while its
  text remains in force.

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1(1): the EUR 2 000 threshold, in cents, with the excess proved null at the
  threshold and one cent above it, and the 2,453658 % adjustment rate as data, proved
  between 2 % and 3 %.
* Art. 1(1): the reduction, applied to the excess in cents with the rate in millionths of a
  percent, proved monotone in the payment amount and proved to leave a payment of
  EUR 10 000 with a reduction of 19 629 cents (196.29 EUR, that is 2.453658 % of
  EUR 8 000), and a payment at the threshold unreduced.
* Art. 1(2): the three exempted Member States as data, with membership facts.
* Art. 2: the repealed Implementing Regulation as data.
* Art. 3: entry into force on the publication day of 22 November 2013, and application
  from 1 December 2013, proved to start after the entry into force.

## Assumptions and readings

* The rate is kept in millionths of a percent (2,453658 % is 2453658), because basis points
  would truncate the sixth decimal.
* Amounts are in cents. The reduction is the integer part of the exact product, as no
  rounding rule is stated in the act.
-/

namespace EuLaw.Agriculture.CAP.AdjustmentRate2013

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: threshold and rate -/

/-- Art. 1(1): direct payments are adjusted only above EUR 2 000, kept here in cents. -/
def thresholdCents : Nat := 200000

/-- The amount subject to the reduction: everything above the threshold. -/
def excessCents (amount : Nat) : Nat := amount - thresholdCents

/-- Nothing is in excess at exactly EUR 2 000. -/
theorem excess_at_threshold : excessCents 200000 = 0 := rfl

/-- One cent above the threshold, one cent is in excess. -/
theorem excess_above_threshold : excessCents 200001 = 1 := rfl

/-- The excess never exceeds the payment. -/
theorem excess_le (a : Nat) : excessCents a ≤ a := Nat.sub_le a thresholdCents

/-- The excess is monotone in the payment. -/
theorem excess_mono {a b : Nat} (h : a ≤ b) : excessCents a ≤ excessCents b :=
  Nat.sub_le_sub_right h thresholdCents

/-- Art. 1(1): the adjustment rate of 2,453658 %, in millionths of a percent. -/
def rateMicroPercent : Nat := 2453658

/-- The rate is between 2 % and 3 %. -/
theorem rate_between_two_and_three :
    2000000 < rateMicroPercent ∧ rateMicroPercent < 3000000 := by decide

/-- The scale of the rate, a percent being a hundred million millionths. -/
def rateScale : Nat := 100000000

/-- Art. 1(1): the reduction in cents for a direct payment in cents, 0 at or below the
threshold. -/
def reductionCents (amount : Nat) : Nat :=
  excessCents amount * rateMicroPercent / rateScale

/-- A payment at the threshold is not reduced. -/
theorem no_reduction_at_threshold : reductionCents 200000 = 0 := rfl

/-- A payment below it is not reduced either. -/
theorem no_reduction_below : reductionCents 150000 = 0 := by decide

/-- The reduction is monotone in the payment amount. -/
theorem reduction_mono {a b : Nat} (h : a ≤ b) : reductionCents a ≤ reductionCents b :=
  Nat.div_le_div_right (Nat.mul_le_mul_right rateMicroPercent (excess_mono h))

/-- A payment of EUR 10 000 (1 000 000 cents) is reduced by 196.29 EUR: 2.453658 % of the
EUR 8 000 excess, 19 629 cents. -/
theorem reduction_ten_thousand : reductionCents 1000000 = 19629 := by decide

/-- The reduction is far below the excess it applies to. -/
theorem reduction_below_excess : reductionCents 1000000 < excessCents 1000000 := by decide

/-! ## Art. 1(2): exempted Member States -/

/-- Art. 1(2): the reduction does not apply in Bulgaria, Romania and Croatia. -/
def exempt : List String := ["Bulgaria", "Romania", "Croatia"]

theorem exempt_length : exempt.length = 3 := rfl
theorem bulgaria_exempt : "Bulgaria" ∈ exempt := by decide
theorem croatia_exempt : "Croatia" ∈ exempt := by decide
theorem france_not_exempt : "France" ∉ exempt := by decide

/-! ## Art. 2: repeal -/

/-- Art. 2: the repealed Implementing Regulation. -/
def repealedRegulation : String := "Commission Implementing Regulation (EU) No 964/2013"

theorem repealed_not_this_act :
    repealedRegulation ≠ "Council Regulation (EU) No 1181/2013" := by decide

/-! ## Art. 3: entry into force and application -/

/-- OJ L 313 of 22 November 2013. -/
def publication : Date := ⟨2013, 11, 22⟩

/-- Art. 3: entry into force on the publication day. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 3: the Regulation applies from 1 December 2013. -/
def appliesFrom : Date := ⟨2013, 12, 1⟩

/-- The application date is after the entry into force: the act enters into force before
it applies. -/
theorem applies_after_entry : (entryOn publication).toDays < appliesFrom.toDays := by decide

end EuLaw.Agriculture.CAP.AdjustmentRate2013
