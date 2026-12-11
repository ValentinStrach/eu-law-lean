import EuLawLean.Environment.IndustrialEmissions

namespace EuLaw.Environment.IndustrialEmissions.Tests

open EuLaw.Time
open EuLaw.Environment.IndustrialEmissions

-- Art. 83 and Art. 5 of Directive 2024/1785: entry into force.
#guard entryIntoForce == ⟨2011, 1, 6⟩
#guard ied2EntryIntoForce == ⟨2024, 8, 4⟩

-- Art. 3(2) of Directive 2024/1785: version switch per installation.
def existingNoUpdate : Transition := ⟨true, none⟩
def existingUpdated2028 : Transition := ⟨true, some ⟨2028, 3, 1⟩⟩
def newScopeActivity : Transition := ⟨false, none⟩
-- A plant of an old activity first permitted in November 2026 under older BAT conclusions.
def newPlantOldActivity : Transition := ⟨true, none⟩
#guard versionOn existingNoUpdate ⟨2026, 12, 11⟩ == .v2010
#guard versionOn existingNoUpdate ⟨2036, 8, 31⟩ == .v2010
#guard versionOn existingNoUpdate ⟨2036, 9, 1⟩ == .v2024
#guard versionOn existingUpdated2028 ⟨2028, 2, 29⟩ == .v2010
#guard versionOn existingUpdated2028 ⟨2028, 3, 1⟩ == .v2024
#guard versionOn newScopeActivity ⟨2026, 6, 30⟩ == .v2010
#guard versionOn newScopeActivity ⟨2026, 12, 11⟩ == .v2024
#guard versionOn newPlantOldActivity ⟨2026, 12, 11⟩ == .v2010

-- Art. 4(1): permit or registration.
def solventOnly : Chapters := ⟨false, false, false, true, false, false⟩
def farmOnly : Chapters := ⟨false, false, false, false, false, true⟩
def refinery : Chapters := ⟨true, true, false, false, false, false⟩
#guard operationLawful ⟨2026, 12, 11⟩ solventOnly false true true
#guard operationLawful ⟨2031, 1, 1⟩ farmOnly false true true
#guard !operationLawful ⟨2025, 12, 11⟩ farmOnly false true true
#guard !operationLawful ⟨2026, 12, 11⟩ refinery false true true
#guard operationLawful ⟨2026, 12, 11⟩ refinery true false false
#guard !operationLawful ⟨2026, 12, 11⟩ solventOnly false false true

-- Annex I thresholds: "or more" against "exceeding".
#guard (AnnexIActivity.combustion 50).meetsThreshold
#guard !(AnnexIActivity.combustion 49).meetsThreshold
#guard !(AnnexIActivity.steel 2500).meetsThreshold
#guard (AnnexIActivity.steel 2501).meetsThreshold
#guard !(AnnexIActivity.cementRotary 500).meetsThreshold
#guard (AnnexIActivity.cementOtherKiln 51).meetsThreshold
#guard (AnnexIActivity.batteries 15000).meetsThreshold
#guard !(AnnexIActivity.batteries 14999).meetsThreshold
#guard (AnnexIActivity.ceramics 60 4500 320).meetsThreshold
#guard !(AnnexIActivity.ceramics 60 4500 300).meetsThreshold
#guard (AnnexIActivity.landfill 5 30000 false).meetsThreshold
#guard !(AnnexIActivity.landfill 50 30000 true).meetsThreshold
#guard !(AnnexIActivity.milk 200).meetsThreshold
#guard (AnnexIActivity.oreExtraction true true).meetsThreshold

