import EuLawLean.Agriculture.NGTPlants

/-!
# Tests for Regulation (EU) 2026/1388 on new genomic techniques in plants

Concrete cases for the dates and staged application, equivalence criteria, the two categories,
deliberate release and placing on the market, organic production, working-day and calendar
deadlines, food and feed authorisations, incentives, delegation, guidance, monitoring and
controls of `EuLaw.Agriculture.NGTPlants`.
-/

namespace EuLaw.Agriculture.NGTPlants.Tests

open EuLaw.Time
open EuLaw.Agriculture.NGTPlants

/-! ## Dates and staged application -/

#guard adopted == ⟨2026, 6, 17⟩
#guard publication == ⟨2026, 6, 26⟩
#guard entryIntoForce == ⟨2026, 7, 16⟩
#guard applicationDate == ⟨2028, 7, 17⟩
#guard earlyApplicationDate == ⟨2026, 7, 16⟩
#guard guidanceDeadline == ⟨2028, 7, 17⟩
#guard monitoringProgrammeDeadline == ⟨2028, 7, 17⟩
#guard codeOfConductReady == ⟨2028, 1, 17⟩
#guard codeOfConductFirstReport == ⟨2033, 7, 17⟩
#guard publication.toDays < entryIntoForce.toDays
#guard entryIntoForce.toDays < applicationDate.toDays
#guard codeOfConductReady.toDays < applicationDate.toDays
#guard applicationDate.toDays < codeOfConductFirstReport.toDays
#guard isEarlyArticle 29 == true
#guard isEarlyArticle 30 == true
#guard isEarlyArticle 31 == true
#guard isEarlyArticle 1 == false
#guard isEarlyArticle 28 == false
#guard isEarlyArticle 38 == false
#guard appliesFrom 29 == ⟨2026, 7, 16⟩
#guard appliesFrom 30 == ⟨2026, 7, 16⟩
#guard appliesFrom 31 == ⟨2026, 7, 16⟩
#guard appliesFrom 1 == ⟨2028, 7, 17⟩
#guard appliesFrom 38 == ⟨2028, 7, 17⟩
#guard art28CommitteeEstablishingArticle == 58

example : entryIntoForce = ⟨2026, 7, 16⟩ := by decide
example : appliesFrom 30 = ⟨2026, 7, 16⟩ := by decide
example : appliesFrom 5 = ⟨2028, 7, 17⟩ := by decide
example : publication < entryIntoForce := by decide
example : entryIntoForce < applicationDate := by decide
example : codeOfConductReady < applicationDate := by decide
example : applicationDate < codeOfConductFirstReport := by decide

/-! ## Definitions, equivalence and classification (Art. 3, Annexes I and II) -/

#guard (NGTCriteria.mk true true).isNGTPlant == true
#guard (NGTCriteria.mk true false).isNGTPlant == false
#guard (NGTCriteria.mk false true).isNGTPlant == false
#guard substitutionInsertionEquivalent 0 == true
#guard substitutionInsertionEquivalent 20 == true
#guard substitutionInsertionEquivalent 21 == false
#guard deletionEquivalent 0 == true
#guard deletionEquivalent 100 == true
#guard perCodingSequenceEquivalent 3 false == true
#guard perCodingSequenceEquivalent 4 false == false
#guard perCodingSequenceEquivalent 4 true == true
#guard perCodingSequenceEquivalent 100 true == true
#guard perGenomeEquivalent 20 == true
#guard perGenomeEquivalent 21 == false
#guard cisgenesisEquivalent ⟨true, true, false⟩ == true
#guard cisgenesisEquivalent ⟨true, false, true⟩ == true
#guard cisgenesisEquivalent ⟨true, true, true⟩ == true
#guard cisgenesisEquivalent ⟨true, false, false⟩ == false
#guard cisgenesisEquivalent ⟨false, true, true⟩ == false
#guard annexIIExcludes [] == false
#guard annexIIExcludes [.herbicideTolerance] == true
#guard annexIIExcludes [.knownInsecticidalSubstance] == true
#guard annexIIList == [.herbicideTolerance, .knownInsecticidalSubstance]

