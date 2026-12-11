import EuLawLean.Transport.PassengerShips

/-!
# Directive 2009/45/EC: concrete cases

Ships, routes and sea areas are invented illustrations; dimensions and wave statistics are
realistic but approximate.
-/

namespace EuLaw.Transport.PassengerShips.Tests

open EuLaw.Time EuLaw.Transport.PassengerShips

/-! ## Art. 4(1): sea areas -/

/-- Art. 4(1): a sheltered bay, at most 1.9 miles out, waves above 1,5 m 4 % of the year. -/
def shelteredBay : AreaFacts :=
  { maxDistanceFromCoast := 3500, probAbove250cm := 100, probAbove150cm := 400 }
/-- Art. 4(1): a coastal channel 4 miles out, waves above 2,5 m 6 % and above 1,5 m 20 %. -/
def coastalChannel : AreaFacts :=
  { maxDistanceFromCoast := 7400, probAbove250cm := 600, probAbove150cm := 2000 }
/-- Art. 4(1): an archipelago 15 miles out with rough seas. -/
def archipelago : AreaFacts :=
  { maxDistanceFromCoast := 27780, probAbove250cm := 2500, probAbove150cm := 4000 }
/-- Art. 4(1): an open-sea crossing 60 miles from the coast. -/
def openCrossing : AreaFacts :=
  { maxDistanceFromCoast := 111120, probAbove250cm := 3000, probAbove150cm := 5000 }
/-- Art. 4(1): exactly 3 miles out, waves above 1,5 m 9.99 % of the year. -/
def threeMiles : AreaFacts :=
  { maxDistanceFromCoast := 5556, probAbove250cm := 300, probAbove150cm := 999 }
/-- Art. 4(1): one metre beyond 3 miles. -/
def justBeyond : AreaFacts := { threeMiles with maxDistanceFromCoast := 5557 }
/-- Art. 4(1): 2 miles out but waves above 1,5 m exactly 10 % of the year: not smaller. -/
def tenPercent : AreaFacts :=
  { maxDistanceFromCoast := 3704, probAbove250cm := 300, probAbove150cm := 1000 }
/-- Art. 4(1): an area exactly 20 miles out, no wave criterion for Area B. -/
def twentyMiles : AreaFacts :=
  { maxDistanceFromCoast := 37040, probAbove250cm := 6000, probAbove150cm := 8000 }
/-- Art. 4(1): the coastal channel over a summer season only, with calmer seas. -/
def channelSummer : AreaFacts :=
  { maxDistanceFromCoast := 2800, probAbove250cm := 50, probAbove150cm := 700 }
/-- Art. 4(1): the same channel over the whole year. -/
def channelAllYear : AreaFacts := { channelSummer with probAbove150cm := 1500 }

#guard shelteredBay.category == .D
#guard coastalChannel.category == .C
#guard archipelago.category == .B
#guard openCrossing.category == .A
#guard threeMiles.category == .D
#guard justBeyond.category == .C
#guard tenPercent.category == .C
#guard twentyMiles.category == .B
-- Seasonal operation: Area D in summer, Area C all year round.
#guard channelSummer.category == .D
#guard channelAllYear.category == .C

-- Art. 4(2) and (3): only Greece may list sea routes.
#guard (permittedListings true).contains .seaRoutes
#guard !(permittedListings false).contains .seaRoutes

/-! ## Art. 4(4): classes of passenger ships -/

#guard ShipClass.A.mayOperateIn .A
#guard ShipClass.B.mayOperateIn .C
#guard ShipClass.B.mayOperateIn .D
#guard !ShipClass.B.mayOperateIn .A
#guard !ShipClass.C.mayOperateIn .B
#guard !ShipClass.D.mayOperateIn .C
#guard voyagePermitted .B [.D, .C, .B, .C, .D]
#guard !voyagePermitted .C [.D, .C, .B]
#guard ShipClass.C.mayOperateOn coastalChannel
#guard !ShipClass.D.mayOperateOn coastalChannel
#guard ShipClass.D.mayOperateOn channelSummer
#guard !ShipClass.D.mayOperateOn channelAllYear

