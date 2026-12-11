import EuLawLean.Climate.CarCO2

/-!
# Tests for Regulation (EU) 2019/631 (CO2 standards for cars and vans)

The EU fleet-wide target2021 values used here (110 g/km for cars, 180 g/km for vans) and the
slopes are hypothetical round figures, not the values published by the Commission.
-/

namespace EuLaw.Climate.CarCO2.Tests

open EuLaw.Time
open EuLaw.Climate.CarCO2

-- Art. 1(4), (5), (5a): fleet-wide targets from a hypothetical 2021 target of 110 g/km (cars)
#guard fleetTarget .passengerCar 110000 2025 == 93500
#guard fleetTarget .passengerCar 110000 2029 == 93500
#guard fleetTarget .passengerCar 110000 2030 == 49500
#guard fleetTarget .passengerCar 110000 2035 == 0
-- and of 180 g/km (vans): 15 %, then 50 %, then 100 %
#guard fleetTarget .lightCommercial 180000 2025 == 153000
#guard fleetTarget .lightCommercial 180000 2030 == 90000
#guard fleetTarget .lightCommercial 180000 2040 == 0
#guard reductionPct .passengerCar 2034 == 55 && reductionPct .lightCommercial 2034 == 50

-- Art. 1(6), Annex I points 6.3.1: ZLEV factor
#guard zlevFactor .passengerCar 300 == 1050
#guard zlevFactor .passengerCar 270 == 1020
#guard zlevFactor .passengerCar 100 == 1000
#guard zlevFactor .passengerCar 500 == 1050
#guard zlevFactor .lightCommercial 200 == 1030

-- Annex I point 6.2.1 (M8): TM0 for 2025 and 2026, then the Art. 14(1)(d) value
#guard tm0 .passengerCar 2025 0 == 165015
#guard tm0 .lightCommercial 2026 0 == 216113
#guard tm0 .passengerCar 2027 170000 == 170000

-- Annex I Part A: a heavy car (1 750,15 kg) with a hypothetical slope of 33 mg/km per kg
def heavyCar : TargetInputs :=
  { base2021 := 110000, tm := 175015, tm0 := 165015, slopeLow := 33000, slopeHigh := 33000,
    avgRefTargets := 0, zlevShare := 270 }

-- reference target 93 500 + 3 300 = 96 800 mg/km, ZLEV factor 1,02
#guard referenceTarget .passengerCar 2025 heavyCar == 96800
#guard specificTarget .passengerCar 2025 heavyCar == 98736

-- a light car (1 450,15 kg) without ZLEVs: 93 500 - 6 600
def lightCar : TargetInputs := { heavyCar with tm := 145015, zlevShare := 0 }
#guard specificTarget .passengerCar 2025 lightCar == 86900

-- Art. 4(1), second subparagraph: from 2035 a negative target becomes 0
#guard specificTarget .passengerCar 2035 lightCar == 0
-- with a zero slope, the 2035 car target is 0 (theorem car_target_2035_zero)
def zeroSlopeCar : TargetInputs := { heavyCar with slopeLow := 0 }
#guard specificTarget .passengerCar 2035 zeroSlopeCar == 0

-- Annex I Part B: a van above TM0 uses slopeHigh, and the øtargets correction applies
def heavyVan : TargetInputs :=
  { base2021 := 180000, tm := 226113, tm0 := 216113, slopeLow := 40000, slopeHigh := 50000,
    avgRefTargets := 155000, zlevShare := 170 }
#guard referenceTarget .lightCommercial 2025 heavyVan == 158000
#guard specificTarget .lightCommercial 2025 heavyVan == 156000
-- a ZLEV share of 22 % gives the maximum factor 1,05
#guard specificTarget .lightCommercial 2025 { heavyVan with zlevShare := 220 } == 163800

