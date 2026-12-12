import EuLawLean.CivilJustice.AccountPreservationForms

/-!
# Forms for cross-border account preservation

A Dutch court issues an order concerning several accounts at two Irish banks. The creditor
also seeks information about possible Belgian accounts. All facts and institutions are fictional.
-/

namespace EuLaw.CivilJustice.AccountPreservationForms.Tests

open EuLaw.Time (Date)
open EuLaw.CivilJustice.AccountPreservation (Basis Remedy)
open EuLaw.CivilJustice.AccountPreservationForms

private def issued : Date := ⟨2026, 12, 8⟩
private def inIreland := requiredForm issued .NL .IE
private def changeOrder : Remedy := .changedCircumstances false

-- Art. 2 and recitals 2 to 4: first applicable day, Ireland, Denmark and the United Kingdom.
#guard requiredForm ⟨2017, 1, 17⟩ .NL .IE .applyForOrder == none
#guard requiredForm ⟨2017, 1, 18⟩ .NL .IE .applyForOrder == some .annexI
#guard requiredForm issued .DK .IE .issueOrder == none
#guard requiredForm issued .NL .UK .issueOrder == none

-- Arts. 1(1) to (6): from application to the bank declaration and release of excess.
#guard inIreland .applyForOrder == some .annexI
#guard inIreland .issueOrder == some .annexII
#guard inIreland .revokeForMissingProceedingsProof == some .annexIII
#guard inIreland .declarePreservation == some .annexIV
#guard inIreland .requestReleaseOfExcess == some .annexV
#guard inIreland .acknowledgeTransmission == some .annexVI
-- If proof of the proceedings is missing and only a Dutch account needs to be released,
-- the cross-border revocation form is not prescribed for this account.
#guard requiredForm issued .NL .NL .revokeForMissingProceedingsProof == none

-- Arts. 1(7) to (9): the debtor applies to the Dutch court, which changes the order.
#guard inIreland (.applyForRemedy changeOrder) == some .annexVII
#guard inIreland (.transmitRevocationOrModification changeOrder) == some .annexVIII
#guard inIreland (.appealRemedyDecision changeOrder) == some .annexIX
-- Assume Dutch law permits the issuing court to act on newly changed circumstances.
-- No party filed an Annex VII application. The creditor appealing the resulting revocation
-- still uses Annex IX (Regulation 655/2014, Arts. 35(2) and 37).
#guard inIreland .ownMotionDecision == none
#guard inIreland .appealOwnMotionDecision == some .annexIX
-- If both parties settled and applied in Ireland, the Irish decision is implemented locally.
#guard inIreland (.applyForRemedy (.jointSettlement false)) == some .annexVII
#guard inIreland (.transmitRevocationOrModification (.jointSettlement false)) == none
#guard requiredForm issued .NL .NL (.transmitRevocationOrModification changeOrder) == none
-- Security instead of preservation (Art. 38) and appeal from the initial refusal (Art. 21)
-- are outside these remedy forms even though decisions under Arts. 33 to 35 are appealable.
#guard inIreland (.applyForRemedy (.securityInLieu true)) == none
#guard inIreland (.appealRemedyDecision (.securityInLieu true)) == none
#guard inIreland .appealRefusalOfOrder == none

-- Annex I: the creditor can identify one bank by its BIC, but has no account number there.
#guard applicationBankSection .IE .identifiable .beforeProceedings false false == some .bankDetails
-- For an unknown Belgian bank the creditor substantiates the grounds for locating an account.
-- An enforceable Dutch judgment works without proof of a substantial amount or urgency.
private def dutchJudgment (enforceable : Bool) : Basis :=
  .title { kind := .judgment, state := .NL, enforceable }
#guard applicationBankSection .BE (.unknown true) (dutchJudgment true) false false ==
  some .informationRequest
#guard applicationBankSection .BE (.unknown false) (dutchJudgment true) true true == none
-- For a judgment not yet enforceable, section 10.2 requires the additional justification.
#guard applicationBankSection .BE (.unknown true) (dutchJudgment false) true true ==
  some .informationRequestWithJustification
#guard applicationBankSection .BE (.unknown true) (dutchJudgment false) true false == none
#guard applicationBankSection .BE (.unknown true) (dutchJudgment false) false true == none
#guard applicationBankSection .DK (.unknown true) (dutchJudgment true) true true == none
#guard applicationBankSection .BE (.unknown true)
  (.title { kind := .judgment, state := .US }) true true == none
#guard applicationBankSection .BE (.unknown true)
  (.title { kind := .judgment, state := .NL, requiresPayment := false }) true true == none
-- K.H.K., C-555/18: the non-enforceable payment order at issue was not an authentic instrument.
#guard applicationBankSection .BE (.unknown true)
  AccountPreservation.orderForPaymentPending true true == none

-- Annex II: two accounts at Canal Bank and one at Harbour Bank. Only the parties receive
-- the court's reasoning in Part B. Each bank sees its own details in section 5 of Part A.
private def issuedCopies := issueCopies "Canal Bank" ["Harbour Bank", "Canal Bank"]
#guard issuedCopies.forBanks == [⟨["Canal Bank"], false⟩, ⟨["Harbour Bank"], false⟩]
#guard issuedCopies.forCreditorAndDebtor == ⟨["Canal Bank", "Harbour Bank"], true⟩
#guard (issueCopies "Canal Bank" []).forCreditorAndDebtor == ⟨["Canal Bank"], true⟩

end EuLaw.CivilJustice.AccountPreservationForms.Tests