/-! ## Art. 2: definitions -/

/-- Art. 2(l): 96 % of 25 m is 24 m, more than the 23.5 m stem to rudder stock. -/
def hullA : LengthFacts := { waterlineLengthMm := 25000, stemToRudderStockMm := 23500 }
/-- Art. 2(l): 96 % of 24.8 m is 23.808 m; the stem to rudder stock length of 23.9 m prevails. -/
def hullB : LengthFacts := { waterlineLengthMm := 24800, stemToRudderStockMm := 23900 }
#guard hullA.length == 24000
#guard hullB.length == 23900
#guard hullB.length < minLengthMm

-- Art. 2(h): the new-ship cut-off.
#guard isNewShip ⟨1998, 7, 1⟩
#guard !isNewShip ⟨1998, 6, 30⟩
-- Art. 2(h)(ii): 1 % of 3 000 t is 30 t, so 40 t assembled suffices.
#guard similarStage true 40000 3000000
-- Art. 2(h)(ii): 1 % of 8 000 t is 80 t; 50 t is less, so 40 t does not suffice but 50 t does.
#guard !similarStage true 40000 8000000
#guard similarStage true 50000 8000000
#guard !similarStage false 50000 8000000

/-- Art. 2(k): crew of 20, 4 infants and 300 other persons: 300 passengers. -/
def sailingDay : PersonsOnBoard := { crewAndEmployed := 20, childrenUnderOne := 4, others := 300 }
#guard sailingDay.passengers == 300
#guard carriesPassengers sailingDay.passengers
#guard !carriesPassengers 12

/-- Art. 2(zc): a 1924 schooner is traditional; a 1972 ferry is not. -/
def schooner : TraditionalFacts :=
  { designYear := 1924, originalMaterials := true, traditionalOperation := true }
/-- Art. 2(zc): a ferry designed in 1972, too recent to be traditional. -/
def oldFerry : TraditionalFacts :=
  { designYear := 1972, originalMaterials := true, traditionalOperation := true }
#guard schooner.isTraditional
#guard !oldFerry.isTraditional

/-! ## Art. 3: scope -/

/-- Art. 3(1)(a): a 142 m ro-pax ferry on island routes. -/
def roPax : Vessel := { passengers := 1200, lengthMm := 142000, domesticAreas := [.B, .C, .D] }
/-- The same ferry under a third-country flag. -/
def roPaxForeign : Vessel := { roPax with memberStateFlag := false }
/-- Art. 3(1)(a): a 22 m ferry carrying 150 passengers. -/
def smallFerry : Vessel := { passengers := 150, lengthMm := 22000, domesticAreas := [.D] }
/-- Art. 3(1)(b): a 30 m catamaran at 35 knots, 350 passengers. -/
def fastCat : Vessel :=
  { passengers := 350, lengthMm := 30000, highSpeedCraft := true, domesticAreas := [.B, .C],
    displacementDm3 := 150000, maxSpeedDeciKnots := 350, steelOrEquivalent := false,
    hscOrDscStandards := true }
/-- Art. 2(g): a 23 m high-speed craft below 20 knots and 500 m3 in Area C: a passenger ship under 24 m. -/
def slowCraft : Vessel :=
  { passengers := 120, lengthMm := 23000, highSpeedCraft := true, domesticAreas := [.C],
    displacementDm3 := 80000, maxSpeedDeciKnots := 190, steelOrEquivalent := false,
    hscOrDscStandards := true }
