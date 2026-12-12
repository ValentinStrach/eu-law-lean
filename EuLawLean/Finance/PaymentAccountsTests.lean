import EuLawLean.Finance.PaymentAccounts

/-!
# Tests for the Payment Accounts Directive module (Directive 2014/92/EU)

Realistic cases: a domestic switch in November 2026 and one over Christmas, cross-border
account-opening, switching fees, the fee information document and statement of fees of a
current account with a package, basic account applications (an asylum seeker, a consumer with a
domestic account, a money laundering case) and terminations of basic accounts.
-/

namespace EuLaw.Finance.PaymentAccounts.Tests

open EuLaw.Time EuLaw.Finance.PaymentAccounts
open EuLaw.Institutions.AccessToDocuments (addWorkingDays)

/-- Test fixture: bank closing days around Christmas 2026 (Art. 2(24)). -/
def xmas : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]

/-- Test fixture: day number of a date. -/
def dn (y m d : Nat) : Nat := (Date.mk y m d).toDays

/-! ## Dates (Arts. 29 and 30) -/

-- Published 28 August 2014, in force 17 September 2014, the day Art. 3 applies.
#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none == entryIntoForce
#guard appliesFrom ⟨2027, 6, 1⟩ .art3 == ⟨2014, 9, 17⟩
#guard appliesFrom ⟨2027, 6, 1⟩ .other == ⟨2016, 9, 18⟩
-- Hypothetical delegated act in force on 1 June 2027: nine months later, 1 March 2028.
#guard appliesFrom ⟨2027, 6, 1⟩ .feeTransparency == ⟨2028, 3, 1⟩
#guard evaluationDue 4 == ⟨2026, 9, 18⟩
#guard provisionalListSizeOk 10 && provisionalListSizeOk 20
#guard !provisionalListSizeOk 9 && !provisionalListSizeOk 21

/-! ## Switching schedule (Art. 10) -/

-- Authorisation received on Monday 2 November 2026.
-- Request to the transferring provider by Wednesday 4 November (Art. 10(3)).
#guard Date.ofDays (addWorkingDays [] (dn 2026 11 2) 2) == ⟨2026, 11, 4⟩

/-- Test fixture: the full-time-limit switch from Monday 2 November 2026. -/
def novSwitch : SwitchTimeline := statutorySchedule [] (dn 2026 11 2)

#guard compliant [] novSwitch
-- Information by Wednesday 11 November, set-up by Wednesday 18 November (12 business days).
#guard Date.ofDays novSwitch.infoReceived == ⟨2026, 11, 11⟩
#guard Date.ofDays novSwitch.setupDone == ⟨2026, 11, 18⟩
-- Earliest execution date Thursday 19 November (13 business days).
#guard Date.ofDays novSwitch.executionDate == ⟨2026, 11, 19⟩

-- The consumer picks an execution date one day too early: not compliant.
/-- Test fixture: execution date on the 12th business day (Art. 10(2)). -/
def tooEarly : SwitchTimeline := { novSwitch with executionDate := novSwitch.setupDone }
#guard !compliant [] tooEarly

-- The transferring provider sends the information on the 6th business day: not compliant.
/-- Test fixture: information late by one business day (Art. 10(4)(a)). -/
def lateInfo : SwitchTimeline :=
  ⟨dn 2026 11 2, dn 2026 11 4, dn 2026 11 4, dn 2026 11 12, dn 2026 11 12, dn 2026 11 19,
    dn 2026 11 23⟩
#guard !compliant [] lateInfo

-- Authorisation on Friday 18 December 2026 with Christmas closing days: set-up by
-- Thursday 7 January 2027 and earliest execution Friday 8 January 2027.
/-- Test fixture: switch over Christmas. -/
def xmasSwitch : SwitchTimeline := statutorySchedule xmas (dn 2026 12 18)
#guard compliant xmas xmasSwitch
#guard Date.ofDays xmasSwitch.setupDone == ⟨2027, 1, 7⟩
#guard Date.ofDays xmasSwitch.executionDate == ⟨2027, 1, 8⟩

