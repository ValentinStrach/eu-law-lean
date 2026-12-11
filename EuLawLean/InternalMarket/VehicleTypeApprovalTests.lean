import EuLawLean.InternalMarket.VehicleTypeApproval

/-!
# Regulation (EU) 2018/858 (vehicle type-approval): tests

Realistic cases run through `EuLaw.InternalMarket.VehicleTypeApproval`: typical cars, vans,
buses, lorries and trailers, the N1 criteria of Annex I, small series and end-of-series limits
of Annex V, the market surveillance tests of Art. 8 and the Commission's fines under Art. 85.
-/

namespace EuLaw.InternalMarket.VehicleTypeApprovalTests

open EuLaw.Time EuLaw.InternalMarket.VehicleTypeApproval

/-! ## Scope (Art. 2) -/

-- Art. 2(1): a family car is within the Regulation.
#guard scope {} == .mandatory
-- Art. 2(2)(a): an agricultural tractor is outside.
#guard scope { exclusion := some .agriculturalOrForestry } == .outside
-- Art. 2(2)(b): a quadricycle is outside, even if used by the police.
#guard scope { exclusion := some .twoThreeWheelOrQuadricycle, use := .civilProtection } == .outside
-- Art. 2(3)(b): a fire engine may be approved.
#guard scope { use := .civilProtection, forGoods := true, maxMassKg := 16000 } == .optional
-- Art. 2(4)(a): a rally car can only get an individual approval.
#guard scope { use := .racing } == .individualOnly
-- Art. 3(16): a vehicle with a maximum design speed of 25 km/h is not a motor vehicle.
#guard scope { designSpeedKmh := 25 } == .outside

/-! ## Categories (Art. 4) -/

-- Art. 4(1)(a)(i): a five-seat hatchback.
#guard categorise {} == some .M1
-- Art. 4(1)(a)(i): a nine-seat people carrier (eight plus the driver) is still M1.
#guard categorise { seatsExDriver := 8, maxMassKg := 3000 } == some .M1
-- Art. 4(1)(a)(ii): a 16-seat minibus of 4.5 t.
#guard categorise { seatsExDriver := 16, maxMassKg := 4500 } == some .M2
-- Art. 4(1)(a)(ii): exactly 5 tonnes is still M2.
#guard categorise { seatsExDriver := 22, maxMassKg := 5000 } == some .M2
-- Art. 4(1)(a)(iii): a 49-seat coach of 18 t.
#guard categorise { seatsExDriver := 49, maxMassKg := 18000 } == some .M3
-- Art. 4(1)(b)(i): a 3.5 t panel van.
#guard categorise { forGoods := true, seatsExDriver := 2, maxMassKg := 3500 } == some .N1
-- Art. 4(1)(b)(ii): one kilogram more makes it N2.
#guard categorise { forGoods := true, seatsExDriver := 2, maxMassKg := 3501 } == some .N2
-- Art. 4(1)(b)(iii), Annex I point 2.2.1: a tractor unit of 40 t with the semi-trailer load.
#guard categorise { forGoods := true, seatsExDriver := 1, maxMassKg := 40000 } == some .N3
-- Art. 4(1)(c): trailers of 750 kg, 1.3 t (caravan), 8 t and 39 t (semi-trailer).
#guard categorise { motor := false, wheels := 2, maxMassKg := 750 } == some .O1
#guard categorise { motor := false, wheels := 2, maxMassKg := 1300 } == some .O2
#guard categorise { motor := false, maxMassKg := 8000 } == some .O3
#guard categorise { motor := false, maxMassKg := 39000 } == some .O4
-- Art. 4(1)(a): gap: an eight-seat shuttle with standing space fits no category.
#guard categorise { seatsExDriver := 8, standingSpace := true, maxMassKg := 4000 } == none
-- Art. 4(1)(a)(ii): with nine seats and standing space it is M2.
#guard categorise { seatsExDriver := 9, standingSpace := true, maxMassKg := 4000 } == some .M2

/-! ## Annex I criteria -/

-- Annex I, point 2.1.3(b): two front seats and a 1 300 mm bench give five positions; the
-- driver's seat is one of the individual seats, so four besides the driver.
#guard seatingPositions 2 [1300] 0 == 5
-- Annex I, point 2.1.6: a wheelchair area counts as a seating position.
#guard seatingPositions 1 [] 1 == 2