/-- The same design at 26 m. -/
def slowCraftLong : Vessel := { slowCraft with lengthMm := 26000 }
/-- The same 23 m craft on a route crossing an Area A: no Art. 2(g) exception. -/
def slowCraftAreaA : Vessel := { slowCraft with domesticAreas := [.A, .B] }
/-- Art. 3(2)(a)(viii): a harbour bus operating only within the port area. -/
def harbourBus : Vessel := { passengers := 100, lengthMm := 25000, onlyPortAreas := true }
/-- Art. 3(2)(a)(ii): a 40 m tall ship with an auxiliary engine. -/
def tallShip : Vessel := { passengers := 80, lengthMm := 40000, propulsion := .sail }
/-- Art. 3(2)(a)(iv): a 30 m wooden excursion vessel, not built to HSC or DSC standards. -/
def woodenBoat : Vessel := { passengers := 60, lengthMm := 30000, steelOrEquivalent := false }
/-- Art. 3(2)(a)(x): a cruise ship tender. -/
def cruiseTender : Vessel := { passengers := 150, lengthMm := 26000, tender := true }
/-- Art. 3(2)(b)(iv): an offshore service craft at 25 knots. -/
def crewTransfer : Vessel :=
  { passengers := 40, lengthMm := 27000, highSpeedCraft := true, domesticAreas := [.A],
    maxSpeedDeciKnots := 250, offshoreService := true }
/-- Art. 3(2)(a)(vii): a private motor yacht with 14 guests. -/
def yacht : Vessel := { passengers := 14, lengthMm := 35000, engagedInTrade := false }
/-- The ro-pax ferry on an international voyage. -/
def roPaxInternational : Vessel := { roPax with domesticVoyage := false }
/-- Art. 2(e): a 12-passenger launch. -/
def launch : Vessel := { passengers := 12, lengthMm := 30000 }

#guard roPax.category == some .passengerShip
#guard roPax.inScope
#guard roPaxForeign.inScope
#guard mayEngageOnDomesticVoyages roPaxForeign true
#guard !mayEngageOnDomesticVoyages roPaxForeign false
#guard !smallFerry.inScope
#guard fastCat.category == some .highSpeedPassengerCraft
#guard fastCat.inScope
#guard slowCraft.category == some .passengerShip
#guard !slowCraft.inScope
#guard slowCraftLong.inScope
#guard slowCraftAreaA.category == some .highSpeedPassengerCraft
#guard slowCraftAreaA.inScope
#guard !harbourBus.inScope
#guard !tallShip.inScope
#guard !woodenBoat.inScope
#guard !cruiseTender.inScope
#guard !crewTransfer.inScope
#guard !yacht.inScope
#guard !roPaxInternational.inScope
#guard launch.category == none
#guard !launch.inScope

-- Art. 3(3): a landlocked State without ships in scope may derogate.
#guard mayDerogate false 0
#guard !mayDerogate false 1
#guard !mayDerogate true 0

-- Art. 5(2) and Art. 9(5).
#guard !mayWithhold true false
#guard mayWithhold true true
#guard mayWithhold false false

/-! ## Art. 6: safety requirements -/

#guard (requirements .A true 142000).contains .solasNewFull
#guard !(requirements .B true 50000).contains .solasNewFull
#guard (requirements .B true 50000).contains .minimumBowHeight
#guard (requirements .D true 30000).contains .loadLines
#guard !(requirements .D true 30000).contains .minimumBowHeight
#guard (requirements .C true 30000).contains .fullDeck
#guard (requirements .A false 120000).contains .solasExisting
#guard (requirements .C false 40000).contains .flagStateRules
#guard !(requirements .B false 40000).contains .flagStateRules
#guard needsPortStateAgreement .C false true true
#guard !needsPortStateAgreement .C true true true
#guard !needsPortStateAgreement .B false true true

/-- Art. 2(zh) and Art. 6(5): lengthening by a new midbody; sponsons fitted only for survivability. -/
def lengthening : Alteration := { altersDimensions := true }
/-- Art. 6(5): sponsons fitted solely to achieve a higher survivability standard. -/
def sponsons : Alteration := { altersDimensions := true, solelyHigherSurvivability := true }
/-- Art. 2(zh): routine maintenance, with none of the listed features. -/
def repaint : Alteration := {}
#guard lengthening.major
#guard !sponsons.major
#guard !repaint.major
#guard repairRequirements .A lengthening == [.solasNewFull, .annexIInterpretations, .directiveSpecific]
#guard repairRequirements .B sponsons == []

