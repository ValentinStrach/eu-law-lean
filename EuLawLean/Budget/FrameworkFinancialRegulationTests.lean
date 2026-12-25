import EuLawLean.Budget.FrameworkFinancialRegulation

/-!
# Delegated Regulation (EU) 2019/715: tests with stylised cases

Every case is invented: the agency, its amounts, staff and dates are not those of any real
Union body. Amounts are in euro cents. No holiday list is used except where stated; weekends
are always taken into account.
-/

namespace EuLaw.Budget.FrameworkFinancialRegulationTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Budget.FrameworkFinancialRegulation

/-! ## Arts. 112 to 114: dates -/

#guard entryIntoForce == ⟨2019, 5, 11⟩
#guard applicationDate == ⟨2019, 1, 1⟩ && arts32And48From == ⟨2020, 1, 1⟩
#guard Date.ofDays (newRulesDeadline [] none) == ⟨2019, 7, 1⟩
-- A joint undertaking receives its first Union contribution on 10 March 2026: new financial
-- rules within six months, by Thursday 10 September 2026.
#guard Date.ofDays (newRulesDeadline [] (some ⟨2026, 3, 10⟩)) == ⟨2026, 9, 10⟩
-- Contribution granted on 28 February 2026: six months end on Friday 28 August 2026.
#guard Date.ofDays (newRulesDeadline [] (some ⟨2026, 2, 28⟩)) == ⟨2026, 8, 28⟩

/-! ## Art. 1: scope -/

def agency : Body := ⟨true, true, true⟩
-- A fully fee-financed body without any contribution charged to the Union budget.
def selfFinanced : Body := ⟨true, true, false⟩

#guard agency.isUnionBody && !selfFinanced.isUnionBody
#guard departureAllowed true true && !departureAllowed true false && !departureAllowed false true

/-! ## Arts. 5, 8, 9 and 10 -/

#guard principles.length == 9
#guard yearStart 2027 == ⟨2027, 1, 1⟩ && yearEnd 2027 == ⟨2027, 12, 31⟩
#guard bookedToYear 2026 ⟨2026, 12, 31⟩ && !bookedToYear 2026 ⟨2027, 1, 1⟩
#guard withinAppropriations 100000000 90000000 10000000
#guard !withinAppropriations 100000000 90000000 10000001
#guard feesMayBeAssigned true true && !feesMayBeAssigned false true

/-! ## Arts. 11 and 109(3) -/

#guard !mayCommit 2027 false ⟨2027, 1, 4⟩ && mayCommit 2027 true ⟨2027, 1, 4⟩
-- Cleaning contract line of EUR 400 000 in 2026: up to EUR 100 000 committed in advance.
#guard advanceCap 40000000 == 10000000
#guard advanceCommitmentLawful 2026 ⟨2026, 10, 20⟩ true true 40000000 0 10000000
#guard !advanceCommitmentLawful 2026 ⟨2026, 10, 20⟩ true true 40000000 6000000 5000000
#guard !advanceCommitmentLawful 2026 ⟨2026, 10, 20⟩ false true 40000000 0 100
#guard !advanceCommitmentLawful 2026 ⟨2026, 9, 30⟩ true true 40000000 0 100
-- Annual software licence payable in advance: paid on 3 December 2026 against 2027.
#guard advancePaymentLawful 2026 ⟨2026, 12, 3⟩ true
#guard !advancePaymentLawful 2026 ⟨2026, 11, 30⟩ true

/-! ## Arts. 12 and 13 -/

