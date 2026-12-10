import EuLawLean.Energy.Gas

/-!
# Tests for `EuLaw.Energy.Gas`

Realistic but stylised figures (GWh, mcm/d, EUR/MWh). Member State examples are illustrative,
not official data.
-/

namespace EuLaw.Energy.Gas.Tests

open EuLaw.Time
open EuLaw.Energy.Gas
open EuLaw.Energy.Gas.SoS
open EuLaw.Energy.Gas.Networks
open EuLaw.Energy.Gas.Market

/-! ## Regulation 2017/1938 -/

-- Art. 2(5): SMEs and essential services at 18 % of consumption are fine, 22 % is not.
#guard ProtectedDefinition.valid ⟨1000, 120, 60⟩
#guard !ProtectedDefinition.valid ⟨1000, 150, 70⟩

/-- A calculated area: 300 mcm/d of entry points, 40 production, 120 storage, 60 LNG,
    largest infrastructure 150, peak demand 380. -/
def area : Infrastructure := ⟨300, 40, 120, 60, 150, 380, 0⟩

-- 370 / 380: N - 1 = 97 %, standard missed.
#guard area.nMinus1Percent == 97
#guard !area.meetsStandard
-- Annex II point 4: 20 mcm/d of market-based demand response saves it (370 / 360 = 102 %).
#guard ({ area with deff := 20 }).meetsStandard
#guard ({ area with deff := 20 }).nMinus1Percent == 102

-- Art. 5(9): Luxembourg with two interconnectors, two sources, no storage.
#guard n1ExceptionApplies .luxembourg ⟨2, 2, false, false, false, 0, 0⟩
-- Slovenia loses the exception once it has an LNG facility.
#guard !n1ExceptionApplies .slovenia ⟨2, 2, false, true, false, 0, 0⟩
-- Sweden: no transit, 0.9 Mtoe, 2 % of primary energy.
#guard n1ExceptionApplies .sweden ⟨1, 1, false, true, false, 900, 20⟩

-- Art. 6(1) and (2).
#guard SupplyCase.extremeTemperature.days == 7
#guard SupplyCase.largestInfrastructureDisruption.days == 30
#guard !increasedStandardLawful 45 true true false
#guard increasedStandardLawful 45 true true true

/-! ### Storage -/

-- Art. 22: the storage rules run 2022 to 2027.
#guard storageRulesApply 2027 && !storageRulesApply 2028
#guard baseTarget 2022 == 80 && baseTarget 2026 == 90
-- 2026 window: 1 October to 1 December (2025/1733).
#guard windowStart 2026 == ⟨2026, 10, 1⟩ && windowEnd 2026 == ⟨2026, 12, 1⟩
#guard windowEnd 2023 == ⟨2023, 11, 1⟩

/-- A large storage Member State: 250 TWh of capacity, 850 TWh average consumption. -/
def large : StorageFacts := ⟨250000, 850000, 0⟩
/-- A Member State whose storage exceeds its consumption: 95 TWh capacity, 80 TWh use. -/
def bigStorage : StorageFacts := ⟨95000, 80000, 0⟩
/-- A storage Member State that supplied 20 TWh a year to third countries in 2016 to 2021. -/
def exporter : StorageFacts := ⟨24000, 10000, 20000⟩

-- 90 % of 250 TWh = 225 TWh; the 35 % cap (297.5 TWh) does not bind.
#guard requiredVolume 2026 ⟨0, 0⟩ 0 large == 225000
-- With the full 10-point deviation for difficult conditions: 80 %.
#guard requiredVolume 2026 ⟨10, 0⟩ 0 large == 200000
-- The 35 % cap binds: 28 TWh instead of 85.5 TWh.
#guard requiredVolume 2026 ⟨0, 0⟩ 0 bigStorage == 28000
-- Art. 6a(5d): 3.88 points off the cap: 31.12 % of 80 TWh = 24 896 GWh.
#guard requiredVolume 2026 ⟨0, 0⟩ 388 bigStorage == 24896
-- A deviation above 3.88 points is not honoured beyond 3.88.
#guard requiredVolume 2026 ⟨0, 0⟩ 1000 bigStorage == 24896
-- Art. 6a(3): more than 15 TWh to third countries: 3.5 TWh cap minus 20 TWh leaves nothing.
#guard requiredVolume 2026 ⟨0, 0⟩ 0 exporter == 0