def droughtTolerantPlant : NGTPlantFacts := ⟨true, false, false, false⟩
def herbicideTolerantPlant : NGTPlantFacts := ⟨true, true, false, false⟩
def unmodifiedProgeny : NGTPlantFacts := ⟨false, false, true, false⟩
def editedProgeny : NGTPlantFacts := ⟨false, false, true, true⟩
def plainNGTPlant : NGTPlantFacts := ⟨false, false, false, false⟩

#guard droughtTolerantPlant.classify == .category1
#guard droughtTolerantPlant.isCategory1 == true
#guard droughtTolerantPlant.isCategory2 == false
#guard herbicideTolerantPlant.classify == .category2
#guard herbicideTolerantPlant.isCategory1 == false
#guard unmodifiedProgeny.classify == .category1
#guard editedProgeny.classify == .category2
#guard plainNGTPlant.classify == .category2
#guard (NGTProductFacts.mk true).classify == .category1
#guard (NGTProductFacts.mk false).classify == .category2

example : droughtTolerantPlant.classify = .category1 := by decide
example : herbicideTolerantPlant.classify = .category2 := by decide
example : unmodifiedProgeny.classify = .category1 := by decide
example : editedProgeny.classify = .category2 := by decide
example : ¬ (droughtTolerantPlant.classify = .category1 ∧
    droughtTolerantPlant.classify = .category2) := by decide
example : cisgenesisEquivalent ⟨true, false, true⟩ = true := by decide
example : perCodingSequenceEquivalent 4 false = false := by decide
example : perGenomeEquivalent 21 = false := by decide

/-! ## Scope, conditions and organic production (Arts. 1, 2, 4 and 5) -/

#guard art1Objectives.length == 3
#guard art2Scopes.length == 4
#guard Art2Scope.ngtPlants ∈ art2Scopes
#guard Art2Scope.otherProductsContainingOrConsisting ∈ art2Scopes

def decidedCategory1 : Art4Facts := ⟨true, false, true, false⟩
def undecidedCategory1 : Art4Facts := ⟨true, false, false, false⟩
def progenyCategory1 : Art4Facts := ⟨false, true, false, true⟩
def progenyNoAncestor : Art4Facts := ⟨false, true, false, false⟩

#guard category1MeetsArt4a decidedCategory1 == true
#guard category1MeetsArt4a undecidedCategory1 == false
#guard category1MeetsArt4a progenyCategory1 == true
#guard category1MeetsArt4a progenyNoAncestor == false
#guard category1ProductMayBePlaced decidedCategory1 == true
#guard category1ProductMayBePlaced undecidedCategory1 == false
#guard category2ReleaseAllowed true == true
#guard category2ReleaseAllowed false == false
#guard category2ProductAllowed true false == true
#guard category2ProductAllowed false true == true
#guard category2ProductAllowed false false == false

#guard gmoRulesApply .category1 true == false
#guard gmoRulesApply .category1 false == true
#guard gmoRulesApply .category2 true == true
#guard gmoRulesApply .category2 false == true
#guard organicRulesApplyToCategory1 true == true
#guard organicRulesApplyToCategory1 false == false
#guard organicNonCompliance true true true false == false
#guard organicNonCompliance true true false true == false
#guard organicNonCompliance true true false false == true
#guard organicNonCompliance false true false false == false
#guard organicNonCompliance true false false false == false

def validAnnexIAmendment : AnnexIAmendment := ⟨true, true, true, true⟩
def noReportAnnexIAmendment : AnnexIAmendment := ⟨true, false, true, true⟩

#guard annexIAmendmentValid validAnnexIAmendment == true
#guard annexIAmendmentValid noReportAnnexIAmendment == false
#guard annexIAmendmentValid ⟨false, true, true, true⟩ == false
#guard annexIAmendmentValid ⟨true, true, false, true⟩ == false
#guard annexIAmendmentValid ⟨true, true, true, false⟩ == false

example : gmoRulesApply .category1 true = false := by decide
example : organicNonCompliance true true true false = false := by decide
example : organicNonCompliance true true false false = true := by decide
example : annexIAmendmentValid validAnnexIAmendment = true := by decide
example : category2ProductAllowed false false = false := by decide

/-! ## Verification procedures and deadlines (Arts. 6 to 9) -/

