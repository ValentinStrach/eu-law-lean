import EuLawLean.Fisheries.WesternMediterranean

/-!
# Tests for Regulation (EU) 2019/1022 (western Mediterranean demersal plan)

Realistic cases for `EuLaw.Fisheries.WesternMediterranean`. Fishing mortalities are in
thousandths, biomasses in tonnes, efforts in fishing days; the figures are illustrative, not
taken from a particular STECF assessment or Council fishing opportunities Regulation.
-/

namespace EuLaw.Fisheries.WesternMediterranean.Tests

open EuLaw.Time EuLaw.Fisheries.WesternMediterranean

-- Art. 1(2) and Art. 2(1): stocks and area
#guard inWesternMed 7
#guard !inWesternMed 3
#guard (stockOf .hake 6).map (·.gsas) == some [1, 5, 6, 7]
#guard (stockOf .redMullet 10).map (·.gsas) == some [10]
#guard (stockOf .giantRedShrimp 5).isNone
#guard (stockOf .norwayLobster 7).isNone

-- Art. 1(4): scope
def trawlerFishery : Fishery := ⟨.concerned, true, true, true, true⟩
def thirdCountryWatersUnionVessel : Fishery := ⟨.byCatch, true, true, false, true⟩
def foreignVesselOutsideUnionWaters : Fishery := ⟨.concerned, true, true, false, false⟩
#guard trawlerFishery.covered
#guard thirdCountryWatersUnionVessel.covered
#guard !foreignVesselOutsideUnionWaters.covered

-- Art. 2(14): fishing days
#guard fishingDays 0 == 0
#guard fishingDays 5 == 1
#guard fishingDays 24 == 1
#guard fishingDays 25 == 2
#guard fishingDays 60 == 3

-- Arts. 2(3) to 2(11): advice for hake and red mullet in GSAs 1-5-6-7
def hakeAdvice : Advice := ⟨1200, 180, 260, 350, 9000, 11000, 7000⟩
def mulletAdvice : Advice := ⟨900, 300, 450, 600, 4000, 3000, 2000⟩
def shrimpAdvice : Advice := ⟨500, 250, 380, 480, 2500, 2000, 1200⟩
#guard hakeAdvice.wellFormed && mulletAdvice.wellFormed && shrimpAdvice.wellFormed
#guard hakeAdvice.inLowerRange 200 && !hakeAdvice.inUpperRange 200
#guard hakeAdvice.belowBpa && !hakeAdvice.belowBlim
#guard !mulletAdvice.belowBpa
-- hake F/FMSY = 4.6, red mullet 2.0, shrimp 1.3: hake is the most vulnerable stock
#guard mostVulnerable [mulletAdvice, hakeAdvice, shrimpAdvice] == some hakeAdvice
#guard mostVulnerable [] == none

-- Art. 6: safeguard levels
#guard safeguardLevel [mulletAdvice, shrimpAdvice] == .none
#guard safeguardLevel [mulletAdvice, hakeAdvice] == .belowBpa
#guard safeguardLevel [{ hakeAdvice with ssb := 6000 }] == .belowBlim
#guard !measureNamed .belowBpa .suspendTargetedFishery
#guard measureNamed .belowBlim .suspendTargetedFishery
#guard measureNamed .belowBpa .emergencyMeasures