/-- Art. 6(4): a craft built in 2005 to the HSC Code. -/
def craft2005 : CraftHistory :=
  { built := ⟨2005, 3, 1⟩, keel := ⟨2004, 1, 10⟩, delivery := ⟨2005, 3, 1⟩, compliesHSC := true }
/-- Art. 6(4)(a): keel February 1998, delivered November 1998, DSC Code. -/
def craft1998 : CraftHistory :=
  { built := ⟨1998, 11, 15⟩, keel := ⟨1998, 2, 1⟩, delivery := ⟨1998, 11, 15⟩, compliesDSC := true }
/-- Art. 6(4)(a): the same craft delivered in January 1999. -/
def craft1998Late : CraftHistory := { craft1998 with delivery := ⟨1999, 1, 10⟩ }
/-- Art. 6(4)(b): a 1990 craft not meeting the HSC Code, in domestic service on 4 June 1998. -/
def craft1990 : CraftHistory :=
  { built := ⟨1990, 5, 1⟩, keel := ⟨1989, 6, 1⟩, delivery := ⟨1990, 5, 1⟩,
    compliesDSC := true, inDomesticOperation1998 := true }
/-- Art. 6(4)(b): the same craft, not in domestic service on 4 June 1998. -/
def craft1990Idle : CraftHistory := { craft1990 with inDomesticOperation1998 := false }
/-- Art. 6(4)(a): the 1990 craft after a major conversion in 2001, still fully DSC compliant. -/
def craft1990Rebuilt : CraftHistory := { craft1990 with majorRepair := some ⟨2001, 5, 1⟩ }
#guard craft2005.regime == .hscCode
#guard craft1998.regime == .dscCode
#guard craft1998Late.regime == .hscCode
#guard craft1990.regime == .dscCodeThatStateOnly
#guard craft1990Idle.regime == .barred
#guard craft1990Rebuilt.regime == .dscCode
#guard craftCertificates craft1998.regime == [.dscConstruction, .dscPermit]
#guard craftCertificates craft2005.regime == [.hscSafety, .hscPermit]

-- Art. 6(6): an aluminium ship built in 2010.
#guard !complianceRequired true ⟨2010, 5, 1⟩ ⟨2025, 12, 21⟩
#guard complianceRequired true ⟨2010, 5, 1⟩ ⟨2025, 12, 22⟩
#guard complianceRequired false ⟨2010, 5, 1⟩ ⟨2020, 1, 1⟩
#guard complianceRequired true ⟨2018, 5, 1⟩ ⟨2020, 1, 1⟩

/-- Art. 6(7): a Member State with 75 aluminium passenger ships, notified in November 2019. -/
def aluNew : AluminiumCase :=
  { fleetOn2017 := 75, shipClass := .C, built := ⟨2019, 4, 1⟩, onlyDomesticPorts := true,
    notified := some ⟨2019, 11, 30⟩ }
/-- Art. 6(7)(b): the same Member State, a ship built in 2005. -/
def aluOld : AluminiumCase := { aluNew with built := ⟨2005, 6, 1⟩ }
/-- Art. 6(7): a Member State with exactly 60 aluminium ships, not more than 60. -/
def aluSmallFleet : AluminiumCase := { aluNew with fleetOn2017 := 60 }
/-- Art. 6(7): notification after 21 December 2019. -/
def aluLateNotice : AluminiumCase := { aluNew with notified := some ⟨2020, 1, 15⟩ }
/-- Art. 6(7): a ship built on 20 December 2017 itself (Assumption 6). -/
def aluOnDate : AluminiumCase := { aluNew with built := ⟨2017, 12, 20⟩ }
/-- Art. 6(7): a Class A ship, outside the derogation. -/
def aluClassA : AluminiumCase := { aluNew with shipClass := .A }
/-- Art. 6(7): a ship not operating exclusively between ports of that Member State. -/
def aluAbroad : AluminiumCase := { aluNew with onlyDomesticPorts := false }
#guard aluNew.exempt ⟨2027, 12, 20⟩
#guard !aluNew.exempt ⟨2027, 12, 21⟩
#guard aluOld.exempt ⟨2029, 12, 20⟩
#guard !aluOld.exempt ⟨2029, 12, 21⟩
#guard !aluSmallFleet.exempt ⟨2020, 1, 1⟩
#guard !aluLateNotice.exempt ⟨2020, 1, 1⟩
#guard !aluOnDate.exempt ⟨2020, 1, 1⟩
#guard !aluClassA.exempt ⟨2020, 1, 1⟩
#guard !aluAbroad.exempt ⟨2020, 1, 1⟩

