import EuLawLean.InternalMarket.MeasuringInstruments

/-!
# Directive 2014/32/EU (Measuring Instruments Directive): tests

Realistic cases run through `EuLaw.InternalMarket.MeasuringInstruments`: a domestic water meter
Q3 = 2,5 m3/h with R = 160, gas and electricity meters for households and shops, a fuel
dispenser, a taximeter on a city ride, the conformity assessment routes of the
instrument-specific Annexes, the markings "CE M26 0122" and the transitional rules of Directive
(EU) 2026/706.
-/

namespace EuLaw.InternalMarket.MeasuringInstrumentsTests

open EuLaw.Time EuLaw.InternalMarket.MeasuringInstruments

/-! ## Dates and scope (Arts. 2, 50 to 53; Directive (EU) 2026/706) -/

-- Art. 53: in force on 18 April 2014; Directive (EU) 2026/706 in force on 9 April 2026.
#guard inForce == ⟨2014, 4, 18⟩
#guard amendInForce == ⟨2026, 4, 9⟩
-- Directive (EU) 2026/706, Art. 3(1): the original wording governs until 9 October 2028.
#guard versionAt ⟨2028, 10, 9⟩ == .original
#guard versionAt ⟨2028, 10, 10⟩ == .amended2026
-- Art. 2(1): codes and Annexes.
#guard Instrument.waterMeter.code == "MI-001"
#guard Instrument.exhaustGasAnalyser.annex == "XII"
#guard Instrument.evse.code == "MI-011" && Instrument.evse.annex == "Va"
#guard Instrument.compressedGasDispenser.code == "MI-012"
-- Directive (EU) 2026/706, Art. 1(1): a hydrogen dispenser is covered only from 10 October 2028.
#guard !Instrument.compressedGasDispenser.inScope ⟨2027, 6, 1⟩
#guard Instrument.compressedGasDispenser.inScope ⟨2029, 1, 1⟩
#guard Instrument.taximeter.inScope ⟨2020, 1, 1⟩

/-! ## Optionality and free movement (Arts. 3 and 7) -/

-- Art. 3(1): a Member State prescribing water meters for billing on consumer protection grounds.
def waterBilling : NationalChoice := { prescribes := true, grounds := [.consumers, .fairTrading] }
#guard waterBilling.lawful
-- Art. 3(1): prescribing without any ground is not lawful.
#guard !NationalChoice.lawful { prescribes := true }
-- Art. 3(2): a Member State that leaves taximeters unregulated must communicate its reasons.
#guard !NationalChoice.lawful { prescribes := false }
#guard NationalChoice.lawful { prescribes := false, reasonsCommunicated := true }
-- Arts. 3 and 7(2): an unregulated task may use a non-MID instrument; a regulated one may not.
#guard mayBeUsedForTask { prescribes := false, reasonsCommunicated := true } false
#guard !mayBeUsedForTask waterBilling false
-- Art. 7(5): a prototype shown at a trade fair with a sign of non-conformity.
#guard mayShowAtFair false true
#guard !mayShowAtFair false false

-- Directive (EU) 2026/706, Art. 2(1): a water meter placed on 30 September 2028 under the old
-- wording may still be sold in 2031.
def oldStockMeter : MarketFacts := { instrument := .waterMeter, placed := ⟨2028, 9, 30⟩ }
#guard protectedOn oldStockMeter ⟨2031, 3, 1⟩
-- Placed on 15 October 2028 and compliant only with the old wording, it is not protected.
#guard !protectedOn { oldStockMeter with placed := ⟨2028, 10, 15⟩ } ⟨2031, 3, 1⟩
-- Directive (EU) 2026/706, Art. 2(2): a charging point meter certified under national law,
-- placed on the market in 2029, is protected; one placed in May 2030 is not.
def nationalEvse : MarketFacts :=
  { instrument := .evse, placed := ⟨2029, 5, 1⟩, compliesOriginal := false, compliesNational := true }
#guard protectedOn nationalEvse ⟨2032, 1, 1⟩
#guard !protectedOn { nationalEvse with placed := ⟨2030, 5, 1⟩ } ⟨2032, 1, 1⟩
-- From 10 October 2028 an EVSE complying with Annex Va is protected.
#guard protectedOn { nationalEvse with compliesAmended := true, placed := ⟨2031, 1, 1⟩ } ⟨2031, 2, 1⟩
-- Before 10 October 2028 the Directive does not protect an EVSE.
#guard !protectedOn { nationalEvse with compliesAmended := true, placed := ⟨2027, 1, 1⟩ } ⟨2027, 2, 1⟩

/-! ## Annex I -/

-- Table 1: a meter designed for -25 °C to +55 °C; +5 °C to +35 °C is not a Table 1 pair.
#guard climaticOk 55 (-25) 0
#guard !climaticOk 35 5 0
-- Annex IX point 6.2: a taximeter for -25 °C to +55 °C covers 80 °C; -10 °C to +55 °C does not.
#guard climaticOk 55 (-25) taximeterMinRange
#guard !climaticOk 55 (-10) taximeterMinRange
-- Point 9.5: a scale interval of 0,05 m3 (5 x 10^-2) is allowed, 0,03 is not.
#guard scaleIntervalOk 5 (-2)
#guard !scaleIntervalOk 3 (-2)

