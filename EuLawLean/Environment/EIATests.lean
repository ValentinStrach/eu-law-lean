import EuLawLean.Environment.EIA

namespace EuLaw.Environment.EIA

open EuLaw.Time

private def reactor : ReactorFacts := {
  powerStationOrOtherReactor := .yes
  qualifyingResearchPurpose := .no
  allFuelPermanentlyRemoved := .no
}

private def research (watts : Rat) (h : 0 ≤ watts) : ReactorFacts :=
  { reactor with qualifyingResearchPurpose := .yes, maxContinuousThermalWatts := some ⟨watts, h⟩ }

-- Annex I(2)(b): the cap is inclusive, uses thermal load, and only applies to the listed purpose.
#guard reactor.annexI2b == .yes
#guard (research 999 (by decide)).annexI2b == .no
#guard (research 1000 (by decide)).annexI2b == .no
#guard (research (Rat.mk' 2001 2) (by decide)).annexI2b == .yes
#guard ({ research 1000 (by decide) with qualifyingResearchPurpose := .no }).annexI2b == .yes
#guard ({ research 1000 (by decide) with qualifyingResearchPurpose := .unknown }).annexI2b == .unknown
#guard ({ reactor with qualifyingResearchPurpose := .yes }).annexI2b == .unknown

-- A shut-down reactor undergoing dismantling, followed by two stages of material removal.
#guard ({ reactor with
  allFuelPermanentlyRemoved := .yes,
  allOtherContaminatedElementsPermanentlyRemoved := .no }).annexI2b == .yes
#guard ({ reactor with allFuelPermanentlyRemoved := .yes }).annexI2b == .unknown
#guard ({ reactor with
  allFuelPermanentlyRemoved := .yes,
  allOtherContaminatedElementsPermanentlyRemoved := .yes }).annexI2b == .no

private def storage : StorageFacts := {
  solelyStorageOfIrradiatedFuelOrRadioactiveWaste := .yes
  distinctFromProductionSite := .yes
  plannedStart := some ⟨2027, 6, 1⟩
  plannedEnd := some ⟨2037, 6, 1⟩
}

-- Annex I(3)(b)(v): strict calendar boundary, distinct location and sole storage purpose.
#guard storage.annexI3bv == .no
#guard ({ storage with plannedEnd := some ⟨2037, 6, 2⟩ }).annexI3bv == .yes
#guard ({ storage with
  distinctFromProductionSite := .no,
  plannedEnd := some ⟨2057, 6, 1⟩ }).annexI3bv == .no
#guard ({ storage with
  solelyStorageOfIrradiatedFuelOrRadioactiveWaste := .no,
  plannedEnd := some ⟨2057, 6, 1⟩ }).annexI3bv == .no
#guard ({ storage with plannedEnd := none }).annexI3bv == .unknown
#guard ({ storage with plannedEnd := some ⟨2037, 2, 30⟩ }).annexI3bv == .unknown
#guard ({ storage with plannedEnd := some ⟨2026, 6, 1⟩ }).annexI3bv == .unknown
#guard ({ storage with
  plannedStart := some ⟨2028, 2, 29⟩,
  plannedEnd := some ⟨2038, 2, 28⟩ }).annexI3bv == .no

#guard ({ reprocessingIrradiatedFuel := .yes } : FuelCycleFacts).annexI3 == .yes
#guard ({ productionOrEnrichmentOfFuel := .yes } : FuelCycleFacts).annexI3 == .yes
#guard ({ processingIrradiatedFuelOrHighLevelWaste := .yes } : FuelCycleFacts).annexI3 == .yes
#guard ({ finalDisposalOfIrradiatedFuel := .yes } : FuelCycleFacts).annexI3 == .yes
#guard ({ solelyFinalDisposalOfRadioactiveWaste := .yes } : FuelCycleFacts).annexI3 == .yes

private def noOtherNuclearHeading : NuclearFacts := {
  reactor := { powerStationOrOtherReactor := .no }
  fuelCycle := {
    reprocessingIrradiatedFuel := .no
    productionOrEnrichmentOfFuel := .no
    processingIrradiatedFuelOrHighLevelWaste := .no
    finalDisposalOfIrradiatedFuel := .no
    solelyFinalDisposalOfRadioactiveWaste := .no
    storage := { solelyStorageOfIrradiatedFuelOrRadioactiveWaste := .no }
  }
  change := { changeOrExtension := .no }
  pilot := { exclusivelyOrMainlyDevelopingAndTestingNewMethodsOrProducts := .no }
  deepDrillingForNuclearWasteStorage := .no
  industrialElectricitySteamOrHotWater := .no
  radioactiveWasteFacilityUnderAnnexII3g := .no
  testBenchForNuclearReactors := .no
}

-- A radioactive-waste store outside Annex I(3)(b)(v) can fall under Annex II(3)(g).
private def tenYearWasteStore : NuclearFacts := {
  noOtherNuclearHeading with
  fuelCycle := { noOtherNuclearHeading.fuelCycle with storage }
  radioactiveWasteFacilityUnderAnnexII3g := .yes
}
#guard tenYearWasteStore.annexRoute == .annexII
#guard ({ tenYearWasteStore with fuelCycle :=
  { tenYearWasteStore.fuelCycle with storage := { storage with plannedEnd := none } } }).annexRoute ==
    .unresolved
#guard ({ noOtherNuclearHeading with deepDrillingForNuclearWasteStorage := .yes }).annexRoute == .annexII
#guard ({ noOtherNuclearHeading with industrialElectricitySteamOrHotWater := .yes }).annexRoute ==
  .annexII
#guard ({ noOtherNuclearHeading with testBenchForNuclearReactors := .yes }).annexRoute == .annexII
#guard noOtherNuclearHeading.annexRoute == .noModelledHeading

-- Annex I(24) versus Annex II(13)(a), given separately established legal findings.
private def significantChange : ChangeFacts := {
  changeOrExtension := .yes
  underlyingAnnexIProject := .yes
  changeItselfQualifiesUnderAnnexI24 := .no
  alreadyAuthorisedExecutedOrUnderExecution := .yes
  mayHaveSignificantAdverseEffects := .yes
}
private def upgrade : NuclearFacts := { noOtherNuclearHeading with change := significantChange }
#guard upgrade.annexRoute == .annexII
#guard ({ upgrade with change := { significantChange with changeItselfQualifiesUnderAnnexI24 :=
  .unknown } }).annexRoute == .unresolved
#guard ({ upgrade with change := { significantChange with alreadyAuthorisedExecutedOrUnderExecution :=
  .no } }).annexRoute == .noModelledHeading

-- A Doel-like combined project with major inseparably linked works and a positive point (24)
-- finding. These are scenario inputs, not an assessment of an actual plant.
private def comparableUpgrade : NuclearFacts :=
  { upgrade with change := { significantChange with changeItselfQualifiesUnderAnnexI24 := .yes } }
#guard comparableUpgrade.annexRoute == .annexI
#guard (comparableUpgrade.change.annexII13a .yes) == .no

-- Annex II(13)(b) is a separate pilot-project provision.
#guard ({ noOtherNuclearHeading with reactor, pilot := {
  exclusivelyOrMainlyDevelopingAndTestingNewMethodsOrProducts := .yes
  useDoesNotExceedTwoYears := .yes } }).annexRoute == .annexII
#guard ({ noOtherNuclearHeading with reactor, pilot := {
  exclusivelyOrMainlyDevelopingAndTestingNewMethodsOrProducts := .yes
  useDoesNotExceedTwoYears := .no } }).annexRoute == .annexI

private def works : ProjectFacts := { constructionOrPhysicalWorks := .yes }

-- Annex I is not put through Annex II screening. A renewal without either statutory limb
-- does not constitute a project on the facts supplied. Missing facts leave it unresolved.
#guard assessmentRoute works comparableUpgrade.annexRoute {} {} .determination
  .assessmentNotRequired == .assessmentRequired
#guard assessmentRoute {
  constructionOrPhysicalWorks := .no,
  interventionInNaturalSurroundingsOrLandscape := .no } .annexI {} {} .undetermined
  .pending == .notAProject
#guard assessmentRoute {} .annexI {} {} .undetermined .pending == .unresolved
#guard assessmentRoute works .noModelledHeading {} {} .excludedByCriteria .pending ==
  .noModelledHeading
#guard assessmentRoute works tenYearWasteStore.annexRoute {} {} .determination .pending ==
  .screeningRequired
#guard assessmentRoute works .annexII {} {} .determination .assessmentRequired == .assessmentRequired
#guard assessmentRoute works .annexII {} {} .determination .assessmentNotRequired == .screenedOut
#guard assessmentRoute works .annexII {} {} .assessmentByCriteria .pending == .assessmentRequired
#guard assessmentRoute works .annexII {} {} .excludedByCriteria .pending == .screenedOut

private def purposeExclusion : PurposeExclusion := {
  caseSpecificDecision := true, providedUnderNationalLaw := true,
  soleDefenceOrCivilEmergencyResponse := true, authorityFindsApplicationAdverseToThatPurpose := true
}
#guard assessmentRoute works .annexI purposeExclusion {} .undetermined .pending == .excludedUnderArt1_3
#guard assessmentRoute works .annexI { purposeExclusion with
  soleDefenceOrCivilEmergencyResponse := false } {} .undetermined .pending == .assessmentRequired

private def exceptional : ExceptionalExemption := {
  caseSpecificDecision := true, coversOrdinaryAssessment := true, exceptionalCase := true,
  applicationWouldAdverselyAffectProjectPurpose := true, directiveObjectivesMet := true,
  alternativeAssessmentConsidered := true,
  publicInformedOfDecisionReasonsAndAnyAlternativeAssessment := true,
  commissionInformedOfReasonsAndApplicableInformationBeforeConsent := true
}
#guard assessmentRoute works .annexI {} exceptional .undetermined .pending == .exemptUnderArt2_4
#guard assessmentRoute works .annexII {} exceptional .determination .pending == .screeningRequired
#guard assessmentRoute works .annexI {} { exceptional with directiveObjectivesMet := false }
  .undetermined .pending == .assessmentRequired
