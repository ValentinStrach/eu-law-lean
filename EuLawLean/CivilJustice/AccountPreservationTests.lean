import EuLawLean.CivilJustice.AccountPreservation

/-!
# European Account Preservation Order, Regulation 655/2014: tests

Typical cross-border applications and the three judgments of the Court of Justice read for the
module (facts simplified). Parties are fictitious; amounts in cents.
-/

namespace EuLaw.CivilJustice.AccountPreservation.Tests

open EuLaw.CivilJustice.AccountPreservation
open EuLaw.Time
open EuLaw.CivilJustice.BrusselsIa

-- Application in time (Art. 54)
#guard entryIntoForce == ⟨2014, 7, 17⟩
#guard !appliesOn ⟨2017, 1, 17⟩
#guard appliesOn ⟨2017, 1, 18⟩
#guard art50Date.toDays < applicationDate.toDays

-- Member States bound: Ireland is (recital 49), Denmark is not (recital 51)
#guard bound .DE && bound .IE && bound .LT && bound .BG
#guard !bound .DK && !bound .UK && !bound .CH

-- Scope (Art. 2): family maintenance is in, unlike Brussels Ia
#guard Matter.familyMaintenance.inScope && !BrusselsIa.Matter.maintenance.inScope
#guard ({} : Claim).inScope
#guard !({ matter := .succession } : Claim).inScope
#guard !({ matter := .matrimonialProperty } : Claim).inScope
#guard !({ matter := .arbitration } : Claim).inScope
#guard !({ debtorInsolvencyOpened := true } : Claim).inScope
#guard !({ pecuniary := false } : Claim).inScope

-- Member State of the account (Art. 4(4)) and excluded accounts (Art. 2(3), (4))
def ibanLU : Account := { iban := some .LU, bankHeadOffice := .DE, funds := 500000 }
def branchAT : Account := { bankHeadOffice := .DE, branch := some .AT, funds := 500000 }
def headDE : Account := { bankHeadOffice := .DE, funds := 500000 }
def danish : Account := { iban := some .DK, bankHeadOffice := .DK, funds := 500000 }
#guard ibanLU.memberState == .LU && branchAT.memberState == .AT && headDE.memberState == .DE
#guard ({ bankHeadOffice := .FR, centralBankMonetary := true } : Account).excluded
#guard ({ bankHeadOffice := .FR, immuneFromSeizure := true, funds := 100 } : Account).available == 0

-- Cross-border (Art. 3)
#guard crossBorder .DE .DE [ibanLU]
#guard !crossBorder .DE .DE [headDE]
#guard crossBorder .DE .FR [headDE]
#guard crossBorder .DE .DE [headDE, branchAT]
#guard !crossBorder .DE .DE [danish]

#guard !crossBorder .DE .DE [{ ibanLU with centralBankMonetary := true }]

-- Art. 6(1) with Brussels Ia: Austrian buyer, goods delivered in Germany
def saleDispute : Dispute :=
  { claimant := .legal .DE .DE .DE, defendant := .legal .AT .AT .AT, claim := .saleOfGoods .DE .DE }
#guard (substanceFromBrusselsIa saleDispute).contains .AT && (substanceFromBrusselsIa saleDispute).contains .DE
-- Danish buyer: Danish courts have jurisdiction under Brussels Ia but cannot issue an Order
def danishDispute : Dispute := { saleDispute with defendant := .legal .DK .DK .DK }
#guard (substanceFromBrusselsIa danishDispute).contains .DK

-- A German supplier against an Austrian buyer, account in Austria, no title yet
def supplier : Application :=
  { lodged := ⟨2027, 3, 1⟩, basis := .beforeProceedings, court := .DE, creditorDomicile := .DE,
    debtorDomicile := .AT, substanceStates := [.DE, .AT], accounts := [branchAT],
    urgentNeed := true, likelySuccess := true }
#guard supplier.issuable
#guard !{ supplier with likelySuccess := false }.issuable
#guard !{ supplier with urgentNeed := false }.issuable
#guard !{ supplier with lodged := ⟨2016, 12, 1⟩ }.issuable
#guard !{ supplier with court := .FR }.issuable
#guard !{ supplier with creditorDomicile := .DK, court := .DK, substanceStates := [.DK] }.issuable
#guard { supplier with substanceStates := substanceFromBrusselsIa saleDispute }.issuable
#guard !{ supplier with debtorDomicile := .DK, court := .DK, substanceStates := substanceFromBrusselsIa danishDispute }.issuable
#guard !{ supplier with debtorDomicile := .DK, substanceStates := substanceFromBrusselsIa danishDispute }.competentStates.contains .DK
#guard { supplier with debtorDomicile := .DK, substanceStates := substanceFromBrusselsIa danishDispute }.issuable
#guard !{ supplier with accounts := [{ branchAT with centralBankMonetary := true }] }.issuable

