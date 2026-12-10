import EuLawLean.Energy.OilAndMethane

/-!
# Tests: oil stocks (2009/119/EC), Stage I (94/63/EC), Stage II (2009/126/EC), methane
# (Regulation (EU) 2024/1787)

The Member State figures are illustrative (orders of magnitude of a mid-sized importing Member
State), not official statistics.
-/

namespace EuLaw.Energy.OilAndMethane.Tests

open EuLaw.Time EuLaw.Energy.OilAndMethane

/-! ## Oil stocks -/

namespace Oil
open OilStocks

/-- Reference year 2025: net imports of 30 Mt crude and feedstocks and 5 Mt products,
20 Mt of inland deliveries of the seven main fuels. -/
def imports : Nat := importsCOE ⟨30000000, 5000000⟩ .flatFourPercent
def consumption : Nat := consumptionCOE 20000000

-- Annex I: 30 Mt x 0,96 + 5 Mt x 1,065 = 34,125 Mt COE (in kg).
#guard imports = 34125000000
-- Annex II: 20 Mt x 1,2 = 24 Mt COE.
#guard consumption = 24000000000
-- The alternative naphtha deductions (Annex I point (1)): a 5 % average yield, or 1 Mt of
-- actual naphtha consumption.
#guard importsCOE ⟨30000000, 5000000⟩ (.averageYield 50) = 33825000000
#guard importsCOE ⟨30000000, 5000000⟩ (.actualConsumption 1000000) = 34325000000
-- Art. 3(1): 90 days of imports (about 8,41 Mt) exceed 61 days of consumption (about 4,01 Mt).
#guard basis imports consumption = .netImports
#guard obligation imports consumption 365 = 8414383562
-- A producing Member State with small net imports: the consumption basis governs.
#guard basis (importsCOE ⟨1000000, 0⟩ .flatFourPercent) consumption = .consumption
#guard obligation 0 consumption 365 = 4010958905
-- Leap reference year: the daily average is lower, so the obligation too.
#guard obligation imports consumption 366 < obligation imports consumption 365

-- Art. 3(3): reference year on 10 December 2026 is 2025; on 15 March 2026 it is 2024.
#guard referenceYear ⟨2026, 12, 10⟩ = 2025
#guard referenceYear ⟨2026, 3, 15⟩ = 2024

/-- Holdings: 6 Mt crude, 3 Mt of all products, of which 2,5 Mt of the main fuels. -/
def held : Holdings := ⟨6000000, 3000000, 2500000⟩

-- Annex III: (6 x 0,96 + 3 x 1,065) x 0,9 = 8,0595 Mt (method (a));
-- (6 x 0,96 + 2,5 x 1,2) x 0,9 = 7,884 Mt (method (b)).
#guard emergencyLevel held .allProducts = 8059500000
#guard emergencyLevel held .mainFuels = 7884000000
-- Neither method reaches the obligation: 86 and 84 days of net imports.
#guard compliant (emergencyLevel held .allProducts) imports consumption 365 = false
#guard daysOfCover (emergencyLevel held .allProducts) imports 365 = 86
#guard daysOfCover (emergencyLevel held .mainFuels) imports 365 = 84
-- With 0,5 Mt more crude the Member State complies under method (a).
#guard compliant (emergencyLevel ⟨6500000, 3000000, 2500000⟩ .allProducts) imports consumption 365
-- Counted as specific stocks (no 10 % reduction), the same holdings weigh more.
#guard specificLevel held .allProducts = 8955000000

-- Annex III locations.
#guard countable .tankerInPort && !countable .tankerAtSea && !countable .serviceStation
#guard !countableSpecific .barge && countableSpecific .bulkTerminal

-- Art. 9: 75 % coverage, one-year commitment, one third as products.
#guard categoriesCoverEnough 18 24 && !categoriesCoverEnough 17 24
#guard validCommitmentLength 12 && !validCommitmentLength 11
#guard productShareOk 0 2900 8400 = true
#guard productShareOk 0 2700 8400 = false
#guard productShareOk 30 0 8400 = true