#guard assessmentRoute works .annexI {} { exceptional with
  commissionInformedOfReasonsAndApplicableInformationBeforeConsent := false }
  .undetermined .pending == .assessmentRequired

-- Annexes IIA and III: omitting assessed cumulative effects or relevant demolition fails.
#guard !annexIIICriteriaConsidered [.impactCumulation, .humanHealth] [.humanHealth]
#guard !screeningInformationCovered
  [.wholeProjectPhysicalCharacteristics, .locationAndSensitivity, .environmentalAspects]
  true false false true [.sizeAndDesign] [.sizeAndDesign]
#guard screeningInformationCovered
  [.wholeProjectPhysicalCharacteristics, .locationAndSensitivity, .environmentalAspects,
    .naturalResourceEffects]
  false false true true [.sizeAndDesign] [.sizeAndDesign, .humanHealth]
#guard screeningWithinTime 90 true {}
#guard !screeningWithinTime 91 true {}
#guard !screeningWithinTime 45 false {}
#guard screeningWithinTime 100 true {
  exceptionalCircumstances := true,
  writtenReasonsGivenToDeveloper := true, expectedDateGivenToDeveloper := true }
#guard !screeningWithinTime 100 true {
  exceptionalCircumstances := true,
  expectedDateGivenToDeveloper := true }
#guard !screeningDecisionDocumented .assessmentNotRequired true true true true false
#guard screeningDecisionDocumented .assessmentNotRequired true true true true true
#guard !screeningDecisionDocumented .assessmentRequired false true true false false

#guard coordinatedOrJointProcedureRequired true true true
#guard !coordinatedOrJointProcedureRequired true true false

private def factors : List EnvironmentalFactor :=
  [.populationAndHumanHealth, .biodiversity, .landSoilWaterAirAndClimate,
    .materialAssetsCulturalHeritageAndLandscape, .interactions]
#guard !impactAssessmentCovered factors factors true false
#guard impactAssessmentCovered factors factors true true

private def report : List ReportItem :=
  [.projectDescription, .likelySignificantEffects, .mitigationAndPossibleOffset,
    .reasonableAlternativesAndReasons, .nonTechnicalSummary, .accidentDisasterVulnerabilityAndResponse]
#guard reportHeadingsCovered [.accidentDisasterVulnerabilityAndResponse] report
#guard !reportHeadingsCovered [.forecastingMethodsAndUncertainty] report

private def reportProcedure : ReportProcedure := {
  developerRequestsScopingOpinion := true, scopingOpinionIssued := true,
  authoritiesConsultedBeforeOpinion := true, reportBasedOnOpinion := true,
  includesReasonablyRequiredInformation := true, relevantPriorAssessmentsUsed := true,
  preparedByCompetentExperts := true, authorityHasAccessToSufficientExpertise := true,
  supplementaryInformationSoughtWhenNecessary := true,
  relevantAuthorityInformationMadeAvailableWhenNecessary := true
}
#guard reportProcedure.safeguardsMet
#guard !({ reportProcedure with authoritiesConsultedBeforeOpinion := false }).safeguardsMet

private def domestic : DomesticConsultation := {
  authoritiesGivenOpportunity := true, article5InformationForwardedToAuthorities := true,
  publicInformedEarlyElectronicallyAndByAppropriateOtherMeans := true,
  publicNoticeIncludesArt6_2Information := true, informationMadeAvailableWithElectronicAccess := true,
  publicParticipationEffectiveBeforeDecisionWithOptionsOpen := true,
  reasonableTimeForAuthorities := true, reasonableTimeForPublic := true, reportConsultationDays := 30
}
private def waiver : LegislativeWaiver := {
  projectAdoptedBySpecificNationalLegislativeAct := true,
  stateDecidedToWaivePublicConsultation := true, directiveObjectivesMet := true
}
private def neighbouringRequest : TransboundaryFacts := {
  originStateAwareOfLikelySignificantEffects := .unknown
  requestByStateLikelyToBeSignificantlyAffected := .yes
}
private def neighbourParticipates : TransboundaryConsultation := {
  descriptionAndAvailableImpactSent := true, natureOfPotentialDecisionSent := true,
  sentAsSoonAsPossibleAndNoLaterThanDomesticNoticeIfAny := true,
  reasonableTimeToIndicateParticipation := true, participation := .yes,
  article6InformationSentWhenParticipationChosen := true,
  informationAvailableInAffectedState := true, affectedAuthoritiesAndPublicCanCommentBeforeConsent := true,
  consultedOnEffectsAndMitigationWithAgreedReasonablePeriod := true,
  arrangementsEnableEffectiveParticipation := true
}
#guard domestic.safeguardsMet {}
#guard !({ domestic with reportConsultationDays := 29 }).safeguardsMet {}
#guard ({ domestic with reportConsultationDays := 0 }).safeguardsMet waiver
#guard !({ domestic with authoritiesGivenOpportunity := false }).safeguardsMet waiver
#guard neighbouringRequest.notificationRequired == .yes
#guard !consultationSafeguardsMet domestic waiver [(neighbouringRequest, {})]
#guard consultationSafeguardsMet domestic waiver [(neighbouringRequest, neighbourParticipates)]
#guard !consultationSafeguardsMet domestic waiver [(neighbouringRequest,
  { neighbourParticipates with affectedAuthoritiesAndPublicCanCommentBeforeConsent := false })]
#guard !exceptionalRouteSafeguardsMet
  (assessmentRoute works .annexI {} exceptional .undetermined .pending) [(neighbouringRequest, {})]
#guard exceptionalRouteSafeguardsMet
  (assessmentRoute works .annexI {} exceptional .undetermined .pending)
  [(neighbouringRequest, neighbourParticipates)]

private def examined : AuthorityExamination := {
  informationAndConsultationResultsDulyTakenIntoAccount := true,
  reasonedConclusionOnSignificantEffectsReached := true,
  examinationAndConclusionPrecedeGrantOfConsent := true
}
private def decision : ConsentGrant := {
  incorporatesReasonedConclusion := true, statesConditionsAndProjectFeaturesAndMeasures := true,
  describesMonitoringMeasuresWhereAppropriate := true, authoritySatisfiedConclusionStillCurrent := true
}
#guard grantSafeguardsMet examined decision true
#guard !grantSafeguardsMet { examined with examinationAndConclusionPrecedeGrantOfConsent := false }
  decision true
#guard !grantSafeguardsMet examined { decision with authoritySatisfiedConclusionStillCurrent :=
  false } true
#guard !grantSafeguardsMet examined { decision with alternativeProcedureUsed := true } true
#guard refusalSafeguardsMet true true true false false
#guard !refusalSafeguardsMet true false true false false
#guard !implementationSafeguardsMet true true true false .reuseExisting
#guard implementationSafeguardsMet true true true true .reuseExisting
#guard !decisionDisclosureMet true true true true false
#guard decisionDisclosureMet true true true true true

-- Art. 1: the decision must confer the right to proceed and the public
-- concerned includes likely affected persons and qualifying NGOs.
#guard works.withinGeneralScope .yes == .yes
#guard works.withinGeneralScope .unknown == .unknown
#guard isDevelopmentConsent true true
#guard !isDevelopmentConsent true false
#guard !isDevelopmentConsent false true
#guard (PublicConcernFacts.mk false true false false false).isPublicConcerned .naturalPerson
#guard (PublicConcernFacts.mk false false true false false).isPublicConcerned .legalPerson
#guard (PublicConcernFacts.mk false false false true true).isPublicConcerned
  (.associationOrganisationOrGroup true)
#guard !(PublicConcernFacts.mk false false false true false).isPublicConcerned .legalPerson
#guard !(PublicConcernFacts.mk false false true false false).isPublicConcerned
  (.associationOrganisationOrGroup false)

private def crossBorderAssessmentProcess : AssessmentProcess := {
  developerReportPrepared := true
  article6ConsultationsCarriedOut := true
  article7ConsultationsRelevant := true
  article7ConsultationsCarriedOut := true
  reportExaminedByAuthority := true
  supplementaryDeveloperInformationNeeded := true
  supplementaryDeveloperInformationExamined := true
  relevantConsultationInformationExamined := true
  resultsOfExaminationUsedInConclusion := true
  ownSupplementaryExaminationAppropriate := true
  ownSupplementaryExaminationUsedInConclusion := true
  reasonedConclusionOnSignificantEffectsReached := true
  reasonedConclusionIntegratedIntoArticle8aDecision := true
}

#guard crossBorderAssessmentProcess.complete
#guard !({ crossBorderAssessmentProcess with article7ConsultationsCarriedOut := false }).complete
#guard !({ crossBorderAssessmentProcess with
  supplementaryDeveloperInformationExamined := false }).complete
#guard !({ crossBorderAssessmentProcess with
  relevantConsultationInformationExamined := false }).complete
#guard !({ crossBorderAssessmentProcess with
  ownSupplementaryExaminationUsedInConclusion := false }).complete
#guard !({ crossBorderAssessmentProcess with
  reasonedConclusionIntegratedIntoArticle8aDecision := false }).complete
#guard ({ crossBorderAssessmentProcess with
  article7ConsultationsRelevant := false
  article7ConsultationsCarriedOut := false
  supplementaryDeveloperInformationNeeded := false
  supplementaryDeveloperInformationExamined := false
  ownSupplementaryExaminationAppropriate := false
  ownSupplementaryExaminationUsedInConclusion := false
}).complete

private def ngo : ReviewClaim := {
  challengeSubjectToPublicParticipationProvisions := true, qualifyingEnvironmentalNGO := true
}
#guard ngo.hasStanding .sufficientInterest
#guard !ngo.hasStanding .maintainingImpairmentOfRight
#guard ({ ngo with maintainsImpairmentOfRight := true }).hasStanding .maintainingImpairmentOfRight
#guard ngo.hasRightsCapableOfImpairment false
#guard !reviewClaimReady ngo .sufficientInterest {
  nationalStageReached := true,
  exhaustionRequiredByNationalLaw := true }
#guard reviewClaimReady ngo .sufficientInterest {
  nationalStageReached := true,
  exhaustionRequiredByNationalLaw := true, priorAdministrativeReviewExhausted := true }

