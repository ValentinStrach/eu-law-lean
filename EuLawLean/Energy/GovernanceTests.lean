import EuLawLean.Energy.Governance

/-!
# Governance Regulation 2018/1999 and TEN-E Regulation 2022/869: tests

Plan dates are those of the Regulations. Member State figures are illustrative; projects are
invented, some modelled on real PCIs (a Baltic interconnector, a hydrogen backbone section,
an offshore hybrid). Holidays are empty unless stated.
-/

namespace EuLaw.Energy.GovernanceTests

open EuLaw.Time EuLaw.Energy.Governance

/-! ## NECP cycle (Arts. 3, 9, 14, 15) -/

#guard planDeadline 0 == ⟨2019, 12, 31⟩
#guard planDeadline 1 == ⟨2029, 1, 1⟩
#guard planDeadline 2 == ⟨2039, 1, 1⟩
#guard draftDeadline 0 == ⟨2018, 12, 31⟩
#guard draftDeadline 1 == ⟨2028, 1, 1⟩
-- The 2023/2024 update round of the 2021-2030 plans.
#guard draftUpdateDeadline 0 == ⟨2023, 6, 30⟩
#guard updateDeadline 0 == ⟨2024, 6, 30⟩
#guard draftUpdateDeadline 1 == ⟨2033, 1, 1⟩
#guard updateDeadline 1 == ⟨2034, 1, 1⟩
#guard strategyDeadline 0 == ⟨2020, 1, 1⟩
#guard strategyDeadline 1 == ⟨2029, 1, 1⟩
#guard planFirstYear 1 == 2031
-- Art. 9(2): recommendations on the first drafts by 30 June 2019 (issued 18 June 2019).
#guard draftRecommendationDeadline 0 == ⟨2019, 6, 30⟩
-- Recommendations on the draft updates: by 30 December 2023 (issued 18 December 2023).
#guard updateRecommendationDeadline 0 == ⟨2023, 12, 30⟩
#guard draftRecommendationDeadline 1 == ⟨2028, 7, 1⟩

/-! ## Reporting (Arts. 17, 26, 29) -/

#guard progressReportDeadline 0 == ⟨2023, 3, 15⟩
#guard progressReportDeadline 1 == ⟨2025, 3, 15⟩
#guard progressReportDeadline 2 == ⟨2027, 3, 15⟩
#guard isProgressReportYear 2025 && !isProgressReportYear 2026 && !isProgressReportYear 2021
#guard assessmentDeadline 3 == ⟨2027, 10, 31⟩
#guard isAssessmentYear 2021 && !isAssessmentYear 2022
#guard AnnualReport.finalInventory.due 2027 == ⟨2027, 3, 15⟩
#guard AnnualReport.approximatedInventory.due 2026 == ⟨2026, 7, 31⟩
#guard !AnnualReport.preliminaryInventory.dueIn 2022
#guard AnnualReport.preliminaryInventory.dueIn 2027
-- Art. 32(5): an explanation after an assessment of 10 December 2026 goes in the 2027 report.
#guard nextProgressReport ⟨2026, 12, 10⟩ == ⟨2027, 3, 15⟩
-- After 15 March 2025 the next report is that of 2027.
#guard nextProgressReport ⟨2025, 3, 15⟩ == ⟨2027, 3, 15⟩
#guard nextProgressReport ⟨2025, 3, 14⟩ == ⟨2025, 3, 15⟩
#guard nextProgressReport ⟨2020, 5, 1⟩ == ⟨2023, 3, 15⟩

/-! ## Renewable trajectory (Art. 4(a)(2)) -/

/-- An illustrative Member State: 2020 target 20 %, 2030 contribution 45 %. -/
def t2020 : Nat := 2000
def c2030 : Nat := 4500

-- Increase 25 points: 18 % = 4.5 points, 43 % = 10.75 points, 65 % = 16.25 points.
#guard referencePointIn t2020 c2030 2022 == some 2450
#guard referencePointIn t2020 c2030 2025 == some 3075
#guard referencePointIn t2020 c2030 2027 == some 3625
#guard referencePointIn t2020 c2030 2030 == some 4500
#guard referencePointIn t2020 c2030 2024 == none
-- Rounding up: increase 1 basis point, 18 % of it still requires 1 basis point.
#guard referencePoint 1000 1001 18 == 1001