-- Art. 16(1): the supplier seeks a second European Order before another court for the
-- same unpaid invoice against the same buyer. A different invoice or buyer does not bar it.
def sameInvoice : OtherEuropeanApplication := ⟨true, true, true, true⟩
#guard !{ supplier with otherEuropeanApplications := [sameInvoice] }.issuable
#guard { supplier with otherEuropeanApplications := [{ sameInvoice with sameClaim := false }] }.issuable
#guard { supplier with otherEuropeanApplications := [{ sameInvoice with sameDebtor := false }] }.issuable
#guard { supplier with otherEuropeanApplications := [{ sameInvoice with simultaneous := false }] }.issuable
#guard { supplier with otherEuropeanApplications := [{ sameInvoice with differentCourt := false }] }.issuable

-- Arts. 16(4) and 17(4): Austria has granted a national freeze of the buyer's account.
-- The German court must assess whether the requested EUR 10,000 is still appropriate.
#guard !{ supplier with nationalOrderReview := .awaitingAssessment }.issuable
#guard { supplier with nationalOrderReview := .inappropriate }.issuableAmount 1000000 1000000 == 0
#guard { supplier with nationalOrderReview := .fullAppropriate }.issuableAmount 1000000 1200000 == 1000000
#guard { supplier with nationalOrderReview := .appropriateUpTo 400000 }.issuableAmount 1000000 900000 == 400000
#guard { supplier with nationalOrderReview := .appropriateUpTo 400000 }.issuableAmount 1000000 300000 == 300000
#guard !{ supplier with nationalOrderReview := .appropriateUpTo 0 }.issuable
-- A national request that is pending or rejected leaves no grant for Art. 16(4) to assess.
#guard { supplier with nationalOrderReview := .noGrantReported }.issuableAmount 1000000 900000 == 900000

-- Art. 13(2)(c): failing to report the national grant is found to have caused excessive
-- issue. If full issue was still appropriate despite the omission, this presumption is absent.
#guard (LiabilityEvent.parallelApplicationBreach true).faultPresumed
#guard !(LiabilityEvent.parallelApplicationBreach false).faultPresumed

-- Art. 16(2): expressly declaring no national application differs from leaving the form blank.
#guard supplier.nationalReporting.declarationComplete
def blankDeclaration : Application :=
  { supplier with nationalReporting := { declarationMade := false } }
#guard !blankDeclaration.nationalReporting.declarationComplete
#guard !blankDeclaration.issuable -- the court may invite completion (Art. 17(3))
#guard { blankDeclaration with nationalReporting := { declarationMade := true } }.issuable

-- Austria granted the supplier a national freeze and a second national request was rejected.
-- Declaring the grant requires review even though the second filing has never secured funds.
def nationalGrant : NationalFilingEntry := ⟨some .granted, some .granted, .accurate⟩
def refusedNational : NationalFilingEntry := ⟨some .rejectedUnfounded, some .rejectedUnfounded, .missing⟩
def supplierWithGrant : Application :=
  { supplier with nationalReporting := { filings := [nationalGrant, refusedNational] } }
#guard supplierWithGrant.nationalReporting.formDeclarationComplete
#guard !supplierWithGrant.issuable
#guard { supplierWithGrant with nationalOrderReview := .fullAppropriate }.issuable
#guard { supplier with nationalReporting := { filings := [refusedNational] } }.issuable
#guard !({ filings := [{ refusedNational with declared := some .lodged }] } :
  NationalReporting).declarationComplete

-- Art. 8(2)(m) also asks how far the order has been implemented. An otherwise accurate
-- statement of the grant, omitting only that detail, is incomplete on the application form.
def missingExtent : NationalReporting := { filings := [{ nationalGrant with implementationStatement := .missing }] }
#guard missingExtent.declarationComplete && !missingExtent.formDeclarationComplete
#guard !{ supplier with nationalReporting := missingExtent, nationalOrderReview := .fullAppropriate }.issuable
-- Incorrectly reporting zero is a factual discrepancy, unlike leaving the amount blank.
def inaccurateExtent : NationalReporting :=
  { filings := [{ nationalGrant with implementationStatement := .inaccurate }] }