-- Deviation lawfulness (Art. 6a(5a) to (5c)).
def noGround : SpecificGrounds := ⟨false, 30, 90⟩
def slowStorage : SpecificGrounds := ⟨false, 45, 130⟩
#guard Deviation.lawful ⟨10, 0⟩ 2026 0 noGround
#guard !Deviation.lawful ⟨12, 0⟩ 2026 0 noGround
#guard Deviation.lawful ⟨12, 0⟩ 2026 5 noGround
#guard !Deviation.lawful ⟨10, 5⟩ 2026 0 noGround
#guard Deviation.lawful ⟨10, 5⟩ 2026 0 slowStorage
#guard Deviation.lawful ⟨15, 5⟩ 2026 5 slowStorage
#guard targetPercent 2026 ⟨15, 5⟩ == 70
-- No deviation existed in 2024 (before 2025/1733).
#guard !Deviation.lawful ⟨5, 0⟩ 2024 0 noGround

-- Art. 6a(1): readings. 88 % on 15 November 2026 meets an 85 % target, not on 3 December.
#guard targetMet 2026 85 [(⟨2026, 9, 30⟩, 90), (⟨2026, 11, 15⟩, 88)]
#guard !targetMet 2026 89 [(⟨2026, 9, 30⟩, 90), (⟨2026, 12, 3⟩, 92)]

-- Art. 6a(9), Art. 20(4).
#guard targetApplies 2026 true false
#guard !targetApplies 2026 false false
#guard !targetApplies 2026 true true

-- Art. 6a(5) LNG counting: 5 TWh LNG storage for 100 TWh consumption (5 %) with obligation.
#guard lngCountable 5000 100000 true
#guard !lngCountable 3000 100000 true

#guard trajectoryDeadline 2027 == ⟨2026, 9, 15⟩
-- Art. 6c: 15 % of 30 TWh is 4.5 TWh; with the 1.66-point deviation 4 002 GWh; capacity limit.
#guard noStorageObligation 30000 100000 0 == 4500
#guard noStorageObligation 30000 100000 166 == 4002
#guard noStorageObligation 30000 3000 0 == 3000

/-! ### Crises and solidarity -/

#guard classify ⟨true, false, false, false⟩ == some .earlyWarning
#guard classify ⟨true, true, false, true⟩ == some .alert
#guard classify ⟨true, true, true, true⟩ == some .emergency
#guard classify ⟨false, false, false, false⟩ == none
#guard nonMarketMeasuresAllowed .emergency && !nonMarketMeasuresAllowed .alert

#guard unionEmergencyDuty 1 false == .may
#guard unionEmergencyDuty 2 true == .must
#guard unionEmergencyDuty 2 false == .may
#guard unionEmergencyDuty 0 true == .none

#guard postEmergencyAssessmentDue ⟨2026, 3, 31⟩ == ⟨2026, 5, 12⟩

#guard SolidarityRequest.triggers ⟨true, true, true, true⟩
#guard !SolidarityRequest.triggers ⟨true, true, false, true⟩
-- Requested 50 GWh/d, 30 available beyond own protected customers, 40 capacity: 30.
#guard solidarityVolume 50 30 40 == 30
-- Request at hour 0, delivery at hour 48: timely; at hour 47: not.
#guard requestTimely 0 48 && !requestTimely 1 48
-- 2 000 MWh at EUR 45/MWh plus 5 000 transport, no litigation, 10 000 indirect.
#guard defaultCompensation 45 2000 5000 0 10000 == 105000
#guard expostControlDeadline ⟨2026, 2, 28⟩ == ⟨2026, 5, 28⟩
#guard acerOpinionDeadline ⟨2026, 6, 1⟩ true == ⟨2026, 11, 1⟩

