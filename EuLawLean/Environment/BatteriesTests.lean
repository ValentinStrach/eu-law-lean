import EuLawLean.Environment.Batteries

/-! Tests for Regulation (EU) 2023/1542 on batteries, consolidated 02023R1542-20260813, with
Delegated Regulation (EU) 2026/1770. -/

namespace EuLaw.Environment.Batteries

open EuLaw.Time

-- Art. 96: dates.
#guard entryIntoForce == ⟨2023, 8, 17⟩
#guard appliesFrom .general == ⟨2024, 2, 18⟩
#guard appliesFrom .art11 == ⟨2027, 2, 18⟩
#guard appliesFrom .chapterVIII == ⟨2025, 8, 18⟩
#guard reg2026_1770InForce == ⟨2026, 11, 11⟩

-- Art. 3: categories of typical batteries.
-- An AA alkaline cell, 23 g.
def aaCell : Battery := ⟨true, 23, false, false, .none, false, false, 3, false⟩
-- A smartphone battery, 50 g, rechargeable.
def phone : Battery := ⟨true, 50, false, false, .none, false, true, 15, false⟩
-- An e-bike battery, 3 kg, sealed, 500 Wh.
def eBike : Battery := ⟨true, 3000, false, false, .lightVehicle, false, true, 500, false⟩
-- A 12 V car starter battery, 18 kg, not sealed.
def starter : Battery := ⟨false, 18000, false, false, .none, true, true, 840, false⟩
-- A passenger car traction battery, 450 kg, 75 kWh.
def carPack : Battery := ⟨true, 450000, false, false, .mno, false, true, 75000, false⟩
-- A motorcycle (category L) battery of 30 kg: EV, not LMT.
def motorbike : Battery := ⟨true, 30000, false, false, .lCategory, false, true, 9000, false⟩
-- A moped (category L) battery of 12 kg: LMT.
def moped : Battery := ⟨true, 12000, false, false, .lCategory, false, true, 2000, false⟩
-- A home storage system, 100 kg, 10 kWh.
def homeStorage : Battery := ⟨true, 100000, false, false, .none, false, true, 10000, false⟩
-- A 4 kg forklift tool battery designed for industrial use.
def toolPack : Battery := ⟨true, 4000, true, false, .none, false, true, 300, false⟩

#guard aaCell.categories == [.portable]
#guard phone.categories == [.portable]
#guard eBike.categories == [.lmt]
#guard starter.categories == [.sli]
#guard carPack.categories == [.ev]
#guard motorbike.categories == [.ev]
#guard moped.categories == [.lmt]
#guard homeStorage.categories == [.industrial]
#guard toolPack.categories == [.industrial]
-- A 26 kg sealed e-cargo-bike battery (not category L) is neither LMT nor EV: industrial.
#guard (Battery.categories ⟨true, 26000, false, false, .lightVehicle, false, true, 1500, false⟩)
  == [.industrial]
#guard isGeneralUse aaCell true (some .AA)
#guard !isGeneralUse phone true none
#guard inScope (some .military) false
#guard !inScope (some .military) true
#guard !inScope (some .space) false

-- Art. 3(1)(32) and (60).
#guard isRemanufacturing 9200 9500 9300 true true
#guard !isRemanufacturing 8900 9500 9300 true true
#guard !isRemanufacturing 9200 9500 9100 true true
#guard recyclingEfficiencyBp 700 1000 == 7000