/-- A linear trajectory from 20 % in 2020 to 45 % in 2030. -/
def linear (y : Nat) : Nat := 2000 + 250 * (y - 2020)

-- Linear meets 2022 (2500 ≥ 2450), 2025 (3250), 2027 (3750), 2030 (4500).
#guard trajectoryOk t2020 c2030 linear
-- A back-loaded trajectory (flat until 2027, jump in 2030) fails.
#guard !trajectoryOk t2020 c2030 (fun y => if y < 2030 then 2600 else 4500)
#guard trajectoryStart 2000 2300 == 2300

-- Art. 32(3): actual 2025 share 29 % against a 30.75 % reference point: gap of 1.75 points.
#guard referenceGap t2020 c2030 2025 2900 == 175
#guard referenceGap t2020 c2030 2025 3200 == 0
#guard referenceGap t2020 c2030 2024 1000 == 0
-- Art. 32(4): baseline 20 %; 19.2 % in 2023 leaves a 0.8-point gap.
#guard baselineGap t2020 2023 1920 == 80
-- Measures within one year of receiving the assessment (received Thursday 10 December 2026,
-- deadline Friday 10 December 2027).
#guard Date.ofDays (gapMeasuresDeadline [] ⟨2026, 12, 10⟩) == ⟨2027, 12, 10⟩

-- Art. 5(2) and RED III: contributions of 27 equal-weight States averaging 43 % suffice.
#guard contributionsSufficient (27 * 4300) 27
#guard !contributionsSufficient (27 * 4100) 27

/-! ## Annex II and recommendations -/

-- Union increase 22.5 points: flat 6.75, GDP 6.75, potential 6.75, interconnection 2.25.
#guard componentPart .flat == 675
#guard componentPart .interconnection == 225
#guard cappedIndex .gdp 260 == 150
#guard cappedIndex .potential 260 == 260
#guard updateAdmissible 3900 4200 && !updateAdmissible 4200 3900
#guard answerYear 2024 == 2025
#guard ambitionRecommendation true == .shall

/-! ## TEN-E: corridors and projects -/

#guard (Priority.memberStates .bemipElectricity).length == 8
#guard (Priority.memberStates .hydrogenEast).contains "CY"
#guard !(Priority.memberStates .atlanticOffshore).contains "NL"
#guard (Priority.memberStates .smartGasGrids).length == 27

/-- An internal line in Poland adding 600 MW on the border with Lithuania. -/
def internalLine : ProjectFacts :=
  { category := .elecTransmission, memberStates := 1,
    capacityIncreaseMW := 600 }
/-- A 300 MW line decreasing the isolation of an island system. -/
def islandLine : ProjectFacts :=
  { category := .elecTransmission, memberStates := 1,
    capacityIncreaseMW := 300, decreasesIsolation := true }
/-- Pumped storage of 250 MW and 300 GWh/year. -/
def storage : ProjectFacts :=
  { category := .elecStorage, memberStates := 1,
    installedMW := 250, storageGWh := 300 }
/-- A smart grid project of DSOs from two States with 60 000 users and 15 % variable RES. -/
def smartGrid : ProjectFacts :=
  { category := .smartElecGrid, memberStates := 2,
    users := 60000, consumptionGWh := 200, variableRESPercent := 15 }
/-- A 40 MW electrolyser: below the 50 MW threshold. -/
def smallElectrolyser : ProjectFacts :=
  { category := .electrolyser, memberStates := 2,
    installedMW := 40 }

#guard significantCrossBorderImpact internalLine
#guard significantCrossBorderImpact islandLine
#guard !significantCrossBorderImpact { islandLine with decreasesIsolation := false }
#guard significantCrossBorderImpact storage
#guard !significantCrossBorderImpact { storage with storageGWh := 200 }
-- Only one smart grid criterion met (users): not enough.
#guard !significantCrossBorderImpact smartGrid
#guard significantCrossBorderImpact { smartGrid with variableRESPercent := 25 }
#guard !significantCrossBorderImpact smallElectrolyser
#guard significantCrossBorderImpact
  { category := .hydrogen, memberStates := 1, capacityIncreasePercent := 12 }

/-- A Baltic interconnector crossing a border. -/
def interconnector : PCICandidate :=
  { priorities := [.bemipElectricity], benefits := 900, costs := 600, crossesBorder := true,
    facts := { category := .elecTransmission, memberStates := 2 } }

