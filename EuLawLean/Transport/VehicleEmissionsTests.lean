import EuLawLean.Transport.VehicleEmissions

/-!
# Regulation (EC) No 715/2007: concrete cases

Vehicles, measurements, prices and dates are invented illustrations. Masses of pollutants in
micrograms per km (`mg 80` is 80 mg/km), reference masses in kg, money in cents.
-/

namespace EuLaw.Transport.VehicleEmissionsTests

open EuLaw.Time EuLaw.Transport.VehicleEmissions

/-! ## Fixtures -/

/-- Art. 2: a diesel family car, reference mass 1 400 kg. -/
def dieselCar : Vehicle := { category := .M1, referenceMassKg := 1400, ignition := .compression }
/-- Annex I, footnote (2) to Table 2: a direct injection petrol car. -/
def gdiCar : Vehicle :=
  { category := .M1, referenceMassKg := 1350, ignition := .positive, directInjection := true }
/-- Annex I, footnote (1) to Table 1: a port injection petrol car. -/
def mpiCar : Vehicle := { category := .M1, referenceMassKg := 1200, ignition := .positive }
/-- Annex I: a diesel van of N1 class III, 1 900 kg. -/
def bigVan : Vehicle := { category := .N1, referenceMassKg := 1900, ignition := .compression }
/-- Art. 3(2)(b): a diesel seven-seater of 2 100 kg. -/
def sevenSeater : Vehicle :=
  { category := .M1, referenceMassKg := 2100, ignition := .compression, occupants := 7 }
/-- Art. 3(2)(b): an off-road M1G seven-seater of 2 100 kg. -/
def offRoader : Vehicle := { sevenSeater with m1g := true }
/-- Art. 2: a diesel N1 van of 2 700 kg. -/
def heavyVan : Vehicle := { category := .N1, referenceMassKg := 2700, ignition := .compression }
/-- Art. 3(2)(c): a diesel taxi of 1 800 kg built for wheelchair use. -/
def wheelchairTaxi : Vehicle :=
  { dieselCar with referenceMassKg := 1800, wheelchairCommercial := true }
/-- Art. 2(1): a diesel N3 tractor, outside scope. -/
def tractor : Vehicle := { dieselCar with category := .N3 }
/-- Art. 2: an M2 minibus of 2 500 kg from a small-volume manufacturer. -/
def minibus : Vehicle := { category := .M2, referenceMassKg := 2500, ignition := .compression }

/-! ## Art. 2 and Art. 3: scope and definitions -/

-- Art. 3(3): 1 475 kg in running order, less 75, plus 100.
#guard referenceMass 1475 = 1500
-- Art. 2(1), (2): 2 700 kg only with an extension; 2 900 kg never; N3 never.
#guard !heavyVan.inScope
#guard ({ heavyVan with extensionRequested := true }).inScope
#guard !inScope .N1 2900 true
#guard !inScope .N3 2000 false
#guard inScope .N2 2610 false
-- Annex I: the N1 classes at the boundaries.
#guard n1Class 1305 = .N1I
#guard n1Class 1306 = .N1II
#guard n1Class 1760 = .N1II
#guard n1Class 1761 = .N1III
-- Art. 3(2): the seven-seater is a social-needs vehicle; the off-roader only before
-- 1 September 2012; a petrol seven-seater never.
#guard sevenSeater.socialNeeds ⟨2013, 1, 1⟩
#guard offRoader.socialNeeds ⟨2012, 8, 31⟩
#guard !offRoader.socialNeeds ⟨2012, 9, 1⟩
#guard !({ sevenSeater with ignition := .positive }).socialNeeds ⟨2011, 1, 1⟩
-- Art. 3(2)(c): a 1 800 kg wheelchair taxi.
#guard wheelchairTaxi.socialNeeds ⟨2011, 1, 1⟩

/-! ## Art. 10: dates -/

