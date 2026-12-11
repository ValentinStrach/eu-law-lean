import EuLawLean.Fisheries.TechnicalMeasures

/-!
# Tests for Regulation (EU) 2019/1241 (technical measures)

Realistic cases for `EuLaw.Fisheries.TechnicalMeasures`.
-/

namespace EuLaw.Fisheries.TechnicalMeasures.Tests

open EuLaw.Time EuLaw.Fisheries.TechnicalMeasures

-- Fixtures
def dutchBeamTrawler2020 : Operation := { purpose := .commercial, waters := .northSea, date := ⟨2020, 3, 2⟩ }
def dutchBeamTrawler2022 : Operation := { dutchBeamTrawler2020 with date := ⟨2022, 3, 2⟩ }
def lastDay : Operation := { dutchBeamTrawler2020 with date := ⟨2021, 6, 30⟩ }
def firstDayBanned : Operation := { dutchBeamTrawler2020 with date := ⟨2021, 7, 1⟩ }
def baltic2020 : Operation := { dutchBeamTrawler2020 with waters := .balticSea }
def medDiver : Operation := { purpose := .recreational, waters := .mediterranean, date := ⟨2026, 8, 1⟩ }
def highSeas : Operation := { purpose := .commercial, waters := .outsideUnion, date := ⟨2026, 5, 1⟩ }
def highSeasRfmo : Operation := { highSeas with otherRulesOtherwise := true }
def researchCruise : Operation := { purpose := .scientific, exemptionConditions := true, waters := .northSea, date := ⟨2026, 4, 1⟩ }

-- 12 m beam: at most 15 kW per beam (12 x 1.25); 15 V
def pulseOk : PulseTrawlUse := { inArea := true, fleetShareBp := 450, beamLengthCm := 1200, maxPowerW := 15000, voltageMv := 15000, recordedTows := 100, tamperProof := true, ticklerChains := false, newLicence := false }
def pulseTooStrong : PulseTrawlUse := { pulseOk with maxPowerW := 15001 }
def pulseHighVoltage : PulseTrawlUse := { pulseOk with voltageMv := 16000 }
def pulseFleetCap : PulseTrawlUse := { pulseOk with fleetShareBp := 501 }
def pulseTickler : PulseTrawlUse := { pulseOk with ticklerChains := true }

def speargunDay : Projectile := { killsCagedTuna := false, spearOrSpearGun := true, recreational := true, aqualung := false, daylight := true }
def speargunNight : Projectile := { speargunDay with daylight := false }
def speargunScuba : Projectile := { speargunDay with aqualung := true }
def tunaFarm : Projectile := { killsCagedTuna := true, spearOrSpearGun := false, recreational := false, aqualung := false, daylight := false }
def harpoonCommercial : Projectile := { speargunDay with recreational := false }

-- Art. 7(1)(a) and (c): poison and explosives banned in every Union zone
#guard methodAllowed dutchBeamTrawler2022 pulseOk .explosives == false
#guard methodAllowed medDiver pulseOk .toxicSubstances == false
#guard methodAllowed { medDiver with waters := .blackSea } pulseOk .percussive == false
#guard methodAllowed { medDiver with waters := .outermost } pulseOk .stAndrewsCross == false
#guard methodAllowed baltic2020 pulseOk .electricCurrent == false
#guard methodAllowed dutchBeamTrawler2022 pulseOk .other == true

-- Annex V Part D: pulse trawl until 30 June 2021 only
#guard methodAllowed dutchBeamTrawler2020 pulseOk .electricPulseTrawl == true
#guard methodAllowed lastDay pulseOk .electricPulseTrawl == true
#guard methodAllowed firstDayBanned pulseOk .electricPulseTrawl == false
#guard methodAllowed dutchBeamTrawler2022 pulseOk .electricPulseTrawl == false
#guard methodAllowed baltic2020 pulseOk .electricPulseTrawl == false
#guard methodAllowed dutchBeamTrawler2020 pulseTooStrong .electricPulseTrawl == false
#guard methodAllowed dutchBeamTrawler2020 pulseHighVoltage .electricPulseTrawl == false
#guard methodAllowed dutchBeamTrawler2020 pulseFleetCap .electricPulseTrawl == false
#guard methodAllowed dutchBeamTrawler2020 pulseTickler .electricPulseTrawl == false
#guard methodAllowed dutchBeamTrawler2020 { pulseOk with inArea := false } .electricPulseTrawl == false

-- Art. 7(1)(g): projectiles
#guard methodAllowed medDiver pulseOk (.projectile speargunDay) == true
#guard methodAllowed medDiver pulseOk (.projectile speargunNight) == false
#guard methodAllowed medDiver pulseOk (.projectile speargunScuba) == false
#guard methodAllowed { medDiver with purpose := .commercial } pulseOk (.projectile tunaFarm) == true
#guard methodAllowed { medDiver with purpose := .commercial } pulseOk (.projectile harpoonCommercial) == false