-- Art. 8: delegation floor 10 % until 2017, 30 % since; 200/170 day rule.
#guard minDelegableShare ⟨2016, 6, 1⟩ = 10
#guard minDelegableShare ⟨2026, 12, 10⟩ = 30
#guard !restrictionLawful ⟨2026, 12, 10⟩ 20
#guard delegationInTime 210 175 && !delegationInTime 210 160 && delegationInTime 150 10
#guard !csesLawful 2
#guard cseConditionsInTime ⟨2026, 5, 31⟩ ⟨2027, 1, 1⟩
#guard !cseConditionsInTime ⟨2026, 7, 1⟩ ⟨2027, 1, 1⟩

-- Reporting: Annex IV within 55 days of month end; Art. 13 in the following month.
#guard annexIVDeadline 2026 1 = ⟨2026, 3, 27⟩
#guard annexIVDeadline 2026 11 = ⟨2027, 1, 24⟩
#guard specificStocksDeadline 2026 12 = ⟨2027, 1, 31⟩
#guard specificStocksDeadline 2027 1 = ⟨2027, 2, 28⟩
#guard registerSummaryDeadline 2027 = ⟨2027, 3, 15⟩
-- Art. 6(3): no request for 2012 data; requests up to 5 years after.
#guard !registerRequestValid ⟨2012, 12, 31⟩ ⟨2013, 6, 1⟩
#guard registerRequestValid ⟨2022, 12, 31⟩ ⟨2027, 12, 31⟩
#guard !registerRequestValid ⟨2021, 12, 31⟩ ⟨2027, 1, 1⟩
-- Art. 20(4): Coordination Group within 4 days.
#guard consultationInTime ⟨2026, 3, 2⟩ ⟨2026, 3, 6⟩ false
#guard !consultationInTime ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ false

end Oil

/-! ## Stage I (94/63/EC) -/

namespace Stage1
open StageI

-- Art. 3(2): an existing terminal tank with 60 000 t/year from 31 December 1998; 30 000 t from
-- 2001; 10 000 t from 2004.
#guard storageApplies false 60000 = ⟨1998, 12, 31⟩
#guard storageApplies false 30000 = ⟨2001, 12, 31⟩
#guard storageApplies false 10000 = ⟨2004, 12, 31⟩
-- Art. 4: a large existing road terminal (200 000 t) from 1998, 1999 in Spain; an existing
-- terminal under 10 000 t and a new 4 000 t island terminal are derogated.
#guard loadingApplies false false false .roadOrRail 200000 = some ⟨1998, 12, 31⟩
#guard loadingApplies false false true .roadOrRail 200000 = some ⟨1999, 12, 31⟩
#guard loadingApplies false false false .roadOrRail 9000 = none
#guard loadingApplies true true false .roadOrRail 4000 = none
#guard loadingApplies true false false .roadOrRail 4000 = some ⟨1995, 12, 31⟩
-- Art. 6: service stations.
#guard stationApplies false false false false 0 1200 = some ⟨1998, 12, 31⟩
#guard stationApplies false false false true 0 1200 = some ⟨1999, 12, 31⟩
#guard stationApplies false true false false 0 300 = some ⟨1998, 12, 31⟩
#guard stationApplies false false false false 0 800 = some ⟨2001, 12, 31⟩
#guard stationApplies false false false false 0 300 = some ⟨2004, 12, 31⟩
#guard stationApplies false false true false 0 300 = none
#guard stationApplies false false false false 0 90 = none
-- The Dutch shift never passes the nine-year limit.
#guard stationApplies false false false false 2 800 = some ⟨2003, 12, 31⟩
#guard stationApplies false false false false 2 300 = some ⟨2004, 12, 31⟩
-- Annexes.
#guard vruCompliant 35 && !vruCompliant 36
#guard measurementValid 7 false 4 10 3 && !measurementValid 6 true 0 5 1
#guard intermediateStorageAllowed 24000 && !intermediateStorageAllowed 25000
#guard paintOk 72 false && paintOk 40 true && !paintOk 60 false
#guard sealOk .externalFloating 95 && !sealOk .externalFloating 92 && sealOk .internalFloatingExisting 92
#guard loadingConditionsOk 2300 50 && !loadingConditionsOk 2600 50

end Stage1

/-! ## Stage II (2009/126/EC) -/

namespace Stage2
open StageII