-- Art. 10(2), (4): new types of cars.
#guard requiredStage dieselCar .newType ⟨2009, 8, 31⟩ = none
#guard requiredStage dieselCar .newType ⟨2009, 9, 1⟩ = some .euro5
#guard requiredStage dieselCar .newType ⟨2014, 9, 1⟩ = some .euro6
-- Art. 10(3), (5): new cars.
#guard requiredStage dieselCar .newVehicle ⟨2010, 12, 31⟩ = none
#guard requiredStage dieselCar .newVehicle ⟨2011, 1, 1⟩ = some .euro5
#guard requiredStage dieselCar .newVehicle ⟨2015, 8, 31⟩ = some .euro5
#guard requiredStage dieselCar .newVehicle ⟨2015, 9, 1⟩ = some .euro6
-- Art. 10(4), (5): N1 class III one year later.
#guard requiredStage bigVan .newType ⟨2015, 8, 31⟩ = some .euro5
#guard requiredStage bigVan .newType ⟨2015, 9, 1⟩ = some .euro6
#guard requiredStage bigVan .newVehicle ⟨2016, 8, 31⟩ = some .euro5
#guard requiredStage bigVan .newVehicle ⟨2016, 9, 1⟩ = some .euro6
-- Art. 10(3): social-needs vehicles registered from 1 January 2012.
#guard requiredStage sevenSeater .newVehicle ⟨2011, 6, 1⟩ = none
#guard requiredStage sevenSeater .newVehicle ⟨2012, 1, 1⟩ = some .euro5
-- Art. 10(1): voluntary approval from 2 July 2007.
#guard !mayNotRefuse ⟨2007, 7, 1⟩ true
#guard mayNotRefuse ⟨2007, 7, 2⟩ true

/-! ## Annex I and Art. 10(6), (7): applicable limits -/

-- Euro 5 diesel car registered in mid-2012: NOx 180 mg/km, PM 5,0 mg/km, no PN limit yet.
#guard applicableLimit dieselCar .euro5 .newVehicle ⟨2012, 6, 1⟩ false .nox = some (mg 180)
#guard applicableLimit dieselCar .euro5 .newVehicle ⟨2012, 6, 1⟩ false .pm = some 5000
#guard applicableLimit dieselCar .euro5 .newVehicle ⟨2012, 6, 1⟩ false .pn = none
-- From 1 January 2013: PM 4,5 mg/km and 6 x 10^11 #/km.
#guard applicableLimit dieselCar .euro5 .newVehicle ⟨2013, 1, 1⟩ false .pm = some 4500
#guard applicableLimit dieselCar .euro5 .newVehicle ⟨2013, 1, 1⟩ false .pn = some pn11
-- Euro 6 diesel car: NOx 80 mg/km, THC + NOx 170 mg/km, no separate THC.
#guard applicableLimit dieselCar .euro6 .newVehicle ⟨2016, 1, 1⟩ false .nox = some (mg 80)
#guard applicableLimit dieselCar .euro6 .newVehicle ⟨2016, 1, 1⟩ false .thcNox = some (mg 170)
#guard applicableLimit dieselCar .euro6 .newVehicle ⟨2016, 1, 1⟩ false .thc = none
-- Art. 10(2), (3): the social-needs seven-seater takes N1 class III under Euro 5 only.
#guard applicableLimit sevenSeater .euro5 .newVehicle ⟨2013, 1, 1⟩ false .nox = some (mg 280)
#guard applicableLimit sevenSeater .euro6 .newVehicle ⟨2016, 1, 1⟩ false .nox = some (mg 80)
-- Art. 10(7): the GDI car may use 6 x 10^12 until 1 September 2017 (new types).
#guard applicableLimit gdiCar .euro6 .newType ⟨2016, 1, 1⟩ true .pn = some pn12
#guard applicableLimit gdiCar .euro6 .newType ⟨2017, 9, 1⟩ true .pn = some pn11
#guard applicableLimit gdiCar .euro6 .newType ⟨2016, 1, 1⟩ false .pn = some pn11
-- New vehicles: until 1 September 2018.
#guard applicableLimit gdiCar .euro6 .newVehicle ⟨2018, 8, 31⟩ true .pn = some pn12
#guard applicableLimit gdiCar .euro6 .newVehicle ⟨2018, 9, 1⟩ true .pn = some pn11
-- Euro 5 petrol: no PN limit even for GDI; the port injection car has no PM limit.
#guard applicableLimit gdiCar .euro5 .newVehicle ⟨2014, 1, 1⟩ false .pn = none
#guard applicableLimit mpiCar .euro6 .newVehicle ⟨2016, 1, 1⟩ false .pm = none
#guard applicableLimit mpiCar .euro6 .newVehicle ⟨2016, 1, 1⟩ false .nox = some (mg 60)
-- Out of scope categories have no row.
#guard applicableLimit tractor .euro6 .newVehicle ⟨2016, 1, 1⟩ false .nox = none
-- Tables 3 and 4: 2,0 g/test; cold start for N1 class II, 24 g/km CO and 2,7 g/km HC.
#guard evaporativeLimitMgPerTest = 2000
#guard coldStartLimits .N1II = (mg 24000, mg 2700)

