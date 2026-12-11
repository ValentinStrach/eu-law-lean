import EuLawLean.InternalMarket.PressureEquipment

/-!
# Directive 2014/68/EU (pressure equipment): tests

Realistic cases run through `EuLaw.InternalMarket.PressureEquipment`: air receivers, propane
tanks, breathing bottles, hydraulic accumulators, steam boilers, pressure cookers, gas and steam
piping, valves and safety valves, the exclusions of Art. 1(2), fluid groups, conformity
assessment procedures, the hydrostatic test pressure, C-653/21 and the dates.
-/

namespace EuLaw.InternalMarket.PressureEquipmentTests

open EuLaw.Time EuLaw.InternalMarket.PressureEquipment

/-! ## Table 1: vessels for group 1 gases -/

-- A 100 L propane tank at 16 bar: PS·V = 1 600 bar·L, category IV.
#guard classify { group := .group1, psMbar := 16000, volumeMl := 100000 } == .cat4
-- 5 L of hydrogen at 8 bar: 40 bar·L, category I; 10 L at 10 bar: 100 bar·L, category II.
#guard classify { group := .group1, psMbar := 8000, volumeMl := 5000 } == .cat1
#guard classify { group := .group1, psMbar := 10000, volumeMl := 10000 } == .cat2
-- 0.5 L at 250 bar: category III; at 1 100 bar: category IV; at 150 bar: Art. 4(3).
#guard classify { group := .group1, psMbar := 250000, volumeMl := 500 } == .cat3
#guard classify { group := .group1, psMbar := 1100000, volumeMl := 500 } == .cat4
#guard classify { group := .group1, psMbar := 150000, volumeMl := 500 } == .soundEngineering
-- Unstable gas (acetylene) in a vessel that would be category I: category III.
#guard classify { group := .group1, psMbar := 8000, volumeMl := 5000, unstableGas := true } == .cat3

/-! ## Table 2: vessels for group 2 gases -/

-- A 50 L compressed air receiver at 10 bar: 500 bar·L, category II.
#guard classify { psMbar := 10000, volumeMl := 50000 } == .cat2
-- A 2 L air receiver at 10 bar: 20 bar·L, Art. 4(3), no CE marking.
#guard classify { psMbar := 10000, volumeMl := 2000 } == .soundEngineering
#guard ceRequired (classify { psMbar := 10000, volumeMl := 2000 }) false false == false
-- 1 000 L at 3.5 bar: 3 500 bar·L but PS at most 4 bar, category III; at 5 bar, category IV.
#guard classify { psMbar := 3500, volumeMl := 1000000 } == .cat3
#guard classify { psMbar := 5000, volumeMl := 1000000 } == .cat4
-- 0.5 L at 2 000 bar: category III; at 3 500 bar: category IV.
#guard classify { psMbar := 2000000, volumeMl := 500 } == .cat3
#guard classify { psMbar := 3500000, volumeMl := 500 } == .cat4
-- A 6.8 L breathing air bottle at 300 bar: 2 040 bar·L, category III.
#guard classify { psMbar := 300000, volumeMl := 6800, extinguisherOrBreathing := true } == .cat3
-- A 6 L portable extinguisher at 15 bar: 90 bar·L would be category I, the exception gives III.
#guard classify { psMbar := 15000, volumeMl := 6000 } == .cat1
#guard classify { psMbar := 15000, volumeMl := 6000, extinguisherOrBreathing := true } == .cat3
-- A 1 L extinguisher at 12 bar is still covered (Art. 4(1)(a)(i)).
#guard classify { psMbar := 12000, volumeMl := 1000, extinguisherOrBreathing := true } == .cat3

/-! ## Tables 3 and 4: vessels for liquids -/