/-- A motorway station licensed in 2015 dispensing 4 000 m3 a year. -/
def motorway : Station := ⟨⟨2015, 3, 1⟩, 4000, false, none, false⟩
/-- A small village station built in 1990, 300 m3, under flats, refurbished in 2020. -/
def village : Station := ⟨⟨1990, 1, 1⟩, 300, true, some ⟨2020, 6, 1⟩, false⟩
/-- A big existing station (5 000 m3) refurbished in 2016, before the 2018 date. -/
def bigRefurb : Station := ⟨⟨2000, 1, 1⟩, 5000, false, some ⟨2016, 4, 1⟩, false⟩

#guard motorway.isNew && mandatoryFrom motorway = some ⟨2015, 3, 1⟩
#guard mandatoryFrom village = some ⟨2020, 6, 1⟩
#guard mandatoryFrom bigRefurb = some ⟨2016, 4, 1⟩
#guard mandatoryFrom { bigRefurb with majorRefurbishment := none } = some ⟨2018, 12, 31⟩
-- Existing 2 000 m3 station never refurbished: no Stage II obligation.
#guard mandatoryFrom ⟨⟨2005, 1, 1⟩, 2000, false, none, false⟩ = none
-- Factory delivery station: excluded.
#guard mandatoryFrom { motorway with newVehicleDeliveryOnly := true } = none
#guard efficiencyOk 85 && !efficiencyOk 84
#guard ratioOk true 100 && !ratioOk true 107 && ratioOk false 120
#guard testIntervalMonths true = 36 && testIntervalMonths false = 12
#guard mustStopDispenser 8 false && !mustStopDispenser 7 false && !mustStopDispenser 9 true

end Stage2

/-! ## Methane (Regulation (EU) 2024/1787) -/

namespace Meth
open Methane

#guard entryIntoForce = ⟨2024, 8, 4⟩
-- Art. 14(8): a type 2 survey finds 600 ppm at a valve: repair; type 1 would not catch it.
#guard mustRepair .type2 .aboveground 600 0
#guard !mustRepair .type1 .aboveground 600 0
-- Underground second step: 800 ppm and 3 g/h is below 1 000 ppm / 5 g/h.
#guard !mustRepair .type2 .undergroundSecondStep 800 3
#guard mustRepair .type2 .undergroundSecondStep 800 6
-- Art. 14(9) and (10): repairs.
#guard repairDeadline ⟨2026, 3, 10⟩ false ⟨2026, 9, 1⟩ = ⟨2026, 4, 9⟩
#guard repairDeadline ⟨2026, 3, 10⟩ true ⟨2026, 9, 1⟩ = ⟨2026, 9, 1⟩
#guard repairDeadline ⟨2026, 3, 10⟩ true ⟨2027, 6, 1⟩ = ⟨2027, 3, 10⟩
#guard resurveyAfterRepair ⟨2026, 4, 9⟩ = ⟨2026, 5, 24⟩
#guard recheckBelowThreshold ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩
-- Annex I frequencies.
#guard frequencyPoint1 .type1 .compressorStation = 4
#guard frequencyPoint1 .type2 .valveStation = 18
#guard materialFrequencyPoint1 .type2 .protectedSteel = 30
#guard materialFrequencyPoint1 .type1 .unknown = 3
#guard offshoreFrequency .type2 .belowSeabed = none
#guard otherFrequency .type1 = 6
-- Art. 14(5): derogation thresholds.
#guard derogationEligible 50 true 700 && !derogationEligible 50 true 800
#guard !derogationEligible 100 false 10 && derogationEligible 99 false 149
#guard derogationFrequency false = (36, 60)
#guard firstType2Deadline true ⟨2020, 1, 1⟩ = ⟨2025, 8, 5⟩
#guard firstType2Deadline false ⟨2026, 2, 1⟩ = ⟨2026, 11, 1⟩
#guard deepOffshoreExemptable 900 && !deepOffshoreExemptable 700

-- Art. 15: venting during a 30-hour production test is unlawful; flaring off-spec gas
-- sampled twice a week where it cannot be dispatched is lawful; emergency venting where a
-- flare was available is unlawful.
#guard !lawful ⟨false, false, false, some (.productionTest 30), false, false⟩
#guard lawful ⟨true, false, false, some (.offSpecGas 2), true, false⟩
#guard !lawful ⟨false, false, true, none, true, false⟩
#guard lawful ⟨false, false, true, none, false, false⟩
#guard !lawful ⟨true, true, true, none, true, false⟩
#guard ventFlareDeadline true ⟨2010, 1, 1⟩ = ⟨2026, 2, 5⟩
#guard mustNotify false 9 false && !mustNotify false 7 false && !mustNotify true 9 true
#guard repeatedFailure 4 && !repeatedFailure 3
#guard flareOk 99 true && !flareOk 98 true
#guard superEmitting 150 && !superEmitting 100