/-- Annex I: measurements of a Euro 6 diesel car (NOx 70 mg/km). -/
def cleanDiesel : Pollutant → Nat
  | .co => mg 300 | .nox => mg 70 | .thcNox => mg 150 | .pm => 300 | .pn => 100000000000
  | _ => 0
/-- Annex I: measurements of a Euro 5 diesel car (NOx 170 mg/km, THC + NOx 220 mg/km). -/
def euro5Diesel : Pollutant → Nat
  | .co => mg 400 | .nox => mg 170 | .thcNox => mg 220 | .pm => 2000 | .pn => 300000000000
  | _ => 0

#guard compliesStage dieselCar .euro6 .newVehicle ⟨2016, 1, 1⟩ false cleanDiesel
#guard compliesStage dieselCar .euro5 .newVehicle ⟨2016, 1, 1⟩ false euro5Diesel
#guard !compliesStage dieselCar .euro6 .newVehicle ⟨2016, 1, 1⟩ false euro5Diesel

/-- Art. 10 and Annex I, counterexample: the social-needs relief of Euro 5 disappears under
    Euro 6, so the NOx limit of the same vehicle falls from 280 to 80 mg/km. -/
theorem social_needs_relief_ends :
    applicableLimit sevenSeater .euro5 .newVehicle ⟨2015, 8, 31⟩ false .nox = some (mg 280) ∧
      applicableLimit sevenSeater .euro6 .newVehicle ⟨2015, 9, 1⟩ false .nox = some (mg 80) := by
  decide

/-! ## Art. 5(2): defeat devices -/

/-- C-693/18: software that detects the test cycle and switches EGR to a cleaner mode. -/
def cycleSwitch : Device :=
  { elementOfDesign := true, sensesParameter := true, actsOnEmissionControl := true,
    reducesEffectivenessInNormalUse := false, detectsTestConditions := true }
/-- C-128/20: a thermal window, EGR fully active only between 15 and 33 degrees C. -/
def thermalWindow : Device :=
  { elementOfDesign := true, sensesParameter := true, actsOnEmissionControl := true,
    reducesEffectivenessInNormalUse := false, complianceWindow := some (15, 33, 1000),
    strictlyNeededAgainstImmediateRisk := true, operatingDaysPerYear := 250 }
/-- Art. 5(2)(b): a cold-start strategy limited to engine starting. -/
def coldStart : Device :=
  { elementOfDesign := true, sensesParameter := true, actsOnEmissionControl := true,
    reducesEffectivenessInNormalUse := true, onlyEngineStarting := true }
/-- Art. 5(2)(a): a strategy cutting EGR only on 10 days of extreme cold to avoid an immediate
    risk of engine damage. -/
def rareProtection : Device :=
  { elementOfDesign := true, sensesParameter := true, actsOnEmissionControl := true,
    reducesEffectivenessInNormalUse := true, strictlyNeededAgainstImmediateRisk := true,
    operatingDaysPerYear := 10 }

#guard cycleSwitch.isDefeatDevice && cycleSwitch.prohibited
#guard thermalWindow.isDefeatDevice && thermalWindow.prohibited
#guard !coldStart.prohibited
#guard rareProtection.isDefeatDevice && !rareProtection.prohibited
-- C-134/20 point 3: installed by a workshop during a repair, still prohibited.
#guard ({ thermalWindow with installedInRepair := true }).prohibited
-- A window from 0 to 40 degrees C is not caught by the C-128/20 rule alone.
#guard !narrowWindow (some (0, 40, 2000))

/-- Art. 5(2), non-vacuity: some defeat device escapes the prohibition. -/
theorem some_defeat_device_allowed : ∃ x : Device, x.isDefeatDevice ∧ !x.prohibited :=
  ⟨coldStart, by decide⟩

