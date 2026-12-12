import EuLawLean.InternalMarket.RecreationalCraft

/-!
# Directive 2013/53/EU (recreational craft): tests

Realistic cases run through `EuLaw.InternalMarket.RecreationalCraft`: yachts, motor cruisers,
jet skis and dinghies under Arts. 2 and 3, design categories, the modules of Arts. 20 to 22,
exhaust limits of Tables 1 to 3 of Part B of Annex I, noise limits of Part C, the
post-construction assessment and the transitional periods.
-/

namespace EuLaw.InternalMarket.RecreationalCraftTests

open EuLaw.Time EuLaw.InternalMarket.RecreationalCraft

/-! ## Scope and definitions (Arts. 2 and 3) -/

-- Art. 3(2): a 9,5 m sailing yacht is a recreational craft.
def yacht : Hull := { lengthCm := 950 }
#guard yacht.isRecreationalCraft && yacht.isWatercraft
-- Art. 3(3): a 3,2 m jet ski ridden astride is a personal watercraft.
def jetSki : Hull := { lengthCm := 320, waterJetPrimary := true, operatedOnHull := true }
#guard jetSki.isPersonalWatercraft && !jetSki.isRecreationalCraft
-- Art. 3(2), (3): a 4,5 m jet boat is too long to be a personal watercraft; it is a
-- recreational craft.
def jetBoat : Hull := { lengthCm := 450, waterJetPrimary := true, operatedOnHull := true }
#guard !jetBoat.isPersonalWatercraft && jetBoat.isRecreationalCraft
-- Art. 3(2): a 30 m superyacht and a 2 m dinghy are outside.
#guard !({ lengthCm := 3000 } : Hull).isWatercraft
#guard !({ lengthCm := 200 } : Hull).isWatercraft
-- Art. 3(2): exactly 24 m is still a recreational craft.
#guard ({ lengthCm := 2400 } : Hull).isRecreationalCraft
-- Art. 3(2): a water taxi not intended for sports and leisure is not a recreational craft.
#guard !({ lengthCm := 900, sportsAndLeisure := false } : Hull).isWatercraft

-- Art. 2(2)(a)(ii): a sea kayak is outside Part A.
#guard !({ exclusion := some .humanPowered } : ScopeFacts).partA
-- Art. 2(2)(a)(viii), (b)(i), (c)(i): a crewed passenger boat is outside Parts A, B and C.
def passengerBoat : ScopeFacts := { exclusion := some .commercialPassenger }
#guard !passengerBoat.partA && !passengerBoat.partB && !passengerBoat.partC
-- Art. 2(2)(a)(xii): a steam launch is outside Part A only.
#guard ({ exclusion := some .steam } : ScopeFacts).partC
-- Art. 2(2)(b)(iii): an own-built engine escapes Part B.
#guard !({ ownUseEngine := true } : ScopeFacts).partB

-- Art. 2(2)(a)(vii): a boat built for own use put into service on 1 June 2020 and sold on
-- 15 March 2024 loses the exclusion; sold on 15 March 2026 it keeps it.
#guard !ownUseKeepsExclusion ⟨2020, 6, 1⟩ (some ⟨2024, 3, 15⟩)
#guard ownUseKeepsExclusion ⟨2020, 6, 1⟩ (some ⟨2026, 3, 15⟩)
#guard ownUseKeepsExclusion ⟨2020, 6, 1⟩ none

-- Art. 3(6): re-tuning a 100 kW outboard to 112 kW is not a major modification, to 120 kW it is.
#guard !majorEngineModification false 1000 1120
#guard majorEngineModification false 1000 1200
-- Art. 3(7): repowering a sailing yacht with an electric pod changes the means of propulsion.
#guard majorCraftConversion true false false

/-! ## Free movement (Arts. 5 and 6) -/

-- Art. 6(4)(b): a stage IIIA tractor-derived diesel installed in a cruiser, adapted and declared.
#guard ({ basis := .nrmm .IIIA, adapted := true, adapterDeclared := true } :
  EngineMarketing).protected
-- Art. 6(4)(b): stage II is not enough.
#guard !({ basis := .nrmm .other } : EngineMarketing).protected
-- Art. 5: a speed limit on a lake that requires no modification of boats.
#guard navigationRuleAllowed true false true true
-- Art. 6(5): a prototype at a boat show needs the visible sign.
#guard !mayShowAtFair false false && mayShowAtFair false true