#guard CarryOver.commitUntil 2026 (.preparatoryStages false) == some ⟨2027, 3, 31⟩
#guard CarryOver.commitUntil 2026 (.preparatoryStages true) == some ⟨2027, 12, 31⟩
#guard CarryOver.commitUntil 2026 .coverCommitments == none
#guard decisionDeadline 2026 == ⟨2027, 2, 15⟩
#guard decisionInTime 2026 ⟨2027, 2, 15⟩ && !decisionInTime 2026 ⟨2027, 2, 16⟩
#guard carryOverAllowed (.preparatoryStages false) false true true
#guard !carryOverAllowed (.preparatoryStages false) false false true
#guard !carryOverAllowed .coverCommitments true true true
#guard carryOverAllowed .coverCommitments false false false
-- Tender evaluated in December 2026, contract signed on 15 April 2027: too late.
#guard automaticallyCancelled 2026 false (some ⟨2027, 4, 15⟩)
#guard !automaticallyCancelled 2026 false (some ⟨2027, 3, 31⟩)
#guard !automaticallyCancelled 2026 true (some ⟨2027, 11, 30⟩)
#guard automaticallyCancelled 2026 false none
-- EUR 50 000 left on the 2027 line, invoice of EUR 80 000: EUR 30 000 from the carry-over.
#guard chargePayment 5000000 8000000 == (5000000, 3000000)
#guard chargePayment 5000000 2000000 == (2000000, 0)
#guard AutomaticCarryOver.usableUntil 2026 (.internalAssigned false) == some ⟨2027, 12, 31⟩
#guard AutomaticCarryOver.usableUntil 2026 (.internalAssigned true) == none
#guard nonDifferentiatedPayableUntil 2026 == ⟨2027, 12, 31⟩

/-! ## Art. 15: provisional twelfths -/

-- Chapter of EUR 1.2 million in 2026, EUR 1.5 million in the statement of estimates for 2027,
-- budget not adopted on 1 January 2027; two months elapsed.
#guard commitmentCap 120000000 150000000 2 == 50000000
#guard monthlyPaymentCap 120000000 150000000 == 10000000
-- If the estimate is lower than the preceding chapter, it binds.
#guard monthlyPaymentCap 120000000 60000000 == 5000000
#guard additionalTwelfthsLawful true true 4 false
#guard !additionalTwelfthsLawful true true 5 false && additionalTwelfthsLawful true true 5 true
#guard !additionalTwelfthsLawful false true 2 false
#guard beyondChapterLawful true 900000000 1000000000 950000000
#guard !beyondChapterLawful true 960000000 1000000000 950000000

/-! ## Arts. 16, 17 and 99(4) -/

#guard balanced 100 100 && !balanced 100 99
#guard equilibriumRespected 5000000000 4000000000 900000000 100000000 false
#guard !equilibriumRespected 5000000000 4000000000 900000000 100000000 true
#guard !equilibriumRespected 5000000000 4000000000 900000000 99999999 false

-- Revenue EUR 52 million, payments EUR 47 million, carry-overs EUR 3 million, EUR 0.2 million
-- of earlier carry-overs cancelled, exchange loss EUR 10 000: result EUR 2.19 million.
def year2026 : ResultInputs := ⟨5200000000, 4700000000, 300000000, 20000000, 0, -1000000⟩
#guard year2026.result == 219000000
-- Contribution paid EUR 40 million: the whole result is repaid.
#guard allocate year2026.result 4000000000 == ⟨219000000, 0, 0⟩
-- A mostly fee-financed body with EUR 1 million of contribution paid.
#guard allocate year2026.result 100000000 == ⟨100000000, 119000000, 0⟩
-- Negative result of EUR 0.5 million.
#guard allocate (-50000000) 4000000000 == ⟨0, 0, 50000000⟩
#guard cancelledContribution 4100000000 4000000000 == 100000000
#guard resultEstimateDeadline 2027 == ⟨2027, 1, 31⟩

/-! ## Arts. 20 and 22 -/

