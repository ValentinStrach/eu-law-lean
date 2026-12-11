import EuLawLean.InternalMarket.AerosolDispensers

/-!
# Directive 75/324/EEC (aerosol dispensers): tests

Realistic cases run through `EuLaw.InternalMarket.AerosolDispensers`: scope by capacity and
material, the flammability classification of deodorants, paints and foams, the hazard label and
the Art. 8 particulars, the pressure and test limits for metal, glass and plastic dispensers,
final tests, batch sampling and the deadlines of Arts. 10 and 11.
-/

namespace EuLaw.InternalMarket.AerosolDispensersTests

open EuLaw.Time EuLaw.InternalMarket.AerosolDispensers

/-! ## Scope (Arts. 1 and 2) -/

-- Art. 1: a 45 ml travel spray is excluded; a 50 ml one is covered.
#guard scope { material := .metal, capacityMl := 45 } == .belowMinimum
#guard scope { material := .metal, capacityMl := 50 } == .covered
-- Annex point 3.1: a 1 200 ml metal can is outside the Directive.
#guard scope { material := .metal, capacityMl := 1200 } == .aboveMaximum
#guard scope { material := .metal, capacityMl := 1000 } == .covered
-- Annex points 4.1.1, 4.2.1: 200 ml protected glass is covered, 200 ml unprotected glass is not.
#guard scope { material := .glassProtected, capacityMl := 200 } == .covered
#guard scope { material := .glassUnprotected, capacityMl := 200 } == .aboveMaximum
-- Annex points 5.1, 5.2: a 200 ml PET bottle that cannot splinter is covered; one that may
-- splinter is treated as unprotected glass.
#guard scope { material := .plasticNonSplintering, capacityMl := 200 } == .covered
#guard scope { material := .plasticSplintering, capacityMl := 200 } == .aboveMaximum
-- Art. 2: a refillable container is not an aerosol dispenser.
#guard scope { material := .metal, capacityMl := 300, nonReusable := false } == .notAerosolDispenser

/-! ## Flammable contents and classification (Annex points 1.8, 1.9) -/

-- Point 1.8(a): ethanol (flashpoint 13 °C) is flammable; a liquid at 100 °C is not.
#guard (Component.liquid 13).flammable
#guard !(Component.liquid 100).flammable
#guard containsFlammable [.liquid 100, .gas true]
#guard !componentsPermitted [.gas false, .pyrophoricOrReactive]
-- Point 1.9(a): a deodorant with 90 % propane/butane and ethanol at 40 kJ/g.
def deodorant : FlammabilityData := { flammableBp := 9000, heatJPerG := 40000 }
#guard classify deodorant == .extremelyFlammable
-- Point 1.9(b): whipped cream with nitrous oxide, 0,5 % flammable, 5 kJ/g.
def cream : FlammabilityData := { flammableBp := 50, heatJPerG := 5000, form := .foam }
#guard classify cream == .nonFlammable
-- Point 1.9.1(a)(i): a water-based paint at 15 kJ/g igniting at 30 cm.
def paint : FlammabilityData :=
  { flammableBp := 3000, heatJPerG := 15000, ignition := some (.ignitionAt 30) }
#guard classify paint == .flammable
#guard classify { paint with ignition := some (.ignitionAt 75) } == .extremelyFlammable
-- Point 1.9.1(a)(iii): no ignition, enclosed space test at 250 s/m3 or not ignited.
#guard classify { paint with ignition := some .noIgnition, enclosed := some (.ignition 250 400) } == .flammable
#guard classify { paint with ignition := some .noIgnition, enclosed := some (.ignition 400 500) } == .nonFlammable
#guard classify { paint with ignition := some .noIgnition, enclosed := some .noIgnition } == .nonFlammable
-- Point 1.9(c): no enclosed space test performed.
#guard classify { paint with ignition := some .noIgnition } == .extremelyFlammable
-- Point 1.9.1(b): at 25 kJ/g no ignition still means "flammable".
#guard classify { paint with heatJPerG := 25000, ignition := some .noIgnition } == .flammable
-- Point 1.9.2: shaving foam, flame 5 cm for 3 s; 25 cm for 2,5 s; 4 cm for 8 s; 3 cm.
def foamData (h d : Nat) : FlammabilityData :=
  { flammableBp := 500, heatJPerG := 22000, form := .foam, foam := some ⟨h, d⟩ }