-- A 100 L vessel of a group 1 liquid at 5 bar: category I; at 20 bar: category II.
#guard classify { group := .group1, gas := false, psMbar := 5000, volumeMl := 100000 } == .cat1
#guard classify { group := .group1, gas := false, psMbar := 20000, volumeMl := 100000 } == .cat2
-- Group 1 liquid at 600 bar: 0.5 L category II, 2 L category III.
#guard classify { group := .group1, gas := false, psMbar := 600000, volumeMl := 500 } == .cat2
#guard classify { group := .group1, gas := false, psMbar := 600000, volumeMl := 2000 } == .cat3
-- A 50 L hydraulic accumulator (oil, group 2) at 250 bar: 12 500 bar·L, category I.
#guard classify { gas := false, psMbar := 250000, volumeMl := 50000 } == .cat1
-- 20 L of water at 600 bar: category II; 5 L at 1 500 bar: category I.
#guard classify { gas := false, psMbar := 600000, volumeMl := 20000 } == .cat2
#guard classify { gas := false, psMbar := 1500000, volumeMl := 5000 } == .cat1
-- A 100 L water vessel at 50 bar: 5 000 bar·L, Art. 4(3).
#guard classify { gas := false, psMbar := 50000, volumeMl := 100000 } == .soundEngineering
-- Annex II point 4: on the vertical line V = 10 L, category I.
#guard classify { gas := false, psMbar := 1500000, volumeMl := 10000 } == .cat1

/-! ## Table 5: steam generators and pressure cookers -/

-- A 500 L steam boiler at 10 bar: 5 000 bar·L, category IV.
#guard classify { kind := .steamGenerator, psMbar := 10000, volumeMl := 500000 } == .cat4
-- 10 L at 5 bar (on the line PS·V = 50): category I; at 6 bar: category II.
#guard classify { kind := .steamGenerator, psMbar := 5000, volumeMl := 10000 } == .cat1
#guard classify { kind := .steamGenerator, psMbar := 6000, volumeMl := 10000 } == .cat2
-- 100 L at 2.5 bar: category III; 1 500 L at 1 bar: category IV (V > 1 000 L).
#guard classify { kind := .steamGenerator, psMbar := 2500, volumeMl := 100000 } == .cat3
#guard classify { kind := .steamGenerator, psMbar := 1000, volumeMl := 1500000 } == .cat4
-- A 1.5 L steam generator is under Art. 4(3).
#guard classify { kind := .steamGenerator, psMbar := 3000, volumeMl := 1500 } == .soundEngineering
-- A 6 L household pressure cooker at 1 bar: category I; design under a category III module.
#guard classify { kind := .pressureCooker, psMbar := 1000, volumeMl := 6000 } == .cat1
#guard pressureCookerDesignOk .A == false
#guard pressureCookerDesignOk .BdesignD == true
-- A 1.5 L pressure cooker is still covered (assumption: category I).
#guard classify { kind := .pressureCooker, psMbar := 1000, volumeMl := 1500 } == .cat1

/-! ## Tables 6 to 9: piping -/

-- Natural gas piping (group 1): DN 50 at 16 bar category I, DN 80 at 16 bar category II,
-- DN 150 at 40 bar category III, DN 400 at 1 bar category III, DN 25 Art. 4(3).
#guard classify { kind := .piping, group := .group1, psMbar := 16000, dn := 50 } == .cat1
#guard classify { kind := .piping, group := .group1, psMbar := 16000, dn := 80 } == .cat2
#guard classify { kind := .piping, group := .group1, psMbar := 40000, dn := 150 } == .cat3
#guard classify { kind := .piping, group := .group1, psMbar := 1000, dn := 400 } == .cat3
#guard classify { kind := .piping, group := .group1, psMbar := 100000, dn := 25 } == .soundEngineering
-- Steam piping DN 200 at 40 bar: category II; above 350 °C: category III; DN 300: category III.
#guard classify { kind := .piping, psMbar := 40000, dn := 200 } == .cat2
#guard classify { kind := .piping, psMbar := 40000, dn := 200, above350C := true } == .cat3
#guard classify { kind := .piping, psMbar := 40000, dn := 300 } == .cat3
-- Compressed air DN 50 at 25 bar: category I; DN 32 at 100 bar: Art. 4(3).
#guard classify { kind := .piping, psMbar := 25000, dn := 50 } == .cat1
#guard classify { kind := .piping, psMbar := 100000, dn := 32 } == .soundEngineering
-- Group 1 liquid DN 100 at 25 bar: category II; at 10 bar (PS·DN = 1 000): Art. 4(3).
#guard classify { kind := .piping, group := .group1, gas := false, psMbar := 25000, dn := 100 } == .cat2
#guard classify { kind := .piping, group := .group1, gas := false, psMbar := 10000, dn := 100 } == .soundEngineering
-- Water DN 300 at 20 bar: category I; DN 250 at 600 bar: category II; DN 300 at 10 bar: Art. 4(3).
#guard classify { kind := .piping, gas := false, psMbar := 20000, dn := 300 } == .cat1
#guard classify { kind := .piping, gas := false, psMbar := 600000, dn := 250 } == .cat2
#guard classify { kind := .piping, gas := false, psMbar := 10000, dn := 300 } == .soundEngineering

