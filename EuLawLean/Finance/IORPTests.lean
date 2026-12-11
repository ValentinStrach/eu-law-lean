import EuLawLean.Finance.IORP

/-!
# Tests for the IORP II module (Directive (EU) 2016/2341, consolidated 17 January 2025)

Realistic cases: scope of a funded industry-wide pension fund and of book-reserve and
pay-as-you-go arrangements, small IORPs around the 15 and 100 member thresholds, a cross-border
notification, a cross-border transfer with its approvals and deadlines, funding and recovery
plans, the solvency margin of an IORP that guarantees benefits itself, the sponsor investment
limits, key functions and the Pension Benefit Statement.
-/

namespace EuLaw.Finance.IORP.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Finance.IORP
open EuLaw.Finance.SolvencyII (eur)

/-! ## Dates (Arts. 63a, 64 to 66) -/

#guard entryIntoForceDate == ⟨2017, 1, 12⟩
#guard regimeOn ⟨2018, 12, 31⟩ == .dir2003_41
#guard regimeOn ⟨2019, 1, 13⟩ == .dir2016_2341
#guard regimeOn ⟨2026, 12, 11⟩ == .dir2016_2341
-- Annual report published on 10 January 2030: submitted to ESAP; Art. 31 information is not.
#guard esapSubmissionRequired ⟨2030, 1, 10⟩ 29
#guard !esapSubmissionRequired ⟨2030, 1, 10⟩ 31
#guard !esapSubmissionRequired ⟨2030, 1, 9⟩ 30

/-! ## Scope (Arts. 2 to 5) -/

/-- Test fixture: a funded industry-wide pension fund (Art. 6(1)). -/
def fund : Institution := ⟨true, true, true, true⟩
/-- Test fixture: no exclusion (Art. 2(2)). -/
def noFacts : ScopeFacts := ⟨false, false, false, false, false, false⟩
/-- Test fixture: a company's book-reserve pension promise (Art. 2(2)(e)). -/
def bookReserveFacts : ScopeFacts := ⟨false, false, false, false, false, true⟩
/-- Test fixture: no legal rights and assets redeemable by the sponsor (Art. 2(2)(d)). -/
def redeemableFacts : ScopeFacts := ⟨false, false, false, true, true, false⟩
/-- Test fixture: an unfunded arrangement (Art. 6(1)). -/
def unfunded : Institution := ⟨false, true, true, true⟩

#guard inScope fund noFacts
#guard !inScope fund bookReserveFacts
#guard !inScope fund redeemableFacts
#guard !inScope unfunded noFacts
-- Art. 3: an IORP also running a compulsory first-pillar scheme.
#guard lineCovered fund noFacts .nonCompulsoryOccupational
#guard !lineCovered fund noFacts .compulsorySocialSecurity
#guard !ringFenceTransferAllowed .compulsorySocialSecurity .nonCompulsoryOccupational

-- Art. 4: life insurer's occupational business.
#guard art4Applicable 19 none
#guard art4Applicable 23 (some 2)
#guard !art4Applicable 23 (some 3)
#guard !art4Applicable 15 none
#guard !art4Applicable 59 none
#guard art4SolvencyIIDisapplied 132 none
#guard art4SolvencyIIDisapplied 185 (some 7)
#guard !art4SolvencyIIDisapplied 185 (some 6)
#guard !art4SolvencyIIDisapplied 100 none

/-- Test fixture: a Member State disapplying everything it may to small IORPs (Art. 5). -/
def exempt : SmallIORPRegime := ⟨fun _ _ => true, false⟩
/-- Test fixture: the same, with the IORP opting in (Art. 5). -/
def optedIn : SmallIORPRegime := ⟨fun _ _ => true, true⟩

#guard isSmall 99
#guard !isSmall 100
#guard !applies 99 exempt 13 none
#guard applies 100 exempt 13 none
#guard applies 16 exempt 19 (some 1)
#guard !applies 15 exempt 19 (some 1)
#guard applies 16 exempt 21 (some 2)
#guard !applies 16 exempt 21 (some 3)
#guard applies 5 exempt 33 none
#guard applies 50 optedIn 13 none
#guard !crossBorderOpen 50 exempt false
#guard crossBorderOpen 50 optedIn false
#guard statutoryOptional 8 && statutoryOptional 19 && statutoryOptional 34
#guard !statutoryOptional 9

/-! ## Cross-border activity (Art. 11) -/