-- Art. 3(3) and (4) of Directive 2024/1785: phased application of new activities.
#guard chapterIIMandatory (.glass 25) ⟨2026, 12, 11⟩ none true
#guard !chapterIIMandatory (.coldRolling 15) ⟨2026, 12, 11⟩ none true
#guard chapterIIMandatory (.coldRolling 15) ⟨2030, 7, 1⟩ none true
#guard chapterIIMandatory (.coldRolling 15) ⟨2026, 12, 11⟩ none false
#guard !chapterIIMandatory (.coldRolling 15) ⟨2026, 6, 30⟩ none false
#guard !chapterIIMandatory (.batteries 20000) ⟨2033, 1, 1⟩ none true
#guard chapterIIMandatory (.batteries 20000) ⟨2034, 9, 1⟩ none true
#guard chapterIIMandatory (.batteries 20000) ⟨2031, 3, 1⟩ (some ⟨2027, 3, 1⟩) true
#guard !chapterIIMandatory (.batteries 20000) ⟨2031, 2, 28⟩ (some ⟨2027, 3, 1⟩) true
#guard batOrBackstop (some ⟨2032, 1, 1⟩) == ⟨2034, 9, 1⟩

-- Art. 20(3): substantial change.
#guard substantialChange (.combustion 60)
#guard !substantialChange (.combustion 30)

-- Art. 14(1): minimum permit conditions.
def oldPermit : List Art14Point := [.a, .b, .c, .d, .e, .f, .g, .h]
#guard permitConditionsComplete .v2010 oldPermit
#guard !permitConditionsComplete .v2024 oldPermit
#guard permitConditionsComplete .v2024 (.aa :: .ab :: .ba :: .bb :: oldPermit)

-- Art. 15(3): NOx BAT-AEL 50 to 85 mg/Nm3; the installation can achieve 60.
def nox : BatAel := ⟨50, 85⟩
#guard strictestAchievable nox 60 == 60
#guard strictestAchievable nox 40 == 50
#guard strictestAchievable nox 120 == 85
#guard elvLawful .v2010 nox 60 none .routeA 85
#guard !elvLawful .v2024 nox 60 none .routeA 85
#guard elvLawful .v2024 nox 60 none .routeA 60
#guard elvLawful .v2024 nox 60 none .routeA 45
#guard !elvLawful .v2010 nox 60 none .routeA 86
-- Art. 15(3)(b): different value, emissions checked annually.
#guard elvLawful .v2010 nox 60 none .routeB 120
#guard routeBEmissionsOk nox [70, 80, 85]
#guard !routeBEmissionsOk nox [70, 90]

-- Art. 15(5) and Annex II: cost derogation (costs EUR 12 million, benefits EUR 5 million,
-- margin 50 %), capped by the Annex V value of 200 mg/Nm3.
def derog : CostDerogation :=
  ⟨some .technical, 1200000000, 500000000, 5000, true, true, false, true, ⟨2027, 2, 1⟩⟩
def derogEqsRisk : CostDerogation := { derog with eqsAtRisk := true }
def derogSmallGap : CostDerogation := { derog with costsCents := 700000000 }
#guard derog.disproportionate
#guard !derogSmallGap.disproportionate
#guard elvLawful .v2024 nox 60 (some 200) (.costDerogation derog) 150
#guard !elvLawful .v2024 nox 60 (some 200) (.costDerogation derog) 210
#guard !elvLawful .v2024 nox 60 (some 200) (.costDerogation derogEqsRisk) 150
#guard elvLawful .v2010 nox 60 (some 200) (.costDerogation derogEqsRisk) 150
#guard !elvLawful .v2024 nox 60 (some 200) (.costDerogation derogSmallGap) 150
-- Reassessment every four years or at an earlier reconsideration.
#guard reassessmentDue ⟨2027, 2, 1⟩ none == ⟨2031, 2, 1⟩
#guard reassessmentDue ⟨2027, 2, 1⟩ (some ⟨2029, 5, 1⟩) == ⟨2029, 5, 1⟩
#guard reassessmentDue ⟨2027, 2, 1⟩ (some ⟨2032, 5, 1⟩) == ⟨2031, 2, 1⟩
#guard legacyReassessmentDue none == ⟨2030, 7, 1⟩
-- Art. 15(7): crisis derogation.
#guard elvLawful .v2024 nox 60 none (.crisis 3 3 true) 500
#guard !elvLawful .v2024 nox 60 none (.crisis 3 3 false) 500
#guard !elvLawful .v2024 nox 60 none (.crisis 4 0 false) 500
#guard !elvLawful .v2010 nox 60 none (.crisis 3 0 false) 500