-- Art. 7(2): high seas, unless specific rules provide otherwise
#guard methodAllowed highSeas pulseOk .explosives == false
#guard methodAllowed highSeasRfmo pulseOk .explosives == true
-- Art. 25: research with the conditions met is outside Art. 7
#guard methodAllowed researchCruise pulseOk .electricPulseTrawl == true
#guard methodAllowed { researchCruise with exemptionConditions := false } pulseOk .electricPulseTrawl == false

-- Art. 8(1) and (3): effective mesh and simultaneous nets
#guard effectiveMesh [120, 115, 130] == some 115
#guard sameNominalMesh [80, 80] == true
#guard sameNominalMesh [80, 90] == false

-- Art. 8(2): dredges (1 000 kg retained, 20 kg unintended landing-obligation catch)
#guard dredgeCatchLawful .balticSea 1000 850 0 == true
#guard dredgeCatchLawful .balticSea 1000 840 0 == false
#guard dredgeCatchLawful .northWestern 1000 940 0 == false
#guard dredgeCatchLawful .northWestern 1000 940 20 == true
#guard dredgeCatchLawful .mediterranean 1000 0 0 == true

-- Art. 9: driftnets
#guard driftnetsLawful .northSea [] true == true
#guard driftnetsLawful .northSea [1500, 1000] false == true
#guard driftnetsLawful .northSea [1500, 1001] false == false
#guard driftnetsLawful .northSea [2000] true == false
#guard driftnetsLawful .balticSea [500] false == false
#guard Species.annexIII .squid == true
#guard Species.annexIII .herring == false

-- Art. 9(4) and (5): bottom-set nets and sharks
#guard bottomNetCatchLawful .northSea .swordfish 1 true false == false
#guard bottomNetCatchLawful .mediterranean .sixgillShark 3 true false == true
#guard bottomNetCatchLawful .mediterranean .sixgillShark 4 true false == false
#guard bottomNetCatchLawful .mediterranean .sixgillShark 1 true true == false
#guard bottomNetCatchLawful .northSea .sixgillShark 1 true false == false
-- basking shark is in Annex I, hence protected
#guard bottomNetCatchLawful .mediterranean .baskingShark 1 true false == false
#guard bottomNetCatchLawful .southWestern .raysBream 1 true false == false
#guard bottomNetCatchLawful .northSea .sole 500 false false == true

-- Art. 9(6) and (7): depth
#guard bottomNetDepthLawful .northSea 180 false == true
#guard bottomNetDepthLawful .northSea 350 false == false
#guard bottomNetDepthLawful .northWestern 350 true == true
#guard bottomNetDepthLawful .balticSea 350 true == false
#guard bottomNetDepthLawful .southWestern 650 true == false
#guard bottomNetDepthLawful .mediterranean 800 false == true

-- Art. 10: Annex I and other Union acts
#guard activityProhibited { annexI := Species.annexIIn .mediterranean .angelShark } true .sell == true
#guard activityProhibited { annexI := Species.annexIIn .northSea .cod } true .sell == false
#guard Species.annexIIn .outsideUnion .whiteShark == true
#guard Species.annexIIn .outsideUnion .sawfish == false
#guard activityProhibited { otherUnionAct := true } true .land == true
#guard activityProhibited { habitatsAnnexIV := true } false .land == true
#guard activityProhibited { habitatsAnnexIV := true } false .sell == false
#guard activityProhibited { habitatsAnnexIV := true, art16Derogation := true } false .land == false

-- Art. 11(3)
#guard art11RetentionLawful true true true == true
#guard art11RetentionLawful true true false == false

-- Art. 12 and Annex II
#guard deploymentProhibited .belgicaMound .danishSeine 900 false == true
#guard deploymentProhibited .belgicaMound .pelagicTrawl 900 false == false
#guard deploymentProhibited .elCachucho .bottomSetLongline 500 false == true
#guard deploymentProhibited .elCachucho .bottomSetLongline 500 true == false
#guard deploymentProhibited .madeiraCanaries .bottomSetGillnet 250 false == true
#guard deploymentProhibited .madeiraCanaries .dredge 50 false == true
#guard deploymentProhibited .azores .surfaceLongline 1000 false == false

