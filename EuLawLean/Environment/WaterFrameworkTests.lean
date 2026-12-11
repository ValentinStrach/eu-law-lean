import EuLawLean.Environment.WaterFramework

namespace EuLaw.Environment.WaterFramework

open EuLaw.Time

-- Timetable: Arts. 3(8), 5, 8(2), 11(7), 13(6), 24 and 25.
#guard entryIntoForce == ⟨2000, 12, 22⟩
#guard competentAuthorityListDeadline [] == ⟨2004, 6, 22⟩
-- Three months from 30 November 2025 end on Saturday 28 February 2026, so on Monday 2 March.
#guard competentAuthorityChangeDeadline [] ⟨2025, 11, 30⟩ == ⟨2026, 3, 2⟩
#guard competentAuthorityChangeDeadline [] ⟨2026, 1, 15⟩ == ⟨2026, 4, 15⟩
#guard characterisationDeadline == ⟨2004, 12, 22⟩
#guard characterisationReview 0 == ⟨2013, 12, 22⟩
#guard characterisationReview 2 == ⟨2025, 12, 22⟩
#guard monitoringOperational == ⟨2006, 12, 22⟩
#guard programmeEstablished .general == ⟨2009, 12, 22⟩
#guard measuresOperational .general == ⟨2012, 12, 22⟩
#guard measuresOperational .mayotte == ⟨2018, 12, 22⟩
-- 22 December 2024 is a Sunday: the three-year period ends on Monday 23 December 2024.
#guard revisedMeasureOperational [] ⟨2021, 12, 22⟩ == ⟨2024, 12, 23⟩

-- Arts. 13(6) and (7): first plan 2009, updates 2015, 2021, 2027, 2033; Mayotte six years later.
#guard planDeadline .general 0 == ⟨2009, 12, 22⟩
#guard planDeadline .general 3 == ⟨2027, 12, 22⟩
#guard planDeadline .general 4 == ⟨2033, 12, 22⟩
#guard planDeadline .mayotte 0 == ⟨2015, 12, 22⟩
#guard planDeadline .mayotte 1 == ⟨2021, 12, 22⟩
#guard programmeReview .general 1 == ⟨2015, 12, 22⟩

-- Art. 4(1): good status by 22 December 2015; Mayotte 22 December 2021.
#guard objectiveDeadline .general == ⟨2015, 12, 22⟩
#guard objectiveDeadline .mayotte == ⟨2021, 12, 22⟩

-- Annex V 1.4.2: a river with good invertebrates, high fish and moderate nutrients is moderate.
private def riverElements : List QualityElement :=
  [⟨.biological, .good⟩, ⟨.biological, .high⟩, ⟨.physicoChemical, .moderate⟩,
   ⟨.hydromorphological, .poor⟩]

#guard ecologicalStatus riverElements == .moderate
#guard !(ecologicalStatus riverElements).atLeastGood
-- Hydromorphological elements do not set the class (Annex V 1.4.2(i)).
#guard ecologicalStatus [⟨.biological, .good⟩, ⟨.hydromorphological, .bad⟩] == .good
#guard ecologicalStatus [] == .high
-- Annex V 1.2: hydromorphological elements decide between high and good.
#guard ecologicalStatus [⟨.biological, .high⟩, ⟨.hydromorphological, .good⟩] == .good
#guard ecologicalStatus [⟨.biological, .high⟩, ⟨.hydromorphological, .high⟩] == .high
#guard coreStatus [⟨.biological, .high⟩, ⟨.hydromorphological, .poor⟩] == .high

-- Art. 2(18): good ecological status alone is not good surface water status.
private def lakeFailingChemistry : SurfaceWaterBody :=
  { nature := .natural, elements := [⟨.biological, .high⟩], chemical := .failingToAchieveGood }

private def lakeGood : SurfaceWaterBody :=
  { nature := .natural, elements := [⟨.biological, .good⟩], chemical := .good }

#guard !lakeFailingChemistry.goodSurfaceWaterStatus
#guard lakeGood.goodSurfaceWaterStatus
#guard lakeGood.statusObjectiveMet

-- Art. 2(23) and Art. 4(1)(a)(iii): a heavily modified canal at good potential.
private def canal : SurfaceWaterBody :=
  { nature := .heavilyModified, elements := [⟨.biological, .good⟩], chemical := .good }

private def canalModerate : SurfaceWaterBody :=
  { nature := .artificial, elements := [⟨.physicoChemical, .moderate⟩], chemical := .good }

#guard canal.goodEcologicalPotential
#guard canal.statusObjectiveMet
#guard !canalModerate.statusObjectiveMet
#guard StatusClass.high.toPotential == .goodAndAbove
#guard !lakeGood.goodEcologicalPotential

-- Art. 2(19) and (20): groundwater status.
#guard (GroundwaterBody.mk .good .good).status == .good
#guard (GroundwaterBody.mk .good .poor).status == .poor
#guard (GroundwaterBody.mk .poor .good).status == .poor

-- Art. 2(42) and C-461/13: Weser deepening, one element falls one class.
private def weserChanges : List ElementChange :=
  [⟨.biological, .good, .moderate, false⟩, ⟨.physicoChemical, .moderate, .moderate, false⟩]

