import EuLawLean.Transport.GoodsRoadChecks

/-! # Administrative road-check cases under Directive (EU) 2022/1999 -/

namespace EuLaw.Transport.GoodsRoadChecks.Tests

open EuLaw.Time EuLaw.Institutions

private def truck : Vehicle := ⟨true, 4, 80, false⟩
private def delivery : Operation := {
  vehicle := truck, inTerritoryOrEnteringFromThirdCountry := true,
  publicRoadInStateForSomePart := true, coveredGoods := true }
private def june23 : Date := ⟨2026, 6, 23⟩
private def june24 : Date := ⟨2026, 6, 24⟩

-- Arts. 1-3: an operation partly on public roads can be in scope, including a terminal
-- stop. The vehicle's registered origin does not decide the applicability of the Directive.
#guard entryIntoForce == ⟨2022, 11, 13⟩
#guard reportingAmendmentInForce == ⟨2024, 5, 20⟩
#guard editionOn ⟨2022, 11, 12⟩ == none
#guard editionOn entryIntoForce == some .codification
#guard editionOn ⟨2026, 11, 31⟩ == none
#guard editionOn june23 == some .codification
#guard editionOn june24 == some .revised2026
#guard delivery.covered
#guard !({ delivery with publicRoadInStateForSomePart := false }).covered
#guard !({ delivery with inTerritoryOrEnteringFromThirdCountry := false }).covered
#guard !({ delivery with armedForcesVehicleOrUnderTheirResponsibility := true }).covered
#guard !({ delivery with officialCheckForTransportSafety := false }).covered
#guard !({ delivery with coveredGoods := false }).covered
#guard !({ truck with maxDesignKmh := 25 }).qualified
#guard ({ truck with maxDesignKmh := 25.01 }).qualified
#guard !({ truck with motorVehicleWheels := 3 }).qualified
#guard !({ truck with railAgriculturalForestryTractorOrMobileMachinery := true }).qualified
#guard !({ truck with intendedForRoad := false }).qualified
#guard undertakingInScope true true
#guard !undertakingInScope false true
#guard programmeComplies true true true
#guard !programmeComplies true false true
#guard !programmeComplies false true true
#guard !ControlBasis.internalFrontierAsSuch.permitted
#guard (ControlBasis.normalThroughoutTerritory true).permitted
#guard !(ControlBasis.normalThroughoutTerritory false).permitted
#guard (ControlBasis.externalEntryAuthorisation true true true).permitted
#guard !(ControlBasis.externalEntryAuthorisation true false true).permitted

-- Art. 4: a result certificate issued by the authority can be handed to the driver.
-- That does not cure using last year's official form after the change of annex.
private def file : RoadsideFile := {
  checklistUsed := some .codification, handedToDriver := .resultsCertificateByCheckingAuthority,
  suitableSafeSite := true, reasonableDuration := true }
#guard file.compliant delivery june23 == some true
#guard file.compliant delivery june24 == some false
#guard ({ file with checklistUsed := some .revised2026 }).compliant delivery june24 == some true
#guard ({ file with handedToDriver := .otherOrMissing }).compliant delivery june23 == some false
#guard ({ file with reasonableDuration := false }).compliant delivery june23 == some false
#guard ({ file with samplesTaken := true }).compliant delivery june23 == some false
#guard ({ file with samplesTaken := true, samplingAppropriateSafeAndRecognisedLaboratory := true }).compliant delivery june23 == some true
#guard file.compliant { delivery with coveredGoods := false } june23 == none
#guard driverPresentationMet true true true
#guard !driverPresentationMet true true false
#guard driverPresentationMet true false false

-- Arts. 5-6: a roadside finding can lead to different appropriate measures. A preventive
-- premises check requires no earlier roadside infringement. A suspicion is not a finding.
#guard normalResponseOn june23 false .categoryI == none
#guard normalResponseOn june23 true .categoryI == some .immediateCorrectiveMeasure
#guard normalResponseOn june24 false .categoryI == some .appropriatePremisesMeasure
#guard normalResponseOn june24 true .categoryI == some .immediateCorrectiveMeasure
#guard normalResponseOn june24 true .categoryII == some .rectifyHereIfFeasibleOrByEndOfOperation
#guard normalResponseOn june24 true .categoryIII == some .laterRectification
#guard roadsideMeasureAvailable true true false .otherwiseAppropriate
#guard roadsideMeasureAvailable true true false .immobiliseAtSiteOrDesignatedPlace
#guard !roadsideMeasureAvailable true true false .refuseUnionEntry
#guard roadsideMeasureAvailable true true true .refuseUnionEntry
#guard !roadsideMeasureAvailable false true true .immobiliseAtSiteOrDesignatedPlace
#guard !mayContinueUnderOrder true false
#guard mayContinueUnderOrder true true
#guard premisesCheckAvailable true true false
#guard premisesCheckAvailable true false true
#guard !premisesCheckAvailable true false false
#guard !premisesDispositionMet true false false
#guard premisesDispositionMet true false true

