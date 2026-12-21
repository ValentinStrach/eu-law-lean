import EuLawLean.Institutions.OfficialJournal

/-!
# Emergency food supply to Albania

Council Regulation (EEC) No 3860/91 of 23 December 1991 on an emergency measure to supply food
products to the population of Albania (OJ L 362, 31.12.1991, p. 85), version 31991R3860, never
consolidated.
ELI: https://eur-lex.europa.eu/eli/reg/1991/3860/oj

Checked figures and rules:
* Art. 1: free supply of food products available from intervention, with expenditure limited
  to 35 million ECU.
* Art. 2: the products may be unprocessed or processed, or obtained by commercial exchange;
  supply costs are determined by invitation to tender or, given the urgency, by direct
  agreement; costs are reimbursed only on proof that the products reached the delivery stage;
  no export refunds and no monetary compensatory amounts.
* Art. 3: detailed rules by the Commission through the management committee of Art. 26 of
  Regulation (EEC) No 2727/75 or the corresponding committees.
* Art. 4: the Commission verifies the deliveries and the aid distribution criteria.
* Art. 5: entry into force on the day of publication, 31 December 1991, with the adoption of
  23 December proved eight days earlier.

Assumptions:
* The ECU amounts are kept as whole units and compared on the expenditure only.

Not modelled: the list of products, left to be determined, and the amount of each supply cost,
which the tendering or agreement fixes.
-/

namespace EuLaw.Trade.AlbaniaFoodSupply3860

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the expenditure limit -/

/-- Art. 1: the expenditure limit in ECU. -/
def maxEcu : Nat := 35000000

/-- Art. 1: expenditure within the limit. -/
def withinBudget (spent : Nat) : Bool :=
  decide (spent ≤ maxEcu)

/-- Art. 1: exactly 35 million is allowed. -/
theorem at_limit : withinBudget 35000000 = true := by decide

/-- Art. 1: one ECU more is not. -/
theorem above_limit : withinBudget 35000001 = false := by decide

/-! ## Art. 2: supply, procedure and reimbursement -/

/-- The two award procedures of Art. 2(3). -/
inductive AwardProcedure where
  | tender
  | directAgreement
  deriving DecidableEq, Repr

/-- Art. 2(3): tendering always, direct agreement only given the urgency. -/
def procedureAllowed (urgent : Bool) : AwardProcedure → Bool
  | .tender => true
  | .directAgreement => urgent

/-- Art. 2(3): without urgency, a direct agreement is not allowed. -/
theorem no_direct_agreement_without_urgency :
    procedureAllowed false .directAgreement = false := rfl

/-- Art. 2(3): with urgency it is. -/
theorem direct_agreement_when_urgent :
    procedureAllowed true .directAgreement = true := rfl

/-- Art. 2(3): tendering is always allowed. -/
theorem tender_always : procedureAllowed false .tender = true := rfl

/-- Art. 2(4): costs are reimbursed only on proof of delivery. -/
def reimbursed (proofOfDelivery : Bool) : Bool :=
  proofOfDelivery

/-- Art. 2(4): no proof, no reimbursement. -/
theorem no_proof_no_reimbursement : reimbursed false = false := rfl

/-- Art. 2(5): no export refund for the supplied products. -/
def refundGranted (supplied : Bool) : Bool :=
  !supplied

/-- Art. 2(5): the supply gets no export refund. -/
theorem no_refund : refundGranted true = false := rfl

/-- Art. 2(5): no monetary compensatory amounts either. -/
def monetaryCompensatoryApplies (supplied : Bool) : Bool :=
  !supplied

/-- Art. 2(5): none for the supply. -/
theorem no_mca : monetaryCompensatoryApplies true = false := rfl

/-! ## Arts. 3 and 4: committee and verification -/

/-- Art. 3: a detailed rule is valid only when adopted by the management committee. -/
def ruleValid (adopted : Bool) (byCommittee : Bool) : Bool :=
  !adopted || byCommittee

/-- Art. 3: a rule adopted outside the committee is invalid. -/
theorem rule_outside_committee : ruleValid true false = false := rfl

/-- Art. 4: the Commission verifies the deliveries. -/
def verificationRequired (commissionExecutes : Bool) : Bool :=
  commissionExecutes

/-- Art. 4: the Commission being responsible, the verification is required. -/
theorem verification : verificationRequired true = true := rfl

/-! ## Art. 5: entry into force -/

/-- Art. 5: publication on 31 December 1991 (OJ L 362). -/
def published : Date := ⟨1991, 12, 31⟩

/-- Art. 5: adoption on 23 December 1991. -/
def adopted : Date := ⟨1991, 12, 23⟩

/-- Art. 5: entry into force on the day of publication. -/
def entryDate : Date := entryIntoForce published (some .dayOfPublication)

/-- Art. 5: entry is the publication date itself. -/
theorem entry_eq : entryDate = published := rfl

/-- Art. 5: the offset is zero days. -/
theorem entry_offset : entryDate.toDays = published.toDays :=
  entryIntoForce_offset published .dayOfPublication 0 rfl

/-- Art. 5: the adoption precedes the publication by eight days, in the same year. -/
theorem adopted_eight_days_before : adopted.toDays + 8 = published.toDays := by decide

end EuLaw.Trade.AlbaniaFoodSupply3860