/-! ## Accessories (Annex II points 2 and 3) -/

-- A safety valve for a category II air receiver: category IV, or II if made for it.
#guard classify { kind := .safetyAccessory .cat2 false, psMbar := 10000 } == .cat4
#guard classify { kind := .safetyAccessory .cat2 true, psMbar := 10000 } == .cat2
-- A safety valve for Art. 4(3) equipment is not under Art. 4(1)(d).
#guard classify { kind := .safetyAccessory .soundEngineering false, psMbar := 10000 } == .soundEngineering
-- A ball valve DN 50, 0.5 L, for air at 40 bar: by DN category I, by volume Art. 4(3): category I.
#guard classify { kind := .pressureAccessory true true, psMbar := 40000, volumeMl := 500, dn := 50 } == .cat1

/-! ## Scope (Art. 1) -/

-- Art. 1(1): a 0.4 bar vessel is outside the Directive.
#guard outcome { psMbar := 400, volumeMl := 1000000 } [] == .outside
-- Art. 1(2)(r): a 20 L beer keg at 6 bar is excluded; a 100 L one (600 bar·L) is category II.
#guard outcome { psMbar := 6000, volumeMl := 20000 } [.drinksVessel] == .outside
#guard outcome { psMbar := 6000, volumeMl := 100000 } [.drinksVessel] == .cat2
-- Art. 1(2)(f): a category I air receiver of a machine is excluded, a category II one is not.
#guard outcome { psMbar := 8000, volumeMl := 10000 } [.otherDirective] == .outside
#guard outcome { psMbar := 10000, volumeMl := 50000 } [.otherDirective] == .cat2
-- Art. 1(2)(u): a liquid vessel with 0.3 bar of gas above the liquid is excluded.
#guard outcome { gas := false, psMbar := 600000, volumeMl := 20000 } [.lowPressureLiquidVessel 300] == .outside
-- Art. 1(2)(o): an inflatable boat is excluded.
#guard outcome { psMbar := 1000, volumeMl := 500000 } [.flexibleCasing] == .outside

/-! ## Fluid groups (Art. 13(1)) -/

-- Propane (flammable gas category 1) is group 1; nitrogen and steam are group 2.
#guard fluidGroup [.flammableGas 1] false == .group1
#guard fluidGroup [.other] false == .group2
-- Diesel (flammable liquid category 3): group 2 below its flashpoint, group 1 above it.
#guard fluidGroup [.flammableLiquid 3] false == .group2
#guard fluidGroup [.flammableLiquid 3] true == .group1
-- Ammonia (acute inhalation toxicity category 3) is group 1.
#guard fluidGroup [.acuteInhalation 3] false == .group1
-- Explosive division 1.6 is not listed.
#guard fluidGroup [.explosive false 6] false == .group2
-- Water at 20 °C (vapour pressure about 23 mbar) is a liquid; propane at 20 °C (8 bar) a gas.
#guard gasLike false 23 == false
#guard gasLike false 8400 == true

/-! ## Multi-chamber vessels and assemblies (Arts. 13(2), 4(2), 14(6)) -/

-- Art. 13(2): a vessel with a category II and a category IV chamber is category IV.
#guard highest [.cat2, .cat4, .cat1] == .cat4
def boilerAssembly : Assembly :=
  { items := [{ category := .cat4, firedOverheating := true }, { category := .cat2 },
    { category := .cat4, safetyAccessory := true }], steamAbove110C := true,
    intendedAsAssembly := false }
#guard boilerAssembly.covered == true
#guard boilerAssembly.integrationCategory == .cat4
def skidAssembly : Assembly :=
  { items := [{ category := .cat2 }, { category := .cat1, alreadyCE := true },
    { category := .cat4, safetyAccessory := true }] }
-- Art. 14(6)(b): the safety valve does not count; integration at category II.
#guard skidAssembly.integrationCategory == .cat2
-- Art. 14(6)(a): the vessel and the safety valve are assessed; the CE-marked item is not.
#guard skidAssembly.toAssess.length == 2
-- Art. 4(2): an assembly of Art. 4(3) items only is not covered.
#guard ({ items := [{ category := .soundEngineering }] } : Assembly).covered == false
-- Art. 4(2) second subparagraph: a solid fuel warm water boiler, 100 L at 3 bar.
#guard warmWaterDerogation 3000 100000 true true == true
#guard warmWaterAssessments.contains .moduleH == true