-- Alternative national measure completing the switch on the 13th business day: allowed;
-- on the 14th: not allowed (Art. 10(1)(c)).
#guard alternativeMeasureAllowed [] (dn 2026 11 2) (dn 2026 11 19) true true
#guard !alternativeMeasureAllowed [] (dn 2026 11 2) (dn 2026 11 20) true true
#guard !alternativeMeasureAllowed [] (dn 2026 11 2) (dn 2026 11 10) true false

-- Joint account: both holders must sign (Art. 10(2)).
#guard authorisationComplete [true, true]
#guard !authorisationComplete [true, false]
#guard !authorisationComplete []

-- Closure with an unpaid overdraft: refused (Art. 10(4)(e)).
#guard !mayCloseAccount false true true true
#guard mayCloseAccount true true true true
-- Blocking the card before the date specified: not allowed (Art. 10(6)).
#guard !mayBlockInstruments (dn 2026 11 16) (dn 2026 11 19) false
#guard mayBlockInstruments (dn 2026 11 19) (dn 2026 11 19) false

/-! ## Scope and cross-border account-opening (Arts. 9 and 11) -/

#guard switchRegime true true == .switchingService
#guard switchRegime true false == .none
#guard switchRegime false false == .crossBorderAssistance
-- Request on Thursday 5 November 2026: earliest date Friday 13 November (Art. 11(2)).
#guard Date.ofDays (crossBorderEarliest [] (dn 2026 11 5)) == ⟨2026, 11, 13⟩
#guard !crossBorderDateOk [] (dn 2026 11 5) (dn 2026 11 12) false
#guard crossBorderDateOk [] (dn 2026 11 5) (dn 2026 11 12) true
#guard !crossBorderBalanceTransfer false true

/-! ## Switching fees and liability (Arts. 12 and 13) -/

#guard !switchFeeAllowed .transferredInformation 500 300 true
#guard switchFeeAllowed .personalInformation 0 0 false
-- EUR 15 for setting up standing orders costing the bank EUR 12: not allowed.
#guard !switchFeeAllowed .otherService 1500 1200 true
#guard switchFeeAllowed .otherService 1000 1200 true
-- C-778/18: losing a preferential mortgage rate is not a termination fee.
#guard !isTerminationFee .lossOfIndividualAdvantage
#guard isTerminationFee (.charge 2000)
-- A missed direct debit after a late switch costs EUR 35: refunded (Art. 13(1)).
#guard lossRefund true true false false 3500 == 3500
#guard lossRefund true true false true 3500 == 0

/-! ## Fee information document and statement of fees (Arts. 4 and 5) -/

/-- Test fixture: a final list of three standardised terms (Art. 3(5)). -/
def finalList : List String := ["Maintaining the account", "Debit card", "Overdraft"]

/-- Test fixture: the bank's fees, overdraft not offered. -/
def offered (t : String) : Option Nat :=
  if t == "Maintaining the account" then some 300
  else if t == "Debit card" then some 2000 else none

/-- Test fixture: a complete fee information document. -/
def goodFid : FeeInformationDocument :=
  ⟨[⟨"Maintaining the account", some 300⟩, ⟨"Debit card", some 2000⟩, ⟨"Overdraft", none⟩],
   [⟨900, [("Maintaining the account", 1), ("Debit card", 1)],
     [("Maintaining the account", 300), ("Debit card", 2000)]⟩],
   true, true, true, true, true, true, true⟩

#guard fidOk finalList offered goodFid
-- Omitting the overdraft line (a service not offered must still be listed): not compliant.
/-- Test fixture: a document missing a term of the final list. -/
def shortFid : FeeInformationDocument := { goodFid with entries := goodFid.entries.take 2 }
#guard !fidOk finalList offered shortFid
-- Wrong fee for the debit card: not compliant.
/-- Test fixture: an inaccurate document. -/
def wrongFid : FeeInformationDocument :=
  { goodFid with entries := [⟨"Maintaining the account", some 300⟩, ⟨"Debit card", some 1500⟩,
      ⟨"Overdraft", none⟩] }
