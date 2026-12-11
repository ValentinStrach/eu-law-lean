import EuLawLean.Transport.WeightsDimensions

/-!
# Directive 96/53/EC: concrete cases

Vehicles, operators and routes are realistic illustrations; manufacturers' documented additional
weights are invented figures. Lengths in mm, weights in kg.
-/

namespace EuLaw.Transport.WeightsDimensionsTests

open EuLaw.Time
open EuLaw.Transport.WeightsDimensions
open EuLaw.Transport.CombinedTransport (Operation RoadLeg)

/-! ## Art. 1 and Art. 2: scope and definitions -/

-- Art. 1(1)(a): an N3 tractor and an O4 semi-trailer are covered; a car is not.
#guard inScope .N3 false 0
#guard inScope .O4 false 0
#guard !inScope .M1 false 0
-- Art. 1(1)(a): an O2 luggage trailer is covered only behind a bus.
#guard inScope .O2 true 0
#guard !inScope .O2 false 0
-- Art. 1(3): a bi-articulated bus (two articulated sections) is excluded.
#guard !inScope .M3 false 2
#guard inScope .M3 false 1

-- Art. 2: a reefer with 80 mm walls is conditioned; a box body with 40 mm walls is not.
#guard isConditioned true 80 80
#guard !isConditioned true 40 80
#guard !isConditioned false 80 80

-- Art. 2: a minibus with ten seats including the driver is a bus; nine seats is not.
#guard isBus true 10
#guard !isBus true 9

-- Art. 2: an approved LNG tractor is alternatively fuelled; a diesel tractor is not.
#guard isAlternativelyFuelled [.naturalGas] true
#guard isAlternativelyFuelled [.fossilOil, .electricity] true
#guard !isAlternativelyFuelled [.fossilOil] true
#guard !isAlternativelyFuelled [.naturalGas] false

-- Art. 2 and Reg. 2019/1242: a battery electric tractor is zero-emission; a diesel tractor
-- emitting 50 g CO2/tkm is not.
#guard isZeroEmissionVehicle false false 0
#guard !isZeroEmissionVehicle true false 50000
#guard Propulsion.classify true true == .zeroEmission
#guard Propulsion.classify true false == .alternativelyFuelled

/-! ## Art. 2: intermodal transport operation -/

/-- Art. 2(a): rail feeder leg to the nearest suitable rail terminal. -/
def railFeeder : RoadLeg := { nearestSuitableRailStation := true, radiusFromPortKm := 0 }

/-- Art. 2(a): a 45-foot container by rail from Duisburg to Verona (about 750 km). -/
def duisburgVerona : Operation :=
  { unit := .container 45, loadingState := .germany, unloadingState := .italy, mode := .rail,
    nonRoadKm := 750, initialRoad := some railFeeder, finalRoad := some railFeeder }

/-- Art. 2: one 45-foot container. -/
def box45 : IntermodalLoad := { containersOrSwapBodies := true, totalLengthFeet := 45 }
/-- Art. 2: two 40-foot containers, 80 feet in total. -/
def twoBoxes40 : IntermodalLoad := { containersOrSwapBodies := true, totalLengthFeet := 80 }

#guard isIntermodal box45 (.combined duisburgVerona)
-- Art. 2(a): an unaccompanied semi-trailer by rail is combined transport but not intermodal here.
#guard !isIntermodal box45 (.combined { duisburgVerona with unit := .semiTrailer false })
-- Two 40-foot containers exceed the 45 feet in total.
#guard !isIntermodal twoBoxes40 (.combined duisburgVerona)

-- Art. 2(b): a short-sea leg Rotterdam to Felixstowe with a 120 km road leg.
#guard isIntermodal box45 (.waterborne 120 false false)
-- A 180 km leg to the nearest suitable terminal, by a 2.2.2(a) vehicle.
#guard isIntermodal box45 (.waterborne 180 true (mayExceed150 true false false))
-- The same by a 2.2.2(c) vehicle where the Member State does not permit it.
#guard !isIntermodal box45 (.waterborne 180 true (mayExceed150 false true false))
#guard isIntermodal box45 (.waterborne 180 true (mayExceed150 false true true))