-- Art. 11: apply national standing criteria and preserve both Gruber review routes.
private def affectedNeighbour : ReviewClaim := {
  otherwiseMemberOfPublicConcerned := true, sufficientInterestEstablished := true
}

#guard !affectedNeighbour.hasStanding .sufficientInterest
#guard !NegativeScreeningReview.safeguardsMet {} affectedNeighbour .sufficientInterest
#guard NegativeScreeningReview.safeguardsMet
  { directChallengeAvailable := true } affectedNeighbour .sufficientInterest
#guard NegativeScreeningReview.safeguardsMet
  { screeningReviewOnConsentChallengeAvailable := true } affectedNeighbour .sufficientInterest
#guard !NegativeScreeningReview.safeguardsMet
  { screeningReviewOnConsentChallengeAvailable := true, screeningDecisionBindsClaimant := true }
  affectedNeighbour .sufficientInterest
#guard NegativeScreeningReview.safeguardsMet {} affectedNeighbour .maintainingImpairmentOfRight

#guard ngo.ngoGroundProtected .nationalRuleImplementingEUEnvironmentalLaw
#guard ngo.ngoGroundProtected .directlyEffectiveEUEnvironmentalRule
#guard !ngo.ngoGroundProtected .other
#guard !({ ngo with qualifyingEnvironmentalNGO := false }).ngoGroundProtected
  .nationalRuleImplementingEUEnvironmentalLaw

private def lawfulReviewGrounds : ReviewGroundsRules := {
  defectsInCompletedAssessmentReviewable := true, defectsInCompletedScreeningReviewable := true
}
private def reasonableReviewCosts : ReviewCostAssessment := {
  costsWithinClaimantResources := true, costsObjectivelyReasonable := true
}
private def fairReview : ReviewProcedure := {
  independentImpartialBodyEstablishedByLaw := true,
  substantiveAndProceduralLegalityReviewable := true,
  fairEquitableTimelyAndNotProhibitivelyExpensive := true,
  practicalAccessInformationPublic := true,
  nationalStageReached := true,
  exhaustionRequiredByNationalLaw := true,
  priorAdministrativeReviewExhausted := true
}

#guard fairReview.legalSafeguardsMet true lawfulReviewGrounds reasonableReviewCosts
#guard !fairReview.legalSafeguardsMet false lawfulReviewGrounds reasonableReviewCosts
#guard !({ fairReview with practicalAccessInformationPublic := false }).legalSafeguardsMet
  true lawfulReviewGrounds reasonableReviewCosts
#guard !({ fairReview with independentImpartialBodyEstablishedByLaw := false }).legalSafeguardsMet
  true lawfulReviewGrounds reasonableReviewCosts
#guard !({ lawfulReviewGrounds with defectsInCompletedAssessmentReviewable := false }).safeguardsMet
#guard !({ lawfulReviewGrounds with defectsInCompletedScreeningReviewable := false }).safeguardsMet
#guard !({ lawfulReviewGrounds with groundsLimitedToThoseRaisedAdministratively := true }).safeguardsMet
#guard !({ lawfulReviewGrounds with applicantMustProveDefectAffectedDecision := true }).safeguardsMet
#guard !({ reasonableReviewCosts with costsWithinClaimantResources := false }).notProhibitivelyExpensive
#guard !({ reasonableReviewCosts with costsObjectivelyReasonable := false }).notProhibitivelyExpensive
#guard !reviewClaimReady ngo .sufficientInterest { fairReview with nationalStageReached := false }
#guard reviewClaimReady ngo .sufficientInterest {
  fairReview with exhaustionRequiredByNationalLaw := false, priorAdministrativeReviewExhausted := false }

-- The two transitional tests are independent and the cutoff is exclusive.
#guard screeningVersion (.occurredOn ⟨2017, 5, 15⟩) == .original
#guard screeningVersion (.occurredOn ⟨2017, 5, 16⟩) == .amended
#guard assessmentVersion .didNotOccur (.occurredOn ⟨2017, 5, 16⟩) == .amended
#guard assessmentVersion .unknown (.occurredOn ⟨2017, 5, 15⟩) == .original
#guard assessmentVersion (.occurredOn ⟨2017, 5, 15⟩) .unknown == .original
#guard assessmentVersion .unknown (.occurredOn ⟨2017, 5, 16⟩) == .unresolved
#guard assessmentVersion .didNotOccur (.occurredOn ⟨2017, 2, 30⟩) == .unresolved


-- Exact Annex I thresholds and Annex I precedence over Annex II.
#guard (NonNuclearAnnexI.coalGasification (some 500)).threshold == .yes
#guard (NonNuclearAnnexI.thermalGeneration (some 299)).threshold == .no
#guard (NonNuclearAnnexI.asbestosCement (some 20000)).threshold == .no
#guard (NonNuclearAnnexI.fourLaneRoad (some 10)).threshold == .yes
#guard (NonNuclearAnnexI.inlandWaterwayOrPort (some 1350)).threshold == .no
#guard (NonNuclearAnnexI.groundwater (some 10000000)).threshold == .yes
#guard (NonNuclearAnnexI.otherWaterTransfer (some 3000000000) (some 150000000)).threshold == .no
#guard (NonNuclearAnnexI.otherWaterTransfer (some 3000000000) (some 150000001)).threshold == .yes
#guard (NonNuclearAnnexI.pipeline (some 800) none).threshold == .no
#guard (NonNuclearAnnexI.pipeline (some 801) (some 40)).threshold == .no
#guard (NonNuclearAnnexI.pipeline (some 801) (some 41)).threshold == .yes
#guard (NonNuclearAnnexI.hens (some 60000)).threshold == .no
#guard (NonNuclearAnnexI.overheadPowerLine (some 220) (some 16)).threshold == .yes
#guard (NonNuclearAnnexI.carbonCapture .yes none).threshold == .yes
#guard (NonNuclearAnnexI.carbonCapture .unknown (some 1499999)).threshold == .unknown
#guard (NonNuclearAnnexI.carbonCapture .no (some 1500000)).threshold == .yes
#guard projectAnnexRoute noOtherNuclearHeading
  [(.airport (some 2099), .yes)] [(.airfields, .yes)] true true == .annexII
#guard projectAnnexRoute noOtherNuclearHeading
  [(.airport (some 2100), .yes)] [(.airfields, .yes)] true true == .annexI
#guard projectAnnexRoute noOtherNuclearHeading
  [(.airport none, .yes)] [(.airfields, .yes)] true true == .unresolved
#guard projectAnnexRoute noOtherNuclearHeading [] [] false true == .unresolved
#guard projectAnnexRoute noOtherNuclearHeading [] [] true false == .unresolved
#guard projectAnnexRoute noOtherNuclearHeading [] [] true true == .noModelledHeading
#guard projectAnnexRoute noOtherNuclearHeading [] [(.urbanDevelopment, .yes)] true true == .annexII

-- Arts. 9a, 10 and 10a.
#guard (AuthorityObjectivity.mk .yes .yes .no .unknown).safeguardsMet == .yes
#guard (AuthorityObjectivity.mk .yes .yes .yes .unknown).safeguardsMet == .unknown
#guard (AuthorityObjectivity.mk .yes .no .yes .yes).safeguardsMet == .no
#guard (AuthorityObjectivity.mk .yes .yes .yes .yes).safeguardsMet == .yes
#guard informationRestrictionApplies .domestic .no .yes .yes == .no
#guard informationRestrictionApplies .transmissionUnderArt7 .no .yes .yes == .yes
#guard informationRestrictionApplies .receiptUnderArt7 .no .yes .unknown == .unknown
#guard informationRestrictionApplies .receiptUnderArt7 .yes .no .yes == .no
#guard informationRestrictionApplies .transmissionUnderArt7 .no .yes .no == .no
#guard (PenaltyRules.mk .yes .yes .yes .yes).safeguardsMet == .yes
#guard (PenaltyRules.mk .no .yes .yes .yes).safeguardsMet == .no
#guard (PenaltyRules.mk .yes .yes .yes .no).safeguardsMet == .no
#guard (PenaltyRules.mk .yes .yes .unknown .yes).safeguardsMet == .unknown


-- Arts. 12 and 13: keep information available, missing and unavailable distinct.
#guard (ExperienceExchange.mk true true).complete
#guard !(ExperienceExchange.mk true false).complete
#guard reportingCycleBoundary 0 == ⟨2017, 5, 16⟩
#guard reportingCycleBoundary 1 == ⟨2023, 5, 16⟩
#guard reportingCycleBoundary 2 == ⟨2029, 5, 16⟩
#guard reportingComplete (fun _ => .yes) (fun _ => .yes) == .yes
#guard reportingComplete (fun _ => .no) (fun _ => .no) == .yes
#guard reportingComplete (fun _ => .unknown) (fun _ => .no) == .unknown
#guard reportingComplete (fun _ => .yes)
  (fun topic => if topic == .averageDirectCostsIncludingSMEImpact then .no else .yes) == .no
#guard commissionFollowUpComplete false false false false false
#guard commissionFollowUpComplete true true true true true
#guard !commissionFollowUpComplete true true true false true
#guard !commissionFollowUpComplete true false true true true
#guard nationalProvisionCommunicationComplete true true
#guard !nationalProvisionCommunicationComplete true false
#guard nationalProvisionCommunicationComplete false false

-- Arts. 14 to 16: test the date boundary, saved deadlines and scope of addressees.
#guard directiveEntryIntoForce == ⟨2012, 2, 17⟩
#guard earlierDirectiveRepealInForce ⟨2012, 2, 16⟩ == .no
#guard earlierDirectiveRepealInForce ⟨2012, 2, 17⟩ == .yes
#guard earlierDirectiveRepealInForce ⟨2012, 2, 30⟩ == .unknown
#guard mustReadAsCurrentDirective ⟨2012, 2, 16⟩ .yes == .no
#guard mustReadAsCurrentDirective ⟨2012, 2, 17⟩ .yes == .yes
#guard mustReadAsCurrentDirective ⟨2012, 2, 17⟩ .unknown == .unknown
#guard mustReadAsCurrentDirective ⟨2012, 2, 17⟩ .no == .no
#guard EarlierEIAInstrument.directive85_337.preservedTranspositionDeadline == ⟨1988, 7, 3⟩
#guard EarlierEIAInstrument.directive97_11.preservedTranspositionDeadline == ⟨1999, 3, 14⟩
#guard EarlierEIAInstrument.directive2003_35Art3.preservedTranspositionDeadline == ⟨2005, 6, 25⟩
#guard EarlierEIAInstrument.directive2009_31Art31.preservedTranspositionDeadline == ⟨2011, 6, 25⟩
example : directiveAddressee True := trivial
example : ¬ directiveAddressee False := id

