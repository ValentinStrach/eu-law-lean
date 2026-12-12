import EuLawLean.Environment.SulphurFuels

/-! Tests for Directive (EU) 2016/802 (sulphur content of certain liquid fuels), version
32016L0802 (no amendment recorded by CELLAR). -/

namespace EuLaw.Environment.SulphurFuels

open EuLaw.Time

-- Arts. 19 and 20: entry into force on 10 June 2016; Directive 1999/32/EC governs before.
#guard inForce == ⟨2016, 6, 10⟩
#guard repealedDirectiveGoverns ⟨2016, 6, 9⟩
#guard !repealedDirectiveGoverns ⟨2016, 6, 10⟩

-- Art. 1(2): exclusions and their conditions.
#guard exclusionApplies {} .researchAndTesting
#guard exclusionApplies { maxHfoSulphurInRegion := 300 } .outermostRegion
#guard !exclusionApplies { maxHfoSulphurInRegion := 301 } .outermostRegion
#guard !exclusionApplies { airQualityRespected := false } .outermostRegion
#guard exclusionApplies {} .damage
#guard !exclusionApplies { intentOrReckless := true } .damage
#guard !exclusionApplies { promptRepair := false } .damage
#guard !exclusionApplies { abatementCompliant := false } .abatementMethod

-- Art. 2: classification of fuels.
def residual : Fuel := { distils250 := some 20, distils350 := 50 }
def heatingGasOil : Fuel := { distils250 := some 40, distils350 := 90 }
def undistillable : Fuel := {}
def kerosene : Fuel := { distils250 := some 80, distils350 := 100 }
def roadDiesel : Fuel := { distils250 := some 40, distils350 := 90, dieselOrNonRoad := true }
def mgoDMA : Fuel := { marine := true, isoGrade := .DMA, distils250 := some 40, distils350 := 90 }
def mdoDMB : Fuel := { marine := true, isoGrade := .DMB }
def bunkerRMG : Fuel := { marine := true, distils250 := some 10, distils350 := 40 }
def cnGas : Fuel := { cnGasOil := true, distils250 := some 70, distils350 := 90 }
#guard classify residual == .heavyFuelOil
#guard classify heatingGasOil == .gasOil
#guard classify undistillable == .heavyFuelOil
#guard classify kerosene == .outside
#guard classify roadDiesel == .outside
#guard classify mgoDMA == .marineGasOil
#guard classify mdoDMB == .marineDieselOil
#guard classify bunkerRMG == .otherMarineFuel
#guard classify cnGas == .gasOil
#guard classify { residual with petroleumDerived := false } == .outside
-- 85 % at 350 °C is the boundary: 84 % is heavy fuel oil, 85 % is gas oil.
#guard classify { heatingGasOil with distils350 := 84 } == .heavyFuelOil
#guard classify { heatingGasOil with distils350 := 85 } == .gasOil
-- 65 % at 250 °C is the boundary: at 65 % the fuel is neither.
#guard classify { heatingGasOil with distils250 := some 65 } == .outside
#guard isPassengerShip 13
#guard !isPassengerShip 12

-- Art. 3: heavy fuel oil.
def boiler1800 : Plant := { kind := .other, monthlySO2 := 1800 }
def boiler1700 : Plant := { kind := .other, monthlySO2 := 1700 }
def oldLcp : Plant := { kind := .lcp2001Main, compliesWithElv := true, monthlySO2 := 2500 }
def iedLcp : Plant := { kind := .iedChapterIII, compliesWithElv := true, monthlySO2 := 2500 }
def iedNoElv : Plant := { kind := .iedChapterIII, elvApplicable := false, monthlySO2 := 1600 }
def refinery : Plant := { kind := .refinery, monthlySO2 := 1650 }
#guard hfoUseLawful ⟨2020, 3, 1⟩ 100 boiler1800
#guard !hfoUseLawful ⟨2020, 3, 1⟩ 101 boiler1800
#guard hfoUseLawful ⟨2020, 3, 1⟩ 250 boiler1700
#guard !hfoUseLawful ⟨2020, 3, 1⟩ 250 { boiler1700 with monitored := false }
#guard !hfoUseLawful ⟨2020, 3, 1⟩ 250 { boiler1700 with permitWithElv := false }
-- A Directive 2001/80/EC plant meeting its ELVs: derogation until 31 December 2015 only.
#guard hfoUseLawful ⟨2015, 12, 31⟩ 250 oldLcp
#guard !hfoUseLawful ⟨2016, 1, 1⟩ 250 oldLcp
#guard hfoUseLawful ⟨2016, 1, 1⟩ 250 iedLcp
#guard hfoUseLawful ⟨2016, 1, 1⟩ 250 iedNoElv
#guard hfoUseLawful ⟨2016, 1, 1⟩ 250 refinery