/-- Test fixture: a Belgian IORP notifying a Dutch sponsored scheme (Art. 11(3)). -/
def notice : Notification := ⟨[3], true, true⟩

#guard notice.complete
#guard !(Notification.complete ⟨[], true, true⟩)
-- All information received on Monday 2 March 2026: three months end on Tuesday 2 June.
#guard homeAuthorityDeadline [] ⟨2026, 3, 2⟩ == ⟨2026, 6, 2⟩
#guard homeDecision true true false == .reasonedRefusal
#guard homeDecision true true true == .communicate
-- Host authority receives on Friday 10 April 2026: six weeks end on Friday 22 May.
#guard hostAuthorityDeadline [] ⟨2026, 4, 10⟩ == ⟨2026, 5, 22⟩
#guard earliestStart [] ⟨2026, 4, 10⟩ (some ⟨2026, 5, 15⟩) == ⟨2026, 5, 15⟩
#guard earliestStart [] ⟨2026, 4, 10⟩ none == ⟨2026, 5, 23⟩
#guard earliestStart [] ⟨2026, 4, 10⟩ (some ⟨2026, 6, 1⟩) == ⟨2026, 5, 23⟩
-- Received on Thursday 13 November 2025: six weeks end on Christmas, moved to Monday 29 December.
#guard hostAuthorityDeadline christmas2025 ⟨2025, 11, 13⟩ == ⟨2025, 12, 29⟩

/-- Test fixture: authorised, communicated, no host reply (Art. 11). -/
def silentHost : CrossBorderCase := ⟨true, .communicate, ⟨2026, 4, 10⟩, none⟩

#guard !mayOperateCrossBorder [] silentHost ⟨2026, 5, 20⟩
#guard mayOperateCrossBorder [] silentHost ⟨2026, 5, 25⟩
#guard hostMayAct true true true
#guard !hostMayAct true true false

/-! ## Cross-border transfers (Art. 12) -/

/-- Test fixture: 700 of 1 200 members and 160 of 300 beneficiaries in favour (Art. 12(3)). -/
def vote : TransferApproval := ⟨1200, 700, 300, 160, false, false, true, true⟩
/-- Test fixture: only 150 of 300 beneficiaries in favour (Art. 12(3)). -/
def tiedVote : TransferApproval := ⟨1200, 700, 300, 150, false, false, true, true⟩
/-- Test fixture: active members only, no beneficiaries concerned (Art. 12(3)). -/
def activeOnly : TransferApproval := ⟨500, 300, 0, 0, false, false, false, false⟩
/-- Test fixture: approval through representatives, sponsor refuses (Art. 12(3)). -/
def repsNoSponsor : TransferApproval := ⟨1200, 0, 300, 0, true, true, true, false⟩
/-- Test fixture: a two-thirds national majority rule (Art. 12(3)(a)). -/
def twoThirds : MajorityRule := fun yes total => decide (2 * total ≤ 3 * yes)

#guard transferApproved simpleMajority vote
#guard !transferApproved simpleMajority tiedVote
#guard !transferApproved twoThirds vote
#guard transferApproved simpleMajority activeOnly
#guard !transferApproved simpleMajority repsNoSponsor

/-- Test fixture: a complete application (Art. 12(5)). -/
def application : TransferApplication := ⟨true, true, true, true, true, true, true⟩
/-- Test fixture: a receiving IORP funded at 98 % (Art. 12(7)). -/
def underfundedReceiver : ReceivingAssessment := ⟨true, true, ⟨98, 100⟩, true⟩
/-- Test fixture: a receiving IORP funded at 105 % (Art. 12(7)). -/
def soundReceiver : ReceivingAssessment := ⟨true, true, ⟨105, 100⟩, true⟩
/-- Test fixture: a full transfer preserving entitlements (Art. 12(8)). -/
def fullTransfer : TransferringAssessment := ⟨false, false, [1000, 2000], [1000, 2100], true⟩

