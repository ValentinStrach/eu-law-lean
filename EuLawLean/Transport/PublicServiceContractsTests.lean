import EuLawLean.Transport.PublicServiceContracts

/-!
# Regulation (EC) No 1370/2007: concrete cases

The contracts, authorities and figures below are hypothetical. They do not describe any actual
award.
-/

namespace EuLaw.Transport.PublicServiceContracts.Tests

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Scope (Art. 1) -/

/-- A regional bus service. -/
def regionalBus : Service := { mode := .road }

/-- A heritage steam railway run for its tourist value. -/
def heritageRailway : Service := { mode := .rail, historicOrTourist := true }

/-- A lake ferry in a Member State that has not extended the Regulation. -/
def lakeFerry : Service := { mode := .inlandWaterway }

#guard inScope regionalBus
#guard !inScope heritageRailway
#guard !inScope lakeFerry
#guard inScope { lakeFerry with memberStateExtends := true }
#guard !inScope { regionalBus with publicWorksConcession := true }
#guard Mode.isRail .rail && !Mode.isRail .otherTrackBased

/-! ## Contracts and general rules (Art. 3) -/

/-- A maximum student fare compensated by a general rule. -/
def studentFare : Measure := {
    exclusiveRight := false, compensation := true, maximumTariffsOnly := true }

/-- A network concession with an exclusive right. -/
def networkConcession : Measure := {
    exclusiveRight := true, compensation := true, maximumTariffsOnly := false }

#guard instrumentOk studentFare .generalRule
#guard !instrumentOk networkConcession .generalRule
#guard instrumentOk networkConcession .contract
#guard excludable [.pupils, .students, .reducedMobility]
#guard !excludable [.students, .other]

/-! ## Direct award below the thresholds (Art. 5(4)) -/

/-- A rural bus contract: EUR 1 600 000 a year, 280 000 km: eligible on kilometres. -/
def ruralBus : SmallCase := { annualValueCents := 160_000_000, annualKm := 280_000 }

/-- An urban bus network: EUR 12 000 000 a year, 4 000 000 km. -/
def urbanBus : SmallCase := { annualValueCents := 1_200_000_000, annualKm := 4_000_000 }

/-- An SME with 18 buses: EUR 1 800 000 a year, 550 000 km. -/
def smeBus : SmallCase := {
    annualValueCents := 180_000_000, annualKm := 550_000, sme := true, roadVehicles := 18 }

/-- A regional rail line: EUR 7 000 000 a year, 900 000 train-km. -/
def regionalRail : SmallCase := {
    annualValueCents := 700_000_000, annualKm := 900_000, includesRail := true }

#guard belowThreshold ruralBus
#guard !belowThreshold urbanBus
#guard belowThreshold smeBus
-- The same SME with 30 vehicles loses the higher thresholds.
#guard !belowThreshold { smeBus with roadVehicles := 30 }
-- 23 vehicles is still "not more than 23".
#guard belowThreshold { smeBus with roadVehicles := 23 }
#guard belowThreshold regionalRail
#guard !belowThreshold { regionalRail with annualValueCents := 750_000_000 }
#guard !smallAwardAllowed true ruralBus
#guard valueThreshold false false = 100_000_000 && kmThreshold false false = 300_000
#guard valueThreshold true false = 750_000_000 && kmThreshold true false = 500_000
#guard valueThreshold false true = 200_000_000 && kmThreshold false true = 600_000

/-! ## Other award routes (Art. 5) -/

-- C-266/17: a bus service contract that is not a concession goes to the directives.
#guard procurementDirectivesGovern true false
#guard !paras2to6Apply true false

/-- A city transport company controlled by the city, operating only in the city. -/
def cityOperator : InHouseCase := {
    localAuthority := true, similarControl := true, activityWithinTerritory := true }

#guard inHouseAllowed cityOperator
#guard !inHouseAllowed { cityOperator with
    tendersOutside := true, monthsToEnd := 36, finalDecisionToTender := true }
#guard inHouseAllowed { cityOperator with
    tendersOutside := true, monthsToEnd := 20, finalDecisionToTender := true }
#guard !inHouseAllowed { cityOperator with
    tendersOutside := true, monthsToEnd := 20, finalDecisionToTender := true, otherDirectContract :=
    true }
#guard !inHouseAllowed { cityOperator with rail := true, groupIncludesNational := true }
#guard !inHouseAllowed { cityOperator with subcontracting := true, ownShareBp := 4000 }

#guard exceptionalAllowed {
    railTendered := true, parallelTenders := true, substantiatedDecision := true }
#guard !exceptionalAllowed {
    railTendered := true, parallelTenders := true, substantiatedDecision := true, successorOf3a :=
    true }