#guard classify (foamData 50 30) == .flammable
#guard classify (foamData 250 25) == .extremelyFlammable
#guard classify (foamData 40 80) == .extremelyFlammable
#guard classify (foamData 30 100) == .nonFlammable

/-! ## Labelling (Art. 8, Annex point 2.2) -/

-- Point 2.2(a) to (d).
#guard hazardLabel .extremelyFlammable true == ⟨.danger, 1, true⟩
#guard hazardLabel .flammable false == ⟨.warning, 2, false⟩
#guard hazardLabel .nonFlammable true == ⟨.warning, 3, true⟩
-- Art. 8(1a): non-flammable with flammable components needs the percentage statement.
#guard percentStatementRequired true .nonFlammable
#guard !percentStatementRequired true .flammable
#guard percentStatement 5 == "5 % by mass of the contents are flammable"
-- Art. 8(1): a full marking on a 300 ml can.
#guard markingOk 300 .flammable true {}
-- Art. 8(1): an attached label is allowed for 150 ml, not for 300 ml.
#guard markingOk 150 .flammable true { onAttachedLabel := true }
#guard !markingOk 300 .flammable true { onAttachedLabel := true }
-- Art. 8(1)(b): no epsilon symbol.
#guard !markingOk 300 .flammable true { epsilon := false }
-- Art. 8(1a): the statement is missing, then present.
#guard !markingOk 300 .nonFlammable true {}
#guard markingOk 300 .nonFlammable true { percentStated := true }
-- Art. 8(2): Sweden requires Swedish; a German-only label fails.
#guard !languageOk true false
#guard languageOk false false

/-! ## Pressure and test limits (Annex points 2.3 to 6.1.2) -/

-- Point 3.1.2: 12, 13,2 and 15 bar.
#guard metalMaxPressure50 .liquefied true == 12000
#guard metalMaxPressure50 .liquefied false == 13200
#guard metalMaxPressure50 .compressed false == 15000
-- Point 3.1.1: 5 bar filling needs 10 bar; 8 bar needs 12 bar.
#guard metalTestOk 5000 10000
#guard metalTestOk 8000 12000
#guard !metalTestOk 8000 11900
-- Point 6.1.2: 12 bar test needs 14,4 bar bursting.
#guard burstOk 12000 14400
#guard !burstOk 12000 14300
-- Points 4.1.4(c): 100 ml protected glass at 50 % liquefied gas: 2,5 bar; at 35 %: 2,85 bar;
-- at 10 % (extrapolated): 3,433 bar.
#guard liquefiedLimit20 .protectedGlass 100 5000 == 2500
#guard liquefiedLimit20 .protectedGlass 100 3500 == 2850
#guard liquefiedLimit20 .protectedGlass 100 1000 == 3433
#guard liquefiedLimit20 .protectedGlass 200 8000 == 1800
-- Point 4.2.3(b): 60 ml unprotected glass at 80 %: 1,25 bar; 120 ml at 80 %: 1 bar.
#guard liquefiedLimit20 .unprotectedGlass 60 8000 == 1250
#guard liquefiedLimit20 .unprotectedGlass 120 8000 == 1000
-- A 400 ml hairspray can (flammable liquefied gas, 8 bar at 50 °C).
#guard exampleCan.annexCompliant
-- At 12,5 bar it exceeds point 3.1.2.
#guard !(exampleCan.withPressures 12500 5000).annexCompliant
-- Point 2.3: liquid phase 370 ml of 400 ml is over 90 %.
#guard !{ exampleCan with liquidPhase50Ml := 370 }.annexCompliant
-- Point 3.1.2: a nitrogen-propelled can at 14 bar, test 21 bar, bursting 25,2 bar.
def nitrogenCan : Dispenser :=
  { material := .metal, capacityMl := 500, gas := .compressed, flammableRange := false,
    pressure50 := 14000, pressure20 := 12000, testPressure := 21000, burstPressure := 25200,
    netCapacityMl := 500, liquidPhase50Ml := 300 }