#guard inaccurateExtent.declarationPresentOnForm && !inaccurateExtent.formDeclarationComplete

-- Art. 16(3): the national court then freezes another account while the European proceedings
-- are in progress. Both the grant and subsequent implementation must be reported without delay.
def lateImplementation : Application :=
  { supplier with nationalReporting := { updates :=
    [⟨.granted, .withoutDelay⟩, ⟨.subsequentImplementation, .later⟩] } }
#guard !lateImplementation.issuable
#guard { lateImplementation with nationalOrderReview := .fullAppropriate }.issuable
#guard lateImplementation.parallelApplicationsFaultPresumed true
#guard !lateImplementation.parallelApplicationsFaultPresumed false
#guard !(NationalUpdate.mk .granted .later).dutyMet
#guard (NationalUpdate.mk .subsequentImplementation .withoutDelay).dutyMet
#guard (NationalUpdate.mk .filed .notGiven).dutyMet
#guard !(NationalUpdate.mk .rejectedInadmissible .notGiven).dutyMet
#guard (NationalUpdate.mk .rejectedUnfounded .later).dutyMet

-- Art. 13(2)(c): an undisclosed national grant can give rise to the presumption even though
-- no grant was known to the issuing court. A creditor who complied incurs no such presumption.
def omittedGrant : Application :=
  { supplier with nationalReporting := { filings := [⟨some .granted, none, .missing⟩] } }
#guard omittedGrant.issuable && omittedGrant.parallelApplicationsFaultPresumed true
#guard !omittedGrant.parallelApplicationsFaultPresumed false
#guard !supplierWithGrant.parallelApplicationsFaultPresumed true

-- Art. 6(2): consumer debtor domiciled in Belgium, French seller, account in France
def seller : Application :=
  { lodged := ⟨2027, 3, 1⟩, basis := .beforeProceedings, court := .FR, creditorDomicile := .FR,
    debtorDomicile := .BE, substanceStates := [.FR, .BE], consumerContract := true,
    accounts := [{ iban := some .FR, bankHeadOffice := .FR, funds := 200000 }],
    urgentNeed := true, likelySuccess := true }
#guard !seller.issuable
#guard { seller with court := .BE }.issuable
#guard seller.competentStates == [.BE]

-- Art. 6(3): with a judgment from Italy, only the Italian courts
def italianJudgment : Title := { kind := .judgment, state := .IT }
def judgmentCreditor : Application :=
  { lodged := ⟨2027, 3, 1⟩, basis := .title italianJudgment, court := .IT, creditorDomicile := .IT,
    debtorDomicile := .ES, accounts := [{ iban := some .ES, bankHeadOffice := .ES, funds := 900000 }],
    urgentNeed := true }
#guard judgmentCreditor.issuable
#guard judgmentCreditor.competentStates == [.IT]
#guard !{ judgmentCreditor with court := .ES }.issuable

-- C-291/21 Starkinvest: penalty payment not definitively set is no title
def penaltyJudgment : Title := { kind := .judgment, state := .FR, requiresPayment := false }
def starkinvestCase : Application :=
  { lodged := ⟨2021, 1, 4⟩, basis := .title penaltyJudgment, court := .FR, creditorDomicile := .FR,
    debtorDomicile := .FR, substanceStates := [.FR],
    accounts := [{ iban := some .BE, bankHeadOffice := .BE, funds := 100000 }], urgentNeed := true }
#guard !starkinvestCase.issuable
-- Even a favourable Art. 16(4) assessment leaves the Art. 7(2) merits requirement in place.
#guard !{ starkinvestCase with nationalOrderReview := .fullAppropriate }.issuable
#guard { starkinvestCase with likelySuccess := true }.issuable

-- C-555/18 K.H.K.: pending order-for-payment proceedings, no title, ten working days
#guard !orderForPaymentPending.hasTitle
#guard securityRequired orderForPaymentPending false false
#guard !DelayReason.judicialVacation.exceptional && DelayReason.complexCase.exceptional