-- Annex I: restrictions.
def clean : Composition := ⟨0, 0, 0, 0, 0, 0⟩
def portableCtx : Context := ⟨.portable, false, none⟩
def zincAirCtx : Context := ⟨.portable, true, none⟩
-- Mercury 6 ppm exceeds 0.0005 %.
#guard violations ⟨2025, 1, 1⟩ portableCtx { clean with mercuryPpm := 6 } == [.mercury]
#guard compliesAnnexI ⟨2025, 1, 1⟩ portableCtx { clean with mercuryPpm := 5 }
-- Cadmium 25 ppm in a portable battery; 25 ppm is fine in an industrial battery.
#guard violations ⟨2025, 1, 1⟩ portableCtx { clean with cadmiumPpm := 25 } == [.cadmiumPortable]
def industrialCtx : Context := ⟨.industrial, false, none⟩
#guard compliesAnnexI ⟨2025, 1, 1⟩ industrialCtx { clean with cadmiumPpm := 25 }
-- Lead 150 ppm: allowed on 17 August 2024, not on 18 August 2024.
#guard compliesAnnexI ⟨2024, 8, 17⟩ portableCtx { clean with leadPpm := 150 }
#guard violations ⟨2024, 8, 18⟩ portableCtx { clean with leadPpm := 150 } == [.leadPortable]
-- Zinc-air button cells: exempt until 18 August 2028.
#guard compliesAnnexI ⟨2028, 8, 17⟩ zincAirCtx { clean with leadPpm := 150 }
#guard !compliesAnnexI ⟨2028, 8, 18⟩ zincAirCtx { clean with leadPpm := 150 }
-- Vehicle points from 13 August 2026.
def car2025 : Vehicle := ⟨⟨2025, 3, 1⟩, ⟨2025, 6, 1⟩, false, true, .other⟩
def car2020 : Vehicle := { car2025 with typeApproved := ⟨2020, 3, 1⟩ }
def car2010lv : Vehicle := { car2025 with typeApproved := ⟨2010, 3, 1⟩, highVoltage := false }
def evIn (v : Vehicle) : Context := ⟨.ev, false, some v⟩
def leaded : Composition := { clean with leadHomPpm := 2000 }
#guard compliesAnnexI ⟨2026, 8, 12⟩ (evIn car2025) leaded
#guard violations ⟨2026, 8, 13⟩ (evIn car2025) leaded == [.leadEV]
-- High voltage battery, vehicle approved in 2020: after 1 January 2019, so restricted.
#guard violations ⟨2026, 9, 1⟩ (evIn car2020) leaded == [.leadEV]
-- Low voltage EV battery in a vehicle approved in 2010: exempt under point 3(6)(b).
#guard compliesAnnexI ⟨2026, 9, 1⟩ (evIn car2010lv) leaded
-- SLI: 12 V applications are exempt; other applications in new types are not.
def sliIn (a : SLIApplication) : Context :=
  ⟨.sli, false, some { car2025 with sliApplication := a }⟩
#guard compliesAnnexI ⟨2026, 9, 1⟩ (sliIn .v12) { clean with leadHomPpm := 600000 }
#guard violations ⟨2026, 9, 1⟩ (sliIn .other) { clean with leadHomPpm := 600000 } == [.leadSLI]
-- Cadmium: EV spare part for a vehicle placed on the market in 2005 is exempt.
def oldSpare : Vehicle := ⟨⟨2004, 1, 1⟩, ⟨2005, 1, 1⟩, true, false, .other⟩
#guard compliesAnnexI ⟨2026, 9, 1⟩ (evIn oldSpare) { clean with cadmiumHomPpm := 150000 }
#guard violations ⟨2026, 9, 1⟩ (evIn car2025) { clean with cadmiumHomPpm := 150000 }
  == [.cadmiumVehicle]
-- Portable battery in a car: point 3(1) until 12 August 2026, then points 3(3) and 3(4).
def portableInCar : Context := ⟨.portable, false, some car2025⟩
def portableInOldCar : Context := ⟨.portable, false, some car2010lv⟩
#guard violations ⟨2026, 8, 12⟩ portableInCar { clean with leadPpm := 150 } == [.leadPortable]
#guard compliesAnnexI ⟨2026, 8, 13⟩ portableInCar { clean with leadPpm := 150 }
#guard violations ⟨2026, 8, 13⟩ portableInCar leaded == [.leadPortableVehicle]
#guard compliesAnnexI ⟨2026, 8, 13⟩ portableInOldCar leaded
-- Hexavalent chromium in any vehicle battery.
def chromed : Composition := { clean with chromiumVIHomPpm := 1001 }
#guard violations ⟨2026, 9, 1⟩ (sliIn .v12) chromed == [.chromiumVI]

-- Art. 7: carbon footprint dates.
#guard cfGroup carPack == some .ev
#guard cfGroup homeStorage == some .industrial
#guard cfGroup eBike == some .lmt
#guard cfGroup phone == none
-- Declaration for EV batteries: acts in force on 1 March 2025 give 1 March 2026.
#guard cfFrom .declaration .ev (some ⟨2025, 3, 1⟩) (some ⟨2025, 1, 1⟩) == some ⟨2026, 3, 1⟩
-- Acts in force early: the fixed date of 18 February 2025 prevails.
#guard cfFrom .declaration .ev (some ⟨2023, 1, 1⟩) (some ⟨2023, 1, 1⟩) == some ⟨2025, 2, 18⟩
-- No delegated act yet: not applicable.
#guard cfFrom .declaration .ev none (some ⟨2025, 1, 1⟩) == none
#guard cfFrom .maxThreshold .lmt (some ⟨2026, 1, 1⟩) none == some ⟨2031, 8, 18⟩
#guard !cfApplies .declaration carPack true (some ⟨2023, 1, 1⟩) (some ⟨2023, 1, 1⟩) ⟨2027, 1, 1⟩
#guard cfApplies .declaration carPack false (some ⟨2023, 1, 1⟩) (some ⟨2023, 1, 1⟩) ⟨2027, 1, 1⟩

