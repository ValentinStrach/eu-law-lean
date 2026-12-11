import EuLawLean.Trade.TradeBarriers

/-!
# Tests for the Trade Barriers Regulation 2015/1843

Worked cases for Arts. 2 to 6, 9, 10, 12, 13, 17 and 18. Dates are computed with Regulation
1182/71; no public holidays are listed unless stated.
-/

namespace EuLaw.Trade.TradeBarriersTests

open EuLaw.Time EuLaw.Institutions EuLaw.Institutions.Comitology EuLaw.Trade.TradeBarriers

-- Art. 2(1)(a): a third-country export ban prohibited outright by GATT Article XI.
def exportBan : Practice :=
  { byThirdCountry := true, rules := .wto, prohibitedOutright := true,
    rightToSeekElimination := false }
#guard exportBan.isObstacle
-- Art. 2(1)(a): a non-violation situation under a free trade agreement (right to seek
-- elimination of the effect only) is also an obstacle.
def ftaNonViolation : Practice :=
  { byThirdCountry := true, rules := .otherUnionAgreement, prohibitedOutright := false,
    rightToSeekElimination := true }
#guard ftaNonViolation.isObstacle
-- Art. 2(1)(a): a practice with no rule giving a right of action is not an obstacle.
def noRule : Practice := { exportBan with rules := .none }
#guard !noRule.isObstacle
-- Art. 2(1)(a): a measure of a Member State is not an obstacle under this Regulation.
def memberStateMeasure : Practice := { exportBan with byThirdCountry := false }
#guard !memberStateMeasure.isObstacle

-- Art. 2(1)(d): the complainant suffers, but no material impact on the Union economy, a region
-- or a sector: no adverse trade effects.
def onlyComplainant : EffectFacts :=
  { actual := true, threatened := false, clearlyForeseeable := false, causedByObstacle := true,
    materialImpactOnUnion := false, complainantSuffers := true }
#guard !onlyComplainant.adverseTradeEffects
#guard onlyComplainant.injury
-- Art. 11(4): a clearly foreseeable threat with a material impact on a sector suffices.
def sectorThreat : EffectFacts :=
  { actual := false, threatened := true, clearlyForeseeable := true, causedByObstacle := true,
    materialImpactOnUnion := true, complainantSuffers := false }
#guard sectorThreat.adverseTradeEffects
-- Art. 11(3): injury caused by other factors is not attributed to the obstacle.
def otherCauses : EffectFacts := { sectorThreat with causedByObstacle := false }
#guard !otherCauses.injury

-- Art. 2(1)(e)(ii): a regional industry in particular circumstances, effect concentrated.
def regional : IndustryGroup :=
  { allWithLink := false, link := .identicalOrSimilar, majorProportion := false,
    regionalMajorProportion := true, effectConcentrated := true, particularCircumstances := true }
#guard regional.isUnionIndustry
def regionalDiffuse : IndustryGroup := { regional with effectConcentrated := false }
#guard !regionalDiffuse.isUnionIndustry
-- Art. 2(1)(e)(i): all Union processors of the product form the Union industry.
def processors : IndustryGroup := { regionalDiffuse with allWithLink := true, link := .consumerOrProcessor }
#guard processors.isUnionIndustry

-- Art. 2(1)(f): a company formed under Irish law with its principal place of business in the
-- Union but registered office abroad is a Union enterprise.
def irishCo : Enterprise :=
  { formedUnderMemberStateLaw := true, registeredOfficeInUnion := false,
    centralAdministrationInUnion := false, principalPlaceInUnion := true,
    directlyConcerned := true }
#guard irishCo.isUnionEnterprise
-- Art. 2(1)(f): a company formed under third-country law is not, even with an office in the Union.
def foreignCo : Enterprise :=
  { irishCo with formedUnderMemberStateLaw := false, registeredOfficeInUnion := true }
#guard !foreignCo.isUnionEnterprise

-- Art. 3: an industry association without legal personality, Union market, written complaint.
def industryComplaint : Complaint :=
  { effect := .injury, lodger := .association false, onBehalf := true, market := .union,
    written := true, evidenceObstacle := true, evidenceEffect := true }