/-! ## Annex I, point 1: dimensions, with Arts. 8b, 9a and 10c -/

/-- Art. 9a(3): a reference date after 1 September 2020. -/
def today : Date := ⟨2026, 12, 11⟩

-- Point 1.1: a 16,50 m tractor and semi-trailer complies; 16,60 m does not.
/-- Annex I, point 1.1: a 16,50 m articulated vehicle. -/
def artic : LengthCase := { cls := .articulatedVehicle, lengthMm := 16500 }
#guard artic.ok today false
#guard !({ artic with lengthMm := 16600 } : LengthCase).ok today false

/-- Art. 10c: 16,65 m with a 45-foot container in intermodal transport. -/
def artic45 : LengthCase := { artic with lengthMm := 16650, carries45ftIntermodal := true }
#guard artic45.ok today false
#guard !({ artic45 with lengthMm := 16700 } : LengthCase).ok today false

/-- Art. 8b: 500 mm rear devices, folded to 150 mm, on a 16,50 m combination. -/
def articAero : LengthCase :=
  { artic with lengthMm := 17000, aeroDeployedMm := 500, aeroRetractedMm := 150 }
#guard articAero.ok today true
-- Before Art. 8b applies, the devices count.
#guard !articAero.ok today false
-- 1 200 mm devices without type-approval are not disregarded.
/-- Art. 8b(2): 1 200 mm rear devices, folded to 150 mm. -/
def articAeroLong : LengthCase :=
  { artic with lengthMm := 17700, aeroDeployedMm := 1200, aeroRetractedMm := 150 }
#guard !articAeroLong.ok today true
#guard ({ articAeroLong with aeroTypeApproved := true } : LengthCase).ok today true
-- Devices that fold only to 300 mm exceed the 20 cm tolerance.
#guard !({ articAeroLong with aeroTypeApproved := true, aeroRetractedMm := 300 } : LengthCase).ok today true

/-- Art. 9a: an approved cab 800 mm longer, on a 16,50 m combination. -/
def articCab : LengthCase := { artic with lengthMm := 17300, cabExtraMm := 800 }
-- Art. 9a: after and before 1 September 2020.
#guard articCab.ok today false
#guard !articCab.ok ⟨2020, 8, 31⟩ false
-- Arts. 8b and 9a: no derogation if the loading length increases.
#guard !({ articCab with noLoadIncrease := false } : LengthCase).ok today false

-- Point 1.1: a three-axle coach of 14,95 m; a two-axle coach of 13,60 m.
#guard ({ cls := .busMoreAxles, lengthMm := 14950 } : LengthCase).ok today false
#guard !({ cls := .busTwoAxles, lengthMm := 13600 } : LengthCase).ok today false
-- A 25,25 m modular combination is over the road train length.
#guard !({ cls := .roadTrain, lengthMm := 25250 } : LengthCase).ok today false

-- Point 1.2: a reefer 2,60 m wide; a curtainsider 2,60 m wide.
#guard 2600 ≤ maxWidthMm true
#guard !(2600 ≤ maxWidthMm false)
-- Point 1.5: turning within 12,50 m and 5,30 m.
#guard turnsWithin 12400 5400
#guard !turnsWithin 12600 5400