#guard interconnector.eligible
#guard !{ interconnector with costs := 950 }.eligible
#guard !{ interconnector with priorities := [] }.eligible
#guard { interconnector with crossesBorder := false, facts := internalLine }.eligible

/-- A hydrogen pipeline with a neighbouring third country. -/
def pmi : PMICandidate :=
  { contributesToObjectives := true, unionBenefits := 500, unionCosts := 300, memberStates := 1,
    thirdCountries := 1, significantImpact := true, inLineWithDirectives := true,
    convergence := true, thirdCountrySupport := true }

#guard pmi.eligible
#guard !{ pmi with convergence := false }.eligible
#guard !{ pmi with thirdCountries := 0 }.eligible

/-! ## Union list, delays, permits -/

#guard unionListYear 0 == 2023 && unionListYear 1 == 2025 && unionListYear 2 == 2027
#guard objectionMonths true == 4
#guard delayStep false false 10 == .promoterChoosesThirdParty
#guard delayStep false false 25 == .memberStateDesignates
#guard delayStep false true 25 == .none
#guard delayStep true false 30 == .nraEnsuresInvestment
#guard commissionCallPossible 27 && !commissionCallPossible 26

/-- A permit procedure started 2 May 2023: 22 months pre-application, 18 statutory. -/
def permit : PermitTimeline := { start := ⟨2023, 5, 2⟩, preApplication := 22, statutory := 18 }

#guard permit.compliant
#guard permit.decisionDeadline == ⟨2026, 11, 2⟩
-- 30 + 18 = 48 > 42 needs an extension of 6 months.
#guard !{ permit with preApplication := 30 }.compliant
#guard { permit with preApplication := 30, extension := 6 }.compliant
-- Extension of 9 months is the ceiling, except in exceptional circumstances.
#guard !{ permit with preApplication := 36, extension := 12 }.compliant
#guard { permit with preApplication := 36, extension := 12, exceptional := true }.compliant
-- With a separate route decision the ceiling is 6 months.
#guard !{ permit with preApplication := 30, extension := 7, separateRouteDecision := true }.compliant
-- The statutory phase alone may not exceed 18 months without extension.
#guard !{ permit with preApplication := 10, statutory := 20 }.compliant

/-! ## Cost allocation and funding -/

#guard investmentRequestDue 30 && !investmentRequestDue 40
#guard nraDecisionDeadline ⟨2026, 3, 31⟩ == ⟨2026, 9, 30⟩
#guard acerDecisionDeadline ⟨2026, 9, 30⟩ false == ⟨2026, 12, 30⟩
#guard acerDecisionDeadline ⟨2026, 9, 30⟩ true == ⟨2027, 2, 28⟩
#guard decider true false == .nras
#guard decider true true == .acer

def alloc : Allocation :=
  { shares := [("LT", 120, 300), ("PL", 80, 200), ("LV", -10, 0)], totalCost := 500 }

#guard alloc.valid
-- A State with negative net impact may not bear costs.
#guard !{ alloc with shares := [("LT", 120, 300), ("PL", 80, 150), ("LV", -10, 50)] }.valid
#guard !{ alloc with totalCost := 600 }.valid
#guard costAllocationApplies .hydrogen true false
#guard !costAllocationApplies .elecTransmission true true
#guard !costAllocationApplies .carbonDioxide true false

def facts : FundingFacts :=
  { positiveExternalities := true, costAllocationOrEquivalent := true,
    notCommerciallyViable := true }

#guard eligibleFor .elecTransmission facts .works
#guard !eligibleFor .elecTransmission { facts with notCommerciallyViable := false } .works
-- CO2 networks need no cost allocation decision (Art. 18(4)).
#guard eligibleFor .carbonDioxide { facts with costAllocationOrEquivalent := false } .works
#guard !eligibleFor .electrolyser facts .works
#guard eligibleFor .electrolyser facts .studies

#guard fifthListRightsEnd == ⟨2026, 6, 23⟩
#guard blendingAllowed ⟨2029, 12, 31⟩ && !blendingAllowed ⟨2030, 1, 1⟩
#guard !cyprusMaltaDerogationApplies true ⟨2026, 12, 10⟩

end EuLaw.Energy.GovernanceTests