#guard AssignedRevenue.feesAndCharges.external && !AssignedRevenue.insurance.external
#guard AssignedRevenue.buildings.carryOver == .internalAssigned true
#guard AssignedRevenue.repayments.carryOver == .internalAssigned false
#guard AssignedRevenue.internationalOrganisation.carryOver == .externalAssigned
-- Bequest of a building worth EUR 600 000 with EUR 90 000 of yearly upkeep (15 %).
#guard donationNeedsAuthorisation 60000000 9000000
#guard !donationNeedsAuthorisation 60000000 6000000
#guard !donationNeedsAuthorisation 4999999 4000000
-- Request on Thursday 30 April 2026: decision due by Tuesday 30 June 2026.
#guard Date.ofDays (donationDecisionDeadline [] ⟨2026, 4, 30⟩) == ⟨2026, 6, 30⟩
#guard !donationAccepted [] 60000000 9000000 ⟨2026, 4, 30⟩ (some (⟨2026, 6, 15⟩, false))
#guard donationAccepted [] 60000000 9000000 ⟨2026, 4, 30⟩ (some (⟨2026, 7, 2⟩, false))
#guard donationAccepted [] 60000000 9000000 ⟨2026, 4, 30⟩ none

/-! ## Arts. 26, 34 and 38 -/

-- Title 1 line of EUR 2 million: EUR 150 000 already moved, EUR 50 000 more is the limit.
#guard directorMayTransfer .betweenTitles 200000000 15000000 5000000
#guard !directorMayTransfer .betweenTitles 200000000 15000000 5000001
#guard directorMayTransfer .betweenChapters 200000000 150000000 50000000
-- Proposal on Friday 20 November 2026: the board may oppose until Friday 4 December 2026.
#guard Date.ofDays (oppositionDeadline [] ⟨2026, 11, 20⟩) == ⟨2026, 12, 4⟩
#guard !proposedTransferAdopted [] ⟨2026, 11, 20⟩ (some ⟨2026, 12, 4⟩)
#guard proposedTransferAdopted [] ⟨2026, 11, 20⟩ (some ⟨2026, 12, 7⟩)
#guard proposedTransferAdopted [] ⟨2026, 11, 20⟩ none
#guard !needsAmendingBudget true false && needsAmendingBudget false false
-- 120 posts: up to 12 may be modified by the board.
#guard appointmentAllowed 120 119 && !appointmentAllowed 120 120
#guard planModificationLawful 120 12 false true true true
#guard !planModificationLawful 120 13 false true true true
#guard !planModificationLawful 120 5 false true true false

/-! ## Art. 31 -/

-- Budget adopted on Friday 18 December 2026.
#guard Date.ofDays (ojSummaryDeadline [] ⟨2026, 12, 18⟩) == ⟨2027, 3, 18⟩
#guard Date.ofDays (websiteDeadline [] ⟨2026, 12, 18⟩) == ⟨2027, 1, 15⟩
#guard recipientsDeadline 2026 == ⟨2027, 6, 30⟩

/-! ## Arts. 32 and 33: the procedure for the 2028 budget -/

#guard draftSPDDeadline 2027 == ⟨2027, 1, 31⟩
#guard commissionOpinionDeadline 2027 == ⟨2027, 7, 1⟩
#guard multiannualYears 2027 == [2028, 2029, 2030]

def proc2028 : Procedure :=
  ⟨2027, ⟨2027, 1, 29⟩, ⟨2027, 6, 30⟩, ⟨2027, 6, 7⟩, ⟨2027, 6, 24⟩,
    ⟨2027, 11, 26⟩⟩
#guard proc2028.lawful && proc2028.definitiveOn == ⟨2027, 11, 26⟩
-- Board adoption before the Commission's draft budget: not regular.
#guard !{ proc2028 with boardAdoption := ⟨2027, 5, 20⟩ }.lawful
#guard !{ proc2028 with draftSent := ⟨2027, 2, 2⟩ }.lawful

/-! ## Arts. 41 to 50: financial actors -/