/-! ## Economic operators (Arts. 8, 11 to 13) -/

-- Art. 11: an importer selling Asian-built boats under its own brand is the manufacturer.
#guard effectiveRole .importer true false == .manufacturer
-- Art. 7(3): documents of a boat placed on 1 March 2016 are kept until 1 March 2026.
#guard retentionEnd ⟨2016, 3, 1⟩ == ⟨2026, 3, 1⟩
-- Art. 13(2): a private importer identifies its supplier only.
#guard mustIdentify true .supplier && !mustIdentify true .customer
-- Art. 12: a private importer of a US-built boat whose manufacturer did nothing.
#guard !privateImporterMayPutIntoService false true true true false
#guard privateImporterMayPutIntoService false true true true true
-- Art. 8: the minimum mandate.
#guard mandateValid true [.keepDocuments, .provideInformation, .cooperate]

/-! ## Declarations and CE marking (Arts. 15 to 18) -/

-- Art. 15(5): a bare hull sold for completion carries the Annex III declaration, no CE marking.
#guard ProductKind.partlyCompletedWatercraft.declaration == .annexIII
#guard !ProductKind.partlyCompletedWatercraft.ceMarking
-- Art. 18(1): on a boat the CE marking goes on the builder's plate, not on the hull.
#guard cePlacementOk .watercraft true .buildersPlate && !cePlacementOk .watercraft true .onProduct
-- Art. 18(1): a small fuel hose fitting may carry it on packaging and documents.
#guard cePlacementOk .component false .packagingAndDocuments
#guard !cePlacementOk .component true .packagingAndDocuments
-- Art. 18(3): Module H production, notified body number follows the marking.
#guard ({ notifiedBodyInProduction := true, nbNumberFollows := true } : CEFacts).ok .watercraft true
#guard !({ notifiedBodyInProduction := true } : CEFacts).ok .watercraft true
-- Art. 18(3), Annex V point 4.1: a private importer affixes it after the assessment only.
#guard Person.mayAffixCE .privateImporter true && !Person.mayAffixCE .privateImporter false
-- Art. 15(3): a distributor cannot draw up the declaration.
#guard !Person.mayDeclare (.role .distributor)

/-! ## Annex I Part A -/

-- Annex I Part A point 1: a coastal cruiser for Beaufort 7 and 3 m waves needs category B.
#guard requiredCategory 7 300 == .B
-- An ocean passage with Beaufort 9 needs category A.
#guard requiredCategory 9 300 == .A
-- A lake boat for Beaufort 3 and 20 cm waves can be category D.
#guard requiredCategory 3 20 == .D
-- Sheltered coastal waters, Beaufort 5 and 1,5 m: category C.
#guard requiredCategory 5 150 == .C
#guard DesignCategory.C.covers 6 200 && !DesignCategory.C.covers 6 201
-- Annex I Part A point 3.7: an 8 m category C motor boat needs a life raft stowage point.
#guard lifeRaftStowage .C 800 && lifeRaftStowage .A 500
-- Annex I Part A point 3.3: a 4,5 m open boat that can swamp needs flotation.
#guard swampedFlotationRequired 450 true && !swampedFlotationRequired 650 true
-- Annex I Part A point 5.1.4: a 2,5 kW outboard with 400 N thrust needs no device.
#guard !startInGearDeviceRequired 400 false && startInGearDeviceRequired 900 false

-- Annex I Part A point 2.1: an identification number.
def cin : CIN :=
  { countryCode := "FR", manufacturerCode := "BEN", serial := "12345", month := 3,
    year := 2025, modelYear := 2026 }
#guard cin.complete
-- Annex V point 3: after a post-construction assessment in Germany on 10 May 2026.
#guard (pcaCIN "DE" "PCA7" "0042" ⟨2026, 5, 10⟩).complete
#guard (pcaCIN "DE" "PCA7" "0042" ⟨2026, 5, 10⟩).month == 5
-- Annex I Part A point 2.2: a complete plate; after assessment it needs the words.
def plate : BuildersPlate := { category := some .B, maxLoadKg := some 900, persons := some 8 }
#guard plate.ok false && !plate.ok true
#guard ({ plate with notifiedBodyContact := true, pcaWords := true } : BuildersPlate).ok true