-- Art. 13 and Annex V, Part A: North Sea cod of 33 cm and 36 cm
def nsCod33 : Catch := { loc := { waters := .northSea }, species := .cod, measured := [(.totalLength, 330)] }
def nsCod36 : Catch := { nsCod33 with measured := [(.totalLength, 360)] }
#guard nsCod33.undersized == true
#guard nsCod36.undersized == false
-- Art. 13(3): Norway lobster of 80 mm total length but 26 mm carapace is not undersized
def nephrops : Catch := { loc := { waters := .northSea }, species := .norwayLobster, measured := [(.totalLength, 80), (.carapaceLength, 26)] }
def nephropsSmall : Catch := { nephrops with measured := [(.totalLength, 80), (.carapaceLength, 24)] }
#guard nephrops.undersized == false
#guard nephropsSmall.undersized == true

-- Annex V, Part A, footnote (4): undersized herring within the 10 % tolerance
def herring18 : Catch := { loc := { waters := .northSea }, species := .herring, measured := [(.totalLength, 180)], pelagicShare := some (900, 10000) }
def herring18Over : Catch := { herring18 with pelagicShare := some (1100, 10000) }
#guard herring18.undersized == false
#guard herring18Over.undersized == true

-- Annex VIII, Part A: Baltic salmon and flounder by subdivision
def salmon55sd31 : Catch := { loc := { waters := .balticSea, balticSd := 31 }, species := .salmon, measured := [(.totalLength, 550)] }
def salmon55sd25 : Catch := { salmon55sd31 with loc := { waters := .balticSea, balticSd := 25 } }
#guard salmon55sd31.undersized == false
#guard salmon55sd25.undersized == true
#guard mcrs { waters := .balticSea, balticSd := 30, southOf59 := false } .flounder == []
#guard mcrs { waters := .balticSea, balticSd := 30 } .flounder == [(.totalLength, 180)]

-- Annex IX, Part A: Mediterranean hake 19 cm; sardine fries
def medHake19 : Catch := { loc := { waters := .mediterranean }, species := .hake, measured := [(.totalLength, 190)] }
def sardineFry : Catch := { loc := { waters := .mediterranean }, species := .sardine, measured := [(.totalLength, 40)], sardineFryDerogation := true }
#guard medHake19.undersized == true
#guard sardineFry.undersized == false
#guard mcrs { waters := .mediterranean } .seaBass == [(.totalLength, 250)]
#guard mcrs { waters := .northSea } .seaBass == [(.totalLength, 420)]

-- Art. 13(1) with Art. 15(11) and (12) of Regulation 1380/2013
def quotaSpecies : LandingObligation.Species := { catchLimits := true, mediterraneanMinSize := false }
def nonQuotaSpecies : LandingObligation.Species := { catchLimits := false, mediterraneanMinSize := false }
#guard humanConsumptionLawful nsCod33 quotaSpecies false == false
#guard humanConsumptionLawful nsCod36 quotaSpecies false == true
#guard humanConsumptionLawful medHake19 { catchLimits := false, mediterraneanMinSize := true } false == false
#guard humanConsumptionLawful herring18 quotaSpecies false == true
#guard LandingObligation.useLawful .other quotaSpecies false nsCod33.undersized .fishMeal == true
#guard LandingObligation.useLawful .other nonQuotaSpecies false true .returnedToSea == true

-- Art. 13(4)
#guard mustLandWhole .northSea .lobster == true
#guard mustLandWhole .mediterranean .lobster == false

-- Art. 27: Norway lobster tails x 3
#guard norwayLobsterEquivalentKg 100 50 == 250
#guard withinPercent 20 100 20 == true
#guard withinPercent 21 100 20 == false
-- Art. 27(2) on a trip recorded under the Control Regulation
#guard tripPercentWithin { totalRecorded := 5000, totalLanded := 5000 } { estimate := 900, actual := 1000 } 20 == true
#guard tripPercentWithin { totalRecorded := 5000, totalLanded := 5000 } { estimate := 900, actual := 1001 } 20 == false

-- Annex V, Part B: North Sea towed gear
def nsWhitefish : NSTowedUse := { subArea := .main, gear := .otterTrawl, chsKg := 500, totalKg := 1000, meshesMm := [120] }
def nsNephrops : NSTowedUse := { subArea := .main, gear := .otterTrawl, fishery := some .norwayLobster, chsKg := 150, totalKg := 1000, meshesMm := [80, 85] }
def nsNephropsBycatch : NSTowedUse := { nsNephrops with chsKg := 250 }
def kattegatNephropsSquare : NSTowedUse := { nsNephrops with subArea := .kattegat, squareMesh := true, meshesMm := [70] }
def skagerrakPrawn : NSTowedUse := { subArea := .skagerrak, gear := .otterTrawl, fishery := some .northernPrawn, chsKg := 10, totalKg := 1000, meshesMm := [35] }
#guard nsWhitefish.requiredMesh == 120
#guard nsWhitefish.compliant == true
#guard nsNephrops.requiredMesh == 80
#guard nsNephrops.compliant == true
#guard nsNephropsBycatch.requiredMesh == 120
#guard nsNephropsBycatch.compliant == false
#guard kattegatNephropsSquare.requiredMesh == 70
#guard skagerrakPrawn.requiredMesh == 35
-- footnote (8): Skagerrak otter trawl below 120 mm without a top panel
def skagerrakNoPanel : NSTowedUse := { subArea := .skagerrak, gear := .otterTrawl, topPanelFitted := false, chsKg := 300, totalKg := 1000, meshesMm := [90] }
#guard skagerrakNoPanel.requiredMesh == 120
#guard { skagerrakNoPanel with topPanelFitted := true }.requiredMesh == 90
#guard nsBeamLengthLawful 2400 == true
#guard nsBeamLengthLawful 2500 == false
#guard nsTowedBaseline .kattegat .seine == 90
#guard nsBeamTrawlBanned false true 100 == true
#guard nsBeamTrawlBanned true false 100 == false