-- Art. 21(3): BAT conclusions published 4 December 2026.
#guard reconsiderationDeadline ⟨2026, 12, 4⟩ == ⟨2030, 12, 4⟩
#guard reconsiderationDeadline ⟨2028, 2, 29⟩ == ⟨2032, 2, 29⟩
#guard reconsideredOnTime ⟨2026, 12, 4⟩ ⟨2030, 12, 4⟩
#guard !reconsideredOnTime ⟨2026, 12, 4⟩ ⟨2030, 12, 5⟩
-- Art. 21(5)(d) exists only in the amended version.
#guard mustReconsider .v2024 [.landfillExtension] false false
#guard !mustReconsider .v2010 [.landfillExtension] false false
#guard mustReconsider .v2010 [] true true

-- Art. 23: inspections.
#guard intervalLawful .highest 12
#guard !intervalLawful .highest 13
#guard intervalLawful .lowest 36
#guard !intervalLawful .lowest 37
#guard nextVisitDeadline ⟨2026, 3, 10⟩ .highest false == ⟨2027, 3, 10⟩
#guard nextVisitDeadline ⟨2026, 3, 10⟩ .lowest false == ⟨2029, 3, 10⟩
#guard nextVisitDeadline ⟨2026, 3, 10⟩ .lowest true == ⟨2026, 9, 10⟩
#guard reportNotificationDeadline ⟨2026, 12, 31⟩ == ⟨2027, 2, 28⟩
#guard reportPublicationDeadline ⟨2026, 10, 31⟩ == ⟨2027, 2, 28⟩
def plan : InspectionPlan := ⟨true, true, true, true, true, false⟩
#guard planComplete plan true false
#guard !planComplete plan true true

-- Chapter III: scope, aggregation, Annex V.
#guard aggregatedInput [30, 25, 10] == 55
#guard chapterIIIApplies (aggregatedInput [30, 25, 10]) none
#guard !chapterIIIApplies (aggregatedInput [30, 14, 10]) none
#guard !chapterIIIApplies 400 (some .offshore)
#guard capacityClass 100 == some .c50to100
#guard capacityClass 300 == some .c100to300
#guard capacityClass 301 == some .over300
#guard capacityClass 49 == none
#guard annexVPart ⟨2010, 5, 1⟩ ⟨2011, 1, 1⟩ false false == .part1
#guard annexVPart ⟨2012, 12, 1⟩ ⟨2014, 3, 1⟩ false false == .part2
#guard annexVPart ⟨2015, 1, 1⟩ ⟨2016, 1, 1⟩ false false == .part2
#guard plantElv .part1 .so2 .solid 250 .standard == some 250
#guard plantElv .part2 .so2 .solid 250 .standard == some 200
#guard plantElv .part2 .so2 .solid 400 .circulatingOrPressurisedFbc == some 200
#guard plantElv .part2 .so2 .solid 400 .bubblingFbc == some 150
#guard plantElv .part2 .so2 .peat 200 .bubblingFbc == some 250
#guard plantElv .part1 .nox .solid 80 .pulverisedLignite == some 450
#guard plantElv .part2 .nox .solid 80 .pulverisedLignite == some 400
#guard plantElv .part2 .nox .liquid 500 .standard == some 100
#guard plantElv .part1 .dust .biomass 150 .standard == some 20
#guard plantElv .part2 .dust .solid 500 .standard == some 10
#guard plantElv .part2 .dust .peat 500 .standard == some 20
#guard plantElv .part2 .nox .solid 40 .standard == none
#guard lowSulphurDerogationLawful 6 true
#guard !lowSulphurDerogationLawful 7 true
#guard gasInterruptionDerogationLawful 10 false
#guard !gasInterruptionDerogationLawful 11 false