-- Double-cab pick-up: four passenger seats, 3.0 t maximum mass, 2.1 t in running order.
def pickUp : Vehicle := { forGoods := true, seatsExDriver := 4, maxMassKg := 3000 }
def pickUpLight : NCriteria := { massInRunningOrderKg := 2100 }
def pickUpHeavy : NCriteria := { massInRunningOrderKg := 2600 }

-- Annex I, point 3.6.1(c): 3 000 - (2 100 + 4 x 68) = 628 >= 272, so it stays N1.
#guard annexICategory pickUp pickUpLight == some .N1
-- Annex I, points 3.6.1(c) and 3.8.1: 3 000 - (2 600 + 272) = 128 < 272, so it is M1.
#guard annexICategory pickUp pickUpHeavy == some .M1
-- Annex I, point 3.8.2: a van failing the loading aperture criteria is M1.
#guard annexICategory pickUp { pickUpLight with n1LoadingCriteria := false } == some .M1
-- Annex I, point 3.5: seven passenger seats exceed the N1 limit of six.
#guard !meetsNCriteria { pickUp with seatsExDriver := 7 } .N1 pickUpLight
-- Annex I, point 3.6.1(a): without passengers, P - M must be at least 100 kg.
#guard goodsCapacityOk 2000 1900 0
#guard !goodsCapacityOk 2000 1901 0
-- Annex I, point 3.6.1(b): with two passengers, P - (M + 136) must be at least 150 kg.
#guard goodsCapacityOk 2500 2214 2
#guard !goodsCapacityOk 2500 2215 2

/-! ## Economic operators (Arts. 20 and 21) -/

-- Art. 20(a): a distributor rebranding vans under its own name is a manufacturer.
#guard ImporterConduct.treatedAsManufacturer { ownNameOrTrademark := true }
-- Art. 20(b): a UN approval granted outside the Union counts only without a representative.
#guard !ImporterConduct.treatedAsManufacturer { unApprovalOutsideUnion := true }
#guard ImporterConduct.treatedAsManufacturer { unApprovalOutsideUnion := true, noRepresentative := true }
-- Art. 21: a vehicle placed on the market on 1 March 2021 is traceable until 1 March 2031.
#guard identificationPeriodEnd true ⟨2021, 3, 1⟩ == ⟨2031, 3, 1⟩
#guard identificationPeriodEnd false ⟨2021, 3, 1⟩ == ⟨2026, 3, 1⟩

/-! ## Procedures (Arts. 22, 23 and 26) -/

-- Art. 22(1): a car maker may choose mixed type-approval.
#guard procedureAvailable .wholeVehicle .mixed .complete
-- Art. 22(1), (3): a body builder completing a chassis cab uses multi-stage.
#guard procedureAvailable .wholeVehicle .multiStage .completed
-- Art. 22(3): a complete car converted by another manufacturer into a taxi for wheelchairs.
#guard procedureAvailable .wholeVehicle .multiStage .complete true
#guard !procedureAvailable .wholeVehicle .multiStage .complete false
-- Art. 22(2): a headlamp (component) only by single-step.
#guard procedureAvailable .component .singleStep .complete
#guard !procedureAvailable .component .stepByStep .complete
-- Art. 22(6): a manufacturer completing its own chassis does not build in multiple stages.
#guard !builtInMultipleStages true true
-- Art. 23(2)(a): after a refusal in one Member State no new application elsewhere.
#guard !ApplicationHistory.admissible { refused := true }
#guard ApplicationHistory.admissible {}
-- Art. 26(2): a complying type with all checks done is approved.
#guard mayGrant .wholeVehicle .singleStep .complete false {}
-- Art. 26(2)(d), (6): mixed approval with a non-complying braking system is refused.
#guard !mayGrant .wholeVehicle .mixed .complete false { partsNonCompliant := true }
-- Art. 26(5): a complying type presenting a serious safety risk is refused.
#guard !mayGrant .wholeVehicle .singleStep .complete false { seriousRisk := true }
-- Art. 26(4): approval valid until 31 December 2025, package kept until 31 December 2035.
#guard packageRetentionEnd ⟨2025, 12, 31⟩ == ⟨2035, 12, 31⟩

/-! ## Certificate of conformity and registration (Arts. 36, 37 and 48) -/