#guard bodyDeteriorated weserChanges
#guard ecologicalStatus (weserChanges.map ElementChange.beforeElement) == .moderate
#guard ecologicalStatus (weserChanges.map ElementChange.afterElement) == .moderate
-- A hydromorphological element falling from high to good also counts (Art. 2(42)).
#guard bodyDeteriorated [⟨.hydromorphological, .high, .good, false⟩]
-- With high biology, that hydromorphological drop lowers the body from high to good.
private def hydroDrop : List ElementChange :=
  [⟨.biological, .high, .high, false⟩, ⟨.hydromorphological, .high, .good, false⟩]

#guard ecologicalStatus (hydroDrop.map ElementChange.beforeElement) == .high
#guard ecologicalStatus (hydroDrop.map ElementChange.afterElement) == .good
#guard bodyDeteriorated hydroDrop
-- Lowest class: any further decline counts; a decline within the good class does not.
#guard bodyDeteriorated [⟨.biological, .bad, .bad, true⟩]
#guard !bodyDeteriorated [⟨.biological, .good, .good, true⟩]
-- An improvement is not a deterioration.
#guard !bodyDeteriorated [⟨.biological, .poor, .moderate, false⟩]

-- Art. 4(2): the most stringent objective.
#guard mostStringent [.good, .high, .moderate] == .high
#guard mostStringent [] == .bad

-- Art. 4(3): navigation canal.
private def portDesignation : DesignationCase :=
  { adverselyAffected := [.navigationOrRecreation], noBetterOption := true, reasonsInPlan := true,
    otherBodiesNotCompromised := true }

private def noUseDesignation : DesignationCase := { portDesignation with adverselyAffected := [] }

#guard portDesignation.allowed
#guard !noUseDesignation.allowed
#guard !({ portDesignation with otherBodiesNotCompromised := false } : DesignationCase).allowed

-- Art. 4(4): nutrient pressure, two further updates (2021 and 2027).
private def nitrateExtension : ExtensionCase :=
  { region := .general, furtherUpdates := 2, technicalFeasibility := false,
    disproportionateCost := true, naturalConditions := false, setOutInPlan := true,
    naturalConditionsBeyondTwoUpdates := false, measuresSummaryInPlan := true,
    statusChanges := [⟨.biological, .moderate, .moderate, false⟩],
    otherBodiesNotCompromised := true }

private def thirdUpdate : ExtensionCase := { nitrateExtension with furtherUpdates := 3 }

private def slowRecovery : ExtensionCase :=
  { nitrateExtension with
    furtherUpdates := 3
    naturalConditions := true
    naturalConditionsBeyondTwoUpdates := true }

private def mayotteExtension : ExtensionCase := { nitrateExtension with region := .mayotte }

private def deterioratingExtension : ExtensionCase :=
  { nitrateExtension with statusChanges := [⟨.biological, .moderate, .poor, false⟩] }

private def noReason : ExtensionCase := { nitrateExtension with disproportionateCost := false }

#guard nitrateExtension.valid
#guard nitrateExtension.deadline == ⟨2027, 12, 22⟩
#guard !thirdUpdate.valid
#guard slowRecovery.valid
#guard slowRecovery.deadline == ⟨2033, 12, 22⟩
#guard mayotteExtension.valid
#guard mayotteExtension.deadline == ⟨2033, 12, 22⟩
#guard !deterioratingExtension.valid
#guard !noReason.valid

-- Art. 4(5): mining-affected stream.
private def miningStream : LessStringentCase :=
  { infeasibleOrDisproportionate := true, noBetterMeans := true, bestPossibleStatus := true,
    statusChanges := [], inPlanAndReviewed := true, otherBodiesNotCompromised := true }

private def miningStreamWorse : LessStringentCase :=
  { miningStream with statusChanges := [⟨.physicoChemical, .poor, .bad, false⟩] }

#guard miningStream.allowed
#guard !miningStreamWorse.allowed

-- Art. 4(6): prolonged drought.
private def drought : TemporaryDeteriorationCase :=
  { cause := .naturalOrForceMajeure, practicableSteps := true, conditionsInPlan := true,
    measuresInProgramme := true, reviewedAnnually := true, summaryInNextUpdate := true,
    otherBodiesNotCompromised := true }

private def plannedDrawdown : TemporaryDeteriorationCase := { drought with cause := .other }

private def droughtNoReview : TemporaryDeteriorationCase := { drought with reviewedAnnually := false }

#guard drought.excused
#guard !plannedDrawdown.excused
#guard !droughtNoReview.excused

-- Art. 4(7): a hydropower dam and a tourism project.
private def dam : NewModificationCase :=
  { activity := .physicalModification, failure := .surfaceDeterioration .good .poor,
    mitigation := true, reasonsInPlan := true, overridingInterest := true,
    noBetterOption := true, otherBodiesNotCompromised := true }

private def resortHighToGood : NewModificationCase :=
  { dam with
    activity := .sustainableHumanDevelopment
    failure := .surfaceDeterioration .high .good }