#guard singleSubmissionForMultipleMemberStates [1, 2] == true
#guard singleSubmissionForMultipleMemberStates [] == false
#guard verificationRequestAdmissible true true false false == true
#guard verificationRequestAdmissible true true true true == true
#guard verificationRequestAdmissible true true true false == false
#guard verificationRequestAdmissible false true false false == false
#guard verificationRequestAdmissible true false false false == false
#guard patentInformationVerified == false

-- Monday 7 September 2026, no public holidays: 30 working days ends on Monday 19 October.
#guard workingDaysDeadline [] ⟨2026, 9, 7⟩ 30 == ⟨2026, 10, 19⟩
#guard art6InadmissibleDeadline [] ⟨2026, 9, 7⟩ == ⟨2026, 10, 19⟩
#guard art6ReportDeadline [] ⟨2026, 9, 7⟩ == ⟨2026, 10, 19⟩
#guard art7InadmissibleDeadline [] ⟨2026, 9, 7⟩ == ⟨2026, 10, 19⟩
#guard art7StatementDeadline [] ⟨2026, 9, 7⟩ == ⟨2026, 10, 19⟩
-- A public holiday on Monday 14 September delays the 30-working-day deadline by one day.
#guard workingDaysDeadline [⟨2026, 9, 14⟩] ⟨2026, 9, 7⟩ 30 == ⟨2026, 10, 20⟩
-- 20 calendar days from 7 September 2026 gives Sunday 27 September, moved to Monday 28.
#guard art6ObjectionDeadline [] ⟨2026, 9, 7⟩ == ⟨2026, 9, 28⟩
#guard art6NationalDecisionDeadline [] ⟨2026, 9, 28⟩ == ⟨2026, 10, 12⟩
#guard art6CommissionDecisionDeadline [] ⟨2026, 9, 28⟩ == ⟨2026, 11, 30⟩
#guard art7DecisionDeadline [] ⟨2026, 10, 19⟩ == ⟨2026, 11, 30⟩
#guard (art6NationalDecisionDeadline [] ⟨2026, 9, 28⟩).toDays <
    (art6CommissionDecisionDeadline [] ⟨2026, 9, 28⟩).toDays

#guard art6PublicationComplete ⟨true, true⟩ == true
#guard art6PublicationComplete ⟨true, false⟩ == false
#guard art6PublicationComplete ⟨false, true⟩ == false
#guard art6CommissionProcedure == some .advisory
#guard art7CommissionProcedure == some .advisory
#guard art6StatusDecision true == .category1
#guard art6StatusDecision false == .category2
#guard art7StatusDecision true == .category1
#guard art7StatusDecision false == .category2
#guard art7PublicStatement true true == true
#guard art7PublicStatement true false == false
#guard art7PublicStatement false false == true

#guard art8SystemComplete ⟨true, true, true, true⟩ == true
#guard art8SystemComplete ⟨true, true, true, false⟩ == false
#guard databaseItems.length == 9
#guard DatabaseItem.identificationNumber ∈ databaseItems
#guard DatabaseItem.licenceDeclarations ∈ databaseItems
#guard databasePublicOnline true == true
#guard databaseUpdateRequired true == true
#guard databaseUpdateRequired false == false

example : workingDaysDeadline [] ⟨2026, 9, 7⟩ 30 = ⟨2026, 10, 19⟩ := by decide
example : art6ObjectionDeadline [] ⟨2026, 9, 7⟩ = ⟨2026, 9, 28⟩ := by decide
example : art6NationalDecisionDeadline [] ⟨2026, 9, 28⟩ = ⟨2026, 10, 12⟩ := by decide
example : verificationRequestAdmissible true true true false = false := by decide
example : art7CommissionProcedure = some .advisory := by decide

/-! ## Labelling, transparency and confidentiality (Arts. 10 and 11) -/