-- Arts. 36(2), 37(1): on 4 July 2026 a paper certificate is still required.
#guard paperCocRequired ⟨2026, 7, 4⟩ true
-- From 5 July 2026 an electronic certificate replaces it.
#guard !paperCocRequired ⟨2026, 7, 5⟩ true
#guard paperCocRequired ⟨2026, 7, 5⟩ false
-- Art. 37(1), (4): electronic certificate due, unless a national small series exemption.
#guard electronicCocRequired ⟨2026, 9, 1⟩ false
#guard !electronicCocRequired ⟨2026, 9, 1⟩ true
-- Art. 36(3): a car made on 15 May 2018: duplicate due on 15 May 2028, not on 16 May 2028; the
-- fee may not exceed the cost.
#guard duplicateDue ⟨2018, 5, 15⟩ ⟨2028, 5, 15⟩ 5000 5000
#guard !duplicateDue ⟨2018, 5, 15⟩ ⟨2028, 5, 16⟩ 5000 5000
#guard !duplicateDue ⟨2018, 5, 15⟩ ⟨2020, 1, 1⟩ 9000 5000
-- Art. 48(1): no registration without a valid certificate of conformity.
#guard mustRegister { validCoc := false } == some false
#guard mustRegister {} == some true
-- Art. 48(1) second subparagraph: an incomplete chassis cab may be refused.
#guard mustRegister { incomplete := true } == none

/-! ## Small series (Arts. 41 to 43, Annex V Part A) -/

-- Annex V, Part A, point 1: a sports car maker may sell 1 500 units of a type a year.
#guard euSmallSeriesGrant .M1 false ⟨2026, 1, 1⟩ 1500 false true
#guard !euSmallSeriesGrant .M1 false ⟨2026, 1, 1⟩ 1501 false true
-- Art. 41(2): not for special purpose vehicles (a motor caravan).
#guard !euSmallSeriesGrant .M1 false ⟨2026, 1, 1⟩ 200 true true
-- Annex V, Part A, point 1: a fully automated shuttle bus (M2) from 6 December 2022.
#guard euSmallSeriesGrant .M2 true ⟨2023, 6, 1⟩ 50 false true
#guard !euSmallSeriesGrant .M2 true ⟨2022, 12, 5⟩ 50 false true
-- A manually driven M3 coach has a zero limit.
#guard euSmallSeriesLimit .M3 false ⟨2026, 1, 1⟩ == 0
-- Annex V, Part A, point 2: national small series limits.
#guard nationalSmallSeriesLimit .O2 == 500
#guard nationalSmallSeriesLimit .O4 == 250
#guard nationalLimitValid .M1 200
#guard !nationalLimitValid .N3 300
-- Art. 48(2): 251 units of a national M1 small series type exceed the limit.
#guard !withinAnnualLimit 251 (nationalSmallSeriesLimit .M1)
-- Art. 43(4): documents received on 2 March 2026; two months end on Saturday 2 May, extended to
-- Monday 4 May 2026 (Reg. 1182/71, Art. 3(4), no holidays given).
def receipt : Date := ⟨2026, 3, 2⟩
#guard recognitionDeadline [] receipt == (⟨2026, 5, 4⟩ : Date).toDays
-- No decision by then: deemed accepted on 5 May 2026.
#guard smallSeriesAccepted [] receipt ⟨2026, 5, 5⟩ none
#guard !smallSeriesAccepted [] receipt ⟨2026, 5, 4⟩ none
-- A timely refusal stands.
#guard !smallSeriesAccepted [] receipt ⟨2026, 6, 1⟩ (some (⟨2026, 4, 20⟩, false))

/-! ## Individual approvals (Arts. 44 to 47) -/

-- Art. 44(1), (2): an owner importing a single US pick-up obtains an EU individual approval.
#guard euIndividualApproval .complete false .owner true
-- Art. 44(1) second subparagraph: not for an incomplete chassis.
#guard !euIndividualApproval .incomplete false .manufacturer true
-- Art. 47(2): not to obtain the first-stage approval.
#guard !euIndividualApproval .completed true .manufacturer true
-- Art. 44(2): a dealer that is not the importer cannot apply.
#guard !euIndividualApproval .complete false .other true
-- Art. 45(3): no destructive tests.
#guard !testAllowed true
-- Art. 46(1), (3): a national approval is valid at home; elsewhere admitted unless grounds.
#guard nationalValidIn "DE" "DE" && !nationalValidIn "DE" "FR"
#guard admittedElsewhere false false
#guard !admittedElsewhere false true

/-! ## End-of-series (Art. 49, Annex V Part B) -/

def expiry : Date := ⟨2026, 9, 1⟩
def stockCar : EosVehicle := {}
def bodyBuilt : EosVehicle := { completion := .completed }