-- Arts. 7 and 8: France checks a German motor vehicle operated by a Belgian undertaking.
-- The recipient follows the offender; a third-country vehicle can also have an EU operator.
private def vehicleFinding : CrossBorderFinding := ⟨.france, some .germany, false, true, true⟩
private def companyFinding : CrossBorderFinding := { vehicleFinding with homeOfOffender := some .belgium }
#guard vehicleFinding.mandatoryRecipient == some .germany
#guard companyFinding.mandatoryRecipient == some .belgium
#guard ({ vehicleFinding with serious := true, repeated := false }).mandatoryRecipient == some .germany
#guard ({ vehicleFinding with serious := false, repeated := false }).mandatoryRecipient == none
#guard ({ vehicleFinding with homeOfOffender := some .france }).mandatoryRecipient == none
#guard ({ vehicleFinding with homeOfOffender := none }).mandatoryRecipient == none
#guard ({ vehicleFinding with jeopardisesSafety := false }).mandatoryRecipient == none
#guard ({ vehicleFinding with jeopardisesSafety := false }).mayRequestMeasuresFrom == some .germany
#guard companyFinding.measuresNotificationTo true == some .france
#guard companyFinding.measuresNotificationTo false == none
#guard clarificationRequired .france (some .germany) true true
#guard !clarificationRequired .france (some .france) true true
#guard !clarificationRequired .france none true true
#guard !clarificationRequired .france (some .germany) true false
#guard !clarificationRequired .france (some .germany) false true
#guard sendClarificationResults true true
#guard !sendClarificationResults true false

-- Art. 9 and Annex III: one checked combination whose trailer was registered in another
-- country belongs to its motor vehicle's column. A domestic vehicle with three findings
-- contributes one category I and one nonconforming unit; sanctions and immobilisations
-- are counted from actual decisions. A separate Dutch check is outside the French report.
private def domestic : UnitRecord := ⟨some .france, [.categoryIII, .categoryI, .categoryII], true, [.fine, .other]⟩
private def german : UnitRecord := ⟨some .germany, [], false, []⟩
private def swiss : UnitRecord := ⟨none, [.categoryII, .categoryII], false, [.caution]⟩
private def cargoChecks : List CheckRecord := [
  ⟨⟨2024, 11, 1⟩, .france, [domestic]⟩,
  ⟨⟨2024, 12, 31⟩, .france, [german]⟩,
  ⟨⟨2025, 1, 1⟩, .france, [swiss]⟩,
  ⟨⟨2025, 1, 1⟩, .netherlands, [domestic]⟩ ]
private def fr24 := annualReport .france 2024 cargoChecks
private def fr25 := annualReport .france 2025 cargoChecks
#guard reportingRisk [] == none
#guard reportingRisk [.categoryIII, .categoryII] == some .categoryII
#guard reportingRisk [.categoryII, .categoryI, .categoryIII] == some .categoryI
#guard registrationColumn .france none == .thirdCountry
#guard registrationColumn .france (some .france) == .national
#guard fr24.checks == 2 && fr24.total.unitsChecked == 2
#guard fr24.total.nonconforming == 1 && fr24.total.immobilised == 1
#guard fr24.national.riskI == 1 && fr24.national.riskII == 0 && fr24.national.riskIII == 0
#guard fr24.national.fines == 1 && fr24.national.otherPenalties == 1
#guard fr24.otherEU.unitsChecked == 1 && fr24.thirdCountry.unitsChecked == 0
#guard fr25.checks == 1 && fr25.thirdCountry.riskII == 1 && fr25.thirdCountry.cautions == 1
#guard (annualReport .france 2026 cargoChecks).total.unitsChecked == 0

