import EuLawLean.Climate.ETSVerification

/-!
# Examples of ETS verification under Regulation 2018/2067

[Consolidation of 22 June 2025](https://eur-lex.europa.eu/eli/reg_impl/2018/2067/2025-06-22/eng).
-/

namespace EuLaw.Climate.ETSVerification.Tests

open EuLaw.Time

-- Arts. 23 and 43p. The installation's assessed monitoring category is independent of the
-- reported total. Aircraft and fuel suppliers use separate 500,000 tonne classification tests.
#guard (AnnualSource.installation .A).percent == 5
#guard (AnnualSource.installation .B).percent == 5
#guard (AnnualSource.installation .C).percent == 2
#guard (AnnualSource.aircraft 500_000).percent == 5
#guard (AnnualSource.aircraft (500_000 + 1 / 1000)).percent == 2
#guard (AnnualSource.regulatedEntity 500_000).percent == 5
#guard (AnnualSource.regulatedEntity (500_000 + 1 / 1000)).percent == 2

-- Arts. 3(6),(10), 23 and 43p. No rounding to a whole tonne at 50.05 tonnes.
private def operatorBasis := MaterialityBasis.annual (.installation .A) 1_001
#guard !operatorBasis.exceededBy 50
#guard operatorBasis.exceededBy 51
#guard !(MaterialityBasis.nonCO2Aviation 1_000).exceededBy 50
#guard (MaterialityBasis.nonCO2Aviation 1_000).exceededBy 51
#guard !(MaterialityBasis.freeAllocation (.netMeasurableHeat 200 300)).exceededBy 25
#guard (MaterialityBasis.freeAllocation (.netMeasurableHeat 200 300)).exceededBy 26
#guard (MaterialityBasis.freeAllocation (.wasteGas 400 600)).rateAndBase == (5, 1_000)
#guard (MaterialityBasis.freeAllocation (.installationEmissions 300)).rateAndBase == (5, 300)
-- A 35-unit error in one sub-installation with activity 600 exceeds its own 5% threshold.
#guard (MaterialityBasis.freeAllocation (.individualProductActivity 600)).exceededBy 35
#guard !(MaterialityBasis.climateNeutrality .heatIntensity 300).exceededBy 15
#guard (MaterialityBasis.climateNeutrality .specificBenchmarkTarget 200).exceededBy 11

private def accredited : Credential := {
  capacity := .accreditedLegalPerson, coversInstallationActivities := true, group12a := true,
  group1c := true
}
private def cleanReview : AnnualReview := { totalReported := 100_000, reasonableAssurance := true }
private def plant := AnnualSource.installation .B
private def fuelSupplier := AnnualSource.regulatedEntity 100_000
private def aircraft := AnnualSource.aircraft 100_000

-- Arts. 22, 27, 35, 43o, 43r and 43y. Uncorrected errors of the same direction in two
-- fuel streams are each below 5% but together exceed the threshold of 5,000 tonnes.
#guard cleanReview.assess plant 2026 accredited == .satisfactory
#guard cleanReview.assess fuelSupplier 2024 accredited == .outsideReportingPeriod
#guard cleanReview.assess fuelSupplier 2025 accredited == .satisfactory
#guard cleanReview.assess aircraft 2018 accredited == .outsideReportingPeriod
#guard cleanReview.assess aircraft 2019 accredited == .satisfactory
#guard { cleanReview with assessedFindings := [.corrected, .outstanding 5_000 false] }.assess
  plant 2026 accredited == .satisfactory
#guard { cleanReview with assessedFindings := [sameDirectionGroup [2_600, 2_600] false] }.assess
  fuelSupplier 2026 accredited == .adverse [.uncorrectedMaterialMisstatement]
#guard { cleanReview with assessedFindings := [.outstanding 100 true] }.assess
  plant 2026 accredited == .adverse [.uncorrectedMaterialMisstatement]
#guard { cleanReview with reasonableAssurance := false }.assess plant 2026 accredited ==
  .insufficientBasisForOpinion
#guard { cleanReview with
    reasonableAssurance := false, scopeConclusion := some .monitoringPlanNotApproved,
    assessedFindings := [.outstanding 6_000 false], nonconformitiesPreventAssurance := true }.assess
  plant 2026 accredited == .adverse [.uncorrectedMaterialMisstatement, .insufficientScope,
    .obstructiveNonconformity]
