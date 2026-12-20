import EuLawLean.Trade.ISDSFinancialResponsibility

/-!
# Regulation (EU) No 912/2014: tests

Hypothetical disputes (no real case is encoded). Time limits are computed without public
holidays (`[]`), so they end on the calendar day or the following Monday.
-/

namespace EuLaw.Trade.ISDSFinancialResponsibilityTests

open EuLaw.Trade.ISDSFinancialResponsibility EuLaw.Institutions EuLaw.Time

/-! ## Art. 1 and Art. 2: scope and definitions -/

/-- A CETA-style agreement concluded on 1 October 2016, in scope. -/
def agreement2016 : Agreement :=
  ⟨true, true, true, ⟨2016, 10, 1⟩⟩

/-- An agreement without investor-to-state dispute settlement is out of scope (Art. 1(1),
Art. 2(a), 2(d)). -/
def agreementNoISDS : Agreement := { agreement2016 with providesISDS := false }

#guard inScope agreement2016 true
#guard !inScope agreement2016 false
#guard !inScope agreementNoISDS true
#guard agreementListPublished true && !agreementListPublished false

/-! ## Art. 3: apportionment -/

/-- Dispute exclusively concerning treatment afforded by a Member State, not required by
Union law. -/
def msDispute : Dispute :=
  ⟨agreement2016, true, false, some .germany, ⟨false, false, false⟩⟩

/-- The same, but the treatment was required by Union law (Art. 3(1)(c)). -/
def requiredDispute : Dispute :=
  { msDispute with msTreatment := ⟨true, false, false⟩ }

/-- Remedial act under Union law, prior act not required by Union law. -/
def remedialDispute : Dispute :=
  { msDispute with msTreatment := ⟨true, true, false⟩ }

/-- Remedial act under Union law, prior act itself required by Union law. -/
def remedialPriorDispute : Dispute :=
  { msDispute with msTreatment := ⟨true, true, true⟩ }

/-- Dispute concerning treatment afforded by the Union institutions. -/
def unionDispute : Dispute :=
  ⟨agreement2016, true, true, none, ⟨false, false, false⟩⟩

-- Art. 3(1)(a), (b), (c) and the second subparagraph.
#guard unionDispute.art3bearer == .union
#guard msDispute.art3bearer == .memberState .germany
#guard requiredDispute.art3bearer == .union
#guard remedialDispute.art3bearer == .memberState .germany
#guard remedialPriorDispute.art3bearer == .union
-- Art. 3(3): acceptance under Art. 12 or settlement under Art. 15.
#guard requiredDispute.financialResponsibility true false false == .memberState .germany
#guard msDispute.financialResponsibility false true false == .memberState .germany
-- Art. 3(4): the Union respondent under Art. 4 bears the responsibility.
#guard msDispute.financialResponsibility false false true == .union
#guard msDispute.financialResponsibility true true true == .union
-- Without overrides, Art. 3(1) decides.
#guard msDispute.financialResponsibility false false false == .memberState .germany
#guard requiredDispute.financialResponsibility false false false == .union

/-! ## Arts. 4 to 9: respondent status -/

-- Notice of intention to initiate arbitration received on Monday 1 June 2026.
def notice2026 : Date := ⟨2026, 6, 1⟩

-- Art. 8(1): 15 working days from Monday 2 March 2026 end on Monday 23 March 2026.
#guard art8infoDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 3, 23⟩ : Date).toDays
-- Art. 9(1): 45 days from Monday 1 June 2026 end on Thursday 16 July 2026.
#guard art9respondentDeadline [] notice2026 == (⟨2026, 7, 16⟩ : Date).toDays