-- Point 1.6, Art. 10c and Art. 5.
#guard kingPinToRearMaxMm true == 12150
#guard semiTrailerGeometryOk ⟨2015, 3, 1⟩ 16500 12000 2000 false
#guard !semiTrailerGeometryOk ⟨2015, 3, 1⟩ 16500 12100 2000 false
#guard semiTrailerGeometryOk ⟨2015, 3, 1⟩ 16650 12100 2000 true
-- Art. 5: a 1989 articulated vehicle of 15,40 m with 2,20 m king pin to front.
#guard semiTrailerGeometryOk ⟨1989, 6, 1⟩ 15400 12000 2200 false
#guard !semiTrailerGeometryOk ⟨1991, 1, 1⟩ 15400 12000 2200 false

/-! ## Annex I, point 2 and Art. 10b: weights -/

-- Point 2.2.2(b): a diesel 3+3 articulated vehicle, 40 t.
#guard maxWeightKg (.articulated 3 3 false 0 false) .conventional 0 == some 40000
-- Point 2.2.2(c): the same carrying a 45-foot container in intermodal transport, 44 t.
#guard maxWeightKg (.articulated 3 3 true 0 false) .conventional 0 == some 44000
-- Point 2.2.2(d): a two-axle tractor with a three-axle semi-trailer, 42 t.
#guard maxWeightKg (.articulated 2 3 true 0 false) .conventional 0 == some 42000
-- Point 2.2.1(a): a 2+3 road train, 40 t.
#guard maxWeightKg (.roadTrain 2 3) .conventional 0 == some 40000
-- Point 2.2.2: an LNG tractor whose documented extra weight is 800 kg, then 1 500 kg.
#guard maxWeightKg (.articulated 2 3 false 0 false) .alternativelyFuelled 800 == some 40800
#guard maxWeightKg (.articulated 2 3 false 0 false) .alternativelyFuelled 1500 == some 41000
-- Point 2.2.2: a battery electric tractor with 2 500 kg documented, capped at 2 t.
#guard maxWeightKg (.articulated 2 3 false 0 false) .zeroEmission 2500 == some 42000
-- Point 2.2.3: a 2+2 road train, 36 t.
#guard maxWeightKg (.roadTrain 2 2) .conventional 0 == some 36000
-- Point 2.2.4: a 2+2 articulated vehicle by semi-trailer axle spacing.
#guard maxWeightKg (.articulated 2 2 false 1200 false) .conventional 0 == none
#guard maxWeightKg (.articulated 2 2 false 1500 false) .conventional 0 == some 36000
#guard maxWeightKg (.articulated 2 2 false 2000 false) .conventional 0 == some 36000
#guard maxWeightKg (.articulated 2 2 false 2000 (marginConditionsMet 17500 19000 true)) .conventional 0 == some 38000
#guard !marginConditionsMet 18500 19000 true
-- A seven-axle combination has no row in Annex I.
#guard maxWeightKg (.articulated 3 4 false 0 false) .conventional 0 == none
-- Point 2.1: a three-axle trailer stays at 24 t even behind a zero-emission tractor.
#guard maxWeightKg (.trailer 3) .zeroEmission 2000 == some 24000
#guard maxWeightKg (.trailer 2) .conventional 0 == some 18000
-- Point 2.3.1: a two-axle electric rigid truck with 1 800 kg documented; a two-axle city bus.
#guard maxWeightKg (.motorVehicle 2 false false false) .zeroEmission 1800 == some 19800
#guard maxWeightKg (.motorVehicle 2 true false false) .zeroEmission 1800 == some 19500
-- Point 2.3.2: a three-axle tipper with air suspension and twin tyres; with steel springs.
/-- Annex I, point 2.3.2: twin tyres and air suspension. -/
def airDrive : DriveAxles := { twinTyres := true, airOrEquivalent := true, maxEachAxleKg := 11500 }
/-- Annex I, point 2.3.2: twin tyres, steel springs, 11,5 t axles. -/
def steelDrive : DriveAxles := { twinTyres := true, airOrEquivalent := false, maxEachAxleKg := 11500 }
/-- Annex I, point 2.3.2: twin tyres on each driving axle, at most 9,5 t each. -/
def lightTwin : DriveAxles := { twinTyres := true, airOrEquivalent := false, maxEachAxleKg := 9500 }
#guard airDrive.enhanced
#guard !steelDrive.enhanced
#guard lightTwin.enhanced
#guard maxWeightKg (.motorVehicle 3 false false airDrive.enhanced) .conventional 0 == some 26000
#guard maxWeightKg (.motorVehicle 3 false false steelDrive.enhanced) .conventional 0 == some 25000
#guard maxWeightKg (.motorVehicle 3 false false airDrive.enhanced) .alternativelyFuelled 900 == some 26900
-- Point 2.3.3: an eight-wheeler concrete mixer with two steering axles.
#guard maxWeightKg (.motorVehicle 4 false true true) .zeroEmission 2000 == some 32000
#guard maxWeightKg (.motorVehicle 4 false true false) .conventional 0 == none
-- Point 2.4: a three-axle articulated hydrogen bus with 1 200 kg documented.
#guard maxWeightKg (.articulatedBus 3) .alternativelyFuelled 1200 == some 29000
-- Point 4.3: an eight-wheeler with 6,0 m between foremost and rearmost axles.
#guard wheelbaseLimitKg 6000 == 30000
-- Art. 6(5): the bracketed 44 tonnes.
#guard (Config.articulated 3 2 true 0 false).isPoint222c
#guard !(Config.articulated 2 3 true 0 false).isPoint222c

