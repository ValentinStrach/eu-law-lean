import EuLawLean.Transport.LCategoryVehicles

/-!
# Regulation (EU) No 168/2013: concrete cases

Vehicles are realistic illustrations modelled on common market types; their figures are
approximate and invented where needed. Lengths in mm, masses in kg (mass in running order,
without propulsion battery), power in W, pollutants in micrograms per km.
-/

namespace EuLaw.Transport.LCategoryVehicles.Tests

open EuLaw.Time EuLaw.Transport.LCategoryVehicles

/-! ## Dates (Arts. 77, 79, 81, 82) -/

#guard entryIntoForceDate == ⟨2013, 3, 22⟩
#guard mayRefuseCompliant ⟨2013, 3, 21⟩ true
#guard !mayRefuseCompliant ⟨2013, 3, 22⟩ true
#guard mayRefuseCompliant ⟨2014, 1, 1⟩ false
#guard repealDate == applicationDate
-- Art. 77(3): a new moped type could still be approved under Directive 2002/24 in mid-2016,
-- a new motorcycle type could not.
#guard legacyApprovalAvailable .L1e ⟨2016, 6, 30⟩
#guard !legacyApprovalAvailable .L1e ⟨2017, 1, 1⟩
#guard !legacyApprovalAvailable .L3e ⟨2016, 6, 30⟩
#guard legacyApprovalAvailable .L3e ⟨2015, 12, 31⟩
-- Art. 77(2): an old motorcycle approval is valid until 31 December 2016, a moped's until 2017.
#guard legacyValidOn .L3eA2 ⟨2016, 12, 31⟩
#guard !legacyValidOn .L3eA2 ⟨2017, 1, 1⟩
#guard legacyValidOn .L1eB ⟨2017, 12, 31⟩

/-! ## Scope and classification (Arts. 2, 4, Annex I) -/

-- A city pedelec: 250 W, assistance cut off at 25 km/h and when pedalling stops.
def pedelec : Vehicle :=
  { pedalCycle := true, cutsOffWhenNotPedalling := true, powerW := 250, assistCutOffKmh := 25,
    designSpeedKmh := 25, massKg := 22, lengthMm := 1800, widthMm := 600 }
#guard classify pedelec == some .L1eA
#guard exclusion pedelec {} == some .pedelec
#guard !inScope pedelec {}

-- A 500 W cargo pedelec cut off at 25 km/h: not excluded, a powered cycle (L1e-A).
def pedelec500 : Vehicle := { pedelec with powerW := 500 }
#guard classify pedelec500 == some .L1eA
#guard inScope pedelec500 {}

-- A three-wheel 250 W cargo cycle is technically equivalent to an L1e-A (criterion (12)).
def cargoTrike : Vehicle := { pedelec500 with wheels := 3, widthMm := 950 }
#guard classify cargoTrike == some .L1eA

-- An S-pedelec assisted up to 45 km/h: not a powered cycle, a two-wheel moped (L1e-B).
def sPedelec : Vehicle :=
  { pedelec with powerW := 4000, assistCutOffKmh := 45, designSpeedKmh := 45 }
#guard classify sPedelec == some .L1eB

-- A 50 cm3 scooter limited to 45 km/h.
def scooter50 : Vehicle :=
  { hasPI := true, capacityCm3 := 50, powerW := 2500, designSpeedKmh := 45, massKg := 95,
    seats := 2, widthMm := 700 }
#guard classify scooter50 == some .L1eB
#guard inScope scooter50 {}
-- Art. 4(4)(a): derestricted to 60 km/h it becomes an L3e-A1.
#guard classify { scooter50 with designSpeedKmh := 60 } == some .L3eA1

-- A 125 cm3, 11 kW, 140 kg learner motorcycle: L3e-A1 (11 000 W <= 100 W/kg x 140 kg).
def bike125 : Vehicle :=
  { hasPI := true, capacityCm3 := 125, powerW := 11000, designSpeedKmh := 115,
    massKg := 140, seats := 2 }
#guard classify bike125 == some .L3eA1
-- The same engine in a 100 kg frame exceeds 0,1 kW/kg: L3e-A2.
#guard classify { bike125 with massKg := 100 } == some .L3eA2
-- A 125 cm3 of 12 kW is L3e-A2 and needs ABS.
#guard classify bike125Strong == some .L3eA2