-- Art. 18(2): inventory steps.
#guard wellInventoryMinimum ⟨2026, 12, 10⟩ = 40
#guard wellInventoryMinimum ⟨2029, 8, 5⟩ = 85
#guard wellInventoryMinimum ⟨2030, 8, 5⟩ = 100
#guard wellReportingEnds true 3 && !wellReportingEnds false 4

-- Coal.
#guard cokingCoalMine (600, 500, 400) (1000, 1000, 1000)
#guard !cokingCoalMine (400, 500, 400) (1000, 1000, 1000)
#guard !shaftVentingProhibited ⟨2026, 12, 10⟩ false false 8000
#guard shaftVentingProhibited ⟨2027, 1, 1⟩ false false 8000
#guard !shaftVentingProhibited ⟨2027, 1, 1⟩ true false 8000
#guard !shaftVentingProhibited ⟨2027, 1, 1⟩ false true 8000
#guard drainageLawful ⟨2026, 1, 1⟩ true 99 false false
#guard !drainageLawful ⟨2026, 1, 1⟩ true 95 false false
#guard !drainageLawful ⟨2026, 1, 1⟩ false 0 true true
#guard shaftTolerance 20000 = 500 && shaftTolerance 4000 = 200
#guard uptimeOk 8000 8760 && !uptimeOk 7800 8760
#guard needsMeasurement 600 && !needsMeasurement 500
#guard monitoringEnds true [900, 800, 700, 600, 500, 400]
#guard !monitoringEnds false [900, 800, 700, 600, 500, 400]
#guard !monitoringEnds true [900, 800, 1200, 600, 500, 400]
#guard closedMineCovered ⟨1960, 1, 1⟩ && !closedMineCovered ⟨1950, 1, 1⟩
#guard closedMineVentingProhibited ⟨2030, 1, 1⟩ false && !closedMineVentingProhibited ⟨2029, 12, 31⟩ false

-- Importers.
#guard annexIXDeadline 2025 = ⟨2025, 5, 5⟩ && annexIXDeadline 2027 = ⟨2027, 5, 31⟩
-- An LNG contract signed on 1 October 2024: strict equivalence from 2027 under the text in
-- force, only from 31 May 2030 under the agreed postponement.
#guard contractRegime inForce ⟨2027, 3, 1⟩ ⟨2024, 10, 1⟩ false = .strictEquivalence
#guard contractRegime agreedPostponement ⟨2027, 3, 1⟩ ⟨2024, 10, 1⟩ false = .notYetApplicable
-- A 2015 long-term contract: reasonable efforts only.
#guard contractRegime inForce ⟨2027, 3, 1⟩ ⟨2015, 1, 1⟩ false = .reasonableEfforts
#guard contractRegime inForce ⟨2027, 3, 1⟩ ⟨2024, 10, 1⟩ true = .exemptEquivalentCountry
#guard producerEquivalent true 5 && !producerEquivalent true 4 && !producerEquivalent false 5
#guard intensityLimitApplies inForce ⟨2030, 9, 1⟩ ⟨2030, 8, 6⟩
#guard !intensityLimitApplies inForce ⟨2030, 9, 1⟩ ⟨2030, 8, 5⟩
#guard !intensityLimitApplies agreedPostponement ⟨2030, 9, 1⟩ ⟨2030, 8, 6⟩

-- Enforcement.
#guard fineWithinCap 20 100 && !fineWithinCap 21 100
#guard nextInspectionDeadline ⟨2026, 5, 5⟩ true = ⟨2027, 3, 5⟩
#guard nextInspectionDeadline ⟨2026, 5, 5⟩ false = ⟨2029, 5, 5⟩
#guard reportPublicBy ⟨2026, 12, 31⟩ = ⟨2027, 2, 28⟩

end Meth

end EuLaw.Energy.OilAndMethane.Tests