-- Art. 14: verify the Annex VI row count, unique old labels and empty cells.
#guard annexVICorrelation.length == 137
#guard (annexVICorrelation.filterMap (·.repealedProvision)).length == 133
#guard (annexVICorrelation.filterMap (·.codifiedProvision)).length == 135
#guard (annexVICorrelation.filterMap (·.repealedProvision)).eraseDups.length == 133
#guard (annexVICorrelation.filterMap (·.codifiedProvision)).eraseDups.length == 135
#guard ((annexVICorrelation.filter (·.repealedProvision.isNone)).filterMap
  (·.codifiedProvision)) == ["Article 14", "Article 15", "Annex V", "Annex VI"]

#guard resolveAnnexVIReference ⟨2012, 2, 16⟩ "Article 2(2a)" == .repealNotInForce
#guard resolveAnnexVIReference ⟨2012, 2, 30⟩ "Article 2(2a)" == .invalidDate
#guard resolveAnnexVIReference directiveEntryIntoForce "Article 2(2a)" == .codified "Article 2(3)"
#guard resolveAnnexVIReference directiveEntryIntoForce "Article 7(2)-7(5)" ==
  .codified "Article 7(2)-7(5)"
#guard resolveAnnexVIReference directiveEntryIntoForce "Article 10a, fourth and fifth paragraphs" ==
  .codified "Article 11(4), first and second subparagraphs"
#guard resolveAnnexVIReference directiveEntryIntoForce "Article 11(3)" ==
  .noCorrespondingProvision
#guard resolveAnnexVIReference directiveEntryIntoForce "Article 12(1)" ==
  .noCorrespondingProvision
#guard resolveAnnexVIReference directiveEntryIntoForce "Article 15" == .citationNotListed
#guard resolveAnnexVIReference directiveEntryIntoForce "Annex I, point 22" ==
  .codified "Annex I, point 24"
#guard resolveAnnexVIReference directiveEntryIntoForce "Annex I, point 24" ==
  .codified "Annex I, point 23"
#guard resolveAnnexVIReference directiveEntryIntoForce "Annex II, point 2(d), third indent" ==
  .codified "Annex II, point 2(d)(iii)"
#guard resolveAnnexVIReference directiveEntryIntoForce "Annex III, point 2, third indent, point (h)" ==
  .codified "Annex III, point 2(c)(viii)"
#guard resolveAnnexVIReference directiveEntryIntoForce "Annex IV, point 7" ==
  .codified "Annex IV, point 8"

-- Original Art. 4, Annex III, C-75/08 and C-244/12: an airport extension below a
-- national threshold may still affect a densely populated area.
private def historicalAirportCriteria : OriginalAnnexIIIConsideration :=
  ⟨[.projectSize, .cumulationWithOtherProjects, .denselyPopulatedAreas],
   [.projectSize, .cumulationWithOtherProjects, .denselyPopulatedAreas]⟩

private def historicalAirportThreshold : OriginalThresholdRecord :=
  ⟨historicalAirportCriteria, true, .unknown⟩

private def originalAirportDetermination : OriginalScreeningRecord := {
  method := .caseByCase historicalAirportCriteria
  outcome := .assessmentNotRequired
  madeAvailableToPublic := true
  likelySignificantEffects := .no
}

#guard historicalAirportCriteria.complete
#guard !({ historicalAirportCriteria with considered := [.projectSize] }).complete
#guard historicalAirportThreshold.safeguardsMet == .unknown
#guard ({ historicalAirportThreshold with
  excludedClassUnlikelyToHaveSignificantEffects := .no }).safeguardsMet == .no
#guard ({ historicalAirportThreshold with
  excludedClassUnlikelyToHaveSignificantEffects := .yes }).safeguardsMet == .yes
#guard ({ historicalAirportThreshold with
  whenSettingCriteria := { historicalAirportCriteria with considered := [.projectSize] },
  excludedClassUnlikelyToHaveSignificantEffects := .yes }).safeguardsMet == .no
#guard (OriginalScreeningMethod.both
  { historicalAirportCriteria with considered := [.projectSize] }
  { historicalAirportThreshold with
    excludedClassUnlikelyToHaveSignificantEffects := .yes }).safeguardsMet == .no
#guard (OriginalScreeningMethod.both historicalAirportCriteria
  historicalAirportThreshold).safeguardsMet == .unknown

#guard originalAirportDetermination.safeguardsMet == .yes
#guard ({ originalAirportDetermination with
  outcome := .pending
  madeAvailableToPublic := false }).safeguardsMet == .unknown
#guard ({ originalAirportDetermination with
  outcome := .assessmentRequired
  madeAvailableToPublic := false }).safeguardsMet == .no
#guard ({ originalAirportDetermination with likelySignificantEffects := .yes }).safeguardsMet == .no
#guard ({ originalAirportDetermination with likelySignificantEffects := .unknown
  }).safeguardsMet == .unknown
#guard ({ originalAirportDetermination with
  negativeRecord := { requestFromInterestedParty := true } }).safeguardsMet == .no
#guard ({ originalAirportDetermination with
  negativeRecord := {
    requestFromInterestedParty := true
    relevantInformationAndDocumentsCommunicated := true } }).safeguardsMet == .yes
#guard ({ originalAirportDetermination with
  madeAvailableToPublic := false
  negativeRecord := {
    requestFromInterestedParty := true
    reasonsCommunicated := true } }).safeguardsMet == .no
#guard ({ originalAirportDetermination with
  negativeRecord := { determinationStatesReasons := true } }).safeguardsMet == .no
#guard ({ originalAirportDetermination with
  negativeRecord := {
    determinationStatesReasons := true
    availableInformationEnablesAppealDecision := true } }).safeguardsMet == .yes

#guard reviewOriginalScreening (.occurredOn ⟨2017, 5, 15⟩) originalAirportDetermination ==
  .original .yes
#guard reviewOriginalScreening (.occurredOn ⟨2017, 5, 16⟩) originalAirportDetermination ==
  .amended
#guard reviewOriginalScreening (.occurredOn ⟨2017, 2, 30⟩) originalAirportDetermination ==
  .unresolvedVersion
#guard reviewOriginalScreening .unknown originalAirportDetermination == .unresolvedVersion

-- Amended Art. 4: a sensitive location matters even below a numerical threshold.
private def airportCriteria : List ScreeningCriterion :=
  [.sizeAndDesign, .impactCumulation, .populationDensity]

private def airportThreshold : AmendedScreeningThreshold := {
  relevantCriteria := airportCriteria
  consideredWhenSettingThreshold := airportCriteria
  excludedClassUnlikelyToHaveSignificantEffects := some .yes
}

private def airportDetermination : AmendedScreeningRecord := {
  thresholdsAlsoUsed := some airportThreshold
  outcome := .assessmentNotRequired
  likelySignificantEffects := .no
  relevantCriteria := airportCriteria
  developerCriteriaConsidered := airportCriteria
  authorityCriteriaConsidered := airportCriteria
  developerInformation := [.wholeProjectPhysicalCharacteristics, .locationAndSensitivity,
    .environmentalAspects]
  developerTookAccountOfAvailableRelevantUnionResults := true
  authorityUsedDeveloperInformationAndRelevantUnionResults := true
  madeAvailableToPublic := true
  mainReasonsReferToRelevantAnnexIII := true
  avoidanceOrPreventionProposed := true
  proposalsRecorded := true
  elapsedDaysFromCompleteSubmission := some 90
  asSoonAsPossible := true
}

#guard airportThreshold.directOutcomeMet .excludedByCriteria .no == .yes
#guard airportThreshold.directOutcomeMet .excludedByCriteria .yes == .no
#guard airportThreshold.directOutcomeMet .excludedByCriteria .unknown == .unknown
#guard airportThreshold.directOutcomeMet .assessmentByCriteria .unknown == .yes
#guard ({ airportThreshold with
  excludedClassUnlikelyToHaveSignificantEffects := some .unknown }).safeguardsMet == .unknown
#guard ({ airportThreshold with consideredWhenSettingThreshold := [.sizeAndDesign]
  }).safeguardsMet == .no

#guard airportDetermination.safeguardsMet == .yes
#guard ({ airportDetermination with thresholdsAlsoUsed := none }).safeguardsMet == .yes
#guard ({ airportDetermination with
  thresholdsAlsoUsed := some { airportThreshold with consideredWhenSettingThreshold := [.sizeAndDesign] }
}).safeguardsMet == .no
#guard ({ airportDetermination with
  developerCriteriaConsidered := [.sizeAndDesign] }).safeguardsMet == .no
#guard ({ airportDetermination with
  authorityCriteriaConsidered := [.sizeAndDesign] }).safeguardsMet == .no
#guard ({ airportDetermination with
  authorityUsedDeveloperInformationAndRelevantUnionResults := false }).safeguardsMet == .no
#guard ({ airportDetermination with madeAvailableToPublic := false }).safeguardsMet == .no
#guard ({ airportDetermination with mainReasonsReferToRelevantAnnexIII := false
  }).safeguardsMet == .no
#guard ({ airportDetermination with proposalsRecorded := false }).safeguardsMet == .no
#guard ({ airportDetermination with
  proposalsRecorded := false
  outcome := .assessmentRequired
}).safeguardsMet == .yes
#guard ({ airportDetermination with outcome := .pending }).safeguardsMet == .unknown
#guard ({ airportDetermination with elapsedDaysFromCompleteSubmission := none
  }).safeguardsMet == .unknown
