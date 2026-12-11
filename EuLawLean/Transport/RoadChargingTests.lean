import EuLawLean.Transport.RoadCharging

/-!
# Directive 1999/62/EC: tests with stylised cases

Vehicles, sections and rates are invented illustrations; amounts in euro cents, reference
values in tenths of a cent per vehicle-kilometre, reductions in basis points.
-/

namespace EuLaw.Transport.RoadChargingTests

open EuLaw.Time EuLaw.Transport.RoadCharging

/-! ## Dates -/

#guard inForce2022_362 == ⟨2022, 3, 24⟩
#guard inForce2025_2459 == ⟨2025, 12, 24⟩
#guard inForce2026_2610 == ⟨2026, 12, 17⟩
-- On 11 December 2026, Directive 2026/2610 is not yet in force.
#guard versionInForce ⟨2026, 12, 11⟩ == .consolidated2025
#guard versionInForce ⟨2026, 12, 17⟩ == .amended2610
-- Art. 9e(2): five years from 24 March 2022.
#guard delegationEnd == ⟨2027, 3, 24⟩
-- Art. 11(1): reports in 2025, 2030, 2035.
#guard reportDue 0 == ⟨2025, 3, 25⟩
#guard reportDue 2 == ⟨2035, 3, 25⟩
-- Art. 10a(2): C/2025/1824 of 24 March 2025 applies from 1 April 2025.
#guard adaptedAmountsInForce ⟨2025, 3, 24⟩ == ⟨2025, 4, 1⟩

/-! ## Art. 2: categories -/

/-- A 40-tonne articulated lorry. -/
def lorry : Vehicle := ⟨40000, .goods⟩
/-- A 3,2-tonne van. -/
def van : Vehicle := ⟨3200, .goods⟩
/-- A 3,8-tonne minibus with 16 seats besides the driver. -/
def heavyMinibus : Vehicle := ⟨3800, .passengers 16⟩
/-- A family car. -/
def car : Vehicle := ⟨1900, .passengers 4⟩

#guard lorry.category == .heavyGoods
#guard van.category == .lightCommercial
-- Above 3,5 tonnes, a 16-seat vehicle is a coach or bus, not a minibus.
#guard heavyMinibus.category == .coachBus
#guard car.category == .passengerCar
#guard vehicleTaxCovered lorry && !vehicleTaxCovered van
#guard !inScope { outermostLocalOnly := true }
-- Art. 2(1), point 41: 11 % more revenue is a substantial amendment, 10 % is not.
#guard substantiallyAmended 1000 1110 && !substantiallyAmended 1000 1100

/-! ## Art. 6 and Annex I: minimum vehicle tax -/

-- A two-axle rigid lorry of 16 t, steel suspension: EUR 274 a year.
#guard minimumTax .two 16000 false == some 27400
-- A 40-tonne 2+3 articulated vehicle on air suspension: the top band includes 40 t
-- (Assumption 12); 41 t is outside the 2+3 table.
#guard minimumTax .twoPlusThree 40000 true == some 51500
#guard minimumTax .twoPlusThree 39000 true == some 51500
#guard minimumTax .twoPlusThree 41000 true == none
-- Inside the table the upper bound is strict: 38 t is in the 38-40 band.
#guard minimumTax .twoPlusThree 38000 false == some 70000
#guard minimumTax .two 18000 false == some 27400
-- Counterexample to "more axles, more tax": 3+3 axles at 42 t pay less than 3+2 axles at 42 t.
#guard minimumTax .threePlusThree 42000 false == some 53500
#guard minimumTax .threePlusTwo 42000 false == some 92900
-- Below 12 tonnes Annex I sets no minimum.
#guard minimumTax .two 11000 false == none
-- A rate of EUR 200 for the 16-tonne lorry is too low in 2026 without a ground.
#guard !taxRateLawful ⟨2026, 1, 1⟩ false .two 16000 false 20000 .none
-- In 2000 Spain could apply 65 % of the minimum (EUR 178,10).
#guard taxRateLawful ⟨2000, 1, 1⟩ true .two 16000 false 17810 .none
#guard !taxRateLawful ⟨2001, 7, 20⟩ true .two 16000 false 17810 .none
-- A fire brigade vehicle may be exempt.
#guard taxRateLawful ⟨2026, 1, 1⟩ false .two 16000 false 0 .publicService
#guard mayChargeVehicleTax 7 7 && !mayChargeVehicleTax 7 8
#guard deemedAuthorisation ⟨2026, 3, 10⟩ == ⟨2026, 5, 10⟩
#guard commissionInformsBy ⟨2026, 2, 10⟩ == ⟨2026, 3, 10⟩

/-! ## Art. 7(4): no double charging -/

/-- A motorway section of the core network. -/
def coreMotorway : RoadSection := { tenT := true, core := true, motorway := true }
/-- An alpine tunnel on a user-charge network. -/
def alpineTunnel : RoadSection :=
  { tenT := true, core := true, motorway := true, bridgeTunnelPass := true }

