import EuLawLean.Institutions.OfficialJournal

/-!
# Second emergency food supply to Albania

Council Regulation (EEC) No 1567/92 of 15 June 1992 on a second emergency measure to supply
food products to the population of Albania (OJ L 166, 20.6.1992, p. 1), version 31992R1567,
never consolidated.
ELI: https://eur-lex.europa.eu/eli/reg/1992/1567/oj

Checked figures and rules:
* Art. 1: free supply of food products available from intervention, with expenditure limited
  to 45 million ECU. The first measure, Regulation (EEC) No 3860/91, was limited to 35 million,
  so this one adds ten million.
* Art. 2: the products may be supplied unprocessed or processed, or obtained by exchange;
  supply costs are fixed by tendering or, on account of the urgency, by direct agreement; the
  costs are reimbursed only on proof that the delivery stage was reached; no export refunds
  and no monetary compensatory amounts.
* Art. 3: detailed rules under Art. 26 of Regulation (EEC) No 2727/75 or the corresponding
  committees.
* Art. 4: the Commission verifies the deliveries and the distribution criteria.
* Art. 5: entry into force on the day of publication, 20 June 1992, with adoption on 15 June
  proved five days earlier.

Assumptions:
* The ECU amount is a whole number compared on the expenditure only.

Not modelled: the product list, left to be determined, and the individual supply costs.
-/

namespace EuLaw.Trade.AlbaniaSecondSupply1567

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the expenditure limit -/

/-- Art. 1: the expenditure limit in ECU. -/
def maxEcu : Nat := 45000000

/-- The limit of the first measure, Regulation (EEC) No 3860/91, Art. 1. -/
def firstMeasureEcu : Nat := 35000000

/-- Art. 1: exactly 45 million is allowed. -/
def withinBudget (spent : Nat) : Bool :=
  decide (spent ≤ maxEcu)

/-- Art. 1: at the limit.
    -/
theorem at_limit : withinBudget 45000000 = true := by decide

/-- Art. 1: one ECU above is refused. -/
theorem above_limit : withinBudget 45000001 = false := by decide

/-- Art. 1: the second measure adds ten million ECU to the first. -/
theorem ten_million_more : firstMeasureEcu + 10000000 = maxEcu := rfl

/-! ## Art. 2: procedure and exclusions -/

/-- The two award procedures of Art. 2(3). -/
inductive AwardProcedure where
  | tender
  | directAgreement
  deriving DecidableEq, Repr

/-- Art. 2(3): direct agreement only on account of urgency. -/
def procedureAllowed (urgent : Bool) : AwardProcedure → Bool
  | .tender => true
  | .directAgreement => urgent

/-- Art. 2(3): without urgency, no direct agreement. -/
theorem no_direct_agreement_without_urgency :
    procedureAllowed false .directAgreement = false := rfl

/-- Art. 2(3): tendering always.
    -/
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

/-- Art. 4: the Commission verifies the deliveries.
    -/
def verificationRequired (commissionResponsible : Bool) : Bool :=
  commissionResponsible

/-- Art. 4: the Commission being responsible, the verification is required. -/
theorem verification : verificationRequired true = true := rfl

/-! ## Art. 5: entry into force -/

/-- Art. 5: publication on 20 June 1992 (OJ L 166). -/
def published : Date := ⟨1992, 6, 20⟩

/-- Art. 5: adoption on 15 June 1992. -/
def adopted : Date := ⟨1992, 6, 15⟩

/-- Art. 5: entry into force on the day of publication. -/
def entryDate : Date := entryIntoForce published (some .dayOfPublication)

/-- Art. 5: entry is the publication date itself. -/
theorem entry_eq : entryDate = published := rfl

/-- Art. 5: the offset is zero days. -/
theorem entry_offset : entryDate.toDays = published.toDays :=
  entryIntoForce_offset published .dayOfPublication 0 rfl

/-- Art. 5: adoption five days before publication. -/
theorem adopted_five_days_before : adopted.toDays + 5 = published.toDays := by decide

end EuLaw.Trade.AlbaniaSecondSupply1567
