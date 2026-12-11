import EuLawLean.Transport.Euro7

/-!
# Regulation (EU) 2024/1257 (Euro 7): concrete cases

Vehicles, manufacturers and measured values are invented illustrations. Masses in kg,
pollutants in µg/km or µg/kWh, state of health in basis points, ages in months.
-/

namespace EuLaw.Transport.Euro7Tests

open EuLaw.Time
open EuLaw.Transport.Euro7
open EuLaw.InternalMarket.VehicleTypeApproval (Category)

/-! ## Art. 2: scope -/

-- Art. 2: a city car, a coach and a semi-trailer are covered; a light luggage trailer is not.
#guard inScope .M1
#guard inScope .M3
#guard inScope .O4
#guard !inScope .O1
#guard !inScope .O2
-- Art. 2 and Art. 3(75): a C1 summer tyre is covered, a C1 ice grip tyre is not.
#guard Tyre.inScope ⟨.C1, false⟩
#guard !Tyre.inScope ⟨.C1, true⟩
#guard !Tyre.wellFormed ⟨.C3, true⟩

/-! ## Art. 3(48), (49): small-volume manufacturers -/

-- A sports car maker registering 4 000 M1 a year, independent: small-volume.
/-- Art. 3(48)(a): an independent sports car maker. -/
def sportsCars : Producer := { annual := 4000, previousYear := 3900 }
#guard smallVolume .m1 sportsCars
#guard !ultraSmallVolume .m1 sportsCars
-- The same maker inside a group registering 2 million M1: not small-volume (Art. 3(48)(b)) ...
/-- Art. 3(48)(b): a brand inside a large group. -/
def groupBrand : Producer := { annual := 4000, group := some 2000000 }
#guard !smallVolume .m1 groupBrand
-- ... unless it runs its own production facilities and design centre (Art. 3(48)(c)).
/-- Art. 3(48)(c): the same brand with its own plant and design centre. -/
def groupBrandOwnPlant : Producer := { groupBrand with ownFacilities := true }
#guard smallVolume .m1 groupBrandOwnPlant
-- A coachbuilder with 300 M2 and M3 a year is small-volume; 500 is too many.
#guard smallVolume .m2m3 { annual := 300 }
#guard !smallVolume .m2m3 { annual := 500 }
-- Art. 3(49): a hand-built roadster maker, 600 M1 last year.
/-- Art. 3(49): a hand-built roadster maker. -/
def roadster : Producer := { annual := 600, previousYear := 600 }
#guard ultraSmallVolume .m1 roadster
#guard !ultraSmallVolume .m2m3 { annual := 100, previousYear := 100 }

/-! ## Art. 4(6) and Art. 8 -/

-- Art. 4(6)(b): an OBM is required on a volume-produced M1 ...
#guard equipmentRequired .M1 false .obm
-- ... but not on an M1 of a small-volume manufacturer (Art. 8(1)).
#guard !equipmentRequired .M1 true .obm
#guard !equipmentRequired .N1 true .excessEmissionsWarning
-- Art. 4(6)(a): OBD stays required; Art. 8(1) does not reach heavy-duty vehicles.
#guard equipmentRequired .M1 true .obd
#guard equipmentRequired .N3 true .obm
-- Trailers carry none of this equipment.
#guard !equipmentRequired .O4 false .obd
-- Art. 8(1): no CoP tests for small-volume manufacturers; Art. 8(2): lab real-driving accepted.
#guard !copTestsRequired true
#guard mayDeclareInsteadOfTests true
#guard usvmDemonstrationAccepted .labRealDriving
#guard !usvmDemonstrationAccepted .labOther

/-! ## Art. 5: designations -/

-- A plug-in hybrid M1 with geofencing: Euro 7G.
/-- Art. 5(1): a geofenced plug-in hybrid car. -/
def phevGeofenced : DesignationFacts := { category := .M1, maxMassKg := 2300, geofencing := true }
#guard designation phevGeofenced == .euro7G
-- A 4,25 t van derived from an N1 type, approved on N1 requirements: Euro 7ext.
/-- Art. 5(2): a 4,25 t van derived from an N1 type. -/
def heavyVan : DesignationFacts :=
  { category := .N2, maxMassKg := 4250, fromN1Type := true, meetsN1Requirements := true,
    requestedExt := true }
#guard designation heavyVan == .euro7ext
#guard designation { heavyVan with geofencing := true } == .euro7Gext
-- A 6 t truck cannot be ext.
#guard designation { heavyVan with maxMassKg := 6000 } == .euro7
-- Art. 5(1): stop due after 5 km without charging, not after 4,2 km.
#guard geofenceMustStop 5000 false
#guard !geofenceMustStop 4200 false
#guard !geofenceMustStop 7000 true

/-! ## Art. 6(6)(a): OBM -/