#guard !noDoubleCharging coreMotorway ⟨true, true⟩
-- Counterexample to "never both": a tunnel toll on top of a vignette is allowed.
#guard noDoubleCharging alpineTunnel ⟨true, true⟩
#guard noDoubleCharging coreMotorway ⟨true, false⟩
#guard !carsAndVansConsistent true false

/-! ## Art. 7(10), 7(11), 7aa: user charges on the core network -/

#guard hdvUserChargeAllowed ⟨2029, 12, 31⟩ coreMotorway false false false
#guard !hdvUserChargeAllowed ⟨2030, 3, 25⟩ coreMotorway false false false
#guard hdvUserChargeAllowed ⟨2030, 3, 25⟩ coreMotorway true true false
#guard hdvUserChargeAllowed ⟨2031, 1, 1⟩ coreMotorway false false true
#guard hdvUserChargeAllowed ⟨2031, 1, 1⟩ { coreMotorway with core := false } false false false
-- Art. 7aa(4): notified 1 March 2026, introduced 1 September 2026: just in time.
#guard combinedSystemLawful true ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩
#guard !combinedSystemLawful true ⟨2026, 3, 2⟩ ⟨2026, 9, 1⟩
-- Art. 7(13): a 10-tonne lorry may stay uncharged in 2026, not from 25 March 2027.
#guard mayLeaveUncharged ⟨2026, 6, 1⟩ true 10000
#guard !mayLeaveUncharged ⟨2027, 3, 25⟩ true 10000
#guard (Art7Exemption.zeroEmission 4250).available && !(Art7Exemption.zeroEmission 4300).available
#guard concessionGrandfathered ⟨2015, 1, 1⟩ false false
#guard !concessionGrandfathered ⟨2022, 3, 24⟩ false false

/-! ## Art. 7a and Annex II: user charges -/

#guard annexIIMax .euroVI true == 164900
#guard annexIIMax .euro0 false == 219800

/-- A vignette for a Euro VI lorry with four axles at the Annex II ceiling. -/
def vignette : HdvSchedule :=
  { daily := 3298, weekly := 8245, monthly := 16490, annual := 164900 }

#guard hdvScheduleLawful vignette (annexIIMax .euroVI true)
-- A daily rate of 2,1 % of the annual rate is too high.
#guard !hdvScheduleLawful { vignette with daily := 3463 } (annexIIMax .euroVI true)
-- Counterexample to strict proportionality: seven daily vignettes cost more than a weekly one.
#guard 7 * vignette.daily > vignette.weekly

/-- A passenger-car vignette: day, 10 days, two months, year. -/
def carVignette : CarSchedule :=
  { daily := 900, weekly := none, tenDay := some 1200, monthly := none, twoMonth := some 3000,
    annual := 10000 }

#guard carScheduleLawful ⟨2026, 1, 1⟩ false false carVignette
-- A daily rate of 15 % of the annual rate: grandfathered until 25 March 2030 only.
#guard carScheduleLawful ⟨2029, 1, 1⟩ true false { carVignette with daily := 1500 }
#guard !carScheduleLawful ⟨2030, 3, 25⟩ true false { carVignette with daily := 1500 }
#guard !carScheduleLawful ⟨2029, 1, 1⟩ true true { carVignette with daily := 1500 }
-- An annual-only scheme for cars is not allowed.
#guard !carScheduleLawful ⟨2026, 1, 1⟩ false false { carVignette with tenDay := none }
#guard vanRateLawful 10000 12000 && !vanRateLawful 10000 9000

/-! ## Art. 7b and C-321/19 -/

/-- A network with EUR 1 000 million recoverable costs and EUR 50 million traffic police. -/
def network : InfraCosts :=
  { construction := 60000000000, operation := 20000000000, maintenance := 15000000000,
    development := 5000000000, trafficPolice := 5000000000 }

#guard waicLawful 100000000000 network
-- Revenue 3.8 % above costs: unlawful (C-321/19, point 2).
#guard !waicLawful 103800000000 network
-- Counting traffic police would have "justified" 105 %: it does not.
#guard !waicLawful 105000000000 network
-- Recovering 80 % of the costs only (Art. 7b(2)).
#guard !waicLawful 90000000000 network 80
-- A recalculation produced in court does not justify (C-321/19, point 4).
#guard !justifies 100000000000 ⟨network, true⟩
#guard justifies 100000000000 ⟨network, false⟩
#guard notifiedInTime ⟨2026, 1, 1⟩ ⟨2026, 7, 1⟩ && !notifiedInTime ⟨2026, 1, 2⟩ ⟨2026, 7, 1⟩
#guard !art7eApplies true false && art7eApplies true true

/-! ## Art. 7c, 7ca, 7cb, Annexes IIIb and IIIc -/