#guard mayNegotiateSingle {
    interestPeriodDays := 60, interestedOperators := 1, provedCapability := true }
#guard !mayNegotiateSingle {
    interestPeriodDays := 59, interestedOperators := 1, provedCapability := true }
#guard !mayNegotiateSingle {
    interestPeriodDays := 90, interestedOperators := 2, provedCapability := true }

/-- A small rail market: 15 million train-km, one national authority, one network contract. -/
def smallRailMarket : PerformanceCase := {
    improvement := true, marketTrainKm2017 := 15_000_000, singleNationalAuthority := true,
    singleNetworkContract := true, performanceRequirements := true }

#guard performanceAllowed smallRailMarket
#guard !performanceAllowed { smallRailMarket with marketTrainKm2017 := 23_000_000 }
#guard performanceAllowed { smallRailMarket with
    marketTrainKm2017 := 23_000_000, structuralJustification := true }
-- Decision published on Friday 13 March 2026: the Commission is informed by Monday 13 April.
#guard performanceNotificationDeadline [] ⟨2026, 3, 13⟩ = ⟨2026, 4, 13⟩
#guard assessmentIntervalOk 60 && !assessmentIntervalOk 61
#guard infrastructureManagerAllowed false true true true

#guard emergencyAllowed true .extension && !emergencyAllowed false .directAward
#guard EmergencyForm.appealable .imposition && !EmergencyForm.appealable .directAward

-- Art. 5(6): available until 24 December 2023, not from 25 December 2023.
#guard railDirectAvailable .rail false ⟨2023, 12, 24⟩
#guard !railDirectAvailable .rail false ⟨2023, 12, 25⟩
#guard !railDirectAvailable .rail false ⟨2026, 12, 11⟩
#guard !railDirectAvailable .otherTrackBased false ⟨2020, 1, 1⟩
#guard !art5Applies ⟨2019, 12, 2⟩ && art5Applies ⟨2019, 12, 3⟩

/-! ## Durations (Arts. 4(3), 4(4), 5 and 8(2)) -/

/-- A tendered bus contract of 10 years. -/
def busTender : Contract := {
    award := .competitive, awardDate := ⟨2026, 6, 1⟩, trackShareBp := 0, durationMonths := 120 }

/-- A tendered tram and bus contract, 60 % tram by value, 15 years. -/
def tramBusTender : Contract := { busTender with trackShareBp := 6000, durationMonths := 180 }

#guard durationOk busTender
#guard !durationOk { busTender with durationMonths := 121 }
#guard durationOk { busTender with durationMonths := 180, assetExtension := true }
#guard !durationOk { busTender with durationMonths := 181, assetExtension := true }
#guard durationOk { busTender with durationMonths := 180, outermostRegion := true }
#guard durationOk tramBusTender
#guard !durationOk { tramBusTender with trackShareBp := 4000 }
#guard durationOk { tramBusTender with durationMonths := 270, assetExtension := true }
#guard !durationOk { tramBusTender with
    durationMonths := 271, assetExtension := true, outermostRegion := true }
-- Exceptional investment after a tender: no fixed cap.
#guard durationOk { tramBusTender with durationMonths := 300, exceptionalInvestment := true }
-- Exceptional investment without a tender: the ordinary cap applies.
#guard !durationOk { tramBusTender with
    award := .smallContract, durationMonths := 300, exceptionalInvestment := true }
-- Emergency measures and exceptional rail awards.
#guard durationOk { busTender with award := .emergency, durationMonths := 24 }
#guard !durationOk { busTender with
    award := .emergency, durationMonths := 25, assetExtension := true }
#guard !durationOk { busTender with
    award := .railExceptional, trackShareBp := 10000, durationMonths := 61, assetExtension := true }
-- Art. 5(6): an award of 1 June 2018 may use Art. 4(4); one of 1 June 2022 may not.
#guard durationOk { busTender with
    award := .railDirect, awardDate := ⟨2018, 6, 1⟩, trackShareBp := 10000, durationMonths := 180,
    assetExtension := true }
#guard !durationOk { busTender with
    award := .railDirect, awardDate := ⟨2022, 6, 1⟩, trackShareBp := 10000, durationMonths := 150,
    assetExtension := true }
-- Art. 5(4a): 10 years, 15 with Art. 4(4).
#guard !durationOk { busTender with
    award := .railPerformance, trackShareBp := 10000, durationMonths := 150 }
#guard durationOk { busTender with
    award := .railPerformance, trackShareBp := 10000, durationMonths := 180, assetExtension := true
    }