#guard application.complete
#guard !receivingOk application true underfundedReceiver
#guard receivingOk application false underfundedReceiver
#guard receivingOk application true soundReceiver
#guard entitlementsPreserved [100, 200] [100, 210]
#guard !entitlementsPreserved [100, 200] [99, 250]
#guard transferringOk fullTransfer
#guard transferAuthorisable simpleMajority vote false application true soundReceiver fullTransfer
#guard !transferAuthorisable simpleMajority vote true application true soundReceiver fullTransfer
-- Application received Monday 1 June 2026: decision by Tuesday 1 September.
#guard transferDecisionDeadline [] ⟨2026, 6, 1⟩ == ⟨2026, 9, 1⟩
-- Forwarded promptly (3 June): the eight weeks end on 29 July, before the decision deadline.
#guard assessmentDeadline [] ⟨2026, 6, 3⟩ == ⟨2026, 7, 29⟩
-- Forwarded late (15 July): the eight weeks end on 9 September, after the decision deadline.
#guard assessmentDeadline [] ⟨2026, 7, 15⟩ == ⟨2026, 9, 9⟩
#guard decide (transferDecisionDeadline [] ⟨2026, 6, 1⟩ < assessmentDeadline [] ⟨2026, 7, 15⟩)
-- Decision on Thursday 20 August: notice by 3 September; host requirements, informed on
-- Tuesday 25 August, by 22 September; relay, received Monday 21 September, by 28 September.
#guard decisionNoticeDeadline [] ⟨2026, 8, 20⟩ == ⟨2026, 9, 3⟩
#guard requirementsDeadline [] ⟨2026, 8, 25⟩ == ⟨2026, 9, 22⟩
#guard relayDeadline [] ⟨2026, 9, 21⟩ == ⟨2026, 9, 28⟩
#guard transferStart [] none (some ⟨2026, 9, 21⟩) == some ⟨2026, 9, 29⟩
#guard transferStart [] (some (true, ⟨2026, 8, 24⟩)) none == some ⟨2026, 8, 24⟩
#guard transferStart [] (some (false, ⟨2026, 8, 24⟩)) (some ⟨2026, 9, 21⟩) == none

/-! ## Technical provisions and funding (Arts. 13 and 14) -/

#guard calculationIntervalYears true true == 3
#guard calculationIntervalYears true false == 1
#guard calculationIntervalYears false true == 1

/-- Test fixture: assets EUR 950 million against EUR 1 billion of provisions (Art. 14). -/
def shortfall : FundingPosition := ⟨eur 950000000, eur 1000000000⟩

#guard fundingRatioBp shortfall == 9500
#guard fundingCompliant true false (some ⟨true, true⟩) shortfall
#guard !fundingCompliant true false none shortfall
#guard !fundingCompliant false false (some ⟨true, true⟩) shortfall
#guard !fundingCompliant true true (some ⟨true, true⟩) shortfall

/-! ## Own funds and solvency margin (Arts. 15 to 18) -/

#guard ownFundsRequired ⟨true, false, true, true⟩
#guard !ownFundsRequired ⟨false, false, false, true⟩
#guard actuarialFunctionRequired ⟨true, false, false, true⟩

/-- Test fixture: margin items of an IORP guaranteeing benefits (Art. 16), EUR. -/
def items : MarginItems :=
  ⟨eur 20000000, 0, eur 4000000, eur 1000000, eur 2000000, eur 1000000, eur 20000000,
    eur 500000, eur 10000000, eur 3000000⟩
/-- Test fixture: the same with only 20 % of the capital paid up (Art. 16(4)(c)). -/
def itemsLowPaid : MarginItems :=
  ⟨eur 20000000, 0, eur 4000000, eur 1000000, eur 2000000, eur 1000000, eur 20000000,
    eur 500000, eur 10000000, eur 2000000⟩

-- Required margin EUR 12 million: cap basis 12 million, fixed-term items 3 million, total 6.
#guard hybridEligible items (eur 12000000) == eur 6000000
#guard availableMargin items (eur 12000000) false false == eur 20000000
#guard availableMargin items (eur 12000000) true false == eur 26000000
-- With the authority's agreement: Zillmer 700 000, hidden reserves 500 000, unpaid 3 500 000.
#guard availableMargin items (eur 12000000) true true == eur 30700000
#guard unpaidCapitalEligible itemsLowPaid (eur 12000000) == 0
#guard !subLoanEligible true true 4
#guard subLoanEligible true true 5
#guard subLoanEligible true false 0
#guard mutualPaymentNoticeOk ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩
#guard !mutualPaymentNoticeOk ⟨2026, 3, 15⟩ ⟨2026, 4, 1⟩

/-- Test fixture: EUR 1 billion of provisions, 90 % retained, EUR 2 billion at risk (Art. 17). -/
def life : LifeFigures :=
  ⟨eur 1000000000, eur 900000000, eur 1000000000, eur 2000000000, 0, 0, eur 400000000,
    eur 2000000000⟩