-- Art. 18: Monday 1 March 2027; ten working days end on 15 March, five on 8 March
#guard decisionDeadline [] .beforeProceedings (⟨2027, 3, 1⟩ : Date).toDays .written == some (⟨2027, 3, 15⟩ : Date).toDays
#guard decisionDeadline [] (.title italianJudgment) (⟨2027, 3, 1⟩ : Date).toDays .written == some (⟨2027, 3, 8⟩ : Date).toDays
#guard decisionDeadline [] .beforeProceedings (⟨2027, 3, 3⟩ : Date).toDays (.oralHearing (⟨2027, 3, 3⟩ : Date).toDays) == some (⟨2027, 3, 10⟩ : Date).toDays
#guard decisionDeadline [] .beforeProceedings 0 .accountInformation == none
#guard orderDeadline [] .beforeProceedings 0 .written true == none
#guard securityDecisionDeadline [] .beforeProceedings (⟨2027, 3, 1⟩ : Date).toDays .written == some (⟨2027, 3, 15⟩ : Date).toDays

-- Easter 2027 holidays of the court: Good Friday 26 March and Easter Monday 29 March
def easter2027 : List Date := [⟨2027, 3, 26⟩, ⟨2027, 3, 29⟩]
#guard decisionDeadline easter2027 .beforeProceedings (⟨2027, 3, 19⟩ : Date).toDays .written == some (⟨2027, 4, 6⟩ : Date).toDays

-- Art. 10: lodged 1 March, issued 15 March 2027: 30 days from lodging (31 March) is later
#guard proceedingsDeadline easter2027 ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ == (⟨2027, 3, 31⟩ : Date).toDays
#guard proceedingsDeadline easter2027 ⟨2027, 3, 1⟩ ⟨2027, 3, 25⟩ == (⟨2027, 4, 8⟩ : Date).toDays
#guard revokedForNoProceedings [] .beforeProceedings ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ none
#guard !revokedForNoProceedings [] .beforeProceedings ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ (some (⟨2027, 3, 31⟩ : Date).toDays)
#guard revokedForNoProceedings [] .beforeProceedings ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ (some (⟨2027, 4, 1⟩ : Date).toDays)
#guard !revokedForNoProceedings [] .duringProceedings ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ none

-- Art. 12: security
#guard securityRequired .beforeProceedings false false
#guard !securityRequired .beforeProceedings true false
#guard !securityRequired (.title italianJudgment) false false
#guard securityRequired (.title italianJudgment) false true

-- Arts. 15 and 17(4): costs only with a title; never above the amount applied for
def claimed : Amounts := { principal := 1000000, interest := 25000, costs := 40000 }
#guard maxSought .beforeProceedings claimed == 1025000
#guard maxSought (.title italianJudgment) claimed == 1065000
#guard orderAmount 1000000 1200000 == 1000000
#guard orderAmount 1000000 800000 == 800000

-- Art. 14: account information
#guard !accountInfoAvailable .beforeProceedings true true
#guard accountInfoAvailable (.title italianJudgment) false false
#guard !accountInfoAvailable (.title { italianJudgment with enforceable := false }) true false
#guard accountInfoAvailable (.title { italianJudgment with enforceable := false }) true true

-- Art. 24: priority of savings then current accounts in sole name, then joint accounts
def curSole : Account := { bankHeadOffice := .NL, kind := .current, funds := 600000 }
def savSole : Account := { bankHeadOffice := .NL, kind := .savings, funds := 300000 }
def savJoint : Account := { bankHeadOffice := .NL, kind := .savings, soleName := false, funds := 500000 }
#guard implement 1000000 [curSole, savJoint, savSole] == [300000, 600000, 100000]
#guard (implement 2000000 [curSole, savJoint, savSole]).sum == 1400000
#guard (implement 2000000 [curSole, { savJoint with preservableUnderNationalLaw := false }]).sum == 600000
#guard ({ curSole with exempt := 150000 } : Account).available == 450000
#guard releaseToCreditor true true true && !releaseToCreditor true true false
#guard unidentifiedAccount true == .askInformationAuthority
#guard unidentifiedAccount false == .doNotImplement