-- A 35 kW, 190 kg A2-licence motorcycle; restricted from a 95 kW model it is L3e-A3.
def bikeA2 : Vehicle :=
  { hasPI := true, capacityCm3 := 690, powerW := 35000, designSpeedKmh := 170, massKg := 190,
    seats := 2 }
#guard classify bikeA2 == some .L3eA2
#guard classify { bikeA2 with derivedFromDoublePower := true } == some .L3eA3
-- A 150 kW superbike.
def superbike : Vehicle :=
  { bikeA2 with powerW := 150000, capacityCm3 := 1000, designSpeedKmh := 299 }
#guard classify superbike == some .L3eA3

-- A 450 cm3 enduro: seat 950 mm, clearance 320 mm, gear ratio 6,5, 118 kg, single seat.
def enduro450 : Vehicle :=
  { hasPI := true, capacityCm3 := 450, powerW := 40000, designSpeedKmh := 150, massKg := 118,
    seats := 1, seatHeightMm := 950, groundClearanceMm := 320, gearRatioTenths := 65 }
#guard specialUse enduro450 == some .enduro
-- Art. 2(1) second subparagraph: in scope although designed for off-road use.
#guard inScope enduro450 { offRoadPrimarily := true }
-- An off-road-only motocross bike that is not enduro (two seats) is excluded by Art. 2(2)(g).
#guard exclusion { enduro450 with seats := 2 } { offRoadPrimarily := true } == some .offRoad

-- A 300 cm3 trial bike: seat 650 mm, clearance 300 mm, tank 3 l, gear ratio 8,0, 74 kg.
def trial300 : Vehicle :=
  { hasPI := true, capacityCm3 := 300, powerW := 20000, designSpeedKmh := 100, massKg := 74,
    seats := 1, seatHeightMm := 650, groundClearanceMm := 300, gearRatioTenths := 80,
    fuelTankMl := 3000 }
#guard specialUse trial300 == some .trial
#guard classify trial300 == some .L3eA3

-- A 1 200 cm3 motorcycle with a one-seat side-car.
def sidecarOutfit : Vehicle :=
  { bikeA2 with
    capacityCm3 := 1200, powerW := 80000, sideCar := true, seats := 2, sideCarSeats := 1,
    widthMm := 1600, massKg := 380 }
#guard classify sidecarOutfit == some .L4e
#guard classify { sidecarOutfit with sideCarSeats := 3, seats := 4 } == none

-- A three-wheel electric cargo moped: 4 kW, 45 km/h, 250 kg, loading bed.
def cargoMoped : Vehicle :=
  { wheels := 3, powerW := 4000, designSpeedKmh := 45, massKg := 250, seats := 1,
    utilityLoadingBed := true, widthMm := 1200, lengthMm := 2800 }
#guard classify cargoMoped == some .L2eU
-- A tilting three-wheel 300 cm3 scooter: L5e-A.
def tiltingScooter : Vehicle :=
  { wheels := 3, hasPI := true, capacityCm3 := 300, powerW := 20000, designSpeedKmh := 125,
    massKg := 225, seats := 2, widthMm := 800 }
#guard classify tiltingScooter == some .L5eA
-- A 200 cm3 commercial three-wheeler with cab and loading bed: L5e-B.
def commercialTrike : Vehicle :=
  { wheels := 3, hasPI := true, capacityCm3 := 200, powerW := 7000, designSpeedKmh := 60,
    massKg := 400, seats := 2, enclosedMaxThreeSides := true, utilityLoadingBed := true,
    widthMm := 1500, lengthMm := 3000, heightMm := 1700 }
#guard classify commercialTrike == some .L5eB

-- A two-seat electric city quadricycle: 6 kW, 45 km/h, 410 kg without battery, enclosed.
def cityQuad : Vehicle :=
  { wheels := 4, powerW := 6000, designSpeedKmh := 45, massKg := 410, seats := 2,
    enclosedMaxThreeSides := true, straddle := false, handlebar := false, lengthMm := 2410,
    widthMm := 1390, heightMm := 1520 }