/-- Test fixture: the same with 50 % of the provisions reinsured (Art. 17(2)(a) floor). -/
def lifeReinsured : LifeFigures :=
  ⟨eur 1000000000, eur 500000000, eur 1000000000, eur 2000000000, 0, 0, eur 400000000,
    eur 2000000000⟩

#guard life.mpRatio == 9000
#guard life.carRatio == 5000
-- 4 % x 90 % of 1 billion = 36 million; 0,3 % x 50 % of 2 billion = 3 million.
#guard lifeRequired life == eur 39000000
#guard lifeRequired lifeReinsured == eur 37000000
#guard retentionBp 0 0 8500 == 10000
#guard art17Second ⟨0, 0, 0, 0, eur 100000000, eur 100000000, 1, 1⟩ == eur 250000
/-- Test fixture: linked business (Art. 17(6)). -/
def linked : LinkedFigures := ⟨eur 100000000, eur 50000000, eur 2000000, eur 10000000⟩

#guard linkedRequired 9000 5000 linked == eur 4565000
#guard tontineRequired (eur 10000000) == eur 100000

/-- Test fixture: supplementary insurance, premiums EUR 60 million (Arts. 17(3) and 18). -/
def supp : SupplementaryFigures :=
  ⟨eur 60000000, eur 58000000, eur 120000000, eur 6000000, eur 8000000, eur 9000000,
    eur 8000000, eur 10000000⟩
/-- Test fixture: the same with a preceding requirement of EUR 12 million (Art. 18(5)). -/
def suppHighPrev : SupplementaryFigures :=
  ⟨eur 60000000, eur 58000000, eur 120000000, eur 6000000, eur 8000000, eur 12000000,
    eur 8000000, eur 10000000⟩

-- 18 % of 50 million + 16 % of 10 million = 10,6 million, times 75 % = 7,95 million.
#guard premiumBasis supp == eur 7950000
-- 26 % of 35 million + 23 % of 5 million = 10,25 million, times 75 % = 7 687 500.
#guard claimsBasis supp == eur 7687500
#guard supplementaryRequired supp == eur 7950000
#guard supplementaryRequired suppHighPrev == eur 9600000

/-- Test fixture: traditional business only (Art. 17(1)). -/
def inputs : RequiredInputs := ⟨life, none, 0, 0, ⟨0, 0, 0, 0⟩⟩

#guard requiredMargin inputs == eur 39000000
#guard solvencyMarginMet (eur 40000000) (requiredMargin inputs)
#guard !solvencyMarginMet (eur 38000000) (requiredMargin inputs)

/-! ## Investment rules (Art. 19) -/

/-- Test fixture: EUR 1 billion, 4 % in the sponsor, 9 % in its group (Art. 19(1)(g)). -/
def prudent : Portfolio := ⟨eur 1000000000, eur 40000000, eur 90000000, 0, 0⟩
/-- Test fixture: 6 % in the sponsor, a third of it in government bonds (Art. 19(1)(g)). -/
def heavy : Portfolio := ⟨eur 1000000000, eur 60000000, eur 90000000, eur 20000000, eur 20000000⟩

#guard sponsorLimitsOk false false prudent
#guard !sponsorLimitsOk false false heavy
#guard sponsorLimitsOk false true heavy
#guard sponsorLimitsOk true false heavy
#guard !equityCapLawful 6000 false false
#guard equityCapLawful 6000 true true
#guard !equityCapLawful 3000 true true
#guard !currencyCapLawful 2500
#guard currencyCapLawful 3000
#guard borrowingAllowed true true true
#guard !borrowingAllowed true true false
#guard !hostInvestmentRulesAllowed

/-! ## Governance (Arts. 21 to 31, 48) -/