-- A 40-tonne five-axle Euro VI lorry, interurban: 1,0 cent per km.
#guard massClass 40000 5 == .m4
#guard annexIIIb (massClass 40000 5) .euroVI .interurban == 10
-- A 10-tonne lorry with three axles falls in the 12-18 t class by its axles (Assumption 1).
#guard massClass 10000 3 == .m2
#guard annexIIIb .m1 .euro0 .suburban == 216
-- Mountain factor 2.
#guard airNoiseChargeLawful 20 10 true false && !airNoiseChargeLawful 20 10 false false
#guard airChargeExempt true ⟨2024, 1, 1⟩ ⟨2027, 12, 31⟩
#guard !airChargeExempt true ⟨2024, 1, 1⟩ ⟨2028, 1, 1⟩
#guard airChargeRequired ⟨2026, 3, 25⟩ true false false false
#guard !airChargeRequired ⟨2026, 3, 24⟩ true false false false
#guard annexIIIc .m4 .c2 == some 88
#guard annexIIIc .m4 .c5 == some 0
-- Art. 7cb(1): twice the reference value with justification, not more.
#guard co2ChargeLawful 176 88 true && !co2ChargeLawful 177 88 true && !co2ChargeLawful 100 88 false
#guard !externalCostDiscountLawful 5

/-! ## Art. 7da: congestion charge -/

#guard congestionCharge 100 .lightDuty == 100
#guard congestionCharge 100 .articulatedHgv == 290
#guard congestionCharge 100 .coachBus == 250
#guard congestionCharge 100 .coachBus 100 == 0
#guard congestionReviewDue ⟨2026, 1, 1⟩ == ⟨2029, 1, 1⟩

/-! ## Arts. 7f, 7g, 7i -/

#guard markupLawful coreMotorway 1000 150 false false true
#guard !markupLawful coreMotorway 1000 160 false false true
#guard markupLawful coreMotorway 1000 250 true false true
#guard markupLawful coreMotorway 1000 500 false true true
#guard !markupLawful { coreMotorway with congestionCharged := true } 1000 100 false false true
#guard timeVariationLawful coreMotorway 100 275 6 && !timeVariationLawful coreMotorway 100 276 6
#guard !timeVariationLawful coreMotorway 100 200 7
#guard euroVariationLawful 100 200 && !euroVariationLawful 100 201
#guard frequentUserDiscountLawful 1000 130 true && !frequentUserDiscountLawful 1000 131 true

/-! ## Art. 7ga: CO2 classes and reductions -/

-- Trajectory 50 g/t-km: 47 is 6 % below (class 2), 45 is 10 % below (class 3).
#guard co2Class false false 47 50 == .c2
#guard co2Class false false 45 50 == .c3
#guard co2Class false false 48 50 == .c1
#guard co2Class true false 0 50 == .c5
-- Class 5 in 2026: full exemption allowed (window until 30 June 2031).
#guard reductionLawful .consolidated2025 ⟨2026, 12, 11⟩ .c5 10000 10000
-- From 1 July 2031 the full exemption is no longer allowed; 75 % is.
#guard !reductionLawful .consolidated2025 ⟨2031, 7, 1⟩ .c5 10000 10000
#guard reductionLawful .consolidated2025 ⟨2031, 7, 1⟩ .c5 7500 7500
#guard !reductionLawful .consolidated2025 ⟨2026, 12, 11⟩ .c5 4000 4000
-- Class 4 at 75 %: only under 2026/2610 and with an exemption for zero-emission vehicles.
#guard !reductionLawful .consolidated2025 ⟨2027, 6, 1⟩ .c4 7500 10000
#guard reductionLawful .amended2610 ⟨2027, 6, 1⟩ .c4 7500 10000
#guard !reductionLawful .amended2610 ⟨2027, 6, 1⟩ .c4 7500 7000
#guard !reductionLawful .amended2610 ⟨2032, 1, 1⟩ .c4 5000 5000
#guard reductionLawful .amended2610 ⟨2032, 1, 1⟩ .c4 4000 7500
#guard reductionLawful .consolidated2025 ⟨2026, 1, 1⟩ .c2 1000 0
#guard !reductionLawful .consolidated2025 ⟨2026, 1, 1⟩ .c3 1400 0
#guard reducedCharge 2000 5000 == 1000
#guard reassessmentDue ⟨2024, 5, 15⟩ 1 == ⟨2030, 5, 15⟩
-- Art. 7ga(11): the CO2 variation is mandatory in 2027, not once ETS2 operates in 2028.
#guard co2VariationMandatory 2027 false
#guard !co2VariationMandatory 2028 false
#guard evidenceDeadline ⟨2026, 3, 1⟩ 0 == ⟨2026, 3, 31⟩

/-! ## Arts. 9, 10, 10a -/

#guard !earmarkingBinding
#guard mayKeepNationalAmount 1000 1040 && !mayKeepNationalAmount 1000 1050
-- Annex II, Euro VI, four axles: EUR 1 649 indexed by 3.1 %, rounded up: EUR 1 701.
#guard adaptAmount 1649 1000 1031 == 1701
#guard adaptationDue 1 == ⟨2027, 3, 31⟩

/-! ## Non-vacuity witnesses -/

-- A lawful vignette and a lawful zero-emission reduction exist.
example : hdvScheduleLawful vignette (annexIIMax .euroVI true) = true := by decide
example : reductionLawful .consolidated2025 ⟨2032, 1, 1⟩ .c5 7500 7500 = true := by decide

end EuLaw.Transport.RoadChargingTests