#guard classify cityQuad == some .L6eBP
#guard classify { cityQuad with utilityLoadingBed := true, seats := 1 } == some .L6eBU
-- Art. 4(4)(c): the same quadricycle built for 80 km/h and 13 kW is a heavy quadri-mobile.
#guard classify { cityQuad with designSpeedKmh := 80, powerW := 13000 } == some .L7eCP
-- A 50 cm3 open light quad.
def lightQuad : Vehicle :=
  { wheels := 4, hasPI := true, capacityCm3 := 50, powerW := 3000, designSpeedKmh := 45,
    massKg := 150, seats := 1, lengthMm := 1600, widthMm := 1000 }
#guard classify lightQuad == some .L6eA

-- A 500 cm3 all terrain quad: straddle, handlebar, 80 km/h, clearance 250 mm, wheelbase 1 250.
def atv : Vehicle :=
  { wheels := 4, hasPI := true, capacityCm3 := 500, powerW := 25000, designSpeedKmh := 80,
    massKg := 330, seats := 2, groundClearanceMm := 250, wheelbaseMm := 1250,
    lengthMm := 2200, widthMm := 1200 }
#guard classify atv == some .L7eB1
#guard inScope atv { offRoadPrimarily := true }
-- A side-by-side buggy: two non-straddle seats side by side, 15 kW, wheelbase 1 900 mm.
def buggy : Vehicle :=
  { atv with
    straddle := false, handlebar := false, sideBySide := true, powerW := 15000,
    wheelbaseMm := 1900, massKg := 440, widthMm := 1500, lengthMm := 3000 }
#guard classify buggy == some .L7eB2
-- An on-road quad with low clearance (150 mm): L7e-A1.
def roadQuad : Vehicle := { atv with groundClearanceMm := 150, powerW := 15000 }
#guard classify roadQuad == some .L7eA1
-- Above 15 kW it fits no L category.
#guard classify { roadQuad with powerW := 20000 } == none
-- A 700 kg four-seat microcar fits no L category.
#guard classify { cityQuad with massKg := 700, seats := 4, designSpeedKmh := 90 } == none

-- Art. 2(2): standing e-scooter, self-balancing vehicle, low R-point.
def standingScooter : Vehicle := { pedelec with pedalCycle := false, seats := 0, powerW := 500 }
#guard exclusion standingScooter {} == some .noSeat
#guard exclusion { scooter50 with selfBalancing := true } {} == some .selfBalancing
#guard exclusion { scooter50 with rPointHeightMm := 500 } {} == some .lowRPoint
#guard exclusion { cityQuad with rPointHeightMm := 450 } {} == none
#guard exclusion { cityQuad with rPointHeightMm := 400 } {} == some .lowRPoint
#guard exclusion { scooter50 with designSpeedKmh := 6 } {} == some .slow
#guard !inScope scooter50 { competitionOnly := true }
#guard !inScope scooter50 { individualApproval := true }

/-! ## Mass in running order (Art. 5) -/

def mass1 : MassItems :=
  { structureKg := 120, liquidsKg := 4, equipmentKg := 3, fuelKg := 10, fuelCapacityKg := 11,
    batteryKg := 40 }
#guard mass1.runningOrder == 137
#guard mass1.fuelOk
#guard !{ mass1 with fuelKg := 9 }.fuelOk
#guard { mass1 with gaseousOrAir := true }.runningOrder == 127

/-! ## Brakes (Annex VIII, Annex IV point 2.3.3) -/

#guard brakeRequirement .L3eA1 none == .absOrCbs
#guard brakeRequirement .L3eA3 none == .abs
#guard brakeRequirement .L3eA3 (specialUse trial300) == .none
#guard brakeRequirement .L4e none == .none
#guard brakeRequirementAt .L3eA2 none true ⟨2015, 12, 31⟩ == .none
#guard brakeRequirementAt .L3eA2 none true ⟨2016, 1, 1⟩ == .abs
#guard brakeRequirementAt .L3eA2 none false ⟨2016, 6, 1⟩ == .none
#guard brakeRequirementAt .L3eA2 none false ⟨2017, 1, 1⟩ == .abs
#guard (brakeRequirement .L3eA1 none).satisfiedBy false true
#guard !(brakeRequirement .L3eA2 none).satisfiedBy false true

/-! ## Environmental steps (Annex IV) -/