/-! ## Annex I, points 3 and 4: axles -/

#guard maxAxleKg .singleNonDriving == some 10000
#guard maxAxleKg .driving == some 11500
#guard maxAxleKg (.trailerTandem 1310) == some 18000
#guard maxAxleKg (.trailerTandem 1810) == some 20000
#guard maxAxleKg (.trailerTriAxle 1360) == some 24000
#guard maxAxleKg (.trailerTriAxle 1300) == some 21000
#guard maxAxleKg (.motorTandem 1350 airDrive.enhanced) == some 19000
#guard maxAxleKg (.motorTandem 1350 steelDrive.enhanced) == some 18000
#guard maxAxleKg (.motorTandem 900 false) == some 11500
-- Point 4.1: 10 t on the driving axle of a 40 t combination is exactly 25 %.
#guard drivingShareOk 10000 40000
#guard !drivingShareOk 9999 40000

/-! ## Annex II -/

#guard isAirSuspension 8000
#guard !isAirSuspension 7000
/-- Annex II, point 2: a parabolic spring suspension with hydraulic dampers. -/
def parabolic : SuspensionTest :=
  { dampersOnEachAxle := true, dampingBp := 2500, dampingWithoutDampersBp := 1000,
    frequencyCentiHz := 180 }
#guard parabolic.equivalent
#guard !({ parabolic with frequencyCentiHz := 210 } : SuspensionTest).equivalent
#guard !({ parabolic with dampingWithoutDampersBp := 1300 } : SuspensionTest).equivalent

/-! ## Arts. 3 and 7 -/

-- A Polish-registered 40 t combination driving from Poland to Germany on a municipal road.
#guard trafficOf 2 == .international
#guard trafficOf 1 == .national
#guard !mayReject .international .weight true true none
-- A general permit regime for most of the network (C-127/17).
#guard !mayReject .international .weight true true (some ⟨false, true⟩)
-- A weight limit on one weak bridge, applied to all vehicles.
#guard mayReject .international .weight true true (some ⟨true, true⟩)
-- National traffic: dimensions protected, weights not.
#guard !mayReject .national .dimension true true none
#guard mayReject .national .weight true true none
-- A non-complying vehicle is not protected.
#guard mayReject .international .dimension true false none
-- Art. 3(3).
#guard atpMayBeRequired true

/-! ## Art. 4: national traffic -/