/-! ## Water meters (Annex III) -/

-- A Q3 = 2,5 m3/h meter with R = Q3/Q1 = 160, flowrates in mL/h.
def dn15 : WaterMeter := { q1 := 15625, q2 := 25000, q3 := 2500000, q4 := 3125000 }
#guard dn15.flowratesOk
-- R = 25 is below the minimum ratio of 40.
#guard !WaterMeter.flowratesOk { q1 := 100000, q2 := 160000, q3 := 2500000, q4 := 3125000 }
-- 20 L/h is in the lower zone, 1 m3/h in the upper zone, 4 m3/h beyond Q4.
#guard dn15.zone 20000 == some .lower
#guard dn15.zone 25000 == some .upper
#guard dn15.zone 1000000 == some .upper
#guard dn15.zone 4000000 == none
-- Point 5: cold water, upper zone, 100 L measured as 101,9 L is within 2 %; 102,1 L is not.
#guard withinMpe (waterMpe .upper 150) 100000 101900
#guard !withinMpe (waterMpe .upper 150) 100000 102100
-- Point 5: hot water at 60 °C allows 3 %.
#guard withinMpe (waterMpe .upper 600) 100000 102900
-- Point 6: lower zone, 5 % at any temperature.
#guard waterMpe .lower 600 == 500
-- Point 7.2.2: after durability, 2,5 % (cold range) and 3,5 % (hot range) in the upper zone.
#guard waterDurabilityError .upper false == 250 && waterDurabilityError .upper true == 350

/-! ## Gas and electricity meters (Annexes IV and V), thermal energy meters (Annex VI) -/

-- Annex IV, Table 1: a G4 class 1,5 meter, 1 m3 measured as 1,014 m3 above Qt is within 1,5 %.
#guard withinMpe (gasMpe .c15 false) 1000000 1014000
#guard !withinMpe (gasMpe .c10 false) 1000000 1014000
-- Annex IV point 8: a temperature conversion device at rated conditions, 0,7 %.
#guard conversionMpe .temperatureRated == 70
-- Annex IV point 10: a class 1,0 meter with Qmax/Qmin = 6/0,04 = 150 must be allowed for homes.
#guard gasMustAllow .residential .c10 6000 40
#guard !gasMustAllow .commercialOrLightIndustrial .c10 6000 40

-- Annex V, Table 2: class B household meter at 20 °C above Itr, 2 %; at -30 °C, 4 %.
#guard tempBand 20 == .b0 && tempBand (-30) == .b3
#guard elecMpe .B (tempBand 20) false == 200
#guard elecMpe .B (tempBand (-30)) false == 400
-- Class C at 35 °C: 1 % above Itr, 1,3 % below.
#guard elecMpe .C (tempBand 35) false == 100 && elecMpe .C (tempBand 35) true == 130
-- 1 000 kWh read as 1 018 kWh by a class B meter at 20 °C: within 2 %.
#guard withinMpe (elecMpe .B .b0 false) 1000 1018
-- Annex V point 7: a shop may be required to use class C, a household at most class B.
#guard !elecAcceptable .commercialOrLightIndustrial (some .C) .B
#guard elecAcceptable .commercialOrLightIndustrial (some .C) .C
#guard elecAcceptable .residential (some .C) .B
-- Art. 7(4): the owner may choose a more accurate class C meter for a home.
#guard elecAcceptable .residential none .C

-- Annex VI point 8: any class 3 heat meter in a flat; an office may be required to use class 2.
#guard thermalAcceptable .residential false .c3
#guard !thermalAcceptable .commercialOrLightIndustrial true .c3
#guard thermalAcceptable .commercialOrLightIndustrial true .c1

/-! ## Liquids, compressed gas, taximeters (Annexes VII, VIIa, IX) -/

-- Annex VII, Table 2: a class 0,5 fuel dispenser, 40 L measured as 40,19 L is within 0,5 %.
#guard withinMpe (liquidMpe .c05 true) 40000 40190
#guard !withinMpe (liquidMpe .c05 true) 40000 40210
-- Annex VIIa, Table 1: hydrogen 2 %, other gases 1,5 %, doubled at the MMQ.
#guard compressedGasMpe true false == 200 && compressedGasMpe false true == 300
-- Annex IX point 7: a 9 km, 25 min ride costing 32,40 EUR.
#guard taxiDistanceMpe 9000 == 18
#guard taxiTimeMpe 1500000 == 1500
#guard taxiFareMpe 3240 10 == 10
-- A 1,5 km ride: the 4 m floor applies.
#guard taxiDistanceMpe 1500 == 4

/-! ## Conformity assessment (Art. 17, Annex II) -/