-- Art. 8: recycled content.
#guard minRecycledShareBp ⟨2031, 8, 17⟩ carPack .cobalt == 0
#guard minRecycledShareBp ⟨2031, 8, 18⟩ carPack .cobalt == 1600
#guard minRecycledShareBp ⟨2036, 8, 18⟩ carPack .nickel == 1500
#guard minRecycledShareBp ⟨2031, 8, 18⟩ starter .lead == 8500
#guard minRecycledShareBp ⟨2035, 1, 1⟩ eBike .lithium == 0
#guard minRecycledShareBp ⟨2036, 8, 18⟩ eBike .lithium == 1200
#guard minRecycledShareBp ⟨2040, 1, 1⟩ phone .cobalt == 0
-- A 1.5 kWh industrial battery is outside Art. 8.
#guard minRecycledShareBp ⟨2040, 1, 1⟩ { homeStorage with capacityWh := 1500 } .cobalt == 0
def nmcShares : Material → Nat
  | .cobalt => 1700 | .lead => 0 | .lithium => 700 | .nickel => 650
def nmcContains : Material → Bool
  | .lead => false | _ => true
#guard recycledContentCompliant ⟨2032, 1, 1⟩ carPack false nmcContains nmcShares
#guard !recycledContentCompliant ⟨2037, 1, 1⟩ carPack false nmcContains nmcShares
#guard recycledContentCompliant ⟨2037, 1, 1⟩ carPack true nmcContains nmcShares
#guard recycledDocumentationFrom carPack (some ⟨2026, 9, 1⟩) == some ⟨2028, 9, 1⟩
#guard recycledDocumentationFrom carPack (some ⟨2026, 1, 1⟩) == some ⟨2028, 8, 18⟩
#guard recycledDocumentationFrom eBike none == some ⟨2033, 8, 18⟩

-- Art. 11: removability.
def plainPhone : PortableProduct := ⟨none, false, false⟩
def goodDesign : PortableDesign := ⟨[.commercialTool], true, true, true, false⟩
def gluedDesign : PortableDesign := ⟨[.solvent, .proprietaryTool], true, true, true, false⟩
#guard portableDuty ⟨2027, 2, 17⟩ plainPhone == .notYetApplicable
#guard portableDuty ⟨2027, 2, 18⟩ plainPhone == .endUser
#guard portableCompliant ⟨2027, 3, 1⟩ plainPhone goodDesign
#guard !portableCompliant ⟨2027, 3, 1⟩ plainPhone gluedDesign
#guard portableCompliant ⟨2027, 2, 17⟩ plainPhone gluedDesign
-- A specialised tool shipped with the phone is acceptable.
#guard readilyRemovable [.specialisedToolSuppliedFree, .commercialTool]
#guard !readilyRemovable [.specialisedTool]
-- A small smartwatch where the derogation is needed for safety: professionals only.
def watch : PortableProduct := ⟨some .wearableSmall, true, false⟩
#guard portableDuty ⟨2027, 3, 1⟩ watch == .professional
#guard portableCompliant ⟨2027, 3, 1⟩ watch gluedDesign
-- Without the safety need, the derogation does not apply.
#guard portableDuty ⟨2027, 3, 1⟩ { watch with safetyRequired := false } == .endUser
-- Electric toy: derogation until 31 July 2030.
def toy : PortableProduct := ⟨some .electricToy, true, false⟩
#guard portableDuty ⟨2030, 7, 31⟩ toy == .professional
#guard portableDuty ⟨2030, 8, 1⟩ toy == .endUser
-- IVD device: no safety finding needed.
#guard portableDuty ⟨2027, 3, 1⟩ ⟨some .ivd, false, false⟩ == .professional
-- Art. 11(3): a continuity exemption still forbids software locks.
#guard portableDuty ⟨2027, 3, 1⟩ ⟨none, false, true⟩ == .exempt
def lockedDesign : PortableDesign := { gluedDesign with softwareLock := true }
#guard !portableCompliant ⟨2027, 3, 1⟩ ⟨none, false, true⟩ lockedDesign
#guard lmtCompliant ⟨2027, 3, 1⟩ true true true false
#guard !lmtCompliant ⟨2027, 3, 1⟩ true false true false
#guard sparePartsUntil ⟨2028, 6, 30⟩ == ⟨2033, 6, 30⟩