#guard { cleanReview with reasonableAssurance := false, scopeConclusion := some .necessaryDataMissing }.assess
  fuelSupplier 2026 accredited == .adverse [.insufficientScope]
#guard cleanReview.assess plant 2026 { accredited with capacity := .noEffectiveQualification } ==
  .unauthorisedVerifier
#guard cleanReview.assess fuelSupplier 2026 { accredited with group1c := false } == .unauthorisedVerifier
#guard cleanReview.assess aircraft 2026 { capacity := .authorisedNaturalPerson, group12b := true } ==
  .unauthorisedVerifier
-- Commission aviation verification guidance, §10, Fig. 10: 12a is sufficient for ordinary
-- verification of a NEATS report using only the operator's own flight/aircraft properties.
#guard accredited.mayIssueNonCO2 .flightInformationTrajectoryOrAircraftPropertiesOnly
#guard !accredited.mayIssueNonCO2 .ownPerformanceFuelPropertiesOrEstimationModule
#guard ({ capacity := .authorisedNaturalPerson, group12b := true } : Credential).mayIssueNonCO2
  .ownPerformanceFuelPropertiesOrEstimationModule

-- Art. 33. A small emitter using a simplified tool may supply some of the data itself.
-- Remote access and the absence of operator inputs are separate tests.
private def smallFlight : AviationEmissionsSimplification := ⟨true, true, true, false, true⟩
#guard smallFlight.meetsArticle33VisitConditions
#guard !smallFlight.mayOmitListedChecks
#guard { smallFlight with reportedCO2GeneratedWithoutOperatorInput := true }.mayOmitListedChecks
#guard !{ smallFlight with riskAnalysisConfirmsRemoteAccessToAllData := false }.meetsArticle33VisitConditions

-- Art. 34b. The prior registry status exception for simplified verification cannot remove
-- the separate physical visit required after two periods without such a visit.
private def airlineOfficeVisit : AviationVirtualVisit := {
  firstReportByThisVerifier := false, noPhysicalVisitInTwoPriorPeriods := false,
  significantMonitoringPlanChanges := false, previousRegistryStatusOtherThanA := true,
  eligibleUnderArticle33_2 := true, riskAnalysisSupportsVirtualVisit := true,
  allRelevantDataAccessibleRemotely := true, measuresReduceRiskForReasonableAssurance := true
}
#guard airlineOfficeVisit.mayConductVirtually
#guard { airlineOfficeVisit with eligibleUnderArticle33_2 := false }.physicalRequired
#guard { airlineOfficeVisit with firstReportByThisVerifier := true }.physicalRequired
#guard !{ airlineOfficeVisit with noPhysicalVisitInTwoPriorPeriods := true }.mayConductVirtually
#guard !{ airlineOfficeVisit with significantMonitoringPlanChanges := true }.mayConductVirtually
#guard !{ airlineOfficeVisit with measuresReduceRiskForReasonableAssurance := false }.mayConductVirtually

-- Art. 33a. Deemed verification with a consistency check still concerns the independently
-- generated non-CO2 report. Exactly 3,000 is outside the temporary relief for larger operators.
#guard aviationEffectsRoute 2024 true true true true 1_000 == .outsideReportingPeriod
#guard aviationEffectsRoute 2025 true true true false (3_000 - 1 / 1000) == .deemedVerified
#guard aviationEffectsRoute 2026 true true true false 3_000 == .deemedVerifiedWithFlightCrossCheck
#guard aviationEffectsRoute 2027 true true true false 1_000 == .deemedVerifiedWithFlightCrossCheck
#guard aviationEffectsRoute 2027 true true true true 3_000 == .deemedVerified
#guard aviationEffectsRoute 2026 false true true true 1_000 == .ordinaryVerification
#guard aviationEffectsRoute 2026 true false true true 1_000 == .ordinaryVerification
#guard aviationEffectsRoute 2026 true true false false 1_000 == .ordinaryVerification

