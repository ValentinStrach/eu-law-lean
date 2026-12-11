import EuLawLean.Health.ClinicalTrials

/-!
# Tests: Clinical Trials Regulation (EU) No 536/2014

Illustrative applications and subjects; days are offsets, dates are Gregorian.
-/

namespace EuLaw.Health.ClinicalTrials.Tests

open EuLaw.Time EuLaw.Health EuLaw.Health.ClinicalTrials

-- Art. 2(2)(1), (2), (4): a randomised phase III trial
def phaseIII : Study := { effects := true, assignmentOutsidePractice := true }
-- Art. 2(2)(4): an observational registry of patients treated in normal practice
def registry : Study := { adverseReactions := true }
-- not a clinical study at all (no aim relating to medicinal products)
def survey : Study := { assignmentOutsidePractice := true }

#guard phaseIII.isClinicalTrial && phaseIII.inScope
#guard registry.isNonInterventional && !registry.inScope
#guard !survey.isClinicalStudy && !survey.inScope

-- Art. 2(2)(3): two authorised products compared within their marketing authorisations
def headToHead : TrialDesign := ⟨[{}, {}], true⟩
-- Art. 2(2)(3)(b)(ii): an evidence-based off-label use, with a placebo arm
def offLabelEvidence : TrialDesign :=
  ⟨[{ perMarketingAuthorisation := false, evidenceBased := true },
    { placebo := true, authorised := false, perMarketingAuthorisation := false }], true⟩
-- Art. 2(2)(3)(a): a new active substance
def newSubstance : TrialDesign := ⟨[{ authorised := false, perMarketingAuthorisation := false }], true⟩
-- Art. 2(2)(3)(c): extra biopsies beyond minimal risk
def extraBiopsies : TrialDesign := ⟨[{}], false⟩

#guard headToHead.lowIntervention
#guard offLabelEvidence.lowIntervention && offLabelEvidence.offLabel
#guard !newSubstance.lowIntervention
#guard !extraBiopsies.lowIntervention
-- off-label without published evidence
#guard !(TrialDesign.mk [{ perMarketingAuthorisation := false }] true).lowIntervention

-- Art. 5(2): reporting Member State where the use is evidence-based (Member States as codes)
#guard rmsProposalOk offLabelEvidence ["NL", "BE"] "NL"
#guard !rmsProposalOk offLabelEvidence ["NL", "BE"] "FR"
#guard rmsProposalOk headToHead ([] : List String) "FR"

-- Arts. 5(2), 30(3)(c), 48, 51, 57, 76(3): simplifications
def allSimplifications : List Simplification :=
  [.clusterConsent, .proportionateMonitoring, .proportionateTraceability,
   .proportionateMasterFile, .noAdditionalCompensation]
#guard simplifications headToHead true == allSimplifications
#guard (simplifications offLabelEvidence false).contains .evidenceBasedReportingState
#guard !(simplifications offLabelEvidence false).contains .noAdditionalCompensation
#guard simplifications newSubstance true == []

-- Art. 5(3), (4): validated on day 7; silence validates on day 10; a late notice changes nothing
#guard validation { firstNotice := some 7 } == .validated 7
#guard validation {} == .validated 10
#guard validation { firstNotice := some 12, incomplete := true } == .validated 10
-- Art. 5(5): incomplete on day 8, completed 6 days later, validated 3 days after that
def completed : ValidationFacts :=
  { firstNotice := some 8, incomplete := true, reply := some 6, secondNotice := some 3 }
#guard validation completed == .validated 17
-- Art. 5(5): silence after the reply validates on the fifth day
#guard validation { firstNotice := some 8, incomplete := true, reply := some 6 } == .validated 19
-- Art. 5(5): no reply, or a reply after the period set (7 days), lapses
#guard validation { firstNotice := some 8, incomplete := true } == .lapsed
def lateReply : ValidationFacts :=
  { firstNotice := some 8, incomplete := true, sponsorLimit := 7, reply := some 9 }
#guard validation lateReply == .lapsed
-- Art. 5(5): a period set beyond 10 days is capped
def cappedLimit : ValidationFacts :=
  { firstNotice := some 8, incomplete := true, sponsorLimit := 20, reply := some 11 }
#guard validation cappedLimit == .lapsed
-- Art. 5(5): still incomplete after the reply
def stillIncomplete : ValidationFacts := { completed with secondNotice := some 2, complies := false }
#guard validation stillIncomplete == .rejected

-- Arts. 6 to 8: a simple national trial, validated on day 7, report on day 40, decision 2 days
-- after the end of Part II (day 45): notified on day 7 + 45 + 2 = 54
def simple : Application :=
  { validationFacts := { firstNotice := some 7 }, reported := some 40, decision := some 2 }
#guard simple.outcome == .decided 54 false
#guard notificationDate ⟨2026, 3, 2⟩ simple == some ⟨2026, 4, 25⟩

-- Art. 6(8): a request on Part I with a 31-day extension pushes the end of Part I to day 76
def withQuestions : Application :=
  { validationFacts := { firstNotice := some 10 }, partIRequest := some { reply := some 12 },
    partIExtension := 31 }