#guard ngt1LabelPrefix == "NGT-1"
#guard ngt1LabelCompliant true [1, 2] == true
#guard ngt1LabelCompliant true [] == false
#guard ngt1LabelCompliant false [1, 2] == false
#guard ngt1LabelText [7, 12] == "NGT-1 7 12"
#guard art10Complete ⟨true, true, true, true⟩ == true
#guard art10Complete ⟨true, false, true, true⟩ == false
#guard art10Complete ⟨true, true, false, true⟩ == false
#guard art10Complete ⟨true, true, true, false⟩ == false
#guard confidentialityGranted .dnaSequenceInformation true true == true
#guard confidentialityGranted .regulation178FoodSafetyInfo true true == true
#guard confidentialityGranted .breedingPatternsAndStrategies true true == true
#guard confidentialityGranted .otherInformation true true == false
#guard confidentialityGranted .dnaSequenceInformation false true == false
#guard confidentialityGranted .dnaSequenceInformation true false == false
#guard mayMakeConfidentialInfoPublic false false == true
#guard mayMakeConfidentialInfoPublic true false == false
#guard mayMakeConfidentialInfoPublic false true == false

example : ngt1LabelCompliant true [1, 2] = true := by decide
example : confidentialityGranted .otherInformation true true = false := by decide
example : mayMakeConfidentialInfoPublic true false = false := by decide

/-! ## Category 2 plants and products (Arts. 12 to 18) -/

#guard gmoRulesApplyToCategory2 false == true
#guard gmoRulesApplyToCategory2 true == false
#guard art13Required.length == 11
#guard art13Complete art13Required == true
#guard art13Complete (art13Required.erase .environmentalRiskAssessment) == false
#guard art14Required.length == 16
#guard art14Complete art14Required true == true
#guard art14Complete art14Required false == false
#guard art14Complete (art14Required.erase .monitoringPlan) true == false
#guard consentPeriodValid 0 == true
#guard consentPeriodValid 10 == true
#guard consentPeriodValid 11 == false
#guard monitoringPlanRequired false == true
#guard monitoringPlanRequired true == false
#guard analyticalMethodSufficient true false == true
#guard analyticalMethodSufficient false true == true
#guard analyticalMethodSufficient false false == false
#guard art14LabellingProposalValid true true == true
#guard art14LabellingProposalValid true false == false
#guard art14LabellingProposalValid false true == false
#guard art14ExaminationComplete true == true
#guard dir2001Art17_2_bApplies .requirementsSpecified == true
#guard dir2001Art17_2_bApplies .monitoringNotRequired == false
#guard referenceLabSources.length == 2
#guard category2ConsentLabellingValid true true == true
#guard category2ConsentLabellingValid true false == false
#guard category2ConsentLabellingValid false true == false
#guard art18RenewalValidity false 5 == .unlimited
#guard art18RenewalValidity true 10 == .limited 10
#guard art18SecondSentenceDisapplied == true

example : art13Complete art13Required = true := by decide
example : art14Complete art14Required true = true := by decide
example : consentPeriodValid 11 = false := by decide
example : dir2001Art17_2_bApplies .monitoringNotRequired = false := by decide
example : art18RenewalValidity false 7 = .unlimited := by decide

/-! ## Food and feed authorisations and incentives (Arts. 19 to 24) -/

#guard art19Scopes.length == 3
#guard Art19Scope.category2Food ∈ art19Scopes

def fullArt20Application : Art20Application :=
  ⟨true, true, true, true, true, true, true⟩

#guard art20Complete fullArt20Application == true
#guard art20Complete { fullArt20Application with environmentalRiskAssessment := false } == false
#guard art20Complete { fullArt20Application with ngtInformation := false } == false
#guard art20Complete { fullArt20Application with labellingProposal := false } == false
#guard art20MonitoringSufficient false true == true
#guard art20MonitoringSufficient false false == false
#guard art20AnalyticalMethodsSufficient false true == true
#guard art20AnalyticalMethodsSufficient false false == false
#guard art21BaseOpinionMonths == 6
#guard art21ExtensionAllowed 6 false == true
#guard art21ExtensionAllowed 7 false == false
#guard art21ExtensionAllowed 7 true == true
#guard art21OpinionDeadline ⟨2026, 9, 14⟩ 0 == ⟨2027, 3, 14⟩
#guard art21OpinionDeadline ⟨2026, 9, 14⟩ 6 == ⟨2027, 9, 14⟩
#guard art21OpinionComplete ⟨true, true, true, true⟩ == true
#guard art21OpinionComplete ⟨true, false, true, true⟩ == false
#guard eurlUnfeasibilityAssessmentPublic true true == true
#guard eurlUnfeasibilityAssessmentPublic true false == false
#guard eurlUnfeasibilityAssessmentPublic false false == true
#guard art22RenewalValidity false 4 == .unlimited
#guard art22RenewalValidity true 5 == .limited 5