/-! ## Exhaust emissions (Annex I Part B) -/

-- Table 3: a 150 kW petrol inboard, CO 60 g and HC + NOx 4,5 g/kWh.
def inboard150 : Engine := { installation := .sternDriveOrInboard, powerHW := 1500 }
#guard exhaustCompliant inboard150 ⟨60000, 1500, 3000, 0⟩ == some true
#guard exhaustCompliant inboard150 ⟨80000, 1500, 3000, 0⟩ == some false
-- Table 3: a 400 kW petrol inboard may emit 350 g CO and 16 g HC + NOx.
#guard exhaustCompliant { inboard150 with powerHW := 4000 } ⟨300000, 5000, 10000, 0⟩ == some true
-- Table 3: a 100 kW outboard, limits 300 g CO and about 16,49 g HC + NOx.
def outboard100 : Engine := { powerHW := 1000 }
#guard exhaustCompliant outboard100 ⟨250000, 6000, 10400, 0⟩ == some true
#guard exhaustCompliant outboard100 ⟨250000, 6000, 10600, 0⟩ == some false
-- Table 3: a 20 kW outboard, limits 400 g CO and about 19,07 g HC + NOx.
def outboard20 : Engine := { powerHW := 200 }
#guard exhaustCompliant outboard20 ⟨390000, 9000, 10000, 0⟩ == some true
#guard exhaustCompliant outboard20 ⟨390000, 9000, 10200, 0⟩ == some false
#guard exhaustCompliant outboard20 ⟨410000, 9000, 9000, 0⟩ == some false
-- Table 3: a 2,5 kW outboard may emit 30 g HC + NOx and 487,5 g CO.
#guard exhaustCompliant { powerHW := 25 } ⟨487500, 10000, 20000, 0⟩ == some true
-- Table 2: a 200 kW diesel with 1,5 L per cylinder: PT 0,12 and HC + NOx 5,8.
def diesel200 : Engine :=
  { ignition := .compression, installation := .sternDriveOrInboard, powerHW := 2000,
    sweptCm3 := 1500 }
#guard exhaustCompliant diesel200 ⟨2000, 500, 5000, 110⟩ == some true
#guard exhaustCompliant diesel200 ⟨2000, 500, 5000, 130⟩ == some false
#guard exhaustCompliant diesel200 ⟨6000, 500, 5000, 110⟩ == some false
-- Tables 1 and 2: a 30 kW diesel with 0,5 L per cylinder: HC about 1,865 g, NOx 9,8, PT 1,0.
def diesel30 : Engine :=
  { ignition := .compression, installation := .sternDriveOrInboard, powerHW := 300,
    sweptCm3 := 500 }
#guard exhaustCompliant diesel30 ⟨4000, 1800, 9000, 800⟩ == some true
#guard exhaustCompliant diesel30 ⟨4000, 1900, 9000, 800⟩ == some false
-- Table 2: a 4 000 kW engine is outside the table.
#guard exhaustCompliant { diesel200 with powerHW := 40000 } ⟨0, 0, 0, 0⟩ == none

-- Art. 55(2), Table 1: a 10 kW two-stroke outboard of an SME placed in 2019, CO limit 210 g and
-- HC limit about 47,8 g.
def smeOutboard : Engine := { stroke := .two, powerHW := 100 }
#guard smeOutboardProtected smeOutboard true ⟨2019, 6, 1⟩ ⟨200000, 45000, 5000, 0⟩
#guard !smeOutboardProtected smeOutboard true ⟨2020, 1, 18⟩ ⟨200000, 45000, 5000, 0⟩
#guard !smeOutboardProtected smeOutboard false ⟨2019, 6, 1⟩ ⟨200000, 45000, 5000, 0⟩

-- Part B Section 3: normal life of a 400 kW petrol inboard is 150 hours or 3 years.
#guard normalLife { inboard150 with powerHW := 4000 } == (150, 3)
#guard withinNormalLife outboard100 300 9 && !withinNormalLife outboard100 360 2
-- Part B point 1.1: an adapted engine needs the adapter's details.
#guard !({} : EngineMarking).ok true && ({ adapter := true } : EngineMarking).ok true