#guard ({ airportDetermination with elapsedDaysFromCompleteSubmission := some 91
  }).safeguardsMet == .no
#guard ({ airportDetermination with
  elapsedDaysFromCompleteSubmission := some 91
  extension := ⟨true, true, true⟩
}).safeguardsMet == .yes
#guard ({ airportDetermination with
  elapsedDaysFromCompleteSubmission := none
  asSoonAsPossible := false
}).safeguardsMet == .no
#guard ({ airportDetermination with likelySignificantEffects := .yes }).safeguardsMet == .no
#guard ({ airportDetermination with likelySignificantEffects := .unknown }).safeguardsMet == .unknown

private def lateAirportDetermination : AmendedScreeningRecord :=
  { airportDetermination with elapsedDaysFromCompleteSubmission := some 91 }

#guard reviewIndividualScreening (.occurredOn ⟨2017, 5, 15⟩) originalAirportDetermination
  lateAirportDetermination == .original .yes
#guard reviewIndividualScreening (.occurredOn ⟨2017, 5, 16⟩) originalAirportDetermination
  lateAirportDetermination == .amended .no
#guard reviewIndividualScreening .unknown originalAirportDetermination airportDetermination ==
  .unresolvedVersion

-- Original Arts. 2(1) and 3, C-50/09: test the authority's own investigation,
-- indirect interactions, timing and divided responsibilities.
-- Art. 3: both pathways, protected biodiversity and vulnerability to relevant risks.
private def effectWorkComplete : OriginalEffectWork := ⟨true, true, true⟩
private def effectsDescribedOnly : OriginalEffectWork := ⟨true, true, false⟩

private def riverCrossingAssessment : AmendedAuthorityAssessment := {
  direct := fun _ => effectWorkComplete
  indirect := fun _ => effectWorkComplete
  majorAccident := ⟨false, fun _ => effectsDescribedOnly⟩
  disaster := ⟨true, fun _ => effectWorkComplete⟩
  appropriateToIndividualCase := true
  particularAttentionToProtectedSpeciesAndHabitats := true
  authorityExaminedEffects := true
}

#guard riverCrossingAssessment.safeguardsMet
#guard !({ riverCrossingAssessment with authorityExaminedEffects := false }).safeguardsMet
#guard !({ riverCrossingAssessment with appropriateToIndividualCase := false }).safeguardsMet
#guard !({ riverCrossingAssessment with
  particularAttentionToProtectedSpeciesAndHabitats := false }).safeguardsMet
#guard !({ riverCrossingAssessment with
  direct := fun factor => if factor == AmendedEnvironmentalFactor.water then effectsDescribedOnly else effectWorkComplete
}).safeguardsMet
#guard !({ riverCrossingAssessment with
  indirect := fun factor =>
    if factor == AmendedEnvironmentalFactor.interactions then effectsDescribedOnly else effectWorkComplete
}).safeguardsMet
#guard !({ riverCrossingAssessment with
  disaster := ⟨true, fun factor =>
    if factor == AmendedEnvironmentalFactor.humanHealth then effectsDescribedOnly else effectWorkComplete⟩
}).safeguardsMet
#guard !({ riverCrossingAssessment with
  majorAccident := { riverCrossingAssessment.majorAccident with riskRelevantToProject := true }
}).safeguardsMet
#guard ({ riverCrossingAssessment with
  majorAccident := ⟨true, fun _ => effectWorkComplete⟩
}).safeguardsMet

private def completedOriginalAssessment : OriginalAuthorityAssessment := {
  direct := fun _ => ⟨true, true, true⟩
  indirect := fun _ => ⟨true, true, true⟩
  appropriateToIndividualCase := true
  competentAuthorityInvestigatedAndAnalysedEffects := true
  completedBeforeConsent := true
}

#guard completedOriginalAssessment.safeguardsMet
#guard !({ completedOriginalAssessment with
  direct := fun factor =>
    if factor == OriginalEnvironmentalFactor.fauna then ⟨true, false, true⟩ else ⟨true, true, true⟩
  }).safeguardsMet
#guard !({ completedOriginalAssessment with
  indirect := fun factor =>
    if factor == OriginalEnvironmentalFactor.interactions then ⟨true, true, false⟩
    else ⟨true, true, true⟩
  }).safeguardsMet
#guard !({ completedOriginalAssessment with
  competentAuthorityInvestigatedAndAnalysedEffects := false }).safeguardsMet
#guard !({ completedOriginalAssessment with completedBeforeConsent := false }).safeguardsMet
#guard !({ completedOriginalAssessment with appropriateToIndividualCase := false }).safeguardsMet
#guard !({ completedOriginalAssessment with powersDividedBetweenAuthorities := true }).safeguardsMet
#guard ({ completedOriginalAssessment with
  powersDividedBetweenAuthorities := true
  allocationEnsuresCompleteTimelyAssessment := true }).safeguardsMet

-- Original Art. 5 and Annex IV: distinguish the minimum information, relevant
-- and reasonably compilable Annex IV detail, and additional information duties.
private def originalMinimumReport : List OriginalReportItem :=
  [.projectSiteDesignAndSize, .avoidReduceAndWherePossibleRemedy,
   .dataForIdentifyingAndAssessingMainEffects, .mainAlternativesStudiedAndReasons,
   .nonTechnicalSummary]

private def completedOriginalReport : OriginalReportRecord := {
  supplied := originalMinimumReport
  appropriateForm := true
}

#guard completedOriginalReport.safeguardsMet
#guard !({ completedOriginalReport with appropriateForm := false }).safeguardsMet
#guard !originalReportHeadingsCovered [] []
  (originalMinimumReport.filter (· != .mainAlternativesStudiedAndReasons))
#guard originalReportHeadingsCovered [.forecastingMethods] [] originalMinimumReport
#guard originalReportHeadingsCovered [] [.forecastingMethods] originalMinimumReport
#guard !originalReportHeadingsCovered [.forecastingMethods] [.forecastingMethods] originalMinimumReport
#guard originalReportHeadingsCovered [.forecastingMethods] [.forecastingMethods]
  (.forecastingMethods :: originalMinimumReport)
#guard !({ completedOriginalReport with requestedOpinionBeforeConsentApplication := true }).safeguardsMet
#guard !({ completedOriginalReport with nationalRuleRequiresOpinion := true }).safeguardsMet

private def originalReportWithOpinion : OriginalReportRecord := {
  completedOriginalReport with
  requestedOpinionBeforeConsentApplication := true
  scopingOpinionIssued := true
  developerConsultedBeforeOpinion := true
  article6AuthoritiesConsultedBeforeOpinion := true
}

#guard originalReportWithOpinion.safeguardsMet
#guard !({ originalReportWithOpinion with developerConsultedBeforeOpinion := false }).safeguardsMet
#guard !({ originalReportWithOpinion with
  article6AuthoritiesConsultedBeforeOpinion := false }).safeguardsMet
#guard !({ originalReportWithOpinion with supplementaryInformationRequired := true }).safeguardsMet
#guard ({ originalReportWithOpinion with
  supplementaryInformationRequired := true
  supplementaryInformationSupplied := true }).safeguardsMet
#guard !({ originalReportWithOpinion with authorityInformationNecessary := true }).safeguardsMet
#guard ({ originalReportWithOpinion with
  authorityInformationNecessary := true
  authorityInformationMadeAvailableToDeveloper := true }).safeguardsMet

-- Directive 2014/52/EU, Art. 3(2): each early event independently preserves Arts. 3 and 5.
#guard reviewOriginalAssessment (.occurredOn ⟨2017, 5, 15⟩) .unknown
  completedOriginalAssessment completedOriginalReport == .original true true
#guard reviewOriginalAssessment .unknown (.occurredOn ⟨2017, 5, 15⟩)
  { completedOriginalAssessment with competentAuthorityInvestigatedAndAnalysedEffects := false }
  completedOriginalReport == .original false true
#guard reviewOriginalAssessment (.occurredOn ⟨2017, 5, 16⟩) .didNotOccur
  completedOriginalAssessment completedOriginalReport == .amended
#guard reviewOriginalAssessment .didNotOccur (.occurredOn ⟨2017, 2, 30⟩)
  completedOriginalAssessment completedOriginalReport == .unresolvedVersion

-- Original Art. 6: early public notice, access to later material and participation
-- while options are still open. An Art. 7 notice is conditional.
private def originalDomesticNotice : List OriginalPublicNoticeItem :=
  [.applicationForDevelopmentConsent, .assessmentProcedure,
   .competentAuthoritiesContactsAndResponseSchedule, .possibleOrDraftDecision,
   .availabilityOfArticle5Information, .informationAccessTimesPlacesAndMeans,
   .publicParticipationArrangements]

private def completeOriginalDomestic : OriginalDomesticConsultation := {
  designatedAuthoritiesCanCommentOnInformationAndApplication := true
  article5InformationForwardedToAuthorities := true
  publicInformedEarlyByAppropriateMeans := true
  publicNoticeItems := originalDomesticNotice
  article5InformationAvailableToPublicConcerned := true
  mainReportsAndAdviceAvailableAsRequired := true
  laterDecisionRelevantInformationAvailableAsRequired := true
  informationAvailableWithinReasonableTime := true
  effectiveParticipationWithOptionsOpenAndBeforeDecision := true
  nationalNotificationAndConsultationArrangementsFollowed := true
  reasonableTimeToInformPrepareAndParticipate := true
}

#guard completeOriginalDomestic.safeguardsMet false
#guard !completeOriginalDomestic.safeguardsMet true
#guard ({ completeOriginalDomestic with
  publicNoticeItems := .applicabilityOfArt7 :: originalDomesticNotice }).safeguardsMet true
#guard !({ completeOriginalDomestic with
  publicNoticeItems := originalDomesticNotice.filter (· != OriginalPublicNoticeItem.possibleOrDraftDecision)
  }).safeguardsMet false
#guard !({ completeOriginalDomestic with
  laterDecisionRelevantInformationAvailableAsRequired := false }).safeguardsMet false
#guard !({ completeOriginalDomestic with
  effectiveParticipationWithOptionsOpenAndBeforeDecision := false }).safeguardsMet false