-- Art. 4(1): Union treatment, the Union is the respondent whatever the exceptions.
#guard unionDispute.respondent [] notice2026 none none == .union
-- Art. 9(1): default respondent is the Member State concerned.
#guard msDispute.respondent [] notice2026 none none == .memberState .germany
-- Art. 9(1)(a): a Commission decision on the 45th day (16 July 2026) makes the Union respondent.
#guard msDispute.respondent [] notice2026 (some ⟨2026, 7, 16⟩) none == .union
-- Art. 9(1)(a) counterexample: a decision on 17 July 2026 is too late.
#guard msDispute.respondent [] notice2026 (some ⟨2026, 7, 17⟩) none == .memberState .germany
-- Art. 9(1)(b): a written declination within 45 days makes the Union respondent.
#guard msDispute.respondent [] notice2026 none (some ⟨2026, 7, 16⟩) == .union
#guard msDispute.respondent [] notice2026 none (some ⟨2026, 7, 17⟩) == .memberState .germany
-- Art. 9(2): the circumstances.
#guard art9_2_circumstance unionDispute
#guard art9_2_circumstance requiredDispute
#guard art9_2_circumstance remedialPriorDispute
#guard !art9_2_circumstance msDispute
#guard !art9_2_circumstance remedialDispute
-- Art. 9(3): the WTO-related claim needs all three conditions.
#guard (WtoRelatedClaim.mk true true true).circumstance
#guard !(WtoRelatedClaim.mk true false true).circumstance
#guard !(WtoRelatedClaim.mk false true true).circumstance

/-! ## Arts. 5 to 12 -/

#guard section2Applies msDispute && !section2Applies unionDispute
#guard cooperationArt6 true true true
#guard !cooperationArt6 true false true
#guard consultationRequestHandled true true true true true
#guard !consultationRequestHandled true true true true false
#guard (MsConduct.mk true true true).compliant
#guard !(MsConduct.mk true false true).compliant
#guard commissionDocumentsProvided true && !commissionDocumentsProvided false
#guard awardNotified true true && !awardNotified false true
#guard (UnionConduct.mk true true true true true).compliant
#guard !(UnionConduct.mk true true true true false).compliant
#guard developmentsReported true && !developmentsReported false
#guard (Art12Acceptance.mk true true true).arranged
#guard !(Art12Acceptance.mk true true false).arranged
#guard !(Art12Acceptance.mk false true true).arranged

/-! ## Arts. 13 to 16: settlements -/

-- Art. 22: the procedures.
#guard procedureArt9_2 == .advisory
#guard procedureArt15_3 == .advisory
#guard procedureArt9_3 == .examination
#guard procedureArt13_1 == .examination
#guard procedureArt14_8 == .examination
#guard procedureArt16_3 == .examination
-- Art. 13(1).
#guard unionSettlementApprovable true true
#guard !unionSettlementApprovable true false
#guard !unionSettlementApprovable false true
-- Art. 13(2).
#guard nonMonetaryActionProceduresApply false true
#guard nonMonetaryActionProceduresApply true true
#guard !nonMonetaryActionProceduresApply true false
-- Art. 14(3), 14(6), 14(7).
#guard onlyMsMaySettleArt14_3 true false
#guard !onlyMsMaySettleArt14_3 true true
#guard !onlyMsMaySettleArt14_3 false false
#guard commissionMaySettleArt14_6 true false
#guard commissionMaySettleArt14_6 false true
#guard !commissionMaySettleArt14_6 false false
#guard settlementTermsMonetaryOnly false
#guard !settlementTermsMonetaryOnly true
-- Art. 15(1) conditions and Art. 15(3) deemed acceptance.
#guard art15conditions true true true
#guard !art15conditions false true true
#guard !art15conditions true false true
#guard !art15conditions true true false
-- 90 days from Monday 5 January 2026 end on Monday 6 April 2026 (5 April is a Sunday).
#guard art15deadline [] ⟨2026, 1, 5⟩ == (⟨2026, 4, 6⟩ : Date).toDays
#guard art15deemedAccepted [] ⟨2026, 1, 5⟩ none
#guard !art15deemedAccepted [] ⟨2026, 1, 5⟩ (some ⟨2026, 4, 6⟩)
#guard art15deemedAccepted [] ⟨2026, 1, 5⟩ (some ⟨2026, 4, 7⟩)
-- Art. 16.
#guard art16consultedAndArranged true true
#guard !art16consultedAndArranged true false