#guard requiredStep .L3eA2 none true ⟨2016, 6, 1⟩ == some .euro4
#guard requiredStep .L3eA2 none false ⟨2016, 6, 1⟩ == none
#guard requiredStep .L1eB none true ⟨2016, 6, 1⟩ == none
#guard requiredStep .L1eB none true ⟨2017, 1, 1⟩ == some .euro4
#guard requiredStep .L1eB none false ⟨2021, 1, 1⟩ == some .euro5
-- Regulation 2019/129: light quadri-mobiles and enduro bikes kept Euro 4 until 2024.
#guard requiredStep .L6eBP none false ⟨2021, 6, 1⟩ == some .euro4
#guard requiredStep .L6eBP none false ⟨2025, 1, 1⟩ == some .euro5
#guard requiredStep .L3eA3 (some .enduro) true ⟨2023, 12, 31⟩ == some .euro4
#guard requiredStep .L3eA3 (some .enduro) true ⟨2024, 1, 1⟩ == some .euro5
#guard euro4Registrable .L3eA1 none ⟨2020, 12, 31⟩
#guard !euro4Registrable .L3eA1 none ⟨2021, 1, 1⟩
#guard euro4Registrable .L3eA1 (some .trial) ⟨2024, 12, 31⟩
#guard euro4Registrable .L2eU none ⟨2024, 12, 31⟩
#guard !euro4Registrable .L2eP none ⟨2024, 12, 31⟩

/-! ## Emission limits (Annex VI (A), Art. 23(8)) -/

#guard (euro4Limits .L3eA2 .pi false).thc == mg 380
#guard (euro4Limits .L3eA2 .pi true).nox == mg 90
#guard (euro4Limits .L7eCP .ci false).pm == some (mg 80)
#guard (euro5Limits .L1eA .pi false).co == mg 500
#guard (euro5Limits .L5eA .ci false).nox == mg 90
-- A Euro 5 motorcycle test: CO 800, THC 90, NMHC 60, NOx 55 mg/km.
def euro5Test : Results := { co := mg 800, thc := mg 90, nmhc := mg 60, nox := mg 55 }
#guard complies (euro5Limits .L3eA3 .pi false) euro5Test false
#guard !complies (euro5Limits .L3eA3 .pi false) { euro5Test with nox := mg 70 } false
-- Petrol direct injection: PM of 5 mg/km fails, port injection has no PM limit.
#guard !complies (euro5Limits .L3eA3 .pi true) { euro5Test with pm := 5000 } false
#guard complies (euro5Limits .L3eA3 .pi false) { euro5Test with pm := 5000 } false
-- Art. 23(8): a Euro 4 enduro with THC 300 and NOx 120 passes on the sum (450), not separately.
def enduroTest : Results := { co := mg 900, thc := mg 300, nox := mg 120 }
#guard complies (euro4Limits .L3eA3 .pi false) enduroTest true
#guard !complies (euro4Limits .L3eA3 .pi false) enduroTest false

/-! ## Durability and endurance (Art. 23(3), Annexes VII and VIII) -/

#guard durabilityKm .L1eA none false == 5500
#guard durabilityKm .L3eA3 (some .trial) true == 5500
#guard durabilityKm .L3eA3 (some .enduro) true == 11000
#guard durabilityKm .L3eA1 none false == 20000
#guard durabilityKm .L3eA3 none true == 35000
#guard durabilityKm .L7eA1 none false == 35000
#guard enduranceKm .L3eA3 none true == 52500
#guard enduranceKm .L6eBP none false == 30000
#guard durabilityMileageOk .partialMileage 35000 17500 true true ⟨2019, 1, 1⟩
#guard !durabilityMileageOk .partialMileage 35000 17000 true true ⟨2019, 1, 1⟩
#guard durabilityMileageOk .mathematical 20000 150 true false ⟨2019, 6, 1⟩
#guard !durabilityMileageOk .mathematical 20000 150 true false ⟨2020, 6, 1⟩
#guard durabilityMileageOk .mathematical 20000 2600 true false ⟨2020, 6, 1⟩
#guard !durabilityMileageOk .mathematical 35000 3000 true true ⟨2020, 6, 1⟩
#guard durabilityMileageOk .mathematical 20000 150 false false ⟨2020, 6, 1⟩
#guard !durabilityMileageOk .mathematical 20000 5000 true false ⟨2025, 1, 1⟩
-- Deterioration factor 1,3 on a CO result of 700 mg/km against 1 000 mg/km: 910, passes.
#guard mathematicalPasses 1300 (mg 700) (mg 1000)
#guard !mathematicalPasses 1300 (mg 800) (mg 1000)