-- Art. 49(2): a complete car can be registered until 1 September 2027.
#guard eosEligible stockCar expiry ⟨2027, 9, 1⟩
#guard !eosEligible stockCar expiry ⟨2027, 9, 2⟩
-- Art. 49(2): a completed vehicle by a body builder until 1 March 2028.
#guard eosEligible bodyBuilt expiry ⟨2028, 3, 1⟩
#guard !eosEligible bodyBuilt expiry ⟨2028, 3, 2⟩
-- Art. 22(6): completed by a single manufacturer: 12 months only.
#guard !eosEligible { bodyBuilt with singleManufacturer := true } expiry ⟨2028, 3, 1⟩
-- Art. 49(1): a vehicle already registered before expiry is not end-of-series.
#guard !eosEligible { stockCar with registeredBeforeExpiry := true } expiry ⟨2026, 10, 1⟩
-- Art. 49(3): request on 1 October 2026, decision by 4 January 2027 (1 January 2027 is a
-- Friday, a holiday here, then the weekend).
#guard eosDecisionDeadline [⟨2027, 1, 1⟩] ⟨2026, 10, 1⟩ == (⟨2027, 1, 4⟩ : Date).toDays
-- Annex V, Part B, point 1: 50 000 M1 of the types concerned last year: 5 000 allowed.
#guard eosQuota .M1 50000 == 5000
-- 500 M1 last year: 10 % is 50, so up to 100.
#guard eosQuota .M1 500 == 100
-- 1 000 N1 vans: 30 % is 300.
#guard eosQuota .N1 1000 == 300
-- Annex V, Part B, point 2: certificate issued 1 May 2026, valid until 1 September 2026.
#guard eosCocCondition ⟨2026, 4, 20⟩ ⟨2026, 5, 1⟩ ⟨2026, 9, 1⟩
-- Valid less than three months: excluded.
#guard !eosCocCondition ⟨2026, 6, 10⟩ ⟨2026, 6, 15⟩ ⟨2026, 9, 1⟩

/-! ## Market surveillance (Art. 8) -/

-- Art. 8(2): about 2.8 million new registrations: 70 tests.
#guard minTests 2800000 == 70
-- Art. 8(3): of which at least 14 emission tests.
#guard minEmissionTests 70 2800000 == 14
#guard surveillanceCompliant 2800000 70 14
#guard !surveillanceCompliant 2800000 70 13
-- Art. 8(2): a small Member State with 6 000 registrations: five tests, no emission quota.
#guard minTests 6000 == 5
#guard minEmissionTests 5 6000 == 0
-- Art. 8(3): six tests carried out on a minimum of five: one emission test (20 % rounded up).
#guard minEmissionTests 6 6000 == 1
-- Art. 8(4), (5): tests by another Member State and the Commission count.
#guard testsCounted 3 1 1 == 5
-- Art. 8(6), (7): plan for 2027 by 1 March 2027; report on 2025-2026 by 30 September 2027.
#guard overviewDeadline 2027 == ⟨2027, 3, 1⟩
#guard reportDeadline 2026 == ⟨2027, 9, 30⟩

/-! ## Penalties and fines (Arts. 84 and 85) -/

-- Art. 84(3a)(b): a manufacturer using a defeat device must be penalised.
#guard penaltyRequired .manufacturer .manipulationDevices
-- Art. 84(3b): an independent workshop removing a particulate filter.
#guard penaltyRequired .independentOperator .tampering
#guard !penaltyRequired .independentOperator .falseDeclaration
-- Art. 84(2)(d): designation failures concern technical services.
#guard penaltyRequired .technicalService .designationNonCompliance
#guard !penaltyRequired .economicOperator .designationNonCompliance
-- Art. 84(4): no report for a year without penalties.
#guard !penaltyReportDue 0
-- Art. 85(1): 2 000 non-compliant cars: at most EUR 60 million.
#guard fineCap 2000 == 6000000000
-- Art. 85(1): per-unit amounts above EUR 30 000 are capped.
#guard assessedFine [5000000, 1000000] == 4000000
def recallCase : FineCase := { units := 2000 }
#guard fineLawful recallCase 6000000000
#guard !fineLawful recallCase 6000000001
-- Art. 85(1): no fine on top of a national penalty, or after a final national decision.
#guard !fineLawful { recallCase with nationalPenaltySameInfringement := true } 100
#guard !fineLawful { recallCase with finalNationalDecision := true } 100

/-! ## Dates (Art. 91) -/

-- Art. 91: in force on 4 July 2018, applicable from 1 September 2020.
#guard inForce == ⟨2018, 7, 4⟩
#guard decide (inForce < applicationDate)

end EuLaw.InternalMarket.VehicleTypeApprovalTests