-- Annex VIII, Part B: Baltic towed and static gear
def balticT90 : BalticTowedUse := { codend := .t90, sd := 28, codKg := 0, totalKg := 1000, meshesMm := [120] }
def balticBacoma : BalticTowedUse := { balticT90 with codend := .bacoma, meshesMm := [105] }
def balticSprat : BalticTowedUse := { codend := .other, sd := 25, fishery := some .sprat, codKg := 20, herringKg := 400, totalKg := 1000, meshesMm := [16] }
def balticSpratHerring : BalticTowedUse := { balticSprat with herringKg := 460 }
def balticCodClosure : BalticTowedUse := { balticT90 with sd := 24, codDirectedProhibited := true }
#guard balticT90.compliant == true
#guard balticBacoma.compliant == true
#guard balticSprat.requiredMesh == some 16
#guard balticSprat.compliant == true
#guard balticSpratHerring.compliant == false
#guard balticCodClosure.requiredMesh == none
-- point 1.3 also displaces the 90 mm flatfish entry in SD 22-23
def balticFlatfish : BalticTowedUse := { codend := .other, sd := 22, fishery := some .flatfish, codKg := 50, totalKg := 1000, meshesMm := [90] }
#guard balticFlatfish.requiredMesh == some 90
#guard { balticFlatfish with codDirectedProhibited := true }.requiredMesh == none
#guard { balticSprat with codDirectedProhibited := true }.requiredMesh == some 16
#guard balticStaticBaseline true == 157
#guard balticNetUseLawful 1100 8000 40 false == true
#guard balticNetUseLawful 1100 10000 40 false == false
#guard balticNetUseLawful 1500 20000 60 false == false
#guard balticNetUseLawful 1500 20000 60 true == true

-- Annex IX, Parts B and C: Mediterranean
#guard medTowedRequired true false == 40
#guard medTowedRequired false false == 50
#guard medTowedRequired true true == 20
#guard medOtherRequired true == 14
#guard medBottomLonglineLawful 2 5000 5000 == true
#guard medBottomLonglineLawful 5 7000 14000 == true
#guard medBottomLonglineLawful 3 6000 6000 == false
#guard medSpearGunLawful false true == false

-- Art. 25: research cruise starting 1 April 2026
def plan : ResearchPlan := { flagPermission := true, notice := ⟨2026, 3, 18⟩, start := ⟨2026, 4, 1⟩, authorisation := true, observerOk := true, commercialVessels := 4, largeScaleNotice := ⟨2026, 3, 18⟩, pulseTrawl := false, protocol := false }
def planLate : ResearchPlan := { plan with notice := ⟨2026, 3, 19⟩ }
def planLarge : ResearchPlan := { plan with commercialVessels := 8 }
def planLargeEarly : ResearchPlan := { planLarge with largeScaleNotice := ⟨2026, 1, 1⟩ }
def planPulse : ResearchPlan := { plan with pulseTrawl := true }
#guard plan.conditionsMet == true
#guard planLate.conditionsMet == false
#guard planLarge.conditionsMet == false
#guard planLargeEarly.conditionsMet == true
#guard planPulse.conditionsMet == false
#guard researchSaleLawful true true .fishMeal == true
#guard researchSaleLawful true true .directHumanConsumption == false
#guard researchSaleLawful false false .directHumanConsumption == false

-- Art. 26: 20 calendar days
#guard restockingLawful true true ⟨2026, 5, 1⟩ ⟨2026, 5, 21⟩ == true
#guard restockingLawful true true ⟨2026, 5, 2⟩ ⟨2026, 5, 21⟩ == false
#guard restockingLawful true false ⟨2026, 5, 20⟩ ⟨2026, 5, 21⟩ == true

-- Art. 15(1) and Art. 40
#guard Waters.regionalAnnex .balticSea == some 8
#guard Institutions.OfficialJournal.entryIntoForce published none == inForce

end EuLaw.Fisheries.TechnicalMeasures.Tests