#guard obmMonitors .N3 .nh3
#guard !obmMonitors .M1 .nh3
#guard obmMonitors .M1 .nox
-- NOx limit of a PI M1, 60 mg/km: 150 mg/km must be detected, 140 mg/km need not.
#guard obmMustDetect 60000 150000
#guard !obmMustDetect 60000 140000

/-! ## Annex I, Table 1 and Art. 6(5): light-duty limits -/

-- N1 classes by mass in running order.
#guard n1Class 1280 == .n1I
#guard n1Class 1281 == .n1II
#guard n1Class 1900 == .n1III
#guard lightClass .M3 2000 == none
-- Petrol car: NOx 60 mg/km; diesel car: NOx 80 mg/km, THC + NOx 170 mg/km.
#guard lightLimit .m1 .positive .nox == some 60000
#guard lightLimit .m1 .compression .nox == some 80000
#guard lightLimit .m1 .compression .thcNox == some 170000
#guard lightLimit .m1 .compression .thc == none
#guard lightLimit .n1III .compression .co == some 740000
#guard lightLimit .n1II .positive .pm == some 4500
-- A diesel M1 at 90 000 km measuring NOx 70 mg/km complies; at 85 mg/km it does not.
#guard lightCompliant .m1 .compression .nox .main 70000
#guard !lightCompliant .m1 .compression .nox .main 85000
-- At 180 000 km (additional lifetime) the 80 mg/km limit becomes 96 mg/km ...
#guard lifeStage .light 180000 100 == .additional
#guard lightCompliant .m1 .compression .nox .additional 92000
-- ... but PM stays at 4,5 mg/km.
#guard !lightCompliant .m1 .compression .pm .additional 5000
-- Beyond 200 000 km no limit is checked.
#guard lifeStage .light 210000 100 == .beyond
#guard lightCompliant .m1 .compression .nox .beyond 200000

/-! ## Annex I, Table 2: heavy-duty limits -/

#guard heavyLimit .nox .lab == some 200000
#guard heavyLimit .nox .rde == some 260000
#guard heavyLimit .pm .rde == none
#guard heavyPN10Limit .rde == 900000000000
-- A long-haul tractor (N3, 40 t) at 750 000 km: additional lifetime, NOx RDE limit 312 mg/kWh.
#guard lifetimeGroup .N3 40000 == some .heavy
#guard lifeStage .heavy 750000 100 == .additional
#guard heavyCompliant .heavy .nox .rde .additional 300000
#guard !heavyCompliant .heavy .nox .rde .main 300000
-- A 12 t city bus (M3) is in the heavy column; a 7 t midibus in the medium column.
#guard lifetimeGroup .M3 12000 == some .heavy
#guard lifetimeGroup .M3 7000 == some .medium
#guard lifetimeGroup .O4 30000 == none

/-! ## Annex I, Tables 4 to 8: brakes -/

-- 2028: battery-electric car 3 mg/km, petrol car 7 mg/km, large van (N1 III) 11 mg/km.
#guard brakePM10Limit .m1 .pev ⟨2028, 3, 1⟩ == some 3000
#guard brakePM10Limit .m1 .icev ⟨2028, 3, 1⟩ == some 7000
#guard brakePM10Limit .n1III .pev ⟨2028, 3, 1⟩ == some 5000
#guard brakePM10Limit .n1III .novcHev ⟨2028, 3, 1⟩ == some 11000
-- 2031: no figure (Table 5 is empty); 2035: 3 mg/km for all powertrains.
#guard brakePM10Limit .m1 .icev ⟨2031, 1, 1⟩ == none
#guard brakePM10Limit .m1 .icev ⟨2035, 1, 1⟩ == some 3000
-- Heavy-duty brake columns carry no figure.
#guard brakeLimitFor .N3 0 .icev ⟨2028, 3, 1⟩ == none
#guard brakeLimitFor .N1 1900 .icev ⟨2028, 3, 1⟩ == some 11000

/-! ## Annex II: battery durability -/

-- A 3-year-old electric car at 60 000 km: 80 %.
#guard batteryBand 36 60000 == .startOfLife
#guard batteryMPR .M1 .pev .startOfLife == some 8000
#guard batteryCompliant .M1 .pev 36 60000 8300
#guard !batteryCompliant .M1 .pev 36 60000 7800
-- 4 years but 120 000 km: second band (whichever comes first), 72 %.
#guard batteryBand 48 120000 == .middle
#guard batteryCompliant .M1 .pev 48 120000 7300
-- An electric van (N1) in the second band: 67 %.
#guard batteryCompliant .N1 .pev 84 150000 6800
#guard !batteryCompliant .N1 .pev 84 150000 6500
-- 9 years: additional lifetime, no figure; electric bus: no figure.
#guard batteryBand 108 150000 == .additional
#guard batteryCompliant .M1 .pev 108 150000 5000
#guard batteryMPR .M3 .pev .startOfLife == none