-- Art. 3(1)(m), Art. 4(3), Art. 5, Art. 11(1)
#guard isZLEV 50000 && !isZLEV 50001
#guard phaseInPct 2020 == 95 && phaseInPct 2021 == 100
#guard superCredit 2021 == 167 && superCredit 2023 == 100
#guard ecoInnovationCapMg 2024 == 7000 && ecoInnovationCapMg 2025 == 6000
#guard ecoInnovationCapMg 2030 == 4000 && ecoInnovationCapMg 2035 == 0
-- eco-innovation savings of 8 g/km are capped at 6 g/km in 2026
#guard netAverage 2026 100000 8000 == 94000

-- Art. 8(2): 1 g/km over target on 1 000 cars costs EUR 95 000
#guard premiumMilliEuro (excessMg 96000 95000) 1000 == 95000000
#guard premiumCents (excessMg 96000 95000) 1000 == 9500000
-- 1 mg/km on one car is 9,5 cents, rounded down to 9
#guard premiumCents 1 1 == 9
-- annual premium: imposed for 2024 and 2028, not for 2025 to 2027
#guard annualPremiumMilliEuro 2024 false 96000 95000 1000 == 95000000
#guard annualPremiumMilliEuro 2026 false 96000 95000 1000 == 0
#guard annualPremiumMilliEuro 2028 false 96000 95000 1000 == 95000000
-- Art. 2(4): fewer than 1 000 cars in the previous year, no derogation: no premium
#guard annualPremiumMilliEuro 2028 (smallVolumeExempt 800 false) 96000 95000 800 == 0
-- unless the manufacturer obtained an Art. 10 derogation
#guard annualPremiumMilliEuro 2028 (smallVolumeExempt 800 true) 96000 95000 800 == 76000000

-- Art. 4(1a): 2025 is 2 g/km over target but the three years comply
#guard !compliesAnnual averagingWitness.y2025.avg averagingWitness.y2025.target
#guard compliesPeriod averagingWitness
#guard periodPremiumMilliEuro false averagingWitness == 0

-- Art. 4(1a), Art. 8(1) second subparagraph: a period above target
def badPeriod : Period :=
  { averagingWitness with y2027 := { n := 120000, avg := 94000, target := 93200 } }
#guard !compliesPeriod badPeriod
#guard weightedEmissions badPeriod - weightedTarget badPeriod == 131000000
-- excess 131 000 000 / 330 000 = 396,97 mg/km, rounded to 397
#guard periodExcessMg badPeriod == 397
#guard periodPremiumMilliEuro false badPeriod == 12445950000
-- Art. 2(4): an exempt manufacturer pays nothing
#guard periodPremiumMilliEuro true badPeriod == 0
-- the sum of the annual excesses (2025 and 2027) would be larger
#guard 100000 * excessMg 95000 93000 + 120000 * excessMg 94000 93200 == 296000000

-- Art. 6(7): a pool complies although member A is above its own target
def memberA : PoolMember := { hasDerogation := false, n := 1000, avg := 100000, target := 95000 }
def memberB : PoolMember := { hasDerogation := false, n := 3000, avg := 90000, target := 95000 }
def derogationHolder : PoolMember := { memberB with hasDerogation := true }
#guard !compliesAnnual memberA.avg memberA.target
#guard poolComplies [memberA, memberB] 95000
#guard !poolComplies [memberA] 95000

-- Art. 6(1), (2), (5): pool validity
def pool2025 : PoolAgreement :=
  { firstYear := 2025, lastYear := 2027, concluded := ⟨2027, 6, 1⟩, filed := true,
    openParticipation := true, sameGroup := false }