#guard nitrogenCan.annexCompliant
#guard !{ nitrogenCan with flammableRange := true }.annexCompliant
-- Points 4.1.4(a), 5.2: a 200 ml PET bottle with compressed air at 8,5 bar, test 12 bar.
def petBottle : Dispenser :=
  { material := .plasticNonSplintering, capacityMl := 200, gas := .compressed,
    flammableRange := false, pressure50 := 8500, pressure20 := 7000, testPressure := 12000,
    burstPressure := 0, netCapacityMl := 200, liquidPhase50Ml := 150 }
#guard petBottle.annexCompliant
-- Points 4.2, 5.1: the same bottle in plastic that may splinter cannot take compressed gas.
#guard !{ petBottle with material := .plasticSplintering, capacityMl := 140 }.annexCompliant
-- Point 4.1.4(c): a 100 ml glass perfume with 50 % liquefied gas at 2,4 bar (20 °C).
def perfume : Dispenser :=
  { material := .glassProtected, capacityMl := 100, gas := .liquefied, flammableRange := true,
    liquefiedGasBp := 5000, pressure50 := 6000, pressure20 := 2400, testPressure := 10000,
    burstPressure := 0, netCapacityMl := 100, liquidPhase50Ml := 85 }
#guard perfume.annexCompliant
#guard !{ perfume with pressure20 := 2600 }.annexCompliant

/-! ## Final tests and sampling (Annex points 6.1.4, 6.2) -/

#guard finalTestOk { method := .hotWaterBath }
#guard !finalTestOk { method := .cold, dangerousGoodsAlternative := true }
#guard finalTestOk { method := .cold, dangerousGoodsAlternative := true, approved := true, fileKept := true }
#guard !finalTestOk { method := .otherHot, approved := true, fileKept := true }
#guard recommendedMethod true == some .cold
#guard rejectedAfterBath false true
-- Point 6.2.1: all five pass; one fails then ten pass; one fails then one of ten fails.
#guard unfilledBatchVerdict 0 none == .suitable
#guard unfilledBatchVerdict 1 none == .secondSampleNeeded
#guard unfilledBatchVerdict 1 (some 0) == .suitable
#guard unfilledBatchVerdict 1 (some 1) == .unsuitable
#guard firstSample + secondSample == 15 && batchSize == 2500

/-! ## Arts. 3, 4, 9, 10, 11 -/

#guard mustAffixEpsilon .covered && !mustAffixEpsilon .belowMinimum
#guard !epsilonLawful true false
#guard !otherMarkingPermitted true
#guard !measurePermitted .covered true .requirementsGround
#guard measurePermitted .covered false .requirementsGround
#guard measurePermitted .aboveMaximum true .requirementsGround
#guard measurePermitted .covered true (.languageCondition false)
#guard !measurePermitted .covered true (.safeguard false true)
-- Art. 10(2): informed on Monday 2 March 2026, consultation by Monday 13 April 2026.
#guard Date.ofDays (consultationDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 4, 13⟩
-- Art. 11(1), consistency check: the deadline of 21 November 1976 stated in Case 163/78
-- (grounds, para. 2) is what Art. 11(1) gives for a notification on 21 May 1975; the
-- notification date itself is not stated in the texts read.
#guard transpositionDeadline ⟨1975, 5, 21⟩ == ⟨1976, 11, 21⟩

end EuLaw.InternalMarket.AerosolDispensersTests