-- Arts. 4 and 6(1): decisions with all stocks above BPA (red mullet and shrimp)
def inRangeDecision : EffortDecision := ⟨500, 1000, 900, none, false⟩
def aboveRangeNoGround : EffortDecision := ⟨700, 1000, 950, none, false⟩
def aboveRangeVariation : EffortDecision := ⟨700, 1000, 850, some .limitVariation, false⟩
def aboveRangeTooSteep : EffortDecision := ⟨700, 1000, 750, some .limitVariation, false⟩
def aboveRangeMixed : EffortDecision := ⟨700, 1000, 1000, some .mixedFisheries, true⟩
#guard decisionLawful mulletAdvice [mulletAdvice, shrimpAdvice] inRangeDecision
#guard !decisionLawful mulletAdvice [mulletAdvice, shrimpAdvice] aboveRangeNoGround
#guard decisionLawful mulletAdvice [mulletAdvice, shrimpAdvice] aboveRangeVariation
#guard !decisionLawful mulletAdvice [mulletAdvice, shrimpAdvice] aboveRangeTooSteep
#guard decisionLawful mulletAdvice [mulletAdvice, shrimpAdvice] aboveRangeMixed
-- Art. 4(5): red mullet exactly at BPA (3 000 t) is not "above the BPA"
def mulletAtBpa : Advice := { mulletAdvice with ssb := 3000 }
#guard decisionLawful mulletAtBpa [mulletAtBpa, shrimpAdvice] inRangeDecision
#guard !decisionLawful mulletAtBpa [mulletAtBpa, shrimpAdvice] aboveRangeMixed
#guard !decisionLawful mulletAtBpa [mulletAtBpa, shrimpAdvice] aboveRangeVariation
-- Art. 6(1): hake below BPA, so F may not exceed the FMSY point value of 0.26
#guard decisionLawful hakeAdvice [hakeAdvice, mulletAdvice] ⟨250, 1000, 700, none, false⟩
#guard !decisionLawful hakeAdvice [hakeAdvice, mulletAdvice] ⟨300, 1000, 800, none, false⟩
#guard !decisionLawful hakeAdvice [hakeAdvice, mulletAdvice] ⟨400, 1000, 900, some .mixedFisheries, true⟩
#guard variationWithin20 1000 1200 && !variationWithin20 1000 1201 && !variationWithin20 1000 799

-- Arts. 4(6) and 12: management basis
#guard managementBasis .concerned true == .fmsyRanges
#guard managementBasis .concerned false == .precautionary
#guard managementBasis .byCatch true == .precautionary

-- Art. 7 and Annex I: effort groups
#guard lengthClass 1150 == .tr1 && lengthClass 1200 == .tr2 && lengthClass 2399 == .tr3
#guard (effortGroup .bottomTrawl 6 1500 .eff1).map (·.code) == some "EFF1/MED1_TR2"
#guard (effortGroup .bottomTrawl 9 2600 .eff2).map (·.code) == some "EFF2/MED2_TR4"
#guard (effortGroup .bottomSetLongline 6 1500 .eff1).isNone
#guard (effortGroup .bottomTrawl 3 1500 .eff1).isNone
#guard Species.stockGroup .giantRedShrimp == .eff2
#guard StockGroup.lists .eff1 .med1 .deepWaterRoseShrimp 6
#guard !StockGroup.lists .eff1 .med1 .deepWaterRoseShrimp 7

-- Arts. 7(3) and 7(4): baseline 2015-2017 and phase-in
#guard effortRule 2019 == .notYet && effortRule 2020 == .firstYear
#guard effortRule 2022 == .phaseIn && effortRule 2026 == .fmsyTargets
#guard baseline 10200 9900 9600 == 9900
#guard firstYearEffort 9900 false == 8910
#guard firstYearEffort 9900 true == 9900
#guard reducedOver20 10000 7900 && !reducedOver20 10000 8000
#guard phaseInLawful 8910 [8240, 7700, 7000, 6300]
#guard !phaseInLawful 8910 [8240, 7700, 7000, 6200]
#guard !phaseInLawful 8910 [9000]
#guard !phaseInLawful 8910 [8500, 8000, 7500, 7000, 6500]