#guard !fidOk finalList offered wrongFid

/-- Test fixture: a statement for 2026: 24 transfers at EUR 0.50, a package at EUR 9 a month
    with EUR 6 of excess fees. -/
def stmt2026 : StatementOfFees :=
  ⟨⟨2026, 1, 1⟩, ⟨2026, 12, 31⟩, [⟨"Credit transfer", 50, 24⟩], [⟨900, 12, 600⟩],
    some (1250, 4200), some (10, 85), 12000, 0, true⟩

-- 24 x 0.50 + 12 x 9 + 6 = EUR 126.
#guard stmt2026.computedTotal == 12600
#guard !statementOk stmt2026
#guard statementOk { stmt2026 with statedTotal := 12600 }
-- A charge for the statement is not allowed (Art. 5(1)).
#guard !statementOk { stmt2026 with statedTotal := 12600, charge := 200 }
#guard nextStatementDue ⟨2026, 1, 15⟩ == ⟨2027, 1, 15⟩

#guard brandNameOk true true && !brandNameOk true false
#guard packagedOfferOk true true true && !packagedOfferOk true true false

/-! ## Basic account: access (Art. 16) -/

/-- Test fixture: an asylum seeker with no account. -/
def asylumSeeker : Application := ⟨.legallyResident, false, false, false, false, false⟩
/-- Test fixture: a consumer already holding a domestic current account. -/
def holder : Application := ⟨.legallyResident, true, false, true, false, false⟩
/-- Test fixture: a holder whose account is being closed. -/
def closing : Application := { holder with declaredClosureNotice := true }
/-- Test fixture: a money laundering case. -/
def amlCase : Application := { asylumSeeker with moneyLaunderingInfringement := true }
/-- Test fixture: Member State using the Art. 16(5) option. -/
def withOption : MemberStateOptions := { noOptions with existingAccountRefusal := true }

#guard !mayRefuse noOptions asylumSeeker
#guard !mayRefuse withOption asylumSeeker
-- Genuine interest required and not shown (Art. 16(2)).
#guard mayRefuse { noOptions with genuineInterestRequired := true } asylumSeeker
#guard !mayRefuse noOptions holder
#guard mayRefuse withOption holder
#guard !mayRefuse withOption closing
#guard refusalMandatory amlCase && mayRefuse noOptions amlCase
#guard !mayRefuse noOptions { asylumSeeker with status := .nonExpellable }
#guard mayRefuse noOptions { asylumSeeker with status := .notCovered }

-- A qualifying national anti-abuse rule applies to this applicant. A State may give its
-- bank discretion or impose a duty. Only the latter requires refusal absent an AML issue.
private def antiAbuseRule : MemberStateOptions := { noOptions with nationalRefusalCases := true }
private def applicantInCase : Application := { asylumSeeker with nationalCase := true }
#guard mayRefuse antiAbuseRule applicantInCase
#guard !refusalMandatory applicantInCase antiAbuseRule .discretionary
#guard refusalMandatory applicantInCase antiAbuseRule .mandatory
#guard !refusalMandatory applicantInCase noOptions .mandatory
#guard !refusalMandatory asylumSeeker antiAbuseRule .mandatory
#guard refusalMandatory amlCase antiAbuseRule .discretionary