-- Art. 14(6)(b): a 10-year contract for 30 % of yearly use is notifiable.
#guard contractNotifiable 120 30 100
#guard !contractNotifiable 12 30 100
#guard !contractNotifiable 120 27 100

#guard maltaCyprusDeadline ⟨2027, 3, 15⟩ .infrastructureStandard == ⟨2031, 3, 15⟩
#guard planUpdateDue 2 == ⟨2027, 3, 1⟩

/-! ## Regulation 2024/1789 -/

#guard productionEntryDiscount .renewable == 100 && productionEntryDiscount .lowCarbon == 75
#guard storageDiscount .lowCarbon true false == 100
#guard storageDiscount .renewable false false == 0
#guard storageDiscount .renewable true true == 0
#guard interconnectionDiscount .renewable ⟨2025, 8, 4⟩ true == 0
#guard interconnectionDiscount .lowCarbon ⟨2025, 8, 5⟩ true == 75
#guard interconnectionDiscount .renewable ⟨2026, 1, 1⟩ false == 0
#guard appliedDiscount 100 (some 50) == 50
-- EUR 2 000 capacity tariff: low-carbon gas pays 500, fossil gas 2 000.
#guard discountedTariff 2000 75 == 500
#guard discountedTariff 2000 (productionEntryDiscount .fossil) == 2000

#guard compensationTriggered 1000 100 && !compensationTriggered 1000 99
#guard compensationStage ⟨2026, 1, 1⟩ ⟨2028, 6, 1⟩ == .tsoNegotiation
#guard compensationStage ⟨2026, 1, 1⟩ ⟨2030, 6, 1⟩ == .regulatorsDecide
#guard compensationStage ⟨2026, 1, 1⟩ ⟨2031, 6, 1⟩ == .acerDecides
#guard discountReview 1 == ⟨2034, 8, 5⟩

#guard storageLngDiscountLawful ⟨2025, 6, 1⟩ 100 false false
#guard !storageLngDiscountLawful ⟨2026, 6, 1⟩ 100 false false
#guard storageLngDiscountLawful ⟨2026, 6, 1⟩ 80 true true

#guard hydrogenMaxContractYears ⟨2027, 12, 31⟩ == 20
#guard hydrogenMaxContractYears ⟨2028, 1, 1⟩ == 15
#guard !hydrogenEntryExit ⟨2032, 12, 31⟩ false && hydrogenEntryExit ⟨2033, 1, 1⟩ false
#guard art17AppliesToHydrogen ⟨2030, 1, 1⟩ true

def transfer : FinancialTransfer :=
  ⟨true, true, true, true, 30, true, true, 20, 70, 100, 10, 30⟩
#guard transfer.lawful
#guard !({ transfer with durationYears := 11 }).lawful
#guard !({ transfer with publishedDaysBefore := 29 }).lawful
#guard !({ transfer with transfer := 31 }).lawful

#guard Participant.eligible ⟨true, false, false, false, false⟩
#guard Participant.eligible ⟨false, true, true, false, false⟩
#guard !Participant.eligible ⟨false, true, false, false, false⟩
#guard !Participant.eligible ⟨true, false, false, false, true⟩
#guard excludedEntryPoints.length == 22
#guard russianSupplyExcluded ⟨2025, 6, 1⟩ false
#guard !russianSupplyExcluded ⟨2026, 6, 1⟩ false
#guard russianSupplyExcluded ⟨2026, 6, 1⟩ true