#guard segregationRespected [.authorisingOfficer, .imprestAdministrator]
#guard !segregationRespected [.authorisingOfficer, .accountingOfficer]
#guard !segregationRespected [.internalAuditor, .authorisingOfficer]
#guard Delegation.lawful ⟨true, false, false⟩ && Delegation.lawful ⟨true, true, true⟩
#guard !Delegation.lawful ⟨true, true, false⟩ && !Delegation.lawful ⟨false, false, false⟩
#guard competentAuthority false .staff == .director
#guard competentAuthority false .director == .managementBoard
#guard competentAuthority true .director == .executiveBoard
#guard competentAuthority true .boardMember == .boardWithoutMember
-- Staff 7 initiates, staff 9 verifies; staff 9 reports to staff 7 in the second case.
#guard fourEyes 7 9 (fun _ _ => false)
#guard !fourEyes 7 9 (fun a b => a == 9 && b == 7)
-- Report to the director on Saturday 31 January 2026: one month ends on Saturday
-- 28 February, extended to Monday 2 March 2026.
#guard Date.ofDays (escalationAllowedFrom [] ⟨2026, 1, 31⟩) == ⟨2026, 3, 2⟩
#guard accountingDuties.length == 6
#guard AccountingOfficer.lawful (.own true true) && !AccountingOfficer.lawful (.own false true)
#guard AccountingOfficer.lawful .commission && !AccountingOfficer.lawful (.shared false)
#guard Date.ofDays (trialBalanceDeadline [] ⟨2026, 9, 15⟩) == ⟨2026, 10, 15⟩

/-! ## Art. 47 -/

-- Discharge for 2025 given on 6 May 2027: documents kept until 6 May 2032.
#guard retentionEnd ⟨2027, 5, 6⟩ none == ⟨2032, 5, 6⟩
#guard retentionEnd ⟨2027, 5, 6⟩ (some 2029) == ⟨2032, 5, 6⟩
-- A grant still under audit, closed in 2033: kept until 31 December 2034.
#guard retentionEnd ⟨2027, 5, 6⟩ (some 2033) == ⟨2034, 12, 31⟩

/-! ## Arts. 48 and 97 to 103: accounts of 2026 -/

#guard Step.deadline 2026 .provisionalAccounts == ⟨2027, 3, 1⟩
#guard Step.deadline 2026 .managementReport == ⟨2027, 3, 31⟩
#guard Step.deadline 2026 .courtObservations == ⟨2027, 6, 1⟩
#guard Step.deadline 2026 .consolidationInformation == ⟨2027, 6, 15⟩
#guard Step.deadline 2026 .finalAccounts == ⟨2027, 7, 1⟩
#guard Step.deadline 2026 .activityReport == ⟨2027, 7, 1⟩
#guard Step.deadline 2026 .replyToCourt == ⟨2027, 9, 30⟩
#guard Step.deadline 2026 .ojLink == ⟨2027, 11, 15⟩
#guard Step.inTime .provisionalAccounts 2026 ⟨2027, 2, 26⟩
#guard !Step.inTime .finalAccounts 2026 ⟨2027, 7, 2⟩
#guard accountsTimeline.length == 7

/-! ## Arts. 104 and 105: discharge for 2026 -/

#guard courtSpecificReport false && !courtSpecificReport true
#guard dischargeLimit 2026 none == ⟨2028, 5, 15⟩
#guard dischargeInTime 2026 none ⟨2028, 5, 10⟩ && !dischargeInTime 2026 none ⟨2028, 5, 15⟩
#guard dischargeInTime 2026 (some ⟨2028, 6, 30⟩) ⟨2028, 6, 20⟩
#guard Discharge.regular ⟨2026, ⟨2028, 2, 15⟩, ⟨2028, 5, 10⟩, none⟩
-- Parliament before the Council recommendation: not regular.
#guard !Discharge.regular ⟨2026, ⟨2028, 5, 12⟩, ⟨2028, 5, 10⟩, none⟩
-- Postponed to October 2028: late.
#guard !Discharge.regular ⟨2026, ⟨2028, 2, 15⟩, ⟨2028, 10, 23⟩, none⟩

/-! ## Arts. 78 to 80: internal audit -/

#guard internalAuditorLawful true [.internalAuditor]
#guard !internalAuditorLawful false [.internalAuditor]
#guard !internalAuditorLawful true [.internalAuditor, .authorisingOfficer]
#guard additionalReport false true && !additionalReport false false
#guard !auditReportPublic false
#guard sharedCapabilityAllowed true false true && !sharedCapabilityAllowed true false false
#guard !sharedCapabilityAllowed false false true

end EuLaw.Budget.FrameworkFinancialRegulationTests