-- Complete application on Monday 7 December 2026: decision by Monday 21 December.
#guard Date.ofDays (accessDecisionDeadline [] ⟨2026, 12, 7⟩) == ⟨2026, 12, 21⟩
-- On Friday 18 December, with Christmas closing days: Tuesday 5 January 2027.
#guard Date.ofDays (accessDecisionDeadline xmas ⟨2026, 12, 18⟩) == ⟨2027, 1, 5⟩
#guard accessDecisionTimely xmas ⟨2026, 12, 18⟩ ⟨2027, 1, 5⟩ true
#guard !accessDecisionTimely xmas ⟨2026, 12, 18⟩ ⟨2027, 1, 6⟩ true
#guard !accessDecisionTimely xmas ⟨2026, 12, 18⟩ ⟨2026, 12, 30⟩ false
#guard !tyingAllowed .additionalService true
#guard tyingAllowed .shares true && !tyingAllowed .shares false
#guard !tyingAllowed .overdraft true
#guard !reasonDisclosed true

/-! ## Basic account: fees (Arts. 17 and 18) -/

-- Reasonable fee EUR 0.30, usual price EUR 0.80, national minimum of 10 transfers.
#guard maxOperationFee (some 10) .creditTransfer 10 30 80 == 30
#guard maxOperationFee (some 10) .creditTransfer 11 30 80 == 80
-- Cash withdrawals: reasonable fee whatever the number (Art. 17(5)).
#guard maxOperationFee (some 10) .cashWithdrawal 500 30 80 == 30
#guard maxOperationFee none .directDebit 500 30 80 == 30
#guard !operationFeeAllowed (some 10) .creditCardPayment 11 90 30 80
#guard operationFeeAllowed (some 10) .creditCardPayment 11 80 30 80

/-! ## Basic account: termination (Art. 19) -/

-- Last transaction 10 March 2024: on 10 March 2026 not yet more than 24 months; on 11 March,
-- ground (b) is met.
#guard !inactivityGround ⟨2024, 3, 10⟩ ⟨2026, 3, 10⟩
#guard inactivityGround ⟨2024, 3, 10⟩ ⟨2026, 3, 11⟩
-- Inactivity notified on 31 December 2026: earliest effect 28 February 2027.
#guard earliestTermination [.inactivity] ⟨2026, 12, 31⟩ == ⟨2027, 2, 28⟩
#guard terminationLawful noOptions [.inactivity] ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩
#guard !terminationLawful noOptions [.inactivity] ⟨2026, 12, 31⟩ ⟨2027, 2, 27⟩
-- Fraudulent application: immediate (Art. 19(4)).
#guard terminationLawful noOptions [.incorrectInformation] ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩
-- The bank terminates on 15 January for deliberate illegal use, or for a false statement
-- without which the applicant would have had no right to the account. Neither decision may
-- schedule termination for December. A mistaken contact detail alone does not justify closure.
#guard !terminationLawful noOptions [.illegalUse] ⟨2026, 1, 15⟩ ⟨2026, 12, 15⟩
#guard !terminationLawful noOptions [.incorrectInformation true] ⟨2026, 1, 15⟩ ⟨2026, 12, 15⟩
#guard !terminationLawful noOptions [.incorrectInformation false] ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩
-- A second qualifying account remains a valid notice ground despite an immaterial error.
#guard !terminationLawful noOptions [.incorrectInformation false, .secondAccount] ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩
#guard terminationLawful noOptions [.incorrectInformation false, .secondAccount] ⟨2026, 1, 15⟩ ⟨2026, 3, 15⟩
#guard terminationLawful noOptions [.secondAccount] ⟨2026, 1, 15⟩ ⟨2026, 3, 24⟩
-- When the bank relies on an established immediate ground as well, the immediate rule governs.
#guard terminationLawful noOptions [.illegalUse, .secondAccount] ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩
#guard !terminationLawful noOptions [.illegalUse, .secondAccount] ⟨2026, 1, 15⟩ ⟨2026, 3, 15⟩
-- National case without national law: unlawful (Art. 19(3)).
#guard !terminationLawful noOptions [.nationalCase] ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩
/-- Test fixture: Member State using the Art. 19(3) option. -/
def withTermination : MemberStateOptions := { noOptions with nationalTerminationCases := true }
#guard terminationLawful withTermination [.nationalCase] ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩
#guard !terminationLawful noOptions [] ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩

-- A bank decides on 15 January to close an inactive account and informs the consumer on
-- 1 February. The notice explains the complaint procedure and the right to contact each body,
-- and supplies contact details for both. The notice period runs from 1 February.
private def januaryDecision : Date := ⟨2026, 1, 15⟩
private def aprilEffect : Date := ⟨2026, 4, 1⟩
private def februaryNotice : TerminationNotice :=
  { informedOn := ⟨2026, 2, 1⟩, written := true, freeOfCharge := true, groundsGiven := true,
    justificationGiven := true, disclosureRestriction := none, complaintProcedureAvailable := true,
    complaintProcedureExplained := true, competentAuthority := ⟨true, true⟩,
    designatedADRBody := ⟨true, true⟩ }
private def inactiveAccountNotice (n : TerminationNotice) : Bool :=
  terminationWithNoticeLawful noOptions [.inactivity] januaryDecision aprilEffect (some n)
#guard inactiveAccountNotice februaryNotice
#guard !terminationWithNoticeLawful noOptions [.inactivity] januaryDecision ⟨2026, 3, 15⟩
  (some februaryNotice)
#guard !terminationWithNoticeLawful noOptions [.inactivity] januaryDecision aprilEffect none
#guard !inactiveAccountNotice { februaryNotice with groundsGiven := false }
#guard !inactiveAccountNotice { februaryNotice with justificationGiven := false }

-- A public-policy conflict precludes disclosing the grounds. The consumer must still
-- receive a written, free notification and advice on how to challenge the decision.
private def restrictedNotice : TerminationNotice :=
  { februaryNotice with groundsGiven := false, justificationGiven := false,
                        disclosureRestriction := some .publicPolicy }
#guard inactiveAccountNotice restrictedNotice
#guard inactiveAccountNotice { restrictedNotice with disclosureRestriction := some .nationalSecurity }
#guard !inactiveAccountNotice { restrictedNotice with written := false }
#guard !inactiveAccountNotice { restrictedNotice with freeOfCharge := false }
#guard !inactiveAccountNotice { restrictedNotice with complaintProcedureExplained := false }
#guard !inactiveAccountNotice { restrictedNotice with competentAuthority := ⟨true, false⟩ }
#guard !inactiveAccountNotice { restrictedNotice with designatedADRBody := ⟨false, true⟩ }
-- If there is no complaint procedure to describe, the remaining advice is still required.
#guard inactiveAccountNotice { restrictedNotice with
  complaintProcedureAvailable := false, complaintProcedureExplained := false }
#guard !inactiveAccountNotice { restrictedNotice with
  complaintProcedureAvailable := false, designatedADRBody := ⟨true, false⟩ }

-- Deliberate illegal use permits the bank to terminate immediately. A later notice cannot
-- shift the effective date to February. Paragraph 5 also applies to an immediate termination.
#guard terminationWithNoticeLawful noOptions [.illegalUse] januaryDecision januaryDecision
  (some { februaryNotice with informedOn := januaryDecision, groundsGiven := false, justificationGiven := false })
#guard !terminationWithNoticeLawful noOptions [.illegalUse] januaryDecision februaryNotice.informedOn
  (some februaryNotice)
#guard !terminationWithNoticeLawful noOptions [.illegalUse] januaryDecision januaryDecision
  (some { februaryNotice with informedOn := januaryDecision, competentAuthority := ⟨false, true⟩ })
-- If the bank also invokes an established ordinary notice ground, its written, free
-- notification obligations still apply under the stated mixed-grounds reading.
#guard !terminationWithNoticeLawful noOptions [.illegalUse, .secondAccount] januaryDecision januaryDecision
  (some { februaryNotice with informedOn := januaryDecision, freeOfCharge := false })

end EuLaw.Finance.PaymentAccounts.Tests