#guard !({ completeOriginalDomestic with
  reasonableTimeToInformPrepareAndParticipate := false }).safeguardsMet false

-- Original Art. 9: public reasons, the necessary mitigation description and
-- onward disclosure in every consulted State.
private def completeOriginalDisclosure : OriginalDecisionDisclosure := {
  publicInformedUnderAppropriateProcedures := true
  decisionContentAndAnyConditionsAvailable := true
  concernsAndOpinionsOfPublicConcernedExamined := true
  mainReasonsConsiderationsAndParticipationProcessAvailable := true
}

#guard completeOriginalDisclosure.safeguardsMet
#guard !({ completeOriginalDisclosure with
  concernsAndOpinionsOfPublicConcernedExamined := false }).safeguardsMet
#guard !({ completeOriginalDisclosure with
  descriptionOfMainMitigationMeasuresNecessary := true }).safeguardsMet
#guard ({ completeOriginalDisclosure with
  descriptionOfMainMitigationMeasuresNecessary := true
  descriptionOfMainMitigationMeasuresAvailable := true }).safeguardsMet
#guard ({ completeOriginalDisclosure with consultedStates := [⟨true, true⟩] }).safeguardsMet
#guard !({ completeOriginalDisclosure with
  consultedStates := [⟨true, true⟩, ⟨true, false⟩] }).safeguardsMet

-- Original Art. 10: both exchange legs use project-State limitations.
#guard originalInformationRestrictionApplies .domestic .no .yes == .no
#guard originalInformationRestrictionApplies .transmissionUnderArt7 .no .yes == .yes
#guard originalInformationRestrictionApplies .receiptUnderArt7 .yes .no == .no
#guard originalInformationRestrictionApplies .receiptUnderArt7 .yes .unknown == .unknown

-- Original Arts. 6 to 9 and 11: keep consideration during consent and
-- available review distinct from notice after the decision.
private def originalPostAssessment : OriginalPostAssessmentRecord := {
  domestic := completeOriginalDomestic
  article5To7InformationAndConsultationResultsTakenIntoConsideration := true
  disclosure := completeOriginalDisclosure
  review := {
    independentImpartialBodyEstablishedByLaw := true
    substantiveAndProceduralLegalityReviewable := true
    fairEquitableTimelyAndNotProhibitivelyExpensive := true
    practicalAccessInformationPublic := true
  }
}

private def originalOpinionProcedure : ProceduralEvent := .occurredOn ⟨2017, 5, 15⟩

#guard reviewOriginalPostAssessment originalOpinionProcedure .unknown originalPostAssessment ==
  .original true true true true
#guard reviewOriginalPostAssessment originalOpinionProcedure .unknown
  { originalPostAssessment with
    article5To7InformationAndConsultationResultsTakenIntoConsideration := false } ==
  .original true false true true
#guard reviewOriginalPostAssessment originalOpinionProcedure .unknown
  { originalPostAssessment with review := {} } == .original true true true false
#guard reviewOriginalPostAssessment originalOpinionProcedure .unknown
  { originalPostAssessment with
    otherStates := [({ originStateAwareOfLikelySignificantEffects := .yes }, {})] } ==
  .original false true true true
#guard reviewOriginalPostAssessment originalOpinionProcedure .unknown
  { originalPostAssessment with
    domestic := { completeOriginalDomestic with
      publicNoticeItems := .applicabilityOfArt7 :: originalDomesticNotice }
    otherStates := [({ originStateAwareOfLikelySignificantEffects := .yes }, neighbourParticipates)]
    disclosure := { completeOriginalDisclosure with consultedStates := [⟨true, true⟩] } } ==
  .original true true true true
#guard reviewOriginalPostAssessment originalOpinionProcedure .unknown
  { originalPostAssessment with
    otherStates := [({ originStateAwareOfLikelySignificantEffects := .yes }, neighbourParticipates)]
    disclosure := { completeOriginalDisclosure with consultedStates := [⟨true, true⟩] } } ==
  .original false true true true
#guard reviewOriginalPostAssessment (.occurredOn ⟨2017, 5, 16⟩) .didNotOccur
  originalPostAssessment == .amended
#guard reviewOriginalPostAssessment .unknown .didNotOccur originalPostAssessment ==
  .unresolvedVersion

-- Art. 2(2)-(3): integration and the mandatory and optional concurrent routes.
#guard assessmentIntegrationPermitted .existingConsentProcedure true true
#guard !assessmentIntegrationPermitted .existingConsentProcedure false true
#guard assessmentIntegrationPermitted .otherExistingProcedure false true
#guard assessmentIntegrationPermitted .newProcedure false true
#guard !assessmentIntegrationPermitted .newProcedure true true
#guard !assessmentIntegrationPermitted .otherExistingProcedure false false

private def concurrentHabitatsAssessment : ConcurrentAssessmentRecord := {
  eiaRequired := true
  habitatsOrBirdsAssessmentAlsoRequired := true
  coordinationOrJointProcedureAppropriate := true
  fulfilsRelevantBirdsOrHabitatsRequirements := true
}

#guard !concurrentHabitatsAssessment.safeguardsMet
#guard ({ concurrentHabitatsAssessment with
  coordinationOrJointProcedureAppropriate := false }).safeguardsMet
#guard !({ concurrentHabitatsAssessment with procedure := .coordinated }).safeguardsMet
#guard ({ concurrentHabitatsAssessment with
  procedure := .coordinated
  endeavouredToCoordinateThroughDesignatedAuthority := true }).safeguardsMet
#guard !({ concurrentHabitatsAssessment with
  procedure := .joint
  fulfilsRelevantBirdsOrHabitatsRequirements := false
  endeavouredToProvideSingleAssessment := true }).safeguardsMet
#guard !({ concurrentHabitatsAssessment with
  procedure := .coordinatedAndJoint
  endeavouredToCoordinateThroughDesignatedAuthority := true }).safeguardsMet
#guard ({ concurrentHabitatsAssessment with
  procedure := .coordinatedAndJoint
  endeavouredToCoordinateThroughDesignatedAuthority := true
  contraryUnionRuleOnJointAssessment := true }).safeguardsMet
private def concurrentOtherUnionAssessment : ConcurrentAssessmentRecord := {
  eiaRequired := true
  otherUnionAssessmentAlsoRequired := true
}

#guard concurrentOtherUnionAssessment.safeguardsMet
#guard !({ concurrentOtherUnionAssessment with procedure := .joint }).safeguardsMet
#guard !concurrentAssessmentGuidanceComplete true true false
#guard concurrentAssessmentGuidanceComplete true true true
#guard concurrentAssessmentGuidanceComplete true false false

-- Original Art. 2(4), C-411/17: even urgent supply risks do not dispense
-- with the national safeguards or any applicable cross-border procedure.
private def originalElectricityExemption : ExceptionalExemption := {
  caseSpecificDecision := true
  coversOrdinaryAssessment := true
  exceptionalCase := true
  alternativeAssessmentConsidered := true
  publicInformedOfDecisionReasonsAndAnyAlternativeAssessment := true
  commissionInformedOfReasonsAndApplicableInformationBeforeConsent := true
}

#guard originalElectricityExemption.appliesUnderOriginalText
#guard !originalElectricityExemption.applies
#guard originalElectricitySupplyExemptionSafeguardsMet originalElectricityExemption true true []
#guard !originalElectricitySupplyExemptionSafeguardsMet originalElectricityExemption false true []
#guard !originalElectricitySupplyExemptionSafeguardsMet originalElectricityExemption true false []
#guard !originalElectricitySupplyExemptionSafeguardsMet
  { originalElectricityExemption with commissionInformedOfReasonsAndApplicableInformationBeforeConsent := false }
  true true []
#guard !originalElectricitySupplyExemptionSafeguardsMet originalElectricityExemption true true
  [({ originStateAwareOfLikelySignificantEffects := .yes }, {})]
#guard originalElectricitySupplyExemptionSafeguardsMet originalElectricityExemption true true
  [({ originStateAwareOfLikelySignificantEffects := .yes }, neighbourParticipates)]

-- Art. 2(4)-(5): communication duties are checked separately from exemption validity.
#guard exemptionDocumentsForwarded false false
#guard !exemptionDocumentsForwarded true false
#guard exemptionDocumentsForwarded true true
#guard exemptionAnnualReportComplete true true
#guard !exemptionAnnualReportComplete true false
#guard legislativeWaiverReportingBoundary 0 == ⟨2017, 5, 16⟩
#guard legislativeWaiverReportingBoundary 1 == ⟨2019, 5, 16⟩
#guard legislativeWaiverReportingBoundary 2 == ⟨2021, 5, 16⟩
#guard legislativeWaiverReportComplete [1, 2] [2, 1]
#guard !legislativeWaiverReportComplete [1, 2] [1]

-- Arts. 1(2)(c) and 2(1), C-411/17 and C-201/02: distinguish later identification
-- from uncertainty, and test the stage by which the assessment must be complete.
#guard effectsAssessmentStage .yes .yes == .principalDecision
#guard effectsAssessmentStage .yes .unknown == .principalDecision
#guard effectsAssessmentStage .no .yes == .implementingDecision
#guard effectsAssessmentStage .no .no == .unresolved
#guard effectsAssessmentStage .unknown .yes == .unresolved
#guard stagedAssessmentTimingMet .yes .yes true false == .yes
#guard stagedAssessmentTimingMet .yes .yes false true == .no
#guard stagedAssessmentTimingMet .no .yes false false == .no
#guard stagedAssessmentTimingMet .no .yes false true == .yes
#guard stagedAssessmentTimingMet .unknown .yes false true == .unknown

-- C-411/17: identifiable work inextricably linked to the extension is included
-- in the assessment of the whole project before the principal decision.
private def identifiableLinkedWork : LinkedWorkAssessment := {
  inextricablyLinkedToProject := .yes
  natureIdentifiableAtPrincipalStage := .yes
  effectsIdentifiableAtPrincipalStage := .yes
}

#guard identifiableLinkedWork.principalInclusionMet == .no
#guard ({ identifiableLinkedWork with
  assessedWithProjectBeforePrincipalDecision := true }).principalInclusionMet == .yes