#guard industryComplaint.admissible
#guard industryComplaint.sufficientEvidence
-- Art. 3(1): an injury complaint about a third-country market is not admissible under Art. 3.
def wrongMarket : Complaint := { industryComplaint with market := .thirdCountry }
#guard !wrongMarket.admissible
-- Art. 4(1): a Union enterprise complaining of adverse trade effects on a third-country market.
def enterpriseComplaint : Complaint :=
  { effect := .adverseTradeEffects, lodger := .unionEnterprise, onBehalf := true,
    market := .thirdCountry, written := true, evidenceObstacle := true, evidenceEffect := false }
#guard enterpriseComplaint.admissible
#guard !enterpriseComplaint.sufficientEvidence
#guard mustInformOfInsufficiency enterpriseComplaint.sufficientEvidence
-- Art. 4(1): a natural person cannot lodge an Art. 4 complaint.
def personComplaint : Complaint := { enterpriseComplaint with lodger := .naturalPerson }
#guard !personComplaint.admissible
-- Art. 3(1), 4(1): oral complaints are not admissible.
def oral : Complaint := { industryComplaint with written := false }
#guard !oral.admissible

-- Art. 9(1): initiation needs sufficient evidence and the Union interest.
#guard initiationDecision true true = .initiate
#guard initiationDecision true false = .reject
-- Art. 5(2): withdrawal, termination not against the Union interest: may terminate.
#guard mayTerminateOnWithdrawal true false
#guard !mayTerminateOnWithdrawal true true

-- Art. 5(4): complaint lodged on Monday 1 June 2026: decision by Thursday 16 July 2026.
#guard Date.ofDays (decisionDeadline [] ⟨2026, 6, 1⟩) = ⟨2026, 7, 16⟩
-- Art. 5(4): suspended for 30 days at the complainant's request: day 75 is Saturday
-- 15 August 2026, so the period ends on Monday 17 August 2026 (Reg 1182/71 Art. 3(4)).
#guard Date.ofDays (decisionDeadline [] ⟨2026, 6, 1⟩ 30) = ⟨2026, 8, 17⟩
-- Art. 5(4) with a holiday on 16 July 2026: the period ends on Friday 17 July 2026.
#guard Date.ofDays (decisionDeadline [⟨2026, 7, 16⟩] ⟨2026, 6, 1⟩) = ⟨2026, 7, 17⟩
-- Comparison with Art. 5(1) and 5(9) of Regulation 2016/1036: the same complaint delivered on
-- 1 June 2026 under the anti-dumping rules is deemed lodged on 2 June, so the deadline is
-- Friday 17 July 2026, one day later.
#guard Date.ofDays (Timeline.initiationDeadline [] ⟨2026, 6, 1⟩) = ⟨2026, 7, 17⟩
-- Art. 6(5): a Member State request of Wednesday 18 November 2026: 45 days end on Saturday
-- 2 January 2027; with 1 January 2027 a holiday, the period ends on Monday 4 January 2027.
#guard Date.ofDays (decisionDeadline [⟨2027, 1, 1⟩] ⟨2026, 11, 18⟩) = ⟨2027, 1, 4⟩

-- Art. 9(8): announcement on Friday 15 January 2027: report by Tuesday 15 June 2027; extended to
-- seven months: Sunday 15 August 2027, so Monday 16 August 2027.
#guard Date.ofDays (reportDeadline [] ⟨2027, 1, 15⟩) = ⟨2027, 6, 15⟩
#guard Date.ofDays (reportDeadline [] ⟨2027, 1, 15⟩ true) = ⟨2027, 8, 16⟩
-- Art. 9(8) with Reg 1182/71 Art. 3(2)(c): announcement on 31 January 2027, five months end on
-- the last day of June, Wednesday 30 June 2027.
#guard Date.ofDays (reportDeadline [] ⟨2027, 1, 31⟩) = ⟨2027, 6, 30⟩