-- Art. 9(3): transfers between effort groups
def shelfMed1Small : EffortGroup := ⟨.eff1, .med1, .tr2⟩
def deepMed1Large : EffortGroup := ⟨.eff2, .med1, .tr4⟩
def shelfMed2Small : EffortGroup := ⟨.eff1, .med2, .tr2⟩
def transferOk : Transfer := ⟨shelfMed1Small, deepMed1Large, 100, 6500, true⟩
def transferOtherArea : Transfer := ⟨shelfMed1Small, shelfMed2Small, 100, 10000, true⟩
def transferUnsupported : Transfer := ⟨shelfMed1Small, deepMed1Large, 100, 6500, false⟩
#guard transferOk.lawful && transferOk.received == 65
#guard !transferOtherArea.lawful
#guard !transferUnsupported.lawful
-- transfer on Friday 12 June 2026: 10 working days end on Friday 26 June 2026
#guard transferNoticeDeadline [] ⟨2026, 6, 12⟩ == (⟨2026, 6, 26⟩ : Date).toDays

-- Art. 9(4): trawling hours
#guard trawlWeekLawful false [15, 15, 15, 15, 15]
#guard !trawlWeekLawful false [16, 14, 14, 14, 14]
#guard trawlWeekLawful true [18, 18, 18, 18, 18]
#guard trawlWeekLawful false [12, 12, 12, 12, 12, 12]
#guard !trawlWeekLawful false [14, 14, 14, 14, 14, 14]

-- Art. 9(5), (7), (8)
#guard halfDaysDeducted true == 1 && halfDaysDeducted false == 2
#guard capacityLawful ⟨12000, 45000⟩ ⟨11800, 45000⟩
#guard !capacityLawful ⟨12000, 45000⟩ ⟨11800, 45100⟩
#guard annualVesselListDeadline 2026 == ⟨2026, 11, 30⟩

-- Art. 10 and Annex II
def declaration : EffortDeclaration := ⟨"ESP", shelfMed1Small, ⟨2026, 2, 1⟩, ⟨2026, 2, 28⟩, 1340⟩
#guard declaration.wellFormed
#guard !{ declaration with periodEnd := ⟨2026, 2, 27⟩ }.wellFormed
#guard effortDataDeadline 2026 2 == ⟨2026, 3, 14⟩

-- Art. 11(1): six nautical miles and the 100 m isobath
#guard trawlProhibited 45 80 true
#guard trawlProhibited 60 100 true
#guard !trawlProhibited 45 120 true
#guard !trawlProhibited 61 80 true
#guard !trawlProhibited 45 80 false
#guard closureMonthsValid [6, 7, 8] && closureMonthsValid (consecutiveMonths 11)
#guard consecutiveMonths 11 == [11, 12, 1]
#guard !closureMonthsValid [6, 6, 7] && !closureMonthsValid [6, 7]

-- Art. 11(2) and (3)
#guard art11_2Lawful true [(5000, 4000), (3000, 2000)]
#guard !art11_2Lawful true [(5000, 4000), (3000, 2500)]
#guard juvenile .hake 180 && !juvenile .hake 200
#guard juvenile .redMullet 100 && !juvenile .redMullet 110
#guard otherClosureAreasDeadline == ⟨2021, 7, 17⟩
#guard commissionEmpowered 2 && !commissionEmpowered 1

-- Arts. 15, 17, 18, 20
#guard jointRecommendationDeadline 2027 == ⟨2026, 7, 1⟩
#guard reportDeadline 0 == ⟨2024, 7, 17⟩ && reportDeadline 1 == ⟨2027, 7, 17⟩
#guard periodEnd 1 == ⟨2029, 7, 16⟩
#guard oppositionDeadline 0 == ⟨2024, 4, 16⟩
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ false == ⟨2026, 5, 10⟩
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ true == ⟨2026, 7, 10⟩
#guard permanentCessationEligible ⟨2017, 6, 1⟩ false
#guard !permanentCessationEligible ⟨2019, 7, 15⟩ true
#guard permanentCessationEligible ⟨2019, 7, 16⟩ true

end EuLaw.Fisheries.WesternMediterranean.Tests