#guard nationalDeviationAllowed .goods .p1_3 .nationalDerogation today
#guard nationalDeviationAllowed .goods .p2 .nationalDerogation today
#guard !nationalDeviationAllowed .goods .p1_1 .nationalDerogation today
-- Art. 4(4)(b): a Swedish 25,25 m modular combination.
#guard nationalDeviationAllowed .goods .p1_1 .modular today
#guard nationalDeviationAllowed .goods .p1_1 .specialised today
-- Art. 4(3): a wind turbine blade on a special permit.
#guard nationalDeviationAllowed .goods .p1_1 .indivisibleLoadPermit today
#guard !nationalDeviationAllowed .goods .p2 .indivisibleLoadPermit today
-- Art. 4(7): an old long coach in 2020 and in 2021.
#guard nationalDeviationAllowed .passengers .p1_1 .oldBus ⟨2020, 6, 1⟩
#guard !nationalDeviationAllowed .passengers .p1_1 .oldBus ⟨2021, 1, 1⟩
#guard nationalDeviationAllowed .passengers .p4_3 .trial today

/-! ## Arts. 6 and 10d -/

#guard checkPermitted (some .document) .weights false
#guard !checkPermitted (some .twoPlates) .dimensions false
#guard checkPermitted (some .singlePlate) .dimensions true
#guard checkPermitted none .dimensions false
#guard !mayRequireOnBoardWeighing false
#guard automaticSystemOk false false
#guard !automaticSystemOk true false

/-! ## Dates -/

#guard entryIntoForce == ⟨1996, 9, 17⟩
#guard transpositionDeadline == ⟨1997, 9, 17⟩
#guard repealed.length == 9
#guard art10gDue 2021 == ⟨2022, 9, 30⟩
#guard delegationFirstEnd == ⟨2020, 5, 26⟩
#guard objectionEnd ⟨2026, 3, 10⟩ false == ⟨2026, 5, 10⟩
#guard objectionEnd ⟨2026, 3, 10⟩ true == ⟨2026, 7, 10⟩
#guard art10jTimely ⟨2020, 5, 8⟩ ⟨2023, 7, 11⟩
#guard !art10jTimely ⟨2023, 3, 1⟩ ⟨2023, 7, 11⟩
#guard !mayAdoptImplementing none
#guard mayAdoptImplementing (some true)
#guard addressedToMemberStates

/-! ## Art. 3(1): a full vehicle against Annex I -/

/-- Art. 3(1): a Polish 3+3 diesel tractor and curtainsider semi-trailer, 39,5 t laden. -/
def polishArtic : Vehicle :=
  { length := artic, widthMm := 2550, conditioned := false, heightMm := 4000,
    config := .articulated 3 3 false 0 false, propulsion := .conventional, documentedKg := 0,
    ladenKg := 39500,
    axles := [(.singleNonDriving, 7500), (.motorTandem 1350 true, 18000),
      (.trailerTriAxle 1360, 22000)],
    drivingAxlesKg := 18000 }

#guard polishArtic.compliesAnnexI .international today false
#guard !mayRejectVehicle .international .weight polishArtic today false none
-- C-127/17: a general permit regime does not justify a refusal.
#guard !mayRejectVehicle .international .weight polishArtic today false (some ⟨false, true⟩)
-- Overloaded to 41 t: no protection.
#guard mayRejectVehicle .international .weight { polishArtic with ladenKg := 41000 } today false none
-- A 2,60 m curtainsider (not conditioned): no protection.
#guard mayRejectVehicle .national .dimension { polishArtic with widthMm := 2600 } today false none
-- A refrigerated semi-trailer 2,60 m wide is protected.
#guard !mayRejectVehicle .national .dimension { polishArtic with widthMm := 2600, conditioned := true } today false none
-- The tri-axle loaded to 25 t exceeds point 3.3.2.
#guard mayRejectVehicle .international .weight { polishArtic with axles := [(.trailerTriAxle 1360, 25000)] } today false none

end EuLaw.Transport.WeightsDimensionsTests