-- Art. 4 and Art. 12: gas oil and a supply-crisis authorisation.
#guard gasOilLimit == 10
def crisis : SupplyAuthorisation := ⟨20, ⟨2026, 3, 1⟩, 6⟩
#guard effectiveLimit gasOilLimit (some crisis) ⟨2026, 8, 31⟩ == 20
#guard effectiveLimit gasOilLimit (some crisis) ⟨2026, 9, 1⟩ == 10
#guard effectiveLimit gasOilLimit (some { crisis with months := 7 }) ⟨2026, 4, 1⟩ == 10
#guard effectiveLimit hfoLimit (some crisis) ⟨2026, 4, 1⟩ == 100
#guard councilReferralDeadline ⟨2026, 3, 1⟩ == ⟨2026, 4, 1⟩
#guard councilDecisionDeadline ⟨2026, 3, 31⟩ == ⟨2026, 5, 31⟩

-- Art. 6(3): a new SOx Emission Control Area applies 12 months after the designation enters
-- into force. The Mediterranean designation date below is an input of the test.
def medDesignation : Date := ⟨2024, 5, 1⟩
def med : Seca := ⟨"Mediterranean Sea", newSecaApplication medDesignation⟩
#guard med.appliesFrom == ⟨2025, 5, 1⟩
-- An area applying since before 2015 (application date assumed for the test).
def northSea : Seca := ⟨"North Sea", ⟨2007, 11, 22⟩⟩

-- Arts. 5 and 6(1): open Member State waters.
def openSea : Situation := {}
def eez : Situation := { inTerritory := false }
#guard maxSulphur ⟨2013, 1, 1⟩ openSea == some 350
#guard maxSulphur ⟨2013, 1, 1⟩ eez == none
#guard maxSulphur ⟨2014, 6, 18⟩ eez == some 350
#guard maxSulphur ⟨2019, 12, 31⟩ openSea == some 350
#guard maxSulphur ⟨2020, 1, 1⟩ openSea == some 50
#guard fuelCompliant ⟨2026, 12, 11⟩ openSea 50
#guard !fuelCompliant ⟨2026, 12, 11⟩ openSea 51

-- Art. 6(2): SOx Emission Control Areas.
def inNorthSea : Situation := { seca := some northSea }
def inMed : Situation := { seca := some med }
#guard maxSulphur ⟨2014, 12, 31⟩ inNorthSea == some 100
#guard maxSulphur ⟨2015, 1, 1⟩ inNorthSea == some 10
#guard maxSulphur ⟨2025, 4, 30⟩ inMed == some 50
#guard maxSulphur ⟨2025, 5, 1⟩ inMed == some 10

-- Art. 6(5): passenger ships on regular services, only outside SECAs and before 2020.
def ferry : Situation := { passengerRegular := true }
#guard maxSulphur ⟨2016, 7, 1⟩ ferry == some 150
#guard maxSulphur ⟨2019, 12, 31⟩ ferry == some 150
#guard maxSulphur ⟨2020, 1, 1⟩ ferry == some 50
#guard maxSulphur ⟨2016, 7, 1⟩ { ferry with seca := some northSea } == some 10
-- Before the Mediterranean SECA applied, a ferry there in 2019 was under the 1,50 % rule.
#guard maxSulphur ⟨2019, 6, 1⟩ { ferry with seca := some med } == some 150

-- Art. 7: ships at berth.
def berthed : Situation := { atBerth := true, scheduledBerthMinutes := some 600 }
#guard maxSulphur ⟨2023, 3, 1⟩ berthed == some 10
#guard maxSulphur ⟨2023, 3, 1⟩ { berthed with scheduledBerthMinutes := some 119 } == some 50
#guard maxSulphur ⟨2023, 3, 1⟩ { berthed with scheduledBerthMinutes := some 120 } == some 10
#guard maxSulphur ⟨2023, 3, 1⟩ { berthed with scheduledBerthMinutes := none } == some 10
#guard maxSulphur ⟨2023, 3, 1⟩ { berthed with shorePower := true } == some 50
#guard maxSulphur ⟨2023, 3, 1⟩ { berthed with changeoverWindow := true } == some 50
#guard maxSulphur ⟨2017, 3, 1⟩ { berthed with passengerRegular := true } == some 10

-- Arts. 6(10) and 7(3): placing on the market.
#guard supplyLawful .marineDieselOil false 150
#guard !supplyLawful .marineDieselOil false 151
#guard supplyLawful .marineGasOil false 10
#guard !supplyLawful .marineGasOil false 11
-- Export in cargo tanks is not placing on the market (Art. 2(m)).
#guard supplyLawful .marineGasOil true 100
#guard supplyLawful .otherMarineFuel false 300