#guard ({ identifiableLinkedWork with
  effectsIdentifiableAtPrincipalStage := .no }).principalInclusionMet == .yes
#guard ({ identifiableLinkedWork with
  effectsIdentifiableAtPrincipalStage := .unknown }).principalInclusionMet == .unknown
#guard ({ identifiableLinkedWork with inextricablyLinkedToProject := .no }).principalInclusionMet == .yes

-- Original Art. 1(3)-(4): the defence decision has distinct conditions from
-- the exclusion of projects definitively adopted by a specific legislative act.
#guard originalDefenceExclusionApplies true true true true
#guard !originalDefenceExclusionApplies false true true true
#guard !originalDefenceExclusionApplies true false true true
#guard !originalDefenceExclusionApplies true true false true
#guard !originalDefenceExclusionApplies true true true false

private def originalDetailedLegislativeConsent : OriginalLegislativeConsent := {
  specificLegislativeAct := true
  actEntitlesDeveloperToProceed := true
  relevantProjectDetailsConsideredAndDefinitivelyAdopted := true
  directiveObjectivesAchievedThroughLegislativeProcess := true
  wholeProjectInformationBeforeAdoption := originalMinimumReport
}

#guard originalDetailedLegislativeConsent.exclusionApplies
#guard !({ originalDetailedLegislativeConsent with specificLegislativeAct := false }).exclusionApplies
#guard !({ originalDetailedLegislativeConsent with actEntitlesDeveloperToProceed := false }).exclusionApplies
#guard !({ originalDetailedLegislativeConsent with
  relevantProjectDetailsConsideredAndDefinitivelyAdopted := false }).exclusionApplies
#guard !({ originalDetailedLegislativeConsent with
  furtherDecisionsNeededToEntitleDeveloperToProceed := true }).exclusionApplies
#guard !({ originalDetailedLegislativeConsent with
  directiveObjectivesAchievedThroughLegislativeProcess := false }).exclusionApplies
#guard !({ originalDetailedLegislativeConsent with
  wholeProjectInformationBeforeAdoption :=
    originalMinimumReport.filter (· != OriginalReportItem.mainAlternativesStudiedAndReasons)
  }).exclusionApplies

-- Art. 8a(6): distinguish the calendar limit from substantive currency.
private def reasonedConclusionDate : Date := ⟨2024, 5, 1⟩
private def lastValidConsentDay : Date := ⟨2025, 5, 1⟩

#guard consentBasisValidityAtGrant reasonedConclusionDate lastValidConsentDay
  (.validThrough lastValidConsentDay) == .yes
#guard consentBasisValidityAtGrant reasonedConclusionDate ⟨2025, 5, 2⟩
  (.validThrough lastValidConsentDay) == .no
#guard consentBasisValidityAtGrant reasonedConclusionDate ⟨2025, 5, 2⟩ .noFixedLimit == .yes
#guard consentBasisValidityAtGrant reasonedConclusionDate ⟨2024, 4, 30⟩ .noFixedLimit == .no
#guard consentBasisValidityAtGrant reasonedConclusionDate ⟨2025, 2, 30⟩ .noFixedLimit == .unknown
#guard consentBasisValidityAtGrant reasonedConclusionDate lastValidConsentDay .unresolved == .unknown
#guard consentBasisValidityAtGrant reasonedConclusionDate lastValidConsentDay
  (.validThrough ⟨2024, 4, 30⟩) == .unknown
#guard grantSafeguardsWithValidityMet examined decision true
  reasonedConclusionDate lastValidConsentDay (.validThrough lastValidConsentDay) == .yes
#guard grantSafeguardsWithValidityMet examined { decision with authoritySatisfiedConclusionStillCurrent := false }
  true reasonedConclusionDate lastValidConsentDay .noFixedLimit == .no
#guard grantSafeguardsWithValidityMet examined decision true
  reasonedConclusionDate ⟨2025, 5, 2⟩ (.validThrough lastValidConsentDay) == .no
#guard grantSafeguardsWithValidityMet examined
  { decision with alternativeProcedureUsed := true } true
  reasonedConclusionDate lastValidConsentDay .noFixedLimit == .no
#guard grantSafeguardsWithValidityMet examined
  { decision with
    alternativeProcedureUsed := true
    alternativeProcedureHasCurrencyMechanism := true } true
  reasonedConclusionDate lastValidConsentDay .noFixedLimit == .yes

-- Art. 8a(4): measures, selection of a monitoring procedure, and parameter and
-- duration proportionality are distinct safeguards.
private def consentMonitoring : PostConsentMonitoring := {
  applicableFeaturesAndMeasuresImplemented := true
  monitoringRequired := true
  memberStateDeterminedMonitoringProcedure := true
  parameterTypesProportionate := true
  durationProportionate := true
  route := .newArrangements
}

#guard consentMonitoring.safeguardsMet
#guard !({ consentMonitoring with applicableFeaturesAndMeasuresImplemented := false }).safeguardsMet
#guard !({ consentMonitoring with memberStateDeterminedMonitoringProcedure := false }).safeguardsMet
#guard !({ consentMonitoring with parameterTypesProportionate := false }).safeguardsMet
#guard !({ consentMonitoring with durationProportionate := false }).safeguardsMet
#guard !({ consentMonitoring with route := .absent }).safeguardsMet
#guard !({ consentMonitoring with route := .reuseExisting }).safeguardsMet
#guard ({ consentMonitoring with
  route := .reuseExisting
  reuseAppropriateToAvoidDuplication := true }).safeguardsMet
#guard ({ applicableFeaturesAndMeasuresImplemented := true } : PostConsentMonitoring).safeguardsMet

-- Amended Art. 9: both audiences receive all required information, including
-- the treatment of consultation material and affected-State comments.
private def minimumAmendedDisclosure : List AmendedDecisionInformation :=
  [.decisionContentAndAnyConditions, .mainReasonsAndConsiderations, .publicParticipationProcess,
   .consultationResultsAndArticle5To7InformationSummary, .howResultsAndInformationIncorporatedOrAddressed]

private def amendedDisclosure : AmendedDecisionDisclosure := {
  publicPromptlyInformed := true
  designatedAuthoritiesPromptlyInformed := true
  nationalNotificationProceduresFollowed := true
  publicInformation := minimumAmendedDisclosure
  designatedAuthoritiesInformation := minimumAmendedDisclosure
}

#guard amendedDisclosure.safeguardsMet
#guard !({ amendedDisclosure with publicPromptlyInformed := false }).safeguardsMet
#guard !({ amendedDisclosure with designatedAuthoritiesPromptlyInformed := false }).safeguardsMet
#guard !({ amendedDisclosure with nationalNotificationProceduresFollowed := false }).safeguardsMet
#guard !({ amendedDisclosure with designatedAuthoritiesInformation := [] }).safeguardsMet
#guard !({ amendedDisclosure with
  publicInformation := minimumAmendedDisclosure.filter
    (· != AmendedDecisionInformation.howResultsAndInformationIncorporatedOrAddressed)
  }).safeguardsMet
#guard !({ amendedDisclosure with commentsFromAffectedStateReceived := true }).safeguardsMet
#guard !({ amendedDisclosure with
  commentsFromAffectedStateReceived := true
  publicInformation := .howAffectedStateCommentsAddressed :: minimumAmendedDisclosure }).safeguardsMet
#guard ({ amendedDisclosure with
  commentsFromAffectedStateReceived := true
  publicInformation := .howAffectedStateCommentsAddressed :: minimumAmendedDisclosure
  designatedAuthoritiesInformation := .howAffectedStateCommentsAddressed :: minimumAmendedDisclosure
  consultedStates := [⟨true, true⟩] }).safeguardsMet
#guard !({ amendedDisclosure with alternativeProcedureDecisionRelevant := true }).safeguardsMet
#guard ({ amendedDisclosure with
  alternativeProcedureDecisionRelevant := true
  alternativeProcedureDecisionTakenIntoAccount := true }).safeguardsMet
#guard !({ amendedDisclosure with consultedStates := [⟨true, true⟩, ⟨false, true⟩] }).safeguardsMet
#guard !({ amendedDisclosure with consultedStates := [⟨true, false⟩] }).safeguardsMet

-- Amended Art. 5 and Annex IV: each relevant item is checked separately.
private def relevantAmendedReportDetails : List AnnexIVReportDetail :=
  [.wholeProjectPhysicalCharacteristics, .relevantDemolitionWorks,
   .currentEnvironmentalBaseline, .likelyNoProjectEvolutionWithinReasonableEffort,
   .reasonsIncludingEnvironmentalComparison, .cumulationWithExistingOrApprovedProjects,
   .transboundaryEffects, .forecastingMethodsOrEvidence, .mainUncertainties,
   .majorAccidentOrDisasterVulnerabilityEffects, .emergencyPreparednessAndResponse, .referenceListForDescriptionsAndAssessments]

private def completeAmendedReport : AmendedReportRecord := {
  minimumHeadings := report
  relevantAnnexIV := relevantAmendedReportDetails
  suppliedAnnexIV := relevantAmendedReportDetails
  procedure := reportProcedure
  developerProjectAndImpactInformationConsideredForOpinion := true
  currentKnowledgeAndMethodsAccountedForInReport := true
}

#guard completeAmendedReport.safeguardsMet
#guard !({ completeAmendedReport with
  minimumHeadings := report.filter (· != ReportItem.nonTechnicalSummary) }).safeguardsMet
#guard !({ completeAmendedReport with
  suppliedAnnexIV := relevantAmendedReportDetails.filter
    (· != AnnexIVReportDetail.likelyNoProjectEvolutionWithinReasonableEffort) }).safeguardsMet
#guard !({ completeAmendedReport with
  suppliedAnnexIV := relevantAmendedReportDetails.filter
    (· != AnnexIVReportDetail.mainUncertainties) }).safeguardsMet
#guard !({ completeAmendedReport with
  suppliedAnnexIV := relevantAmendedReportDetails.filter
    (· != AnnexIVReportDetail.emergencyPreparednessAndResponse) }).safeguardsMet