#guard validPool pool2025 [memberA, memberB]
-- a derogation holder cannot pool
#guard !validPool pool2025 [memberA, derogationHolder]
-- six calendar years exceed the five-year limit
#guard !validPool { pool2025 with lastYear := 2030 } [memberA, memberB]
-- concluded after 31 December 2027 for a pool starting in 2025
#guard !validPool { pool2025 with concluded := ⟨2028, 1, 2⟩ } [memberA, memberB]
-- a pool for 2028 must be agreed by 31 December 2028
#guard (poolDeadline { pool2025 with firstYear := 2028, lastYear := 2029 }).key == 20281231
-- closed participation is allowed only within one group
#guard !validPool { pool2025 with openParticipation := false } [memberA, memberB]
#guard validPool { pool2025 with openParticipation := false, sameGroup := true } [memberA, memberB]
-- Art. 6(3), (7): after a notification of non-payment the pool is not one manufacturer
#guard !treatedAsOne pool2025 [memberA, memberB] true
-- Art. 6(5), (6): information exchange
#guard exchangeAllowed false .averageEmissions && exchangeAllowed false .totalRegistered
#guard !exchangeAllowed false .other && exchangeAllowed true .other

-- Art. 10(1): small-volume derogation
#guard eligibleSmallVolume .passengerCar { ownRegs := 5000, inGroup := false, groupRegs := 0, ownFacilitiesAndDesign := false }
#guard !eligibleSmallVolume .passengerCar { ownRegs := 5000, inGroup := true, groupRegs := 15000, ownFacilitiesAndDesign := false }
#guard eligibleSmallVolume .passengerCar { ownRegs := 5000, inGroup := true, groupRegs := 15000, ownFacilitiesAndDesign := true }
#guard eligibleSmallVolume .lightCommercial { ownRegs := 20000, inGroup := false, groupRegs := 0, ownFacilitiesAndDesign := false }
#guard !eligibleSmallVolume .passengerCar { ownRegs := 20000, inGroup := false, groupRegs := 0, ownFacilitiesAndDesign := false }
#guard smallVolumeYearOk 2035 && !smallVolumeYearOk 2036
#guard (applicationDeadline 2026).key == 20261031
-- Art. 10(4): niche derogation
#guard eligibleNiche .passengerCar 300000 2028 && !eligibleNiche .passengerCar 300001 2028
#guard !eligibleNiche .passengerCar 9999 2027
#guard nicheTarget 200000 == 110000
#guard nicheTarget2025 120000 == 102000
-- Art. 10(6): revocation from 1 January of the next year
#guard (revocationEffective ⟨2026, 5, 10⟩).key == 20270101

-- Art. 2: scope
def newCar : Vehicle :=
  { category := some .passengerCar, heavyZeroEmissionN := false, excessDueToBatteryOnly := false,
    specialPurpose := false, firstUnionRegistration := true, monthsSinceOutsideRegistration := none }
#guard inScope newCar 2025
#guard inScope { newCar with monthsSinceOutsideRegistration := some 2 } 2025
#guard !inScope { newCar with monthsSinceOutsideRegistration := some 5 } 2025
#guard !inScope { newCar with specialPurpose := true } 2025
def heavyZevTruck : Vehicle :=
  { newCar with category := none, heavyZeroEmissionN := true, excessDueToBatteryOnly := true }
#guard !inScope heavyZevTruck 2024 && inScope heavyZevTruck 2025
#guard !inScope { heavyZevTruck with excessDueToBatteryOnly := false } 2025

-- Arts. 7 and 9: deadlines for the 2025 data
#guard (memberStateDeadline 2025).key == 20260228
#guard (provisionalDeadline 2025).key == 20260630
#guard (errorNotificationDeadline [] ⟨2026, 6, 30⟩).key == 20260930
-- the window closes before the 31 October confirmation
#guard decide (errorNotificationDeadline [] (provisionalDeadline 2025) < confirmationDeadline 2025)
-- Reg 1182/71 Art. 3(4): a window ending on Saturday 31 October 2026 runs to Monday 2 November
#guard (errorNotificationDeadline [] ⟨2026, 7, 31⟩).key == 20261102
-- Art. 6(2): an agreement for 2023 to 2025 does not get the 2027 extension (assumption)
#guard (poolDeadline { pool2025 with firstYear := 2023 }).key == 20231231
#guard (confirmationDeadline 2025).key == 20261031

end EuLaw.Climate.CarCO2.Tests