-- Art. 6(4), 6(8) and 6(9).
#guard mustEnforce false true
#guard !mustEnforce false false
#guard controlWaiverPossible ⟨true, true, true, true⟩
#guard !controlWaiverPossible ⟨true, false, true, true⟩
#guard !deviationRequired
#guard !bunkerDeliveryDocumented true false

-- Annex I: ratios.
#guard annexIRatio 10 == some 43
#guard annexIRatio 50 == some 217
#guard annexIRatio 100 == some 433
#guard annexIRatio 150 == some 650
#guard annexIRatio 350 == some 1517
#guard annexIRatio 20 == none
-- 21 ppm SO2 at 5 % CO2 is a ratio of 4,2: equivalent to 0,10 %; 22 ppm (4,4) is not.
def scrub21 : Measurement := ⟨21, 500, true⟩
def scrub22 : Measurement := ⟨22, 500, true⟩
#guard equivalent 10 scrub21
#guard !equivalent 10 scrub22
#guard equivalent 50 scrub22
#guard !equivalent 10 { scrub21 with petroleumBased := false }

-- Arts. 5 and 8: a scrubber ship burning 2,50 % fuel in the Mediterranean SECA in 2026.
def openLoop : Abatement := ⟨scrub21, false, true⟩
def closedLoop : Abatement := ⟨scrub21, true, true⟩
#guard !fuelCompliant ⟨2026, 6, 1⟩ inMed 250
#guard shipCompliant ⟨2026, 6, 1⟩ inMed 250 (some openLoop)
#guard !shipCompliant ⟨2026, 6, 1⟩ inMed 250 (some { openLoop with measurement := scrub22 })
#guard !shipCompliant ⟨2026, 6, 1⟩ inMed 360 (some openLoop)
#guard shipCompliant ⟨2026, 6, 1⟩ inMed 360 (some closedLoop)
#guard !shipCompliant ⟨2026, 6, 1⟩ inMed 250 (some { openLoop with annexIICriteria := false })
#guard shipCompliant ⟨2026, 6, 1⟩ inMed 10 none
-- Annex II: washwater and biofuels.
#guard washwaterDischargeAllowed true true true 80 false
#guard !washwaterDischargeAllowed true true true 81 false
#guard washwaterDischargeAllowed true false false 95 true
#guard washwaterDischargeAllowed false false false 95 false
#guard !biofuelMixtureCompliant ⟨2026, 6, 1⟩ inMed 20

-- Art. 9.
#guard approvalRoute true == .marineEquipment
#guard approvalRoute false == .cossProcedure

-- Art. 10: trials.
def trial : Trial :=
  { notified := ⟨2026, 1, 1⟩, start := ⟨2026, 7, 1⟩, permitMonths := 18,
    ending := ⟨2027, 12, 31⟩, resultsPublic := ⟨2028, 6, 30⟩ }
#guard trial.exempt
#guard !({ trial with start := ⟨2026, 6, 30⟩ } : Trial).exempt
#guard !({ trial with permitMonths := 19 } : Trial).exempt
#guard !({ trial with resultsPublic := ⟨2028, 7, 1⟩ } : Trial).exempt
#guard !({ trial with monitoring := false } : Trial).exempt

-- Art. 13.
#guard inspectionMeans false false == [.logbooksAndDeliveryNotes]
#guard inspectionMeans true true ==
  [.logbooksAndDeliveryNotes, .samplingAtDelivery, .samplingOnBoard]
#guard samplingStart general050From == ⟨2020, 1, 1⟩

-- Art. 14: reports on 2025.
#guard memberStateReportDue 2025 == ⟨2026, 6, 30⟩
#guard commissionReportDue 2025 == ⟨2027, 6, 30⟩

-- Art. 16: the current delegation period (k = 2) ends on 17 December 2027.
#guard delegationPeriodEnd 0 == ⟨2017, 12, 17⟩
#guard delegationPeriodEnd 2 == ⟨2027, 12, 17⟩
#guard delegationReportDue 2 == ⟨2027, 3, 17⟩
#guard oppositionDeadline 2 == ⟨2027, 9, 17⟩
#guard objectionPeriodEnd ⟨2026, 11, 30⟩ false == ⟨2027, 2, 28⟩
#guard objectionPeriodEnd ⟨2026, 11, 30⟩ true == ⟨2027, 5, 30⟩

-- Art. 18.
#guard fineDeprivesBenefit 500000 500000
#guard !fineDeprivesBenefit 400000 500000
#guard finesIncrease [100000, 200000, 400000]
#guard !finesIncrease [100000, 100000]

end EuLaw.Environment.SulphurFuels