-- Arts. 25, 27, 28, 29: implemented Thursday 4 March 2027
#guard declarationDeadline [] (⟨2027, 3, 4⟩ : Date).toDays false == (⟨2027, 3, 9⟩ : Date).toDays
#guard declarationDeadline [] (⟨2027, 3, 4⟩ : Date).toDays true == (⟨2027, 3, 16⟩ : Date).toDays
#guard releaseRequestDeadline [] (⟨2027, 3, 9⟩ : Date).toDays == (⟨2027, 3, 12⟩ : Date).toDays
#guard serviceInitiationDeadline [] (⟨2027, 3, 12⟩ : Date).toDays == (⟨2027, 3, 17⟩ : Date).toDays
#guard acknowledgmentDeadline [] (⟨2027, 3, 12⟩ : Date).toDays == (⟨2027, 3, 15⟩ : Date).toDays
#guard declarationTransmission [] (⟨2027, 3, 9⟩ : Date).toDays == (⟨2027, 3, 10⟩ : Date).toDays

-- Art. 20
#guard stillPreserved false false false && !stillPreserved false false true

-- Art. 21: refusal notified 1 March 2027, appeal until 31 March
#guard refusalAppealDeadline [] ⟨2027, 3, 1⟩ == (⟨2027, 3, 31⟩ : Date).toDays
#guard refusalAppealExParte true

-- Art. 33: preserved 4 March 2027; service on 19 March is late, on 18 March is not
#guard lateService [] ⟨2027, 3, 4⟩ (some (⟨2027, 3, 19⟩ : Date).toDays)
#guard !lateService [] ⟨2027, 3, 4⟩ (some (⟨2027, 3, 18⟩ : Date).toDays)
#guard lateService [] ⟨2027, 3, 4⟩ none
#guard !cureRemedyGranted [] ⟨2027, 3, 4⟩ (some (⟨2027, 3, 10⟩ : Date).toDays) true true
#guard cureRemedyGranted [] ⟨2027, 3, 4⟩ (some (⟨2027, 3, 10⟩ : Date).toDays) true false
#guard cureRemedyGranted [] ⟨2027, 3, 4⟩ none false true

-- Arts. 33 to 38: place, applicant, hearing, appeal
#guard (Remedy.revokeOrModify .claimPaid).place == .origin
#guard (Remedy.againstEnforcement (.art33 .claimPaid)).place == .enforcement
#guard (Remedy.againstEnforcement .publicPolicy).place == .enforcement
#guard !(Remedy.againstEnforcement (.art33 .conditionsNotMet)).wellFormed
#guard (Remedy.againstEnforcement (.art33 .lateService)).wellFormed
#guard (Remedy.changedCircumstances true).applicant == .creditor
#guard (Remedy.jointSettlement false).applicant == .jointly
#guard Remedy.adjustExemption.applicant == .creditor
#guard !(Remedy.againstEnforcement .exemptAmounts).bothHeard && !(Remedy.jointSettlement true).bothHeard
#guard (Remedy.revokeOrModify .conditionsNotMet).bothHeard
#guard (Remedy.againstEnforcement .accountExcluded).appealable && !(Remedy.securityInLieu true).appealable
#guard remedyDecisionDeadline [] ⟨2027, 3, 1⟩ == (⟨2027, 3, 22⟩ : Date).toDays

-- Art. 38: security in lieu
#guard securityInLieuSuffices true 1000000 1000000 400000
#guard !securityInLieuSuffices true 999999 1000000 400000
#guard securityInLieuSuffices false 400000 1000000 400000

-- Art. 39 and Art. 13(4)
#guard thirdPartyPlace true == .origin && thirdPartyPlace false == .enforcement
#guard liabilityLaw [.AT] .DE .AT == .AT
#guard liabilityLaw [.AT, .DE] .DE .AT == .DE
#guard liabilityLaw [.AT, .NL] .DE .NL == .NL
#guard (LiabilityEvent.noProceedings false).faultPresumed && !(LiabilityEvent.noProceedings true).faultPresumed
#guard !LiabilityEvent.other.faultPresumed

-- Arts. 41 to 43, 47, 49
#guard !representationMandatory false true && representationMandatory true true
#guard feeCompliant 5000 5000 && !feeCompliant 5001 5000
#guard infoFeeCompliant 2000 2500 none && !infoFeeCompliant 3000 2500 none
#guard !infoFeeCompliant 2000 2500 (some 1500)
#guard dataRetentionLimit ⟨2027, 8, 31⟩ == ⟨2028, 2, 29⟩
#guard translationNeeded .order false false && !translationNeeded .order true false
#guard !translationNeeded .supporting false false && translationNeeded .supporting true true

end EuLaw.CivilJustice.AccountPreservation.Tests