/-! ## Civil consequences -/

/-- C-666/23: a car bought for 30 000 euros, device installed by a software update. -/
def claim : Claim :=
  { prohibitedDevice := true, lossSuffered := true, installedByManufacturer := true,
    approvalOrConfirmation := true, priceCents := 3000000 }

#guard claim.rightRequired
#guard fifteenPercentCap claim = 450000
#guard !({ claim with lossSuffered := false }).rightRequired
#guard lacksNormalQuality true true
#guard minorExcluded true true

/-! ## Art. 4(2), Art. 11, Art. 12, Art. 13, Arts. 17 and 18 -/

-- Art. 4(2): five years or 100 000 km.
#guard inServiceWindow ⟨2020, 3, 15⟩ ⟨2025, 3, 15⟩ 90000
#guard !inServiceWindow ⟨2020, 3, 15⟩ ⟨2025, 3, 16⟩ 90000
#guard !inServiceWindow ⟨2020, 3, 15⟩ ⟨2022, 1, 1⟩ 100001
#guard durabilityKm = 160000
-- Art. 11: an unapproved catalyst for a Euro 6 car cannot be sold; for an old car it can.
#guard !replacementAllowed false false
#guard replacementAllowed true false
-- Art. 12: incentives for the diesel car.
#guard incentiveWindow dieselCar .atLeastEuro5 ⟨2010, 6, 1⟩
#guard !incentiveWindow dieselCar .atLeastEuro5 ⟨2011, 1, 1⟩
#guard incentiveWindow dieselCar .exclusivelyEuro6 ⟨2011, 1, 1⟩
#guard !incentiveWindow dieselCar .exclusivelyEuro6 ⟨2015, 9, 1⟩
#guard !incentiveWindow dieselCar .atLeastEuro5 ⟨2007, 7, 1⟩
#guard incentiveAmountOk 50000 60000 && !incentiveAmountOk 70000 60000
-- Art. 13(2)(d) and Art. 17(1).
#guard Infringement.defeatDevices ∈ infringements
#guard "98/69/EC" ∈ repealedDirectives
#guard inForce = ⟨2007, 7, 2⟩

/-! ## Repeal by Regulation 2024/1257 -/

-- A new M1 car: Euro 6 until 28 November 2027, Euro 7 from 29 November 2027.
#guard mandatoryRegime dieselCar false .newVehicle ⟨2027, 11, 28⟩ = .euro6
#guard mandatoryRegime dieselCar false .newVehicle ⟨2027, 11, 29⟩ = .euro7
-- New M1 types: Euro 7 already since 29 November 2026.
#guard mandatoryRegime dieselCar false .newType ⟨2026, 12, 11⟩ = .euro7
-- Small-volume M1: Euro 6 until the repeal, Euro 7 from 1 July 2030.
#guard mandatoryRegime dieselCar true .newVehicle ⟨2030, 6, 30⟩ = .euro6
#guard mandatoryRegime dieselCar true .newVehicle ⟨2030, 7, 1⟩ = .euro7
-- A light N2 van: Euro 7 from 29 May 2029.
#guard mandatoryRegime { bigVan with category := .N2 } false .newVehicle ⟨2029, 5, 29⟩ = .euro7
#guard reg715Applies ⟨2030, 6, 30⟩ && !reg715Applies ⟨2030, 7, 1⟩

/-- Regulation 2024/1257, Arts. 20 and 21, counterexample on the dates as modelled: a
    small-volume M2 minibus has no mandatory regime between the repeal of Regulation 715/2007
    (1 July 2030) and the application of Euro 7 to it (1 July 2031), leaving aside the
    construction of references in Art. 20(1), third subparagraph. -/
theorem small_volume_m2_gap :
    mandatoryRegime minibus true .newVehicle ⟨2030, 6, 30⟩ = .euro6 ∧
      mandatoryRegime minibus true .newVehicle ⟨2030, 9, 1⟩ = .noneRequired ∧
      mandatoryRegime minibus true .newVehicle ⟨2031, 7, 1⟩ = .euro7 := by
  decide

end EuLaw.Transport.VehicleEmissionsTests