/-! ## Arts. 17 to 21: payment -/

#guard chapterVApplies true && !chapterVApplies false
-- Art. 18(1): the Union pays the award by default; the Member State pays after Art. 12.
#guard awardPayer (some .france) false == .union
#guard awardPayer (some .france) true == .memberState .france
#guard awardPayer none false == .union
-- Art. 18(2).
#guard settlementPaidInTime 100 100
#guard !settlementPaidInTime 101 100
-- Art. 19 clocks: request received Monday 2 February 2026.
#guard art19decisionDeadline [] ⟨2026, 2, 2⟩ == (⟨2026, 5, 4⟩ : Date).toDays
-- Decision in force Monday 4 May 2026: objection by Monday 6 July, compensation by 4 November.
#guard art19objectionDeadline [] ⟨2026, 5, 4⟩ == (⟨2026, 7, 6⟩ : Date).toDays
#guard art19compensationDeadline [] ⟨2026, 5, 4⟩ == (⟨2026, 11, 4⟩ : Date).toDays
-- Objection received Monday 6 July 2026: reimbursement decision by 6 January 2027.
#guard art19reimbursementDecisionDeadline [] ⟨2026, 7, 6⟩ == (⟨2027, 1, 6⟩ : Date).toDays
-- Art. 19(4): the objection deadline never falls after the compensation deadline.
example : art19objectionDeadline [] ⟨2026, 5, 4⟩ ≤ art19compensationDeadline [] ⟨2026, 5, 4⟩ :=
  art19_objection_le_compensation [] ⟨2026, 5, 4⟩ (by decide)
#guard art19decisionPublished true && !art19decisionPublished false
-- Art. 20.
#guard advanceProportionate 5000 5000
#guard !advanceProportionate 5001 5000
#guard transferredBackWithInterest 5000 137 == 5137
#guard 5000 ≤ transferredBackWithInterest 5000 137
-- Art. 21.
#guard isInternalAssignedRevenue 1
#guard !isInternalAssignedRevenue 0
#guard assignedRevenueUse true false
#guard assignedRevenueUse false true
#guard !assignedRevenueUse false false

/-! ## Arts. 22 to 25 -/

#guard committeeName == "Committee for Investment Agreements"
-- Art. 23(1): first report by 18 September 2019, then every three years.
#guard reportDeadline 0 == ⟨2019, 9, 18⟩
#guard reportDeadline 1 == ⟨2022, 9, 18⟩
#guard reportDeadline 2 == ⟨2025, 9, 18⟩
#guard annualListSubmitted true && !annualListSubmitted false
example : reportDeadline 0 ≤ reportDeadline 2 := reportDeadline_mono (by decide)
-- Art. 25: publication 28 August 2014, entry into force 17 September 2014.
#guard published == ⟨2014, 8, 28⟩
#guard inForce == ⟨2014, 9, 17⟩
#guard inForce.toDays == published.toDays + 20
-- Art. 24: the transitional date is the entry-into-force date.
#guard transitionalDate == inForce
-- Old agreement (concluded 1 March 2014): claim and treatment must both be after 17 September 2014.
#guard art24Applies ⟨2014, 3, 1⟩ ⟨2014, 9, 18⟩ ⟨2014, 10, 1⟩
#guard !art24Applies ⟨2014, 3, 1⟩ ⟨2014, 9, 17⟩ ⟨2014, 10, 1⟩
#guard !art24Applies ⟨2014, 3, 1⟩ ⟨2014, 9, 18⟩ ⟨2014, 9, 17⟩
#guard !art24Applies ⟨2014, 3, 1⟩ ⟨2014, 9, 18⟩ ⟨2014, 8, 1⟩
-- New agreement (concluded 17 September 2014 itself): applies in full.
#guard art24Applies ⟨2014, 9, 17⟩ ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩
#guard art24Applies ⟨2016, 10, 1⟩ ⟨2020, 5, 5⟩ ⟨2020, 6, 6⟩

end EuLaw.Trade.ISDSFinancialResponsibilityTests