/-! ## Noise emissions (Annex I Part C) -/

-- Point 1.1: an 8 kW outboard at 66 dB; a 30 kW outboard at 73 dB fails.
#guard noiseCompliant .outboardEngine 80 false (some 660) none
#guard !noiseCompliant .outboardEngine 300 false (some 730) none
-- Point 1.1: twin 200 kW inboards measured at 77 dB pass with the 3 dB allowance.
#guard noiseCompliant .craftInboardNoIntegral 2000 true (some 770) none
#guard !noiseCompliant .craftInboardNoIntegral 2000 false (some 770) none
-- Points 1.2, 1.3: a displacement cruiser, 7 m waterline, 8 knots (4,12 m/s), 60 kW, 4 t.
#guard noiseCompliant .craftInboardNoIntegral 600 false none (some (4116, 7000, 600, 4000, true))
-- The same hull pushed to 30 knots fails the Froude criterion.
#guard !noiseCompliant .craftInboardNoIntegral 600 false none (some (15433, 7000, 600, 4000, true))
-- Point 1.2: twin 30 kW engines on a 1 t hull: ratio 60 on total power (30 on one engine) fails.
#guard !noiseCompliant .craftInboardNoIntegral 300 true none (some (4116, 7000, 600, 1000, true))
#guard noiseCompliant .craftInboardNoIntegral 300 true none (some (4116, 7000, 300, 1000, true))

/-! ## Conformity assessment (Arts. 19 to 24) -/

-- Art. 20(1)(a)(i): a 10 m category B yacht may use Module A1 but not A.
#guard Module.A1 ∈ designModules (.craft .B 1000 true)
#guard Module.A ∉ designModules (.craft .B 1000 true)
-- Art. 20(1)(a)(ii): a 15 m category A yacht cannot use A1.
#guard Module.A1 ∉ designModules (.craft .A 1500 true)
-- Art. 20(1)(c): a 5 m category D lake boat may use Module A.
#guard Module.A ∈ designModules (.craft .D 500 false)
-- Art. 20(2), (3): a jet ski may use Module A, a steering system may not.
#guard Module.A ∈ designModules .personalWatercraft && Module.A ∉ designModules .component
-- Art. 21: an engine tested without the harmonised standard: B + C1 or G.
#guard exhaustModules false == [.BC1, .G]
-- Art. 22(1)(c): Froude route with Module A for an inboard cruiser, not for an outboard engine.
#guard Module.A ∈ noiseModules .craftInboardNoIntegral .froude
#guard noiseModules .outboardEngine .froude == []
-- Art. 19(2), (3): a private importer of an unassessed boat and a converter use Annex V.
#guard procedure (.privateImporter false) == .postConstruction
#guard procedure .modifierOrConverter == .postConstruction
#guard procedure .manufacturer == .modules
-- Art. 23, Annex V: a complete post-construction assessment of a watercraft.
#guard ({} : PCAFacts).complete true && !({ cinAndPlate := false } : PCAFacts).complete true
#guard pcaRetentionEnd ⟨2026, 5, 10⟩ == ⟨2036, 5, 10⟩
-- Art. 24(3): no accredited in-house body under A1.
#guard !inHouseBodyAllowed .A1

/-! ## Formal non-compliance (Art. 46) and transitional period (Art. 55) -/

-- Art. 46(1)(b), (2): a boat without CE marking imported privately, non-compliance persisting.
#guard art46Response { ceAffixed := false } true true == .restrictUse
#guard art46Response { ceAffixed := false } true false == .restrictMarket
#guard art46Response { ceAffixed := false } false false == .requireEnd
#guard art46Response {} true true == .none
-- Art. 55(1): a 94/25/EC boat placed in December 2016 may still be sold.
#guard mayNotBeImpeded ⟨2016, 12, 1⟩ false true
#guard !mayNotBeImpeded ⟨2017, 3, 1⟩ false true
-- Art. 51: the second questionnaire is due on 18 January 2026.
#guard questionnaireDue 1 == ⟨2026, 1, 18⟩ && reportDue 1 == ⟨2027, 1, 18⟩

end EuLaw.InternalMarket.RecreationalCraftTests