private def resortGoodToModerate : NewModificationCase :=
  { resortHighToGood with failure := .surfaceDeterioration .good .moderate }

private def damNoMitigation : NewModificationCase := { dam with mitigation := false }

#guard dam.excused
#guard resortHighToGood.excused
#guard !resortGoodToModerate.excused
#guard !damNoMitigation.excused

-- Art. 4(7a): dredging for a bridge pier.
private def bridgeWorks : ShortTermImpactCase :=
  { biological := true, monthsDetectable := 30, notFromDischarges := true,
    exAnteAssessed := true, exPostVerified := true, mitigation := true, summaryInPlan := true,
    otherBodiesNotCompromised := true }

private def bridgeTurbidity : ShortTermImpactCase := { bridgeWorks with biological := false }

private def bridgeDischarge : ShortTermImpactCase := { bridgeWorks with notFromDischarges := false }

#guard bridgeWorks.excused
#guard !bridgeTurbidity.excused
#guard !bridgeDischarge.excused
#guard shortTermLimitMonths false == 12

-- Art. 4(7b): relocation of harbour sediment.
private def harbourSediment : RelocationCase :=
  { noNetIncreaseInLoad := true, practicableSteps := true,
    compositionEstablishedNoRiskIncrease := true, receivingBodyAlreadyFailing := true,
    noExtraDrinkingWaterTreatment := true, abstractionZoneProhibited := true,
    noBetterOption := true, priorAuthorisation := true, summaryInPlan := true,
    otherBodiesNotCompromised := true }

private def harbourNoZone : RelocationCase := { harbourSediment with abstractionZoneProhibited := false }

#guard harbourSediment.excused
#guard !harbourNoZone.excused

-- Arts. 3 and 13: the Danube is international; a national plan alone does not suffice.
#guard districtKind .severalMemberStates == .international
#guard planArrangementOk .international .singleInternationalPlan
#guard planArrangementOk .international .nationalPartsOnly
#guard !planArrangementOk .international .nationalPlan
#guard planArrangementOk .national .nationalPlan
#guard planArrangementOk .internationalBeyondUnion .nationalPartsOnly

-- Art. 7(1): a village well serving 60 persons with 8 m3 a day.
#guard identifiedForDrinkingWater 8 60 false
#guard !identifiedForDrinkingWater 10 50 false
#guard identifiedForDrinkingWater 0 0 true
#guard !monitoredForDrinkingWater 100
#guard monitoredForDrinkingWater 101

-- Art. 9: agriculture exempted under Art. 9(4).
private def pricing : CostRecoveryPolicy :=
  { incentivePricing := true, adequateContribution := fun s => s != .agriculture,
    art9_4Exemption := fun s => s == .agriculture }

private def pricingNoExemption : CostRecoveryPolicy := { pricing with art9_4Exemption := fun _ => false }

#guard pricing.compliant
#guard !pricingNoExemption.compliant
#guard costRecoveryYear == 2010

-- Art. 10: BAT limit 50, quality standard requires 20.
#guard appliedEmissionLimit 50 (some 20) == 20
#guard appliedEmissionLimit 50 (some 80) == 50
#guard appliedEmissionLimit 50 none == 50

-- Art. 11: programmes and groundwater discharges.
#guard programmeHasBasicMeasures BasicMeasure.all
#guard !programmeHasBasicMeasures [.unionLegislation, .pointSources]
#guard directDischargeAuthorisable .carbonDioxideStorage true
#guard !directDischargeAuthorisable .otherDischarge true
#guard !directDischargeAuthorisable .geothermalReinjection false
#guard ({ causesInvestigated := true, permitsReviewed := true, monitoringAdjusted := true, additionalMeasures := false, exceptionalNaturalCause := true } : UnlikelyToAchieveResponse).compliant
#guard !({ causesInvestigated := true, permitsReviewed := false, monitoringAdjusted := true, additionalMeasures := true, exceptionalNaturalCause := false } : UnlikelyToAchieveResponse).compliant

-- Art. 14: third cycle, period beginning 22 December 2021.
#guard consultationDeadline .timetable ⟨2021, 12, 22⟩ == ⟨2018, 12, 22⟩
#guard consultationDeadline .draftPlan ⟨2021, 12, 22⟩ == ⟨2020, 12, 22⟩
#guard publishedInTime .draftPlan ⟨2021, 12, 22⟩ ⟨2020, 12, 21⟩
#guard !publishedInTime .interimOverview ⟨2021, 12, 22⟩ ⟨2020, 1, 15⟩
#guard commentPeriodOk [] ⟨2020, 12, 22⟩ ⟨2021, 6, 22⟩
#guard !commentPeriodOk [] ⟨2020, 12, 22⟩ ⟨2021, 6, 21⟩
-- Six months from 20 December 2025 end on Saturday 20 June 2026, so on Monday 22 June.
#guard !commentPeriodOk [] ⟨2025, 12, 20⟩ ⟨2026, 6, 20⟩
#guard commentPeriodOk [] ⟨2025, 12, 20⟩ ⟨2026, 6, 22⟩

end EuLaw.Environment.WaterFramework