-- Data for 2023 were last filed separately by 31 December 2024. The first pair must keep
-- both 2024 and 2025 returns, even if one of the years has zero checks. A 2026 check
-- under the revised checklist belongs to the following (2026-27) group.
#guard filingPeriod 2021 == none
#guard filingPeriod 2023 == some ⟨2023, 2023⟩
#guard filingPeriod 2024 == some ⟨2024, 2025⟩
#guard filingPeriod 2025 == some ⟨2024, 2025⟩
#guard filingPeriod 2026 == some ⟨2026, 2027⟩
#guard (FilingPeriod.mk 2024 2025).deadline [] == ⟨2026, 12, 31⟩
#guard (FilingPeriod.mk 2026 2027).deadline [⟨2029, 1, 1⟩] == ⟨2029, 1, 2⟩
#guard filingMeets .france 2024 cargoChecks [fr25, fr24] ⟨2026, 12, 31⟩ == some true
#guard filingMeets .france 2024 cargoChecks [fr25, fr24] ⟨2027, 1, 1⟩ == some false
#guard filingMeets .france 2025 [] [annualReport .france 2024 [], annualReport .france 2025 []]
    ⟨2026, 11, 31⟩ == some false
#guard filingMeets .france 2025 cargoChecks [fr25] ⟨2026, 12, 31⟩ == some false
#guard filingMeets .france 2025 cargoChecks [fr25, fr25] ⟨2026, 12, 31⟩ == some false
#guard filingMeets .belgium 2025 cargoChecks [fr24, fr25] ⟨2026, 12, 31⟩ == some false
#guard filingMeets .france 2025 cargoChecks [fr24, fr25] ⟨2025, 7, 1⟩ == some false
#guard !volumeFieldMet 2023 true none
#guard volumeFieldMet 2023 false none
#guard volumeFieldMet 2023 true (some (.tonnes 1200))
#guard volumeFieldMet 2024 true none
private def fr23 := annualReport .france 2023 []
#guard filingMeets .france 2023 [] [fr23] ⟨2024, 12, 31⟩ == none
#guard filingMeets .france 2023 [] [fr23] ⟨2024, 12, 31⟩ [] (some ⟨true, none⟩) == some false
#guard filingMeets .france 2023 [] [fr23] ⟨2024, 12, 31⟩ [] (some ⟨false, none⟩) == some true
#guard commissionMaximumIntervalYears 2024 == some 3
#guard commissionMaximumIntervalYears 2025 == some 4

-- Arts. 10-15: delegation is limited to the first three annexes. The two institutions
-- can clear scrutiny early; silence takes effect only after the full objection period.
#guard annexDelegation 3 true && !annexDelegation 4 true && !annexDelegation 1 false
#guard delegationBoundary 0 == ⟨2024, 7, 26⟩
#guard delegationReportBy 0 == ⟨2023, 10, 26⟩
#guard !delegationRenewal 0 (some ⟨2024, 4, 26⟩)
#guard delegationRenewal 0 (some ⟨2024, 4, 27⟩)
#guard delegationRenewal 1 (some ⟨2024, 4, 26⟩)
#guard delegationBoundary 1 == ⟨2029, 7, 26⟩
#guard revocationEffective ⟨2026, 6, 1⟩ none == ⟨2026, 6, 2⟩
#guard revocationEffective ⟨2026, 6, 1⟩ (some ⟨2026, 7, 1⟩) == ⟨2026, 7, 1⟩
private def notified : Date := ⟨2026, 4, 1⟩
#guard objectionPeriodEnd notified false [] == ⟨2026, 6, 1⟩
#guard !scrutinyCleared notified ⟨2026, 6, 1⟩ false none none
#guard scrutinyCleared notified ⟨2026, 6, 2⟩ false none none
#guard !scrutinyCleared notified ⟨2026, 6, 2⟩ false (some ⟨2026, 6, 1⟩) none
#guard scrutinyCleared notified ⟨2026, 4, 6⟩ false none (some ⟨2026, 4, 5⟩)
#guard !scrutinyCleared notified ⟨2026, 6, 2⟩ true none none
#guard !nationalCommunicationMet true false
#guard !predecessorReplaced ⟨2022, 11, 12⟩ && predecessorReplaced ⟨2022, 11, 13⟩
#guard addressedToMemberState true

end EuLaw.Transport.GoodsRoadChecks.Tests