-- Joined ENNOH on 1 March 2025, certified 1 January 2027 (22 months), no FID yet in 2028.
#guard !ennohMembershipExpired ⟨2025, 3, 1⟩ ⟨2028, 6, 1⟩ (some ⟨2027, 1, 1⟩) none
#guard ennohMembershipExpired ⟨2025, 3, 1⟩ ⟨2029, 3, 2⟩ (some ⟨2027, 1, 1⟩) none
#guard ennohMembershipExpired ⟨2025, 3, 1⟩ ⟨2027, 4, 1⟩ none none

#guard ExemptionRequest.grantable ⟨true, true, true, true, true, true, true⟩
#guard !ExemptionRequest.grantable ⟨true, true, true, false, true, true, true⟩

/-! ## Directive 2024/1788 -/

#guard transpositionDeadline < (⟨2026, 12, 10⟩ : Date)
#guard longTermContractAllowed .fossil true true ⟨2049, 12, 31⟩
#guard !longTermContractAllowed .fossil true true ⟨2050, 1, 1⟩
#guard longTermContractAllowed .fossil false true ⟨2060, 1, 1⟩
#guard longTermContractAllowed .lowCarbon true true ⟨2060, 1, 1⟩

#guard switchDeadline ⟨2026, 12, 10⟩ == ⟨2026, 12, 31⟩
#guard technicalSwitchMaxHours ⟨2026, 12, 10⟩ == some 24
#guard !switchingFeeAllowed .smallEnterprise && switchingFeeAllowed .other
#guard terminationFeeLawful true true true 80 100
#guard !terminationFeeLawful true true true 120 100
#guard comparisonToolEntitled .microEnterprise 90000
#guard !comparisonToolEntitled .smallEnterprise 150000

-- 2022-like crisis: EUR 200/MWh, five-year average 40, 8 months; retail +75 % for 4 months.
#guard PriceCrisisData.conditionsMet ⟨200, 40, 8, 75, 4⟩
-- EUR 170/MWh is below the EUR 180 floor even though it is 4.25 times the average.
#guard !PriceCrisisData.conditionsMet ⟨170, 40, 8, 75, 4⟩
-- EUR 300/MWh against a five-year average of 130 is under 2.5 times (325): no crisis.
#guard !PriceCrisisData.conditionsMet ⟨300, 130, 8, 75, 4⟩
#guard crisisInterventionCap 12000 == 8400
#guard belowCostCap 10000 == 8000
#guard !transitionalRegulatedPriceLawful 50 55 true

def legacyViu : TsoFacts := ⟨false, true, true⟩
def newLine : TsoFacts := ⟨true, false, false⟩
#guard gasModelAllowed .ito legacyViu && gasModelAllowed .iso legacyViu
#guard !gasModelAllowed .ito newLine && gasModelAllowed .ownership newLine
-- A third-country section that was integrated only in 2019 qualifies under the 2019 date.
#guard gasModelAllowed .iso ⟨true, false, true⟩

#guard hydrogenModelAllowed .ito ⟨true, true, false⟩
#guard !hydrogenModelAllowed .ito ⟨true, false, false⟩
#guard hydrogenModelAllowed .iso ⟨true, false, false⟩
#guard !combinedUndertakingActivityAllowed true false
#guard !horizontalUnbundlingRequired true false true ⟨2030, 6, 1⟩
#guard horizontalUnbundlingRequired true false true ⟨2031, 1, 1⟩

#guard dsoExemptable 99999 && !dsoExemptable 100000
#guard hydrogenDsoExemptable true 95000 && !hydrogenDsoExemptable false 95000
#guard negotiatedHydrogenAccessAllowed ⟨2032, 12, 31⟩
#guard !negotiatedHydrogenAccessAllowed ⟨2033, 1, 1⟩
#guard existingNetworkExpansionEndsDerogation 100 106
#guard !existingNetworkExpansionEndsDerogation 100 105
#guard newMarketDerogationEnd ⟨2027, 5, 1⟩ == some ⟨2037, 5, 1⟩
#guard newMarketDerogationEnd ⟨2020, 5, 1⟩ == none
#guard isLowCarbon 70 && !isLowCarbon 69

end EuLaw.Energy.Gas.Tests