#guard withQuestions.partIEnd == 76
#guard withQuestions.partIIEnd == 45
-- Art. 8(1), (6), (8): no decision: tacit on day 10 + 76 + 5 = 91
#guard withQuestions.outcome == .decided 91 true

-- Art. 6(7): an advanced therapy trial with expert consultation: 95 days for Part I
def atmp : Application := { experts := true, decision := some 5 }
#guard atmp.partIEnd == 95
#guard atmp.outcome == .decided 110 false
-- Art. 8(1): the decision on the sixth day is late: tacit, deemed on the fifth
#guard ({ atmp with decision := some 6 }).outcome == .decided 110 true

-- Art. 6(8), fifth subparagraph: no reply to the Part I questions: lapse everywhere
#guard ({ withQuestions with partIRequest := some { reply := none } }).outcome == .lapsedPartI
-- Art. 7(3): reply after 13 days to Part II questions: lapse in that Member State
#guard ({ simple with partIIRequest := some { reply := some 13 } }).outcome == .lapsedPartII
-- Art. 7(3): Part II extension makes the decision run from the end of Part II
def partIIQuestions : Application := { simple with partIIRequest := some {}, partIIExtension := 31 }
#guard partIIQuestions.outcome == .decided 85 false

-- the maximum of 156 days
#guard worstCase.outcome == .decided 156 true
#guard notificationDate ⟨2026, 1, 5⟩ worstCase == some (Date.addDays ⟨2026, 1, 5⟩ 156)

-- Art. 8(2) to (6): decisions
#guard decisionOf .acceptable {} == .authorised
#guard decisionOf .acceptableWithConditions {} == .authorisedWithConditions
#guard decisionOf .acceptable { disagreement := [.inferiorTreatment] } == .refused
#guard decisionOf .acceptable { negativeEthicsOpinion := true } == .refused
#guard decisionOf .notAcceptable {} == .refused
#guard tacitDecision .acceptableWithConditions == .authorisedWithConditions

-- Art. 11: Part I notified on 15 March 2026; Part II applied for on 10 March 2028 (in time) or
-- not at all (lapsed on 20 March 2028)
#guard !partILapsed [] ⟨2026, 3, 15⟩ ⟨2028, 3, 20⟩ (some ⟨2028, 3, 10⟩)
#guard partILapsed [] ⟨2026, 3, 15⟩ ⟨2028, 3, 20⟩ none
-- 15 March 2028 is a Wednesday: still in time on that day
#guard !partILapsed [] ⟨2026, 3, 15⟩ ⟨2028, 3, 15⟩ none

-- Art. 8(9): authorised on 1 June 2026, no subject by 5 June 2028: expired, unless extended
#guard authorisationExpired [] ⟨2026, 6, 1⟩ ⟨2028, 6, 5⟩ none false
#guard !authorisationExpired [] ⟨2026, 6, 1⟩ ⟨2028, 6, 5⟩ none true
#guard !authorisationExpired [] ⟨2026, 6, 1⟩ ⟨2028, 6, 5⟩ (some ⟨2027, 1, 10⟩) false
#guard authorisationExpired [] ⟨2026, 6, 1⟩ ⟨2028, 6, 5⟩ (some ⟨2028, 6, 5⟩) false

-- Art. 14: additional Member State
#guard additionalPeriod 0 == 52 && additionalPeriod 40 == 83
#guard additionalSubmissionOk ⟨2026, 5, 4⟩ ⟨2026, 9, 1⟩ false
#guard !additionalSubmissionOk ⟨2026, 5, 4⟩ ⟨2026, 5, 4⟩ false
#guard !additionalSubmissionOk ⟨2026, 5, 4⟩ ⟨2026, 9, 1⟩ true

-- Art. 2(3), Arts. 28, 31, 32: subjects (age of competence 18)
def child : Subject := { age := 9 }
def adolescent : Subject := { age := 16 }
def adult : Subject := { age := 35 }
def dementia : Subject := { age := 78, incapable := true }
def disabledChild : Subject := { age := 12, incapable := true }
#guard child.category == .minor && adult.category == .capable
#guard dementia.category == .incapacitated && disabledChild.category == .incapacitated

#guard mayInclude adult {} {}
#guard !mayInclude adult { noUndueInfluence := false } {}
#guard mayInclude child {} {}
-- Art. 32(1)(a): no consent of the legally designated representative
#guard !mayInclude child {} { representativeConsent := false }
-- Art. 32(1)(g)(ii): population benefit with minimal risk is enough for minors
#guard mayInclude child {} { benefit := .populationMinimalRisk }
#guard !mayInclude child {} { benefit := .none }
-- Art. 29(8): national law requires the assent of the adolescent, who refuses
#guard !mayInclude adolescent {} {} (assentRequired := true) (assent := false)
#guard mayInclude adolescent {} {} (assentRequired := true) (assent := true)
-- Art. 31(1)(g)(ii): only for life-threatening or debilitating conditions, unless a national ban
#guard !mayInclude dementia {} { benefit := .populationMinimalRisk }
def severeGroupBenefit : SpecificConditions := { benefit := .populationMinimalRisk, lifeThreatening := true }
#guard mayInclude dementia {} severeGroupBenefit
#guard !mayInclude dementia {} severeGroupBenefit (nationalBan := true)
-- Art. 31(1), chapeau: consent given before the onset of incapacity, or refused
#guard mayInclude dementia {} { representativeConsent := false } (prior := .consented)
#guard !mayInclude dementia {} {} (prior := .refused)
-- Art. 2(3): an incapable minor follows Art. 31 (population benefit needs a severe condition)
#guard !mayInclude disabledChild {} { benefit := .populationMinimalRisk }

