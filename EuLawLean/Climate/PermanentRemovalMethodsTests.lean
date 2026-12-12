import EuLawLean.Climate.PermanentRemovalMethods

/-!
# Examples of the permanent carbon removal certification methods

[Delegated Regulation (EU) 2026/285, Arts. 1-5 and Annex](https://eur-lex.europa.eu/eli/reg_del/2026/285/oj/eng).
-/

namespace EuLaw.Climate.PermanentRemovalMethods.Tests

open EuLaw.Time

private def audit : Date := ⟨2027, 5, 12⟩

-- Arts. 2-5 and Annex section 1.2: an activity plan can cover more than one certification period.
#guard entryIntoForce == ⟨2026, 5, 7⟩
#guard Method.daccs.validPeriods 15 1
#guard !Method.bioCCS.validPeriods 15.01 1
#guard Method.biochar.validPeriods 5 0.5
#guard !Method.biochar.validPeriods 5.01 1
#guard !Method.daccs.validPeriods 15 1.01
#guard Method.biochar.validPeriods 0.5 1
#guard Method.daccs.baseline == 0 && Method.bioCCS.baseline == 0 && Method.biochar.baseline == 0

-- Arts. 2-4, sections 2.3.1 and 2.3.6. Distinguish the 2% materiality threshold for selected
-- emission sources from the 2.5% and 20% endpoints for the period's total uncertainty.
#guard uncertaintyDecision 0 == .applyFactor 1
#guard uncertaintyDecision 0.02499 == .applyFactor 1
#guard uncertaintyDecision 0.025 == .applyFactor 0.975
#guard uncertaintyDecision 0.20 == .applyFactor 0.80
#guard uncertaintyDecision 0.20001 == .noUnitsForPeriod
#guard uncertaintyDecision (-0.01) == .invalidInput
#guard EmissionSource.eligibleCapital.directAssessment 199.99 10_000 == some false
#guard EmissionSource.eligibleCapital.directAssessment 200 10_000 == some true
#guard EmissionSource.eligibleInput.directAssessment 201 10_000 == some true
#guard EmissionSource.newlyIdentified.directAssessment 201 10_000 == some true
#guard EmissionSource.identifiedOrdinary.directAssessment 1 10_000 == some true
#guard EmissionSource.eligibleCapital.directAssessment (-1) 10_000 == none

-- Arts. 1-3 and Annex section 2.1.3. A by-product stream is 80% biogenic, and the operator
-- assigns half of the eligible capture to this framework. All 100 tonnes are sent for storage.
-- The segregated route measures 90 tonnes injected across two sites. Only 36 qualify before
-- uncertainty. Half of capture GHGs plus all attributable transport/storage GHGs totals 5.
private def existingSupply : BiogenicSupply := {
  qualifyingBiogenicByproduct := true, processAdjustedSolelyToIncreaseCO2PerOutput := false,
  cropDerivedCaptureEnergyOtherThanRecoveredHeat := false, bioenergy := .otherHeatOrPower 100 105 5
}
private def byproduct : CaptureActivity := {
  origin := .biogenic existingSupply, captureFacilityInUnion := true, operatorIsCaptureFacility := true,
  claimedStorageOperationalAndPermitted := true, originConfirmed := true,
  etsMonitorsBiogenicAmount := false, givesImmediateAccessForOriginChecks := true
}
private def segregated : CapturePeriod := {
  activityPeriodYears := 15, certificationPeriodYears := 1,
  atmosphericOrBiogenicTonnes := 80, fossilTonnes := 20, designatedFraction := 0.5,
  accounting := .injection true true [40, 50], captureEmissions := 4, transportEmissions := 1,
  storageEmissions := 2, uncertainty := 0.025
}
#guard segregated.signedBeforeUncertainty == some (-36)
#guard segregated.associatedEmissions == some 5
#guard segregated.assess byproduct audit == .positiveBenefit 30.1
#guard segregated.assess byproduct ⟨2026, 5, 6⟩ == .outsideTemporalScope
#guard segregated.assess byproduct ⟨2026, 5, 7⟩ == .positiveBenefit 30.1
#guard { segregated with uncertainty := 0.2 }.assess byproduct audit == .positiveBenefit 23.8
#guard { segregated with uncertainty := 0.2001 }.assess byproduct audit == .uncertaintyBarsUnits
#guard { segregated with accounting := .injection true false [90] }.assess byproduct audit == .invalidInput
#guard { segregated with accounting := .injection false true [45] }.assess byproduct audit == .invalidInput
#guard { segregated with designatedFraction := 1.01 }.assess byproduct audit == .invalidInput
#guard { segregated with
    atmosphericOrBiogenicTonnes := 0, fossilTonnes := 0 }.signedBeforeUncertainty == none