#guard annexIVPart1Traits.length == 8
#guard annexIVPart2Traits.length == 1
#guard incentiveEligible [.yieldStabilityLowInput] == true
#guard incentiveEligible [.bioremediation] == true
#guard incentiveEligible [.herbicideTolerance] == false
#guard incentiveEligible [.yieldStabilityLowInput, .herbicideTolerance] == false
#guard incentiveEligible [] == false
#guard art23OpinionMonths true false == 4
#guard art23OpinionMonths true true == 6
#guard art23OpinionMonths false false == 6
#guard smeExemptFromEURLENGLContributions true == true
#guard smeExemptFromEURLENGLContributions false == false
#guard art23AdviceCompliant ⟨true, true, true, true⟩ == true
#guard art23AdviceCompliant ⟨true, false, true, true⟩ == false
#guard art23AdviceCompliant ⟨true, true, false, true⟩ == false
#guard art23AmendmentValid true true false false == true
#guard art23AmendmentValid true true true false == false
#guard art23AmendmentValid false true true true == false
#guard art24Compliant false ["droughtTolerance"] [] == true
#guard art24Compliant true ["droughtTolerance", "yield"] ["droughtTolerance", "yield"] == true
#guard art24Compliant true ["droughtTolerance", "yield"] ["droughtTolerance"] == false
#guard category2LabelValid true true == true
#guard category2LabelValid true false == false
#guard category2LabelValid false true == false

example : art21OpinionDeadline ⟨2026, 9, 14⟩ 0 = ⟨2027, 3, 14⟩ := by decide
example : art23OpinionMonths true false = 4 := by decide
example : incentiveEligible [.yieldStabilityLowInput, .herbicideTolerance] = false := by decide
example : art24Compliant true ["yield"] [] = false := by decide
example : art22RenewalValidity false 5 = .unlimited := by decide

/-! ## Delegated and implementing acts (Arts. 25 to 28) -/

#guard art25DelegationComplete ⟨true, true, true, true, true, true⟩ == true
#guard art25DelegationComplete ⟨false, true, true, true, true, true⟩ == false
#guard art28Procedure 2 == some .advisory
#guard art28Procedure 3 == some .examination
#guard art28Procedure 1 == none
#guard delegationStart == ⟨2026, 7, 16⟩
#guard delegationYears == 5
#guard delegationEnd == ⟨2031, 7, 16⟩
#guard delegationReportDeadline == ⟨2030, 10, 16⟩
#guard delegationExtensionOppositionDeadline == ⟨2031, 4, 16⟩
#guard art26ObjectionMonths false == 2
#guard art26ObjectionMonths true == 4
#guard revocationEffective ⟨2026, 9, 1⟩ none == ⟨2026, 9, 2⟩
#guard revocationEffective ⟨2026, 9, 1⟩ (some ⟨2026, 10, 1⟩) == ⟨2026, 10, 1⟩
#guard revocationAffectsExistingDelegatedActs == false
#guard art27Procedure .environmentalAndSafetyAssessment == some .examination
#guard art27Procedure .adaptedAnalyticalArrangements == some .examination
#guard art27ConsultAuthorityBefore .environmentalAndSafetyAssessment == true
#guard art27ConsultAuthorityBefore .notificationAndApplicationRules == true
#guard art27ConsultAuthorityBefore .adaptedAnalyticalArrangements == false

example : delegationEnd = ⟨2031, 7, 16⟩ := delegationEnd_eq
example : delegationReportDeadline = ⟨2030, 10, 16⟩ := delegationReportDeadline_eq
example : art26ObjectionMonths true = 4 := by decide
example : revocationEffective ⟨2026, 9, 1⟩ (some ⟨2026, 10, 1⟩) = ⟨2026, 10, 1⟩ := by decide
example : art27Procedure .notificationAndApplicationRules = some .examination := by decide

/-! ## Guidance, code of conduct, patent expert group and monitoring (Arts. 29 to 33) -/