-- Art. 32(3): reaching 18 during the trial
#guard !mayContinue { age := 18 } false
#guard mayContinue { age := 18 } true
#guard mayContinue { age := 17 } false

-- Art. 30: a cluster trial of two authorised vaccines in one Member State
def vaccineCluster : ClusterTrial := ⟨true, true, true, headToHead, true, true⟩
#guard vaccineCluster.simplifiedConsent
#guard !({ vaccineCluster with singleMemberState := false }).simplifiedConsent
#guard !({ vaccineCluster with design := offLabelEvidence }).simplifiedConsent

-- Art. 42(2): fatal reaction known on Thursday 3 December 2026: 7 days, Thursday 10 December
#guard susarDeadline [] ⟨2026, 12, 3⟩ .fatalOrLifeThreatening == ⟨2026, 12, 10⟩
-- Art. 42(2)(b): 15 days end on Friday 18 December
#guard susarDeadline [] ⟨2026, 12, 3⟩ .other == ⟨2026, 12, 18⟩
-- Art. 37(1): end on 19 December 2026; 15 days end on Sunday 3 January 2027, moved to Monday
#guard noticeDeadline [] ⟨2026, 12, 19⟩ == ⟨2027, 1, 4⟩
-- Art. 52(1): serious breach known on 1 July 2026 (Wednesday), report by 8 July
#guard urgentDeadline [] ⟨2026, 7, 1⟩ == ⟨2026, 7, 8⟩

-- Art. 37(4): results one year after the end (30 June 2026, a Tuesday): 30 June 2027 (Wednesday)
#guard resultsDeadline [] ⟨2026, 6, 30⟩ false == (Date.mk 2027 6 30).toDays
-- before 24 December 2028 a paediatric trial still has one year
#guard resultsDeadline [] ⟨2026, 6, 30⟩ true == (Date.mk 2027 6 30).toDays
-- Reg 2026/2648: paediatric trial ending on 15 January 2029: six months, 16 July 2029 (Sunday 15
-- July moved to Monday)
#guard resultsDeadline [] ⟨2029, 1, 15⟩ true == (Date.mk 2029 7 16).toDays
#guard resultsDeadline [] ⟨2029, 1, 15⟩ false == (Date.mk 2030 1 15).toDays

-- Art. 37(7): halt on 1 March 2026, decision not to resume on 1 October 2027
#guard deemedEnd ⟨2026, 3, 1⟩ (some ⟨2027, 10, 1⟩) == ⟨2027, 10, 1⟩
#guard deemedEnd ⟨2026, 3, 1⟩ none == ⟨2028, 3, 1⟩

-- Arts. 96, 98, 99
#guard directiveRepealed == ⟨2022, 1, 31⟩
#guard applicationFrom ⟨2015, 6, 1⟩ == ⟨2016, 5, 28⟩
#guard windowTrialsEnd ⟨2015, 6, 1⟩ == ⟨2019, 5, 28⟩
-- a trial authorised under Directive 2001/20 in 2019: Directive until 30 January 2025
def legacy : TrialRequest := ⟨⟨2019, 4, 2⟩, true⟩
#guard governingLaw noticePublished legacy ⟨2025, 1, 30⟩ == .directive
#guard governingLaw noticePublished legacy ⟨2025, 1, 31⟩ == .regulation
-- Art. 98(2): sponsor used the Directive in June 2022
def windowTrial : TrialRequest := ⟨⟨2022, 6, 15⟩, true⟩
#guard governingLaw noticePublished windowTrial ⟨2024, 12, 1⟩ == .directive
#guard governingLaw noticePublished windowTrial ⟨2025, 2, 1⟩ == .regulation
-- Art. 98(2): window boundaries, 30 January 2023 in, 31 January 2023 out
#guard governingLaw noticePublished ⟨⟨2023, 1, 30⟩, true⟩ ⟨2023, 6, 1⟩ == .directive
#guard governingLaw noticePublished ⟨⟨2023, 1, 31⟩, true⟩ ⟨2023, 6, 1⟩ == .regulation
#guard governingLaw noticePublished ⟨⟨2022, 1, 31⟩, true⟩ ⟨2023, 6, 1⟩ == .directive
-- a request under the Regulation in 2022
#guard governingLaw noticePublished ⟨⟨2022, 6, 15⟩, false⟩ ⟨2022, 7, 1⟩ == .regulation

end EuLaw.Health.ClinicalTrials.Tests