#guard { segregated with
    designatedFraction := 0, transportEmissions := 0, storageEmissions := 0 }.assess
  byproduct audit == .nonpositiveBenefit 0
#guard segregated.assess { byproduct with origin := .biogenic { existingSupply with qualifyingBiogenicByproduct := false } } audit == .unmetCaptureCriteria
#guard segregated.assess { byproduct with captureFacilityInUnion := false } audit == .unmetCaptureCriteria
#guard segregated.assess { byproduct with operatorIsCaptureFacility := false } audit == .unmetCaptureCriteria
#guard segregated.assess { byproduct with originConfirmed := false } audit == .unmetCaptureCriteria
#guard segregated.assess { byproduct with givesImmediateAccessForOriginChecks := false } audit == .unmetCaptureCriteria
#guard segregated.assess { byproduct with
  givesImmediateAccessForOriginChecks := false, etsMonitorsBiogenicAmount := true } audit == .positiveBenefit 30.1

-- Annex section 4.3.1. Capacity can rise by the necessary 5 MW, but an extra 0.1 MW fails.
-- At a qualifying recent plant the viability test switches to strictly positive NPV.
#guard !(BioenergySafeguard.otherHeatOrPower 100 105.1 5).met
#guard !(BioenergySafeguard.recentPlantOrConversion (some 0)).met
#guard !(BioenergySafeguard.recentPlantOrConversion none).met
#guard (BioenergySafeguard.recentPlantOrConversion (some 0.01)).met
#guard !{ byproduct with origin := .biogenic { existingSupply with
    cropDerivedCaptureEnergyOtherThanRecoveredHeat := true, bioenergy := .exemptFacility } }.meetsCaptureCriteria
#guard !{ byproduct with origin := .biogenic { existingSupply with
    processAdjustedSolelyToIncreaseCO2PerOutput := true } }.meetsCaptureCriteria

-- Only attributable transport/storage losses are inputs to Eq. [8]. Scaling them by the
-- framework fraction again would give 38 instead of 36 before uncertainty.
private def shared := { segregated with accounting := .attributedLosses 3 1 }
-- No captured CO2 and one tonne of purported energy-export credits cannot generate a unit.
#guard { shared with
    accounting := .attributedLosses 0 0, atmosphericOrBiogenicTonnes := 0, designatedFraction := 1,
    captureEmissions := -1, transportEmissions := 0, storageEmissions := 0,
    uncertainty := 0 }.assess byproduct audit == .invalidInput
#guard { shared with certificationPeriodYears := 1.001 }.assess byproduct audit == .unmetCaptureCriteria
#guard shared.signedBeforeUncertainty == some (-36)
#guard shared.assess byproduct audit == .positiveBenefit 30.1
#guard { shared with uncertainty := 0, captureEmissions := 66 }.assess byproduct audit == .nonpositiveBenefit 0
#guard { shared with uncertainty := 0, captureEmissions := 68 }.assess byproduct audit == .nonpositiveBenefit (-1)
private def ambient := { byproduct with origin := .directAir true }
private def airPeriod := { shared with
  atmosphericOrBiogenicTonnes := 1_000, fossilTonnes := 0, designatedFraction := 1,
  accounting := .attributedLosses 5 2, uncertainty := 0.02,
  captureEmissions := 40, transportEmissions := 10, storageEmissions := 3 }
#guard airPeriod.assess ambient audit == .positiveBenefit 940
#guard airPeriod.assess { ambient with origin := .directAir false } audit == .unmetCaptureCriteria
#guard airPeriod.assess { ambient with claimedStorageOperationalAndPermitted := false } audit == .unmetCaptureCriteria

-- Annex sections 1.2.1.2 and 1.2.2.2. At the second geological transfer, monitoring has
-- ended for both sites. On unsupervised soil the period is measured from the certification
-- period end, which can be months after the application itself.
#guard !geologicalMonitoringCompleted [some ⟨2051, 2, 1⟩, none] ⟨2052, 1, 1⟩
#guard !geologicalMonitoringCompleted [some ⟨2051, 2, 1⟩, some ⟨2052, 1, 1⟩] ⟨2051, 12, 31⟩
#guard geologicalMonitoringCompleted [some ⟨2051, 2, 1⟩, some ⟨2052, 1, 1⟩] ⟨2052, 1, 1⟩
#guard (BiocharMonitoring.directlyOverseenSoil ⟨2026, 6, 1⟩).endDate == some ⟨2026, 6, 1⟩
#guard (BiocharMonitoring.otherSoil ⟨2026, 12, 31⟩).endDate == some ⟨2027, 12, 31⟩
#guard (BiocharMonitoring.incorporated none).endDate == none
#guard (BiocharMonitoring.incorporated (some ⟨2026, 8, 15⟩)).endDate == some ⟨2026, 8, 15⟩