#guard !({ completeAmendedReport with
  suppliedAnnexIV := relevantAmendedReportDetails.filter
    (· != AnnexIVReportDetail.reasonsIncludingEnvironmentalComparison) }).safeguardsMet
#guard !({ completeAmendedReport with
  suppliedAnnexIV := relevantAmendedReportDetails.filter
    (· != AnnexIVReportDetail.transboundaryEffects) }).safeguardsMet
#guard ({ completeAmendedReport with
  relevantAnnexIV := [.referenceListForDescriptionsAndAssessments]
  suppliedAnnexIV := [.referenceListForDescriptionsAndAssessments] }).safeguardsMet

-- A report can contain all headings while failing a quality or procedure duty.
#guard !({ completeAmendedReport with
  developerProjectAndImpactInformationConsideredForOpinion := false }).safeguardsMet
#guard !({ completeAmendedReport with
  currentKnowledgeAndMethodsAccountedForInReport := false }).safeguardsMet
#guard !({ completeAmendedReport with
  procedure := { reportProcedure with preparedByCompetentExperts := false } }).safeguardsMet
#guard !({ completeAmendedReport with
  procedure := { reportProcedure with authorityHasAccessToSufficientExpertise := false } }).safeguardsMet
#guard !({ completeAmendedReport with
  procedure := { reportProcedure with supplementaryInformationSoughtWhenNecessary := false } }).safeguardsMet
#guard !({ completeAmendedReport with supplementaryInformationRequested := true }).safeguardsMet
#guard ({ completeAmendedReport with
  supplementaryInformationRequested := true
  requestConsistentWithAnnexIVAndDirectlyRelevantToConclusion := true }).safeguardsMet
#guard !({ completeAmendedReport with externalRiskAssessmentReused := true }).safeguardsMet
#guard ({ completeAmendedReport with
  externalRiskAssessmentReused := true
  reusedRiskInformationMeetsDirectiveRequirements := true }).safeguardsMet
#guard ({ completeAmendedReport with
  procedure := { reportProcedure with
    developerRequestsScopingOpinion := false
    scopingOpinionIssued := false }
  developerProjectAndImpactInformationConsideredForOpinion := false
  currentKnowledgeAndMethodsAccountedForInReport := false }).safeguardsMet

-- Amended Art. 6: report consultation, notice, later information and access
-- are checked separately, including the competent authority consultation.
private def amendedDomesticRecord : AmendedDomesticConsultation := {
  procedure := domestic
  environmentalLocalAndRegionalCompetencesConsideredForDesignation := true
  nationalAuthorityConsultationArrangementsFollowed := true
  publicNoticeItems := originalDomesticNotice
  article5InformationAvailableToPublicConcerned := true
  mainReportsAndAdviceAvailableAsRequiredByNationalLaw := true
  laterDecisionRelevantInformationAvailableAsRequiredByDirective2003_4 := true
  informationAvailableWithinReasonableTime := true
  accessRoute := .centralPortal
  accessAtAppropriateAdministrativeLevel := true
  nationalPublicNotificationAndConsultationArrangementsFollowed := true
}

#guard amendedDomesticRecord.safeguardsMet {} false
#guard !amendedDomesticRecord.safeguardsMet {} true
#guard ({ amendedDomesticRecord with
  publicNoticeItems := .applicabilityOfArt7 :: originalDomesticNotice }).safeguardsMet {} true
#guard !({ amendedDomesticRecord with
  procedure := { domestic with reportConsultationDays := 29 } }).safeguardsMet {} false
#guard ({ amendedDomesticRecord with accessRoute := .easilyAccessiblePoints }).safeguardsMet {} false
#guard !({ amendedDomesticRecord with accessRoute := .unavailable }).safeguardsMet {} false
#guard !({ amendedDomesticRecord with
  accessAtAppropriateAdministrativeLevel := false }).safeguardsMet {} false
#guard !({ amendedDomesticRecord with
  laterDecisionRelevantInformationAvailableAsRequiredByDirective2003_4 := false }).safeguardsMet {} false
#guard !({ amendedDomesticRecord with
  alternativeProcedureRelevantToAuthorityConsultation := true }).safeguardsMet {} false
#guard ({ amendedDomesticRecord with
  alternativeProcedureRelevantToAuthorityConsultation := true
  alternativeProcedureTakenIntoAccountInAuthorityConsultation := true }).safeguardsMet {} false
#guard ({ amendedDomesticRecord with publicNoticeItems := [] }).safeguardsMet waiver true
#guard !({ amendedDomesticRecord with
  nationalAuthorityConsultationArrangementsFollowed := false }).safeguardsMet waiver true

-- Amended Art. 7: an affected State can participate using a suitable joint body.
-- Access time, the time for forwarding views and the basis of the arrangements
-- are independent checks.
private def amendedNeighbourRecord : AmendedTransboundaryConsultation := {
  facts := { originStateAwareOfLikelySignificantEffects := .yes }
  procedure := neighbourParticipates
  affectedStateAuthoritiesAndPublicReceivedAccessWithinReasonableTime := true
  viewsCouldBeForwardedToProjectAuthorityWithinReasonableTime := true
  arrangementsAndPeriodsBasedOnArticle6_5To7 := true
}

#guard amendedNeighbourRecord.safeguardsMet
#guard !({ amendedNeighbourRecord with
  affectedStateAuthoritiesAndPublicReceivedAccessWithinReasonableTime := false }).safeguardsMet
#guard !({ amendedNeighbourRecord with
  viewsCouldBeForwardedToProjectAuthorityWithinReasonableTime := false }).safeguardsMet
#guard !({ amendedNeighbourRecord with arrangementsAndPeriodsBasedOnArticle6_5To7 := false }).safeguardsMet
#guard !({ amendedNeighbourRecord with consultationViaJointBody := true }).safeguardsMet
#guard ({ amendedNeighbourRecord with
  consultationViaJointBody := true
  jointBodyAppropriate := true }).safeguardsMet
#guard ({ amendedNeighbourRecord with
  procedure := { neighbourParticipates with participation := .no }
  viewsCouldBeForwardedToProjectAuthorityWithinReasonableTime := false }).safeguardsMet
#guard !({ amendedNeighbourRecord with
  procedure := { neighbourParticipates with participation := .no }
  arrangementsAndPeriodsBasedOnArticle6_5To7 := false }).safeguardsMet
#guard !({ amendedNeighbourRecord with
  procedure := { neighbourParticipates with participation := .unknown } }).safeguardsMet
#guard !amendedConsultationSafeguardsMet amendedDomesticRecord {} [amendedNeighbourRecord]
#guard amendedConsultationSafeguardsMet
  { amendedDomesticRecord with publicNoticeItems := .applicabilityOfArt7 :: originalDomesticNotice }
  {} [amendedNeighbourRecord]
#guard !amendedConsultationSafeguardsMet amendedDomesticRecord waiver
  [{ amendedNeighbourRecord with procedure := {} }]
#guard amendedExceptionalRouteSafeguardsMet .exemptUnderArt2_4 [amendedNeighbourRecord]
#guard !amendedExceptionalRouteSafeguardsMet .exemptUnderArt2_4
  [{ amendedNeighbourRecord with arrangementsAndPeriodsBasedOnArticle6_5To7 := false }]

-- Arts. 2(1) and 4: a reactor's mandatory assessment must precede the grant.
private def reactorConsent : PriorConsentRecord := {
  developmentConsentRequiredUnderApplicableRules := .yes
  assessmentCompletedBeforeConsentAtRequiredStages := .yes
}

#guard reactorConsent.prerequisitesMet
  (assessmentRoute works .annexI {} {} .undetermined .pending) .unknown == .yes
#guard ({ reactorConsent with assessmentCompletedBeforeConsentAtRequiredStages := .no }).prerequisitesMet
    .assessmentRequired .yes == .no
#guard ({ reactorConsent with developmentConsentRequiredUnderApplicableRules := .no }).prerequisitesMet
    .assessmentRequired .yes == .no
#guard ({ reactorConsent with assessmentCompletedBeforeConsentAtRequiredStages := .unknown }).prerequisitesMet
    .assessmentRequired .yes == .unknown

-- Arts. 2(1), 2(4) and 4: a negative determination is not conclusive where
-- likely significant effects are established for an Annex II waste facility.
#guard ({} : PriorConsentRecord).prerequisitesMet .screenedOut .no == .yes
#guard ({} : PriorConsentRecord).prerequisitesMet .screenedOut .unknown == .unknown
#guard ({ reactorConsent with assessmentCompletedBeforeConsentAtRequiredStages := .no }).prerequisitesMet
    (assessmentRoute works tenYearWasteStore.annexRoute {} {} .determination
      .assessmentNotRequired) .yes == .no
#guard AssessmentRoute.screeningRequired.priorAssessmentRequired .yes == .yes
#guard AssessmentRoute.screeningRequired.priorAssessmentRequired .no == .unknown
#guard reactorConsent.prerequisitesMet .noModelledHeading .no == .unknown
#guard reactorConsent.prerequisitesMet .exemptUnderArt2_4 .yes == .unknown

-- Arts. 2(1), 2(4) and 4(2)-(3): the choice of screening method for a
-- known Annex II waste facility does not erase independently established effects.
private def undeterminedWasteStoreScreening : AssessmentRoute :=
  assessmentRoute works tenYearWasteStore.annexRoute {} {} .undetermined .pending

#guard undeterminedWasteStoreScreening == .annexIIScreeningUndetermined
#guard ({ reactorConsent with assessmentCompletedBeforeConsentAtRequiredStages := .no }
  ).prerequisitesMet undeterminedWasteStoreScreening .yes == .no
#guard reactorConsent.prerequisitesMet undeterminedWasteStoreScreening .unknown == .unknown
#guard reactorConsent.prerequisitesMet
  (assessmentRoute works .unresolved {} {} .undetermined .pending) .yes == .unknown
#guard reactorConsent.prerequisitesMet
  (assessmentRoute works tenYearWasteStore.annexRoute {} exceptional .undetermined .pending)
  .yes == .unknown

end EuLaw.Environment.EIA