-- Arts. 43v-43x. A category B duty-paying fuel supplier uses national metrological control
-- and a tier 3b biomass fraction, gives access to records and staff, and uses the prescribed
-- default emission/conversion factors and permitted scope factor for every stream.
private def exciseMonitoring : RegulatedEntityMonitoring := {
  lowEmissions := false, categoryAWithOnlyStandardOrEquivalentFuels := false,
  categoryAOrBWithQualifyingExciseEntityAndStreams := true, defaultEmissionAndUnitConversionFactors := true,
  biomassFraction := .tier3b true true, scopeFactorConditionForEveryStream := true
}
private def fuelChecks : ReleasedFuelChecks := {
  usesArticle75j1aMethod := true, independentEvidenceConfirmsReportedQuantities := false,
  unchangedExciseSystemQuantities := true, accessToEvidence := true,
  riskAnalysisSupportsWaiver := true, verifierDecidedToWaive := true
}
private def proposedVisitWaiver : RegulatedEntityVisit := {
  monitoring := exciseMonitoring, fuelChecks := fuelChecks, firstVerificationByThisVerifier := true,
  noVisitInTwoApplicablePriorPeriods := false, significantMonitoringPlanChanges := false,
  riskAnalysisSupportsWaiver := true, allRelevantDataAccessibleRemotely := true,
  verifierDecidedToWaiveVisit := true
}
private def asOf : Date := ⟨2027, 2, 2⟩
private def lowEmitter := { proposedVisitWaiver with
  monitoring := { exciseMonitoring with lowEmissions := true, biomassFraction := .other } }

#guard exciseMonitoring.exciseVisitRoute
#guard !{ exciseMonitoring with biomassFraction := .tier3b true false }.meetsVisitConditions
#guard !{ exciseMonitoring with biomassFraction := .tier3b false true }.meetsVisitConditions
#guard !{ exciseMonitoring with scopeFactorConditionForEveryStream := false }.meetsVisitConditions
#guard !{ exciseMonitoring with defaultEmissionAndUnitConversionFactors := false }.meetsVisitConditions
#guard { exciseMonitoring with
    categoryAOrBWithQualifyingExciseEntityAndStreams := false,
    categoryAWithOnlyStandardOrEquivalentFuels := true, biomassFraction := .defaultValue }.meetsVisitConditions
#guard proposedVisitWaiver.mayOmitSiteVisit 2026 .approved [] asOf
#guard !proposedVisitWaiver.mayOmitSiteVisit 2026 .noCompleteApplication [] asOf
#guard !proposedVisitWaiver.mayOmitSiteVisit 2026 .refused [] asOf
#guard !{ proposedVisitWaiver with fuelChecks := { fuelChecks with verifierDecidedToWaive := false } }.mayOmitSiteVisit
  2026 .approved [] asOf
#guard { fuelChecks with
    unchangedExciseSystemQuantities := false,
    independentEvidenceConfirmsReportedQuantities := true }.effectiveWaiver 2025
#guard !{ fuelChecks with accessToEvidence := false }.effectiveWaiver 2026
#guard !fuelChecks.effectiveWaiver 2027
#guard proposedVisitWaiver.visitMandatory 2027
#guard !{ proposedVisitWaiver with firstVerificationByThisVerifier := false }.visitMandatory 2027
#guard lowEmitter.mayOmitSiteVisit 2027 .noCompleteApplication [] asOf
#guard !{ lowEmitter with noVisitInTwoApplicablePriorPeriods := true }.mayOmitSiteVisit
  2027 .noCompleteApplication [] asOf
#guard !{ lowEmitter with significantMonitoringPlanChanges := true }.mayOmitSiteVisit
  2026 .noCompleteApplication [] asOf
#guard !{ lowEmitter with allRelevantDataAccessibleRemotely := false }.mayOmitSiteVisit
  2026 .noCompleteApplication [] asOf
#guard !lowEmitter.mayOmitSiteVisit 2024 .noCompleteApplication [] asOf

-- Art. 43v(6) and Reg. 1182/71 Art. 3. Two months from 30 November end on Saturday
-- 30 January. The authority may reply on Monday 1 February, or Tuesday if Monday is a holiday.
private def silence := VisitApproval.silenceSinceCompleteApplication ⟨2026, 11, 30⟩
#guard !proposedVisitWaiver.mayOmitSiteVisit 2026 silence [] ⟨2027, 2, 1⟩
#guard proposedVisitWaiver.mayOmitSiteVisit 2026 silence [] ⟨2027, 2, 2⟩
#guard !silence.effective [⟨2027, 2, 1⟩] ⟨2027, 2, 2⟩
#guard silence.effective [⟨2027, 2, 1⟩] ⟨2027, 2, 3⟩

end EuLaw.Climate.ETSVerification.Tests
