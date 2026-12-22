import EuLawLean.Institutions.OfficialJournal

/-!
# Emergency food supply to Albania

Council Regulation (EEC) No 2938/91 of 1 October 1991 on emergency action for the supply of
certain agricultural products to the population of Albania (OJ L 280, 8.10.1991, p. 4),
version 31991R2938, never consolidated.
ELI: https://eur-lex.europa.eu/eli/reg/1991/2938/oj

Checked figures and rules:
* Art. 1: the Community takes emergency action to supply Albania with certain cereals.
* Art. 2: at most 100 000 tonnes of common wheat of bread-making quality from intervention are
  transferred free of charge; delivery costs are borne by the Community and fixed by
  tendering; no export refunds and no monetary compensatory amounts.
* Art. 3: the value entered in the accounts follows Art. 13 of Regulation (EEC) No 729/70.
* Art. 4: the Commission executes the action and checks deliveries on the spot; detailed rules
  are adopted through the management committee of Art. 26 of Regulation (EEC) No 2727/75.
* Art. 5: entry into force on the day of publication, 8 October 1991, with the adoption of
  1 October proved one week earlier.

Assumptions:
* The 100 000 tonne cap is read on whole tonnes of wheat actually transferred.

Outside the model: the amount of the delivery costs, which the tendering determines. The
accounting value of Art. 3 is an input, fixed by the EAGGF procedure.
-/

namespace EuLaw.Trade.AlbaniaEmergencySupply1991

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Arts. 1 and 2: the supply and its cap -/

/-- Art. 2(1): the maximum quantity transferred, in tonnes. -/
def maxTonnes : Nat := 100000

/-- Art. 2(1): a quantity may be transferred only within the cap. -/
def withinCap (tonnes : Nat) : Bool :=
  decide (tonnes ≤ maxTonnes)

/-- Art. 2(1): exactly 100 000 tonnes is allowed. -/
theorem at_cap : withinCap 100000 = true := by decide

/-- Art. 2(1): one tonne more is not. -/
theorem above_cap : withinCap 100001 = false := by decide

/-- Art. 2(2): the delivery costs are borne by the Community.
    -/
def deliveryCostsBorne (byCommunity : Bool) : Bool :=
  byCommunity

/-- Art. 2(2): the costs are fixed by tendering. -/
def costsFixedByTendering : Bool :=
  true

/-- Art. 2(3): export refunds are excluded for this supply. -/
def refundGranted (emergencySupply : Bool) : Bool :=
  !emergencySupply

/-- Art. 2(3): no refund for the emergency supply.
    -/
theorem no_refund : refundGranted true = false := rfl

/-- Art. 2(3): monetary compensatory amounts do not apply either.
    -/
def monetaryCompensatoryApplies (emergencySupply : Bool) : Bool :=
  !emergencySupply

/-- Art. 2(3): no monetary compensatory amount for the supply. -/
theorem no_mca : monetaryCompensatoryApplies true = false := rfl

/-! ## Art. 4: execution and committee -/

/-- Art. 4: detailed rules adopted by the management committee are valid, a rule adopted
    outside it is not. -/
def ruleValid (adopted : Bool) (byCommittee : Bool) : Bool :=
  !adopted || byCommittee

/-- Art. 4(2): a rule adopted outside the committee is invalid. -/
theorem rule_outside_committee : ruleValid true false = false := rfl

/-- Art. 4(2): a rule adopted by the committee is valid. -/
theorem rule_by_committee : ruleValid true true = true := rfl

/-- Art. 4(3): the Commission checks the deliveries on the spot. -/
def spotCheckRequired (commissionExecutes : Bool) : Bool :=
  commissionExecutes

/-- Art. 4(1): the Commission executes the action, so it checks on the spot. -/
theorem check_with_execution : spotCheckRequired true = true := rfl

/-! ## Art. 5: entry into force -/

/-- Art. 5: publication on 8 October 1991 (OJ L 280). -/
def published : Date := ⟨1991, 10, 8⟩

/-- Art. 5: adoption on 1 October 1991. -/
def adopted : Date := ⟨1991, 10, 1⟩

/-- Art. 5: entry into force on the day of publication. -/
def entryDate : Date := entryIntoForce published (some .dayOfPublication)

/-- Art. 5: entry is the publication date itself. -/
theorem entry_eq : entryDate = published := rfl

/-- Art. 5: the offset is zero days. -/
theorem entry_offset : entryDate.toDays = published.toDays :=
  entryIntoForce_offset published .dayOfPublication 0 rfl

/-- Art. 5: the adoption precedes the publication by one week. -/
theorem adopted_one_week_before : adopted.toDays + 7 = published.toDays := by decide

/-! ## Art. 3: value entered in the accounts -/

/-- Art. 3: the value of the products transferred to Albania is entered in the accounts at the
    value per tonne determined by the procedure of Article 13 of Regulation (EEC) No 729/70
    (an input, absent until the procedure is completed). -/
def accountsValue (valuePerTonne : Option Nat) (tonnes : Nat) : Option Nat :=
  valuePerTonne.map (· * tonnes)

/-- Art. 3: nothing can be entered before the value is determined. -/
theorem no_entry_before_determination (t : Nat) : accountsValue none t = none := rfl

/-- Art. 3 with Art. 2: within the cap, the entry never exceeds the value of 100 000 tonnes. -/
theorem accounts_value_bounded (v t : Nat) (h : withinCap t = true) :
    v * t ≤ v * maxTonnes :=
  Nat.mul_le_mul_left v (of_decide_eq_true h)

end EuLaw.Trade.AlbaniaEmergencySupply1991