/-! ## Arts. 7 to 9 -/

#guard mustMeetDir2003_25 true .C ⟨2004, 10, 1⟩
#guard !mustMeetDir2003_25 true .C ⟨2004, 9, 30⟩
#guard mustMeetDir2003_25 true .B ⟨1985, 1, 1⟩
#guard !mustMeetDir2003_25 false .A ⟨2010, 1, 1⟩
#guard prmDuty ⟨2010, 1, 1⟩ == .safeAccess
#guard prmDuty ⟨1995, 1, 1⟩ == .guidelinesOnModification

#guard exemptionApplies [.daylightOnly, .restrictedYearPeriod] [.restrictedYearPeriod, .daylightOnly, .suitableWeather]
#guard !exemptionApplies [.daylightOnly] [.suitableWeather]
#guard commissionDecisionDeadline ⟨2026, 3, 10⟩ == ⟨2026, 9, 10⟩
#guard !measureMayBeAdopted ⟨2026, 3, 10⟩ (some ⟨2026, 8, 1⟩)
#guard measureMayBeAdopted ⟨2026, 3, 10⟩ (some ⟨2026, 10, 1⟩)
#guard measureMayBeAdopted ⟨2026, 3, 10⟩ none

/-! ## Arts. 10 and 10a -/

#guard objectionPeriodEnd ⟨2026, 1, 31⟩ false == ⟨2026, 3, 31⟩
#guard objectionPeriodEnd ⟨2026, 1, 31⟩ true == ⟨2026, 5, 31⟩
#guard art10_4Timely ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩
#guard !art10_4Timely ⟨2026, 1, 16⟩ ⟨2026, 4, 15⟩

/-! ## Arts. 12 and 13: surveys and certificates -/

#guard nextPeriodicalSurvey ⟨2026, 4, 15⟩ == ⟨2027, 4, 15⟩
#guard mayEnterService true
#guard !mayEnterService false
#guard Surveyor.recognisedOrganisation.permitted
#guard !Surveyor.other.permitted

/-- Art. 13(2): a certificate issued on 15 April 2026 for 12 months. -/
def cert : Certificate := { issued := ⟨2026, 4, 15⟩, expiry := ⟨2027, 4, 14⟩ }
/-- Art. 13(2): a certificate running beyond 12 months. -/
def certTooLong : Certificate := { issued := ⟨2026, 4, 15⟩, expiry := ⟨2027, 4, 16⟩ }
#guard cert.validPeriod
#guard !certTooLong.validPeriod
#guard cert.graceLimit == ⟨2027, 5, 14⟩
#guard cert.extensionLawful ⟨2027, 5, 14⟩
#guard !cert.extensionLawful ⟨2027, 5, 15⟩
#guard renewalStart cert true ⟨2027, 5, 10⟩ == ⟨2027, 4, 14⟩
#guard renewalStart cert false ⟨2027, 4, 10⟩ == ⟨2027, 4, 10⟩

/-! ## Final provisions -/

#guard entryIntoForceDate == ⟨2009, 7, 15⟩
#guard repealOf98_18 == ⟨2009, 7, 15⟩
#guard reviewDeadline == ⟨2026, 12, 22⟩

end EuLaw.Transport.PassengerShips.Tests