#guard art29Duties.length == 4
#guard art29IpTopics.length == 5
#guard art29GuidancePublishedBy ⟨2028, 7, 17⟩ == true
#guard art29GuidancePublishedBy ⟨2028, 7, 18⟩ == false
#guard patentOwnerCommitments.length == 3
#guard licensingPlatformCommitments.length == 3
#guard nextCodeOfConductReport ⟨2033, 7, 17⟩ == ⟨2038, 7, 17⟩
#guard codeOfConductAnnualReportRequired == true
#guard maxExpertsPerMemberState == 2
#guard maxExpertsEpo == 1
#guard maxExpertsCpvo == 1
#guard art31DelegationValid 2 1 1 == true
#guard art31DelegationValid 3 1 1 == false
#guard art31DelegationValid 2 2 1 == false
#guard art31DelegationValid 2 1 2 == false
#guard art31AssessmentTopics.length == 6
#guard firstPatentAssessmentDate ⟨2027, 1, 15⟩ == ⟨2028, 1, 15⟩
#guard repeatPatentAssessmentEarliest ⟨2028, 1, 15⟩ == ⟨2032, 1, 15⟩
#guard repeatPatentAssessmentLatest ⟨2028, 1, 15⟩ == ⟨2034, 1, 15⟩
#guard art31FollowUp true == .legislativeProposals
#guard art31FollowUp false == .repeatAssessment
#guard art32Addressees.length == 4
#guard art32OrganicAssessments.length == 3
#guard firstImplementationReportEarliest ⟨2028, 7, 17⟩ == ⟨2031, 7, 17⟩
#guard firstImplementationReportLatest ⟨2028, 7, 17⟩ == ⟨2035, 7, 17⟩
#guard nextImplementationReport ⟨2031, 7, 17⟩ == ⟨2036, 7, 17⟩
#guard evaluationEarliest ⟨2031, 7, 17⟩ == ⟨2033, 7, 17⟩
#guard evaluationLatest ⟨2031, 7, 17⟩ == ⟨2034, 7, 17⟩
#guard art33Considerations.length == 2
#guard art33MonitoringComplete true true == true
#guard art33MonitoringComplete true false == false
#guard art33OutcomeIncluded true true == true
#guard art33OutcomeIncluded false true == false

example : art31DelegationValid 3 1 1 = false := by decide
example : art31FollowUp true = .legislativeProposals := by decide
example : repeatPatentAssessmentEarliest ⟨2028, 1, 15⟩ = ⟨2032, 1, 15⟩ := by decide
example : art33MonitoringComplete true false = false := by decide

/-! ## Controls, references, amendment and entry into force (Arts. 34 to 38) -/

#guard art34Measures.length == 5
#guard art34Complete true art34Measures == true
#guard art34Complete false art34Measures == false
#guard art34Complete true (art34Measures.erase .informCommission) == false
#guard officialControlsUnderReg2017_625 true true == true
#guard officialControlsUnderReg2017_625 true false == false
#guard officialControlsUnderReg2017_625 false false == true
#guard reReadDir2001Reference .annexII == [.part1, .part2]
#guard reReadDir2001Reference .annexIII == [.part1, .part2]
#guard reReadApplies .category2 == true
#guard reReadApplies .category1 == false
#guard art36RequestDeadline ⟨2026, 9, 14⟩ == ⟨2026, 11, 14⟩
#guard art36CommissionDecisionDeadline ⟨2026, 10, 1⟩ == ⟨2026, 12, 1⟩
#guard art36OwnInitiativeReviewAllowed == true
#guard art37MonitoringSources.length == 5
#guard MonitoringPlanSource.reg2026Art14_1_h ∈ art37MonitoringSources
#guard MonitoringPlanSource.reg2026Art20_3_b ∈ art37MonitoringSources
#guard art37AmendedProvisions true true == true
#guard art37AmendedProvisions true false == false
#guard art37AmendedProvisions false true == false
#guard bindingInEntiretyAndDirectlyApplicable == true

example : reReadDir2001Reference .annexIII = [.part1, .part2] := by decide
example : reReadApplies .category2 = true := by decide
example : art36RequestDeadline ⟨2026, 9, 14⟩ = ⟨2026, 11, 14⟩ := by decide
example : art37AmendedProvisions true false = false := by decide

end EuLaw.Agriculture.NGTPlants.Tests