-- Art. 13.
#guard labelFrom (some ⟨2025, 9, 1⟩) == some ⟨2027, 3, 1⟩
#guard labelFrom (some ⟨2024, 1, 1⟩) == some ⟨2026, 8, 18⟩

-- Art. 77: passport.
#guard !passportRequired ⟨2027, 2, 17⟩ carPack
#guard passportRequired ⟨2027, 2, 18⟩ carPack
#guard passportRequired ⟨2027, 3, 1⟩ eBike
#guard passportRequired ⟨2027, 3, 1⟩ homeStorage
#guard !passportRequired ⟨2027, 3, 1⟩ { homeStorage with capacityWh := 2000 }
#guard !passportRequired ⟨2027, 3, 1⟩ starter
#guard !passportRequired ⟨2027, 3, 1⟩ phone
#guard passportHolder .waste == some .producerOrPRO
#guard passportHolder .recycled == none

-- Arts. 47 and 48: due diligence.
def bigCo : Operator := ⟨50000000000, none⟩
def smallCo : Operator := ⟨1000000000, none⟩
def smallInGroup : Operator := ⟨1000000000, some 9000000000⟩
#guard dueDiligenceStart == ⟨2027, 8, 18⟩
#guard !dueDiligenceApplies ⟨2027, 8, 17⟩ bigCo false
#guard dueDiligenceApplies ⟨2027, 8, 18⟩ bigCo false
#guard !dueDiligenceApplies ⟨2028, 1, 1⟩ smallCo false
#guard dueDiligenceApplies ⟨2028, 1, 1⟩ smallInGroup false
#guard !dueDiligenceApplies ⟨2028, 1, 1⟩ bigCo true
#guard ddRecordsUntil ⟨2030, 5, 31⟩ == ⟨2040, 5, 31⟩
#guard !dueDiligenceCompliant ⟨2028, 1, 1⟩ bigCo false ⟨true, true, true, false, true⟩
#guard dueDiligenceCompliant ⟨2028, 1, 1⟩ smallCo false ⟨false, false, false, false, false⟩

-- Arts. 3(1)(47) and 56.
#guard isProducer .ownBrand true
#guard !isProducer .ownBrand false
#guard isProducer .distanceSales false
#guard needsEprRepresentative .distanceSales false
#guard !needsEprRepresentative .firstSupply true
#guard eprCosts.length == 4
#guard !costSharingCovers .compositionalSurvey

-- Arts. 59(3), 60(3), Annex XI: collection.
#guard collectionTargetBp .portable 2022 == 0
#guard collectionTargetBp .portable 2023 == 4500
#guard collectionTargetBp .portable 2027 == 6300
#guard collectionTargetBp .portable 2031 == 7300
#guard collectionTargetBp .lmt 2028 == 5100
#guard collectionTargetBp .lmt 2031 == 6100
-- Sales 200, 220, 240 t; 140 t collected: 3 * 140 / 660 = 63.63 %.
#guard collectionRateBp 140 200 220 240 == 6363
#guard collectionTargetMet .portable 2027 140 200 220 240
#guard !collectionTargetMet .portable 2030 140 200 220 240
#guard collectionRateBp 10 0 0 0 == 0

-- Annex XII Parts B and C.
#guard efficiencyTargetBp ⟨2025, 12, 30⟩ .lithium == 0
#guard efficiencyTargetBp ⟨2025, 12, 31⟩ .lithium == 6500
#guard efficiencyTargetBp ⟨2031, 1, 1⟩ .leadAcid == 8000
#guard efficiencyTargetBp ⟨2031, 1, 1⟩ .nickelCadmium == 8000
#guard efficiencyTargetBp ⟨2031, 1, 1⟩ .other == 5000
#guard recoveryTargetBp ⟨2027, 12, 31⟩ .lithium == 5000
#guard recoveryTargetBp ⟨2031, 12, 31⟩ .lithium == 8000
#guard recoveryTargetBp ⟨2031, 12, 31⟩ .copper == 9500
#guard recyclerCompliant ⟨2028, 6, 1⟩ true .lithium 6600 [(.cobalt, 9100), (.lithium, 5200)]
#guard !recyclerCompliant ⟨2032, 6, 1⟩ true .lithium 7100 [(.cobalt, 9600), (.lithium, 5200)]

#guard !recyclerCompliant ⟨2028, 6, 1⟩ false .lithium 6600 []

end EuLaw.Environment.Batteries