/-! ## Conformity assessment (Art. 14) and CE marking (Arts. 16, 19) -/

#guard procedures .cat2 == [.A2, .D1, .E1]
#guard (procedures .cat3).length == 5
-- Art. 14(3): a category II receiver may use Module H, a category IV one may not.
#guard permitted .cat2 .H == true
#guard permitted .cat2 .A == false
#guard permitted .cat4 .H == false
#guard permitted .cat4 .H1 == true
-- Art. 19(4): the notified body number follows the CE marking except under Module A.
#guard nbNumberRequired .A == false
#guard nbNumberRequired .A2 == true
-- Art. 14(4): two unexpected visits for a category III air receiver under Module H; none for
-- piping.
#guard minVisitsFirstYear { psMbar := 10000, volumeMl := 300000 } .cat3 true == 2
#guard minVisitsFirstYear { kind := .piping, psMbar := 40000, dn := 300 } .cat3 true == 0
-- Art. 14(5): one-off category III steam generator under Module H.
#guard finalAssessmentEachUnit { kind := .steamGenerator, psMbar := 2500 } .cat3 .H true == true
-- Art. 16: user inspectorates: Module G yes, Module H no, and no CE marking.
#guard userInspectorateOk .G == true
#guard userInspectorateOk .H == false
#guard ceRequired .cat3 true false == false
#guard ceRequired .cat3 false false == true
-- Art. 19(3): affixed after placing on the market is too late.
#guard ceTimely ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ == false

/-! ## Economic operators -/

#guard (manufacturerDuties .soundEngineering).contains .declarationAndCE == false
#guard (manufacturerDuties .cat1).contains .declarationAndCE == true
#guard (importerChecks .soundEngineering).contains .technicalDocumentation == true
#guard retentionEnd ⟨2026, 3, 1⟩ == ⟨2036, 3, 1⟩
#guard mustIdentify ⟨2020, 1, 15⟩ ⟨2029, 12, 31⟩ == true
#guard mustIdentify ⟨2020, 1, 15⟩ ⟨2030, 1, 16⟩ == false
#guard mayRestrictOnPressureGrounds false true == false
#guard tradeFairShowingAllowed false true == true

/-! ## C-653/21 and Art. 3(2) -/

-- A national rule requiring extra fire-safety features before installing CE-marked heat pumps
-- with flammable refrigerants in public premises, as a marketing condition: precluded.
#guard ({ stage := .marketingOrPuttingIntoService } : NationalRequirement).precluded == true
-- A rule on ventilation of the plant room during use, with no change to the equipment: allowed.
#guard ({ stage := .installationOrUse } : NationalRequirement).precluded == false
#guard ({ stage := .installationOrUse, entailsModification := true } : NationalRequirement).precluded == true

/-! ## Annex I, points 7.4 and 7.5 -/

-- PS 10 bar, maximum loading 10 bar: test pressure 14.3 bar; loading 12 bar: 15 bar.
#guard testPressure 10000 10000 == 14300
#guard testPressure 12000 10000 == 15000
#guard ductileSteel 22 40 == true
#guard ductileSteel 13 40 == false

/-! ## Emergency procedures (Arts. 43a, 43c) -/

#guard emergencyApplies true true false == false
#guard emergencyApplies true true true == true
#guard authorisationEndOk ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩ == true
#guard authorisationEndOk ⟨2027, 7, 1⟩ ⟨2027, 6, 30⟩ == false
#guard ceRequired .cat2 false true == false

/-! ## Dates (Arts. 48 to 51) -/

#guard inForce == ⟨2014, 7, 17⟩
-- Art. 48(2): equipment conforming to Directive 97/23/EC placed in June 2016 stays lawful.
#guard mayBeMadeAvailable ⟨2016, 6, 1⟩ false true == true
#guard mayBeMadeAvailable ⟨2017, 1, 10⟩ false true == false
-- Art. 48(1): equipment under the old national rules placed in 2001 may still be put into service.
#guard mayBePutIntoService ⟨2001, 3, 1⟩ false false true == true
#guard mayBePutIntoService ⟨2003, 3, 1⟩ false false true == false

end EuLaw.InternalMarket.PressureEquipmentTests