/-! ## Arts. 10, 11 and 21: application dates -/

#guard applicationDate .M1 false .newTypes == some ⟨2026, 11, 29⟩
#guard applicationDate .N1 false .allNew == some ⟨2027, 11, 29⟩
#guard applicationDate .O3 false .newTypes == some ⟨2028, 5, 29⟩
#guard applicationDate .N3 false .allNew == some ⟨2029, 5, 29⟩
#guard applicationDate .M1 true .allNew == some ⟨2030, 7, 1⟩
#guard applicationDate .N2 true .newTypes == some ⟨2031, 7, 1⟩
#guard applicationDate .O1 false .allNew == none

-- A Euro 6 car type submitted on 1 December 2026 is refused; one submitted on 1 November is not.
/-- Art. 10(4), (5): a car type not complying with Euro 7. -/
def euro6Car : NewVehicle := { category := .M1 }
#guard mustRefuseNewType euro6Car ⟨2026, 12, 1⟩
#guard !mustRefuseNewType euro6Car ⟨2026, 11, 1⟩
-- Its registration is prohibited from 29 November 2027.
#guard !registrationProhibited euro6Car ⟨2027, 11, 28⟩
#guard registrationProhibited euro6Car ⟨2027, 11, 29⟩
-- The same car from a small-volume manufacturer: allowed until 30 June 2030.
#guard !registrationProhibited { euro6Car with smallVolume := true } ⟨2030, 6, 30⟩
#guard registrationProhibited { euro6Car with smallVolume := true } ⟨2030, 7, 1⟩
-- Art. 10(8): a city bus approved under 595/2009 with a 2030 zero-emission target.
/-- Art. 10(8): a city bus approved under Regulation 595/2009. -/
def cityBus : NewVehicle :=
  { category := .M3, zeroEmissionTarget2030 := true, valid595Approval := true }
#guard !registrationProhibited cityBus ⟨2029, 12, 31⟩
#guard registrationProhibited cityBus ⟨2030, 1, 1⟩
-- A non-compliant truck: no derogation.
#guard registrationProhibited { category := .N3 } ⟨2029, 6, 1⟩
-- A compliant car is never refused.
#guard !mustRefuseNewType { euro6Car with compliesEuro7 := true } ⟨2028, 1, 1⟩
-- Art. 10(3): early approval on request once the implementing acts are adopted.
#guard earlyApprovalBinding true true true
#guard !earlyApprovalBinding true false true

-- Art. 11(1), (2): a non-approved brake disc for a Euro 7 car in 2027; for a truck only in 2028.
#guard componentSaleProhibited .M1 false ⟨2027, 1, 1⟩
#guard !componentSaleProhibited .N3 false ⟨2027, 1, 1⟩
#guard componentSaleProhibited .O4 false ⟨2028, 6, 1⟩
-- Art. 11(3): a non-approved replacement catalytic converter in 2025.
#guard replacementSystemProhibited false ⟨2025, 1, 1⟩

/-! ## Art. 11(4) to (6): tyres -/

/-- Art. 11(4): a C1 summer tyre. -/
def summerTyre : Tyre := ⟨.C1, false⟩
#guard !tyrePlacingProhibited summerTyre false ⟨2030, 6, 30⟩
#guard tyrePlacingProhibited summerTyre false ⟨2030, 7, 1⟩
#guard tyreMayBeMadeAvailable summerTyre false ⟨2032, 6, 30⟩
#guard !tyreMayBeMadeAvailable summerTyre false ⟨2032, 7, 1⟩
#guard tyrePlacingProhibited ⟨.C3, false⟩ false ⟨2034, 4, 1⟩
#guard !tyrePlacingProhibited ⟨.C1, true⟩ false ⟨2035, 1, 1⟩

/-! ## Arts. 7, 9, 12 to 18 -/

#guard declarationRequired false .rde
#guard !declarationRequired false .geofencing
#guard declarationRequired true .geofencing
#guard iscResponsible true true == .engineManufacturer
#guard iscResponsible true false == .vehicleManufacturer
#guard co2Responsible true true == .vehicleManufacturer
#guard annexVTester 3 == some .manufacturer
#guard annexVTester 12 == some .authorities
#guard annexVTester 13 == none
#guard abrasionFallback .C1 false ⟨2026, 7, 1⟩
#guard !abrasionFallback .C2 false ⟨2027, 1, 1⟩
#guard objectionMonths true == 4
#guard ReviewStep.brakeReport.deadline == ⟨2027, 12, 31⟩
#guard RepealedAct.reg2017_2400.repealedFrom == ⟨2031, 7, 1⟩

end EuLaw.Transport.Euro7Tests
