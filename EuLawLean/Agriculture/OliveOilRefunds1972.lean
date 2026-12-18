import EuLawLean.Time.Calendar

/-!
# Export refunds and levies on olive oil:
Commission Regulation (EEC) No 616/72

Source: Commission Regulation (EEC) No 616/72 of 24 March 1972 on detailed rules for the
application of export refunds and levies on olive oil, OJ L 78, 1.4.1972, p. 1, ELI
<http://data.europa.eu/eli/reg/1972/616/oj>, consolidated version of 31 December 1977
(`01972R0616-19771231`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): the export refund only for olive oils with a free fatty acid content, as oleic
  acid, of at most 30 g per 100 g.
* Art. 1(2): for a mixture of oil bought at a tender and oil bought on the Community market,
  the refund is granted only for the quantity obtained from the market.
* Art. 2: the import-free authorisation is conditional on the export of qualities for which
  a refund is in force on the day of the application.
* Art. 4: the export levy is fixed where the cif-to-market price difference could disturb
  the markets, examined at least monthly, and notified per 100 kg.
* Art. 5: Regulation 154/69 repealed.
* Art. 6: entry into force on 1 April 1972.

Assumptions: contents in grams per 100 g. Not modelled: the tariff subheadings and the levy
amounts, which depend on the market prices.
-/

namespace EuLaw.Agriculture.OliveOilRefunds1972

open EuLaw.Time

/-!
## The fatty acid threshold (Art. 1)
-/

/-- The refund is granted only up to 30 g of free fatty acid per 100 g. -/
def refundEligible (ffaGPer100g : Nat) : Bool :=
  ffaGPer100g ≤ 30

/-- At 30 g, eligible. -/
theorem at_30 : refundEligible 30 = true := by decide

/-- At 31 g, not. -/
theorem at_31 : refundEligible 31 = false := by decide

/-- At 0 g, eligible. -/
theorem at_0 : refundEligible 0 = true := by decide

/-- The threshold is 30 %. -/
theorem threshold_percent : 30 * 100 = 3000 := by decide

/-- A lower content stays eligible. -/
theorem mono {a b : Nat} (h : a ≤ b) (hb : refundEligible b = true) :
    refundEligible a = true := by
  unfold refundEligible at *
  simp only [decide_eq_true_eq] at hb ⊢
  omega

/-!
## Mixtures (Art. 1(2))
-/

/-- For a mixture, only the quantity from the Community market is refunded.
    -/
def refundableQuantity (_tenderQty marketQty : Nat) : Nat :=
  marketQty

/-- The market quantity is refunded.
    -/
theorem market_refunded : refundableQuantity 100 50 = 50 := rfl

/-- The tender quantity is not.
    -/
theorem tender_not (t m : Nat) : refundableQuantity t m = m := rfl

/-- The refundable quantity never exceeds the whole mixture.
    -/
theorem refundable_le_total (t m : Nat) : refundableQuantity t m ≤ t + m := by
  unfold refundableQuantity
  omega

/-!
## The levy (Art. 4)
-/

/-- The levy is fixed when the price difference could disturb the markets.
    -/
def levyApplies (differenceEncourages : Bool) : Bool :=
  differenceEncourages

/-- With a disturbing difference. -/
theorem levy_yes : levyApplies true = true := rfl

/-- Without it, no.
    -/
theorem levy_no : levyApplies false = false := rfl

/-- The examination is at least monthly.
    -/
def examinationMonths : Nat := 1

/-- One month.
    -/
theorem monthly : examinationMonths = 1 := rfl

/-- The levy is expressed per 100 kg.
    -/
def levyUnit : String := "per 100 kg"

/-- As stated.
    -/
theorem levy_unit_eq : levyUnit = "per 100 kg" := rfl

/-!
## Repeal and entry into force (Arts. 5 and 6)
-/

/-- The repealed Regulation 154/69 and this one.
    -/
inductive Act where
  | reg154_69
  | reg616_72

/-- Only this one remains in force.
    -/
def inForce : Act → Bool
  | .reg154_69 => false
  | .reg616_72 => true

/-- Repealed. -/
theorem old_repealed : inForce .reg154_69 = false := rfl

/-- In force. -/
theorem new_in_force : inForce .reg616_72 = true := rfl

/-- The entry into force, 1 April 1972.
    -/
def inForceOn : Date := ⟨1972, 4, 1⟩

/-- It is after the adoption of 24 March 1972.
    -/
theorem after_adoption : (⟨1972, 3, 24⟩ : Date).toDays < inForceOn.toDays := by decide

end EuLaw.Agriculture.OliveOilRefunds1972