-- Livestock: Annex I point 6.6 (2010) and Annex Ia.
def pigFarm : Herd := ⟨0, 0, 0, 2100, 0, 0, 0, 0, 0, 0, 0, false⟩
def smallPigFarm : Herd := ⟨0, 0, 0, 1200, 0, 0, 0, 0, 0, 0, 0, false⟩
def organicPigFarm : Herd := ⟨0, 0, 0, 1200, 0, 0, 0, 0, 0, 0, 0, true⟩
def hens : Herd := ⟨0, 0, 0, 0, 0, 21500, 0, 0, 0, 0, 0, false⟩
def broilerFarm : Herd := ⟨0, 0, 0, 0, 40000, 0, 0, 0, 0, 0, 0, false⟩
def mixedPoultry : Herd := ⟨0, 0, 0, 0, 10000, 15000, 0, 0, 0, 0, 0, false⟩
def pigsAndPoultry : Herd := ⟨0, 0, 0, 1000, 12000, 0, 0, 0, 0, 0, 0, false⟩
#guard pigFarm.old66
#guard !smallPigFarm.old66
#guard smallPigFarm.pigMilliLsu == 360000
#guard smallPigFarm.annexIa
#guard !organicPigFarm.annexIa
#guard hens.hensMilliLsu == 301000
#guard hens.annexIa
#guard broilerFarm.otherPoultryMilliLsu == 280000
#guard broilerFarm.annexIa
#guard !broilerFarm.old66
-- Mix with hens: 15 000 x 0,014 x 0,93 + 10 000 x 0,007 = 195,3 + 70 = 265,3 LSU, below 280.
#guard !mixedPoultry.ia2
-- Pigs 300 LSU and broilers 84 LSU: only point 3 (384 LSU) applies.
#guard !pigsAndPoultry.ia1
#guard !pigsAndPoultry.ia2
#guard pigsAndPoultry.ia3
-- Art. 3(5) of 2024/1785 and Decision 2026/2260: application dates by class.
#guard annexIaApplication pigFarm.totalMilliLsu == ⟨2030, 10, 8⟩
#guard annexIaApplication 400000 == ⟨2031, 10, 8⟩
#guard annexIaApplication smallPigFarm.totalMilliLsu == ⟨2032, 10, 8⟩
#guard livestockRegime ⟨2026, 12, 11⟩ pigFarm == .chapterIIOld
#guard livestockRegime ⟨2026, 12, 11⟩ smallPigFarm == .outside
#guard livestockRegime ⟨2030, 10, 8⟩ pigFarm == .chapterVIa
#guard livestockRegime ⟨2031, 1, 1⟩ smallPigFarm == .outside
#guard livestockRegime ⟨2032, 10, 8⟩ smallPigFarm == .chapterVIa

-- Art. 79(2): maximum fines (turnover EUR 2 billion).
def turnover : Nat := 200000000000
def fixedCap : PenaltyRules := ⟨5000000000, 0⟩
def pctCap : PenaltyRules := ⟨0, 300⟩
def mixedCap : PenaltyRules := ⟨7000000000, 100⟩
#guard floor3pct turnover == 6000000000
#guard maxFineCompliant ⟨2026, 12, 11⟩ pctCap turnover
#guard !maxFineCompliant ⟨2026, 12, 11⟩ fixedCap turnover
#guard maxFineCompliant ⟨2026, 6, 30⟩ fixedCap turnover
#guard maxFineCompliant ⟨2026, 12, 11⟩ mixedCap turnover
#guard !maxFineCompliant ⟨2026, 12, 11⟩ mixedCap 300000000000
#guard fineWithinMax pctCap turnover 1000000000

-- Art. 79a: compensation and limitation.
def claim : CompensationClaim := ⟨true, true, ⟨2026, 9, 1⟩⟩
def oldClaim : CompensationClaim := ⟨true, true, ⟨2026, 3, 1⟩⟩
#guard compensationRight claim
#guard !compensationRight oldClaim
#guard earliestLimitationStart ⟨2027, 1, 1⟩ ⟨2028, 6, 1⟩ == ⟨2028, 6, 1⟩
#guard earliestLimitationStart ⟨2027, 1, 1⟩ ⟨2026, 6, 1⟩ == ⟨2027, 1, 1⟩
#guard limitationStartLawful ⟨2027, 1, 1⟩ ⟨2028, 6, 1⟩ ⟨2028, 6, 1⟩
#guard !limitationStartLawful ⟨2027, 1, 1⟩ ⟨2028, 6, 1⟩ ⟨2027, 1, 1⟩

end EuLaw.Environment.IndustrialEmissions.Tests