-- Art. 4, Annex sections 1.1.2, 2.2.3 and 3.2. Of a batch produced previously only 10 dry
-- biogenic tonnes were incorporated at this destination this period. At 80% organic carbon
-- and a 60% assessed permanence fraction, Eq. [44] gives 17.5872 tonnes of CO2 removed.
private def production : BiocharActivity := {
  productionAndStorageInUnion := true, productionSitesSameOwnerAndTechnology := true,
  attainedTreatmentTemperatureC := 350, designedToCaptureOrDestroyAllMethane := true,
  qualifyingUseOfCoproductHeat := true, mobileAndHeatUseImpracticable := false
}
private def batch : BiocharBatch := {
  sameSiteAndQualifyingProductionBatch := true, destination := .incorporation .concrete,
  chainOfCustodyEstablished := true, expectedNonBiogenicCarbonShare := 0.02,
  biogenicShareDeterminedByCarbon14 := false, biogenicDryTonnesAppliedOrIncorporated := 10,
  organicCarbonFraction := 0.8, hydrogenToOrganicCarbon := 0.7, permanence := .assessedReflectance 0.6,
  expectedBiocharShareOfEnergyOutput := 0.49, wasteOrResidueFeedstock := false
}
#guard batch.signedGross production == some (-17.5872)
#guard { batch with biogenicDryTonnesAppliedOrIncorporated := 0 }.signedGross production == some 0
#guard { batch with hydrogenToOrganicCarbon := 0.7001 }.signedGross production == none
#guard { batch with organicCarbonFraction := 1.01 }.signedGross production == none
#guard { batch with expectedNonBiogenicCarbonShare := 0.0201 }.signedGross production == none
#guard { batch with
    expectedNonBiogenicCarbonShare := 0.0201, biogenicShareDeterminedByCarbon14 := true }.signedGross
  production == some (-17.5872)
#guard { batch with expectedBiocharShareOfEnergyOutput := 0.50 }.signedGross production == none
#guard { batch with
    expectedBiocharShareOfEnergyOutput := 0.50, wasteOrResidueFeedstock := true }.signedGross
  production == some (-17.5872)
#guard { batch with destination := .incorporation .other }.signedGross production == none
#guard batch.signedGross { production with attainedTreatmentTemperatureC := 349.99 } == none
#guard batch.signedGross { production with qualifyingUseOfCoproductHeat := false } == none
#guard batch.signedGross { production with
    qualifyingUseOfCoproductHeat := false, mobileAndHeatUseImpracticable := true } == some (-17.5872)
#guard batch.signedGross { production with productionAndStorageInUnion := false } == none
#guard batch.signedGross { production with productionSitesSameOwnerAndTechnology := false } == none
#guard { batch with chainOfCustodyEstablished := false }.signedGross production == none
#guard biocharAssociatedEmissions 1.2 0.3 0.15 == some 1.65
#guard biocharAssociatedEmissions 1.2 (-0.3) 0.15 == none

-- Older, uncertified applications count on the same land. Exactly 50 t/ha is admissible;
-- neither the threshold nor mixing with another material displaces the co-processing bar.
#guard { batch with destination := .agriculturalOrForest true true true 45 5 false }.signedGross production == some (-17.5872)
#guard { batch with destination := .agriculturalOrForest true true true 45 5.01 false }.signedGross production == none
#guard { batch with destination := .agriculturalOrForest true true true 45 5 true }.signedGross production == none
#guard { batch with destination := .agriculturalOrForest true false true 45 5 false }.signedGross production == none
#guard { batch with destination := .agriculturalOrForest true true false 45 5 false }.signedGross production == none
#guard !(BiocharUse.landscapingLandfillOrFilling false true true).meetsUseCriteria
#guard !(BiocharUse.landscapingLandfillOrFilling true false true).meetsUseCriteria
#guard (BiocharUse.landscapingLandfillOrFilling true true true).meetsUseCriteria
#guard (BiocharUse.incorporation .cement).meetsUseCriteria && (BiocharUse.incorporation .asphalt).meetsUseCriteria

-- Eq. [63], Table 9: at 10 °C use the 10-degree row, slightly above it use 15 °C.
#guard tabulatedPermanence 5 0.5 == some 0.858
#guard tabulatedPermanence 10 0.5 == some 0.676
#guard tabulatedPermanence 10.01 0.5 == some 0.5695
#guard tabulatedPermanence 20 0.5 == some 0.511
#guard tabulatedPermanence 25 0.7 == some 0.3543
#guard tabulatedPermanence 25.01 0.7 == none
#guard tabulatedPermanence 15 0.71 == none
#guard { batch with hydrogenToOrganicCarbon := 0.5, permanence := .decayAt 10 }.signedGross
  production == some (-19.814912)

end EuLaw.Climate.PermanentRemovalMethods.Tests