-- Art. 9(4): an exporter may inspect relevant non-confidential information used in the
-- examination, on a reasoned written request; an internal Commission note is excluded.
def usedSubmission : FileItem :=
  { internal := false, relevant := true, confidential := false, usedInExamination := true }
#guard mayInspect .exporter usedSubmission true
#guard !mayInspect .exporter usedSubmission false
#guard !mayInspect .other usedSubmission true
def internalNote : FileItem := { usedSubmission with internal := true }
#guard !mayInspect .complainant internalNote true
-- Art. 9(5): hearing compulsory only on a timely written request by a party primarily concerned.
#guard mustHear true true
#guard !mustHear false true

-- Art. 10: confidential cost data may not be revealed without permission; with permission it may.
def costData : Information := { significantlyAdverse := true, providedInConfidence := true }
#guard !mayReveal costData false
#guard mayReveal costData true
-- Art. 10(2): a request with reasons and a statement why no summary is possible is well formed.
def noSummary : ConfidentialityRequest :=
  { reasons := true, nonConfidentialSummary := false, notSummarisableStatement := true }
#guard noSummary.wellFormed
def bareRequest : ConfidentialityRequest := { noSummary with notSummarisableStatement := false }
#guard !bareRequest.wellFormed
-- Art. 10(4): unwarranted request, supplier refuses publication and summary: disregard.
#guard mayDisregard false false false
#guard !mayDisregard false false true

-- Art. 7 and 12 with Reg 182/2011: all 27 Member States vote against the draft decision.
def allAgainst : Ballot := ballot2026 (fun _ => .against)
#guard examinationOpinion true allAgainst = .negative
-- Art. 12(1), 7(3): the termination cannot be adopted.
#guard committeeOutcome .terminate {} allAgainst = .cannotAdopt
-- Art. 12(2), 7(2): a suspension can still be adopted (advisory procedure).
#guard committeeOutcome .suspendSatisfactory {} allAgainst = .mayAdopt
-- Art. 12(3): an agreement is the most appropriate means: suspension compulsory.
def agreementCase : Findings :=
  { actionRequired := true, satisfactoryMeasures := false, agreementMostAppropriate := true }
#guard Closure.required agreementCase .suspendForAgreement
#guard !Closure.permitted agreementCase .terminate
-- Art. 12(1): nothing required by the Union interest, no other ground: termination.
def noInterest : Findings :=
  { actionRequired := false, satisfactoryMeasures := false, agreementMostAppropriate := false }
#guard Closure.required noInterest .terminate
-- Art. 12(2) third subparagraph: the third country rescinded its measures, new facts justify
-- action.
#guard mayActAfterSuspension true false false true

-- Art. 13: WTO dispute ended, Union authorised to suspend concessions, measures in accordance
-- with the DSB recommendation.
def wtoRetaliation : MeasureCase :=
  { examined := true, examinationNotRequired := false, actionNecessary := true,
    priorProcedureRequired := true, priorProcedureTerminated := true,
    authorisationRequested := true, inAccordanceWithRecommendation := true, compatible := true }
#guard wtoRetaliation.mayAdopt
-- Art. 13(2): the panel procedure is still running.
def panelPending : MeasureCase := { wtoRetaliation with priorProcedureTerminated := false }
#guard !panelPending.mayAdopt
-- Art. 13(2): retaliation beyond the DSB authorisation.
def beyondAuthorisation : MeasureCase :=
  { wtoRetaliation with inAccordanceWithRecommendation := false }
#guard !beyondAuthorisation.mayAdopt
#guard Measure.point .raiseDuties = 'b'

-- Art. 14: the Commission decides on WTO consultations; measures go through Art. 207 TFEU and
-- Regulation 654/2014.
#guard Step.decider .internationalProcedure = .commission
#guard Step.decider .commercialPolicyMeasure = .art207OrReg654

-- Art. 16: a dumping case is covered by Regulation 2016/1036, so this Regulation does not apply.
#guard !applies true

-- Art. 17, 18.
#guard construe .reg3286_94 = .reg2015_1843
#guard inForce = ⟨2015, 11, 5⟩

end EuLaw.Trade.TradeBarriersTests