-- The cumulative reading would allow 20 years for a bus contract with both extensions.
#guard maxDurationCumulative { busTender with assetExtension := true, outermostRegion := true }
  = some 240
#guard maxDurationMonths { busTender with assetExtension := true, outermostRegion := true }
  = some 180
-- Transmission to the Commission within one year of conclusion on 30 June 2026.
#guard exceptionalTransmissionDeadline [] ⟨2026, 6, 30⟩ = ⟨2027, 6, 30⟩

/-! ## Content and subcontracting (Art. 4) -/

#guard Content.ok {
    obligationsAndAreas := true, compensationParameters := true, exclusiveRightsDefined := true,
    costAllocation := true, revenueAllocation := true }
#guard !Content.ok {
    obligationsAndAreas := true, compensationParameters := false, exclusiveRightsDefined := true,
    costAllocation := true, revenueAllocation := true }
#guard subcontractingOk 6000 false && subcontractingOk 0 true && !subcontractingOk 4000 false

/-! ## Compensation (Art. 6 and the Annex) -/

/-- A directly awarded regional bus contract: costs EUR 10 000 000, positive network effects
    EUR 500 000, fare revenue EUR 4 000 000, reasonable profit 6 % on EUR 20 000 000 of capital. -/
def regionalNet : NetEffect := {
    costs := 1_000_000_000, positiveNetworkEffects := 50_000_000, revenue := 400_000_000,
    reasonableProfit := reasonableProfit 2_000_000_000 600 }

#guard reasonableProfit 2_000_000_000 600 = 120_000_000
#guard regionalNet.value = 670_000_000
#guard compensationOk .smallContract true 670_000_000 regionalNet
#guard !compensationOk .smallContract true 680_000_000 regionalNet
#guard !compensationOk .inHouse false 600_000_000 regionalNet
#guard compensationOk .competitive true 680_000_000 regionalNet
#guard annexApplies .railPerformance && !annexApplies .railSingleInterest
#guard generalRuleCompensationOk true 670_000_000 regionalNet
#guard !generalRuleCompensationOk true 670_000_001 regionalNet
#guard exemptFromNotification .inHouse true 670_000_000 regionalNet
-- A Commission request of 2 February 2026: three months, to Monday 4 May 2026.
#guard art6_2Deadline [] ⟨2026, 2, 2⟩ 0 = ⟨2026, 5, 4⟩

/-! ## Publication (Arts. 5a and 7) -/

#guard rollingStockReady true true && !rollingStockReady true false && rollingStockReady false false
#guard priorNoticeTimely ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩
#guard !priorNoticeTimely ⟨2025, 3, 1⟩ ⟨2026, 2, 28⟩
#guard priorNoticeOk .competitive 400_000 (some ⟨2025, 3, 1⟩) ⟨2026, 3, 1⟩
#guard !priorNoticeOk .competitive 400_000 none ⟨2026, 3, 1⟩
#guard priorNoticeOk .smallContract 40_000 none ⟨2026, 3, 1⟩
#guard priorNoticeOk .emergency 400_000 none ⟨2026, 3, 1⟩
#guard art7_3Deadline [] ⟨2023, 3, 15⟩ = some ⟨2024, 3, 15⟩
#guard AnnualReport.ok ⟨true, true, true, true, true⟩
#guard !AnnualReport.ok ⟨true, true, true, false, true⟩
#guard annualReportsOk [2024, 2025, 2026] 2024 2026
#guard !annualReportsOk [2024, 2026] 2024 2026
#guard reasonsDue .smallContract true && !reasonsDue .competitive true
#guard art7_3Deadline [] ⟨2023, 12, 25⟩ = none

/-! ## Transition (Arts. 8, 10 and 12) -/

#guard inArt8_2aWindow ⟨2018, 5, 1⟩ && !inArt8_2aWindow ⟨2019, 12, 3⟩
#guard art8_2aMaxMonths false = 120 && art8_2aMaxMonths true = 180
#guard legacyClass ⟨1998, 1, 1⟩ false = some .b
#guard legacyClass ⟨2005, 1, 1⟩ true = some .c
#guard legacyClass ⟨2012, 1, 1⟩ true = none
#guard legacyClass ⟨2015, 1, 1⟩ false = some .d
#guard legacyClass ⟨2018, 1, 1⟩ false = none
#guard legacyMaxMonths .a 0 false = none
#guard legacyMaxMonths .b 0 false = some 360
#guard legacyMaxMonths .d 10000 true = some 270
#guard freight1191End = ⟨2012, 12, 3⟩
#guard entryIntoForce = ⟨2009, 12, 3⟩
#guard reportNotBefore = ⟨2019, 12, 3⟩

end EuLaw.Transport.PublicServiceContracts.Tests