#guard !effectiveRunnersOk 1 false
#guard effectiveRunnersOk 1 true
#guard effectiveRunnersOk 2 false
#guard !effectiveRunnersOk 0 true
#guard reviewDue ⟨2024, 3, 31⟩ == ⟨2027, 3, 31⟩
-- Significant change on 1 February 2026, "without delay" read as 30 days.
#guard ownRiskAssessmentDue ⟨2025, 6, 30⟩ (some ⟨2026, 2, 1⟩) 30 == ⟨2026, 3, 3⟩
#guard ownRiskAssessmentDue ⟨2025, 6, 30⟩ none 30 == ⟨2028, 6, 30⟩
#guard documentTimely [] ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩
#guard !documentTimely [] ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩
#guard allocationOk false [⟨.riskManagement, 1⟩, ⟨.internalAudit, 2⟩]
#guard !allocationOk true [⟨.riskManagement, 1⟩, ⟨.internalAudit, 2⟩]
#guard !sponsorSeparationOk true true false
#guard sponsorSeparationOk true true true
#guard mustInformAuthority true false false false true
#guard !mustInformAuthority true true false false true
#guard actuarialHoldersOk [false, true]
#guard !actuarialHoldersOk [false]
#guard riskAreasCovered allRiskAreas allRiskAreas
#guard !riskAreasCovered allRiskAreas [.investment]
#guard !outsourcingNotified true ⟨2026, 1, 10⟩ ⟨2026, 1, 10⟩
#guard outsourcingNotified true ⟨2026, 1, 9⟩ ⟨2026, 1, 10⟩
#guard mayRestrictAssets true shortfall ⟨true, false, true, true⟩ true
#guard !mayRestrictAssets true ⟨eur 105, eur 100⟩ ⟨true, false, true, true⟩ true
#guard mayRestrictAssets true ⟨eur 105, eur 100⟩ ⟨true, false, true, true⟩ false

/-! ## Information (Arts. 36 to 44) -/

/-- Test fixture: a defined benefit scheme running for 12 years (Art. 37). -/
def dbScheme : SchemeFeatures := ⟨false, false, true, false, false, 12⟩
/-- Test fixture: a three-year-old defined contribution scheme (Art. 37). -/
def dcScheme : SchemeFeatures := ⟨true, true, false, true, true, 3⟩

#guard infoArticles .prospective == [41]
#guard (infoArticles .beneficiary).contains 43
#guard performanceYears dbScheme == 5
#guard performanceYears dcScheme == 3
#guard art37Points dbScheme == ['a', 'b', 'c', 'd', 'e', 'f', 'i']
#guard art37Points dcScheme == ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j']
#guard investmentOptionsInfoDue dcScheme
#guard prospectivePerformanceDue dcScheme
#guard !prospectivePerformanceDue dbScheme
#guard Presentation.ok ⟨true, true, true, true, true, true⟩
#guard !Presentation.ok ⟨true, true, true, true, true, false⟩

/-- Test fixture: a complete Pension Benefit Statement with scenarios (Arts. 38 and 39). -/
def statement : PBS :=
  ⟨true, true, true, true, true, true, true, true, true, true, true, 12, 12, true, true⟩
/-- Test fixture: only six months of contributions shown (Art. 39(1)(f)). -/
def shortStatement : PBS :=
  ⟨true, true, true, true, true, true, true, true, true, true, true, 6, 12, true, true⟩
/-- Test fixture: scenario projections without an unfavourable scenario (Art. 39(1)(d)). -/
def noStress : PBS :=
  ⟨true, true, true, true, true, false, true, true, true, false, true, 12, 12, true, true⟩

#guard statement.compliant true
#guard !shortStatement.compliant true
#guard !noStress.compliant false
#guard nextPBSDue ⟨2026, 3, 31⟩ == ⟨2027, 3, 31⟩
#guard nextPBSDue ⟨2024, 2, 29⟩ == ⟨2025, 2, 28⟩
#guard prospectiveInfoTimely false ⟨2026, 1, 10⟩ ⟨2026, 1, 15⟩ 0
#guard !prospectiveInfoTimely false ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ 0
#guard prospectiveInfoTimely true ⟨2026, 2, 10⟩ ⟨2026, 1, 15⟩ 30
-- Reduction decided 1 June 2026, beneficiaries told 3 June: not before 3 September.
#guard earliestReduction ⟨2026, 6, 3⟩ == ⟨2026, 9, 3⟩
#guard !reductionNoticeOk ⟨2026, 6, 1⟩ ⟨2026, 6, 3⟩ ⟨2026, 9, 1⟩ 5
#guard reductionNoticeOk ⟨2026, 6, 1⟩ ⟨2026, 6, 3⟩ ⟨2026, 10, 1⟩ 5
#guard providedOnRequest .beneficiary .annualAccounts
#guard !providedOnRequest .prospective .investmentPrinciples

end EuLaw.Finance.IORP.Tests