-- Annex III: a water meter may use B + F, B + D or H1, not module F1 or A2.
#guard procedureAllowed .waterMeter .electronic .length [.B, .F]
#guard procedureAllowed .waterMeter .electronic .length [.H1]
#guard !procedureAllowed .waterMeter .electronic .length [.F1]
-- Annex VII: a fuel dispenser may use unit verification G.
#guard procedureAllowed .liquidMeasuringSystem .electronic .length [.G]
-- Annex XI: an electronic multi-dimensional instrument may not use E1.
#guard !procedureAllowed .dimensional .electronic .length [.E1]
#guard procedureAllowed .dimensional .mechanical .length [.E1]
-- Annex X Chapter II: a beer glass (capacity serving measure) under A2 with an in-house body
-- carries no notified body number; under D1 it does.
#guard !Procedure.needsNbNumber [.A2] false
#guard Procedure.needsNbNumber [.A2] true
#guard Procedure.needsNbNumber [.D1] false
-- Art. 30: only A2 and C2 may be performed by an accredited in-house body.
#guard Module.inHouseAllowed .C2 && !Module.inHouseAllowed .F
-- Annex II, Module B: a type examination certificate of 15 June 2026 expires on 15 June 2036.
#guard certificateExpiry ⟨2026, 6, 15⟩ == ⟨2036, 6, 15⟩
-- Directive (EU) 2026/706, Art. 2(3): a certificate issued in 2030 does not benefit.
#guard !earlierCertificateValid ⟨2030, 1, 1⟩ ⟨2040, 1, 1⟩ ⟨2031, 1, 1⟩

/-! ## Markings (Arts. 21 and 22) -/

-- Art. 21(2): affixed in 2026, "M26"; in 2009, "M09".
#guard metrologyLabel 2026 == "M26"
#guard metrologyLabel 2009 == "M09"
-- Art. 22(5): CE, M26, then notified body 0122 for a water meter under B + D.
def waterMarking : Marking := { digitsShown := 26, yearAffixed := 2026 }
#guard waterMarking.lawful (Procedure.needsNbNumber [.B, .D] false)
-- The notified body number is missing.
#guard !Marking.lawful { waterMarking with marks := [.ce, .metrology] } true
-- The metrology marking placed before the CE marking.
#guard !Marking.lawful { waterMarking with marks := [.metrology, .ce, .nbNumber] } true
-- Art. 21(2): wrong year digits.
#guard !Marking.lawful { waterMarking with digitsShown := 25 } true
-- Art. 21(2): rectangle smaller than the CE marking.
#guard !Marking.lawful { waterMarking with metrologyHeightTenthMm := 40 } true
-- Art. 22(1): markings only on the packaging of a markable meter.
#guard !Marking.lawful { waterMarking with placement := .documentsAndPackaging } true
-- Art. 22(6): a further mark of special use after the number is allowed.
#guard Marking.lawful { waterMarking with marks := [.ce, .metrology, .nbNumber, .other] } true

/-! ## Economic operators (Arts. 8 to 13) -/

-- Art. 8(3): documents placed on 1 March 2027 are kept until 1 March 2037.
#guard retentionEnd ⟨2027, 3, 1⟩ == ⟨2037, 3, 1⟩
-- Art. 12: a distributor selling meters under its own brand becomes the manufacturer.
#guard effectiveRole .distributor true false == .manufacturer
#guard effectiveRole .distributor false false == .distributor
-- Art. 9: a mandate covering the minimum tasks is valid.
#guard mandateValid true [.keepDocuments, .provideInformation, .cooperate]
#guard !mandateValid true [.keepDocuments, .provideInformation, .cooperate, .drawUpTechnicalDocumentation]
-- Art. 10(2): an importer without the declaration copy may not place the meter.
#guard ImporterChecks.mayPlace {}
#guard !ImporterChecks.mayPlace { declarationCopy := false }
-- Art. 11(2): a distributor checks the metrology marking.
#guard !DistributorChecks.mayMakeAvailable { metrologyMarking := false }

/-! ## Safeguard (Arts. 42, 43 and 45) -/

-- Art. 42(7): information received on 2 February 2027; no objection by 3 May 2027.
#guard !deemedJustified [] ⟨2027, 2, 2⟩ ⟨2027, 4, 30⟩ false
#guard deemedJustified [] ⟨2027, 2, 2⟩ ⟨2027, 6, 1⟩ false
#guard !deemedJustified [] ⟨2027, 2, 2⟩ ⟨2027, 6, 1⟩ true
-- Art. 43(4): justified measure, shortcoming in an OIML normative document.
#guard art43Consequence true .normativeDocument == .withdrawAndArt16
#guard art43Consequence false .instrument == .nationalMeasureWithdrawn
-- Art. 45: a missing metrology marking that persists.
#guard art45Steps [.markingMissing] true == [.requireEnd, .restrictOrWithdraw]
#guard art45Steps [] true == []

end EuLaw.InternalMarket.MeasuringInstrumentsTests