/-! ## Procedures (Art. 25) -/

#guard procedureAvailable .wholeVehicle .multiStage .L4e
#guard procedureAvailable .wholeVehicle .multiStage .L7eCU
#guard !procedureAvailable .wholeVehicle .multiStage .L3eA1
#guard procedureAvailable .wholeVehicle .mixed .L3eA1
#guard !procedureAvailable .component .mixed .L3eA1
#guard procedureAvailable .separateTechnicalUnit .singleStep .L1eB

/-! ## End-of-series (Arts. 37, 44, 44a) -/

#guard eosEligible {} ⟨2021, 1, 1⟩ ⟨2022, 12, 31⟩
#guard eosEligible {} ⟨2021, 1, 1⟩ ⟨2023, 1, 1⟩
#guard !eosEligible {} ⟨2021, 1, 1⟩ ⟨2023, 1, 2⟩
#guard eosEligible { completion := .completed } ⟨2021, 1, 1⟩ ⟨2023, 7, 1⟩
#guard !eosEligible { completion := .incomplete } ⟨2021, 1, 1⟩ ⟨2021, 6, 1⟩
#guard !eosEligible { ground := .discontinued } ⟨2021, 1, 1⟩ ⟨2021, 6, 1⟩
#guard !eosEligible { registeredBefore := true } ⟨2021, 1, 1⟩ ⟨2021, 6, 1⟩
#guard eosQuota 300 400 == 100
#guard eosQuota 3000 2500 == 550
-- Three months from 15 January 2021: Thursday 15 April 2021.
#guard eosDecisionDeadline [] ⟨2021, 1, 15⟩ == (⟨2021, 4, 15⟩ : Date).toDays
-- Art. 37(4): one month from Friday 15 January 2021 is Monday 15 February 2021.
#guard discontinuationInfoDeadline [] ⟨2021, 1, 15⟩ == (⟨2021, 2, 15⟩ : Date).toDays
-- Art. 44a: 40 of 50 stocked vehicles, registered on 30 November 2021.
#guard covidEosEligible .newRequirements ⟨2021, 1, 1⟩ ⟨2021, 11, 30⟩ 40 50
#guard !covidEosEligible .newRequirements ⟨2021, 1, 1⟩ ⟨2021, 11, 30⟩ 60 50
#guard !covidEosEligible .newRequirements ⟨2021, 1, 1⟩ ⟨2022, 1, 1⟩ 40 50
#guard !covidEosEligible .newRequirements ⟨2020, 1, 1⟩ ⟨2021, 11, 30⟩ 40 50
#guard covidDecisionDeadline [] ⟨2021, 3, 10⟩ == (⟨2021, 4, 12⟩ : Date).toDays

/-! ## New technologies and small series (Arts. 40, 42, 43, Annex III) -/

#guard newTechGrantable true true true
#guard !newTechGrantable true true false
#guard provisionalRevocation ⟨2025, 3, 31⟩ == ⟨2025, 9, 30⟩
#guard newTechMinValidityEnd ⟨2024, 1, 15⟩ == ⟨2027, 1, 15⟩
#guard provisionalValidIn "DE" "FR" true
#guard !provisionalValidIn "DE" "FR" false
#guard smallSeriesLimit .L6eA == 30
#guard smallSeriesLimit .L7eCU == 150
#guard withinSmallSeries .L3eA3 75
#guard !withinSmallSeries .L3eA3 76
#guard waiverLawful true true true
#guard !waiverLawful true true false
#guard waiverLawful false true false
#guard !waiverLawful false false false
#guard !smallSeriesValidIn "IT" "AT"
#guard smallSeriesAccepted false
#guard registrable true .complete true
#guard !registrable true .incomplete true
#guard registrable true .incomplete false

end EuLaw.Transport.LCategoryVehicles.Tests
