import EuLawLean.Agriculture.IntegratedFarmStatistics

/-!
# Integrated farm statistics: worked cases for Regulation (EU) 2018/1091

All area inputs are m², head counts are unweighted and Standard Output is in cents.
-/

namespace EuLaw.Agriculture.IntegratedFarmStatistics.Tests

open EuLaw.Time

/-! ## Art. 2(a), (b) and (d), Annex I -/

private def apiary : Enterprise := ⟨true, true, true, [.other], [.beekeepingHoneyWax]⟩

#guard apiary.isHolding
#guard !({ apiary with secondaryInEU := [.raisingInsects, .other0149] }).isHolding
#guard !({ apiary with singleManagement := false }).isHolding
#guard !({ apiary with economicUnit := false }).isHolding
#guard ({ apiary with secondaryInEU := [.maintainGoodAgriculturalAndEnvironmentalCondition] }).isHolding
#guard (CommonLand.mk true 2 false).isUnit
#guard !(CommonLand.mk true 1 false).isUnit
#guard !(CommonLand.mk true 2 true).isUnit
#guard !(CommonLand.mk false 2 false).isUnit
#guard livestock [(.bovineOneToUnderTwo, 1), (.dairyCow, 1)] == 1700
#guard livestock [(.pigletUnder20kg, 10), (.layingHen, 10), (.broiler, 10)] == 480

/-! ## Art. 3(1)-(2), Annex II -/

private def farm : Record :=
  { unit := .enterprise ⟨true, true, true, [.mixed], []⟩, standardOutput := 100000 }

private def commons : Record :=
  { unit := .common ⟨true, 2, false⟩, land := { permanentGrassland := 50000 }, standardOutput := 0 }

#guard items.map Item.threshold == [50000, 20000, 5000, 5000, 2000, 3000, 1000, 3000, 100, 100, 1700]
#guard ordinary commons
#guard !ordinary { commons with land := { permanentGrassland := 49999 } }
#guard !ordinary { commons with unit := .common ⟨true, 2, true⟩ }
#guard !ordinary { farm with land := { arable := 19999 } }
#guard ordinary { farm with land := { arable := 20000 } }
#guard ordinary { farm with land := { arable := 5000 }, potatoes := 5000 }
#guard ordinary { farm with land := { arable := 5000 }, vegetablesAndStrawberries := 3200 + 1800 }
#guard ordinary { farm with land := { arable := 2000 }, specialistGroup := 2000 }
#guard ordinary { farm with land := { permanentCrops := 3000 }, fruitGroup := 3000 }
#guard ordinary { farm with land := { permanentCrops := 1000 }, vineyards := 1000 }
#guard ordinary { farm with land := { permanentCrops := 3000 }, olives := 3000 }
#guard ordinary { farm with greenhouses := 100 }
#guard ordinary { farm with mushrooms := 100 }
#guard !ordinary { farm with mushrooms := 99, greenhouses := 99, animals := [(.otherPoultry, 1699)] }
#guard ordinary { farm with animals := [(.sheepOrGoat, 17)] }

-- Full UAA reaches the Annex II limit. Gardens contribute to neither side of Art. 3(1).
private def withGarden : Record :=
  { farm with land := { permanentGrassland := 49900, kitchenGardens := 100 } }

#guard ordinary withGarden
#guard (totals [withGarden]).area == 49900
#guard (nationalTotals [withGarden, { farm with land := { kitchenGardens := 200 } }]).area == 49900
#guard (nationalTotals [commons, { commons with unit := .common ⟨true, 1, false⟩ }]).area == 50000

-- The baseline represents exactly 49/50 of each physical measure and of SO.
private def large : Record :=
  { farm with
    land := { permanentGrassland := 490000 }
    animals := [(.dairyCow, 49)]
    standardOutput := 4900000 }
private def small : Record :=
  { farm with land := { permanentGrassland := 10000 }, animals := [(.dairyCow, 1)] }
private def moreLand : Record := { small with land := { permanentGrassland := 10001 } }
private def moreStock : Record := { small with animals := [(.dairyCow, 1), (.otherPoultry, 1)] }

#guard !ordinary small
#guard nationalTotals [large, small] == ⟨500000, 50000, 5000000⟩
#guard !mustExtend [large, small]
#guard mustExtend [large, moreLand]    -- only stock passes
#guard mustExtend [large, moreStock]   -- only land passes
#guard (Totals.mk 98 98 0).covers ⟨100, 100, 0⟩
#guard !(Totals.mk 97 100 0).covers ⟨100, 100, 0⟩
#guard !(Totals.mk 100 97 0).covers ⟨100, 100, 0⟩
#guard reaches98 0 0
#guard !reaches98 48 49

/-! ## Art. 3(3)-(4). Change the SO test without changing either physical share. -/

private def higher : Reduction := .physical (fun i => if i == .stock then 300 else 0)
private def lower : Extension :=
  ⟨fun i => if i == .uaa then 40000 else 0, fun _ => false⟩
private def extra : Extension := ⟨fun _ => 0, fun r => r.land.permanentGrassland ≥ 10000⟩

#guard !mayReduce [large, { moreStock with standardOutput := 0 }] higher true
#guard adequateExtension [large, moreLand] lower
#guard adequateExtension [large, moreStock] extra
#guard !adequateExtension [large, moreStock] ⟨fun _ => 0, fun _ => false⟩
#guard !adequateExtension [large, small] lower

-- A genuine reduction removes one ordinary unit at the exact 98% limits.
private def marginal : Record :=
  { small with land := { permanentGrassland := 17000 }, animals := [(.sheepOrGoat, 17)] }
private def mainHerd : Record :=
  { large with
    land := { permanentGrassland := 833000 }
    animals := [(.sheepOrGoat, 833)]
    standardOutput := 4800000 }

-- A sub-threshold record with no measured area or stock changes only the SO ratio.
#guard !mayReduce [mainHerd, marginal, farm] higher true
#guard mayReduce [mainHerd, marginal, { farm with standardOutput := 99999 }] higher true
#guard !mayReduce [mainHerd, marginal, { farm with standardOutput := 99999 }] higher false
#guard ordinary marginal && !higher.retains marginal
#guard mayReduce [mainHerd, marginal] higher true
#guard mayReduce [mainHerd, marginal] (.economic 100001 true) true
#guard !mayReduce [mainHerd, marginal] (.economic 100001 false) true
#guard !mayReduce [mainHerd, marginal] (.economic 100001 true) false
#guard !mayReduce [mainHerd, { marginal with land := { permanentGrassland := 17001 } }] higher true
#guard !mayReduce [mainHerd, { marginal with animals := [(.sheepOrGoat, 18)] }] higher true

/-! ## Art. 5, Art. 6, Art. 7 and Art. 19 -/

#guard Wave.first.year .greece true == 2019
#guard Wave.first.year .portugal true == 2019
#guard Wave.first.year .greece false == 2020
#guard Wave.first.year .france true == 2020
#guard Wave.y2026.year .greece true == 2026
#guard coreCompliant .first false (some .census)
#guard !coreCompliant .first false (some (.sample true true))
#guard coreCompliant .first true (some (.sample true true))
#guard !coreCompliant .first true none
#guard coreCompliant .y2023 true none
#guard coreCompliant .y2026 false (some (.sample true true))
#guard !coreCompliant .y2023 false (some (.sample false true))
#guard !coreCompliant .y2026 false (some (.sample true false))
#guard mayOmitVariable 2026 true (some 2025)
#guard !mayOmitVariable 2026 true (some 2024)
#guard !mayOmitVariable 2026 false (some 2025)
#guard !mayOmitVariable 2026 true none
#guard Topic.labour.scheduled .first && Topic.ruralDevelopment.scheduled .y2026
#guard !Topic.animalHousingAndManure.scheduled .y2023
#guard !moduleRequired .orchard .y2023 9999999 []
#guard moduleRequired .orchard .y2023 10000000 []
#guard !moduleRequired .vineyard .y2023 10000000 []
#guard moduleRequired .vineyard .y2026 10000000 []
#guard notificationBy 2026 == ⟨2025, 6, 30⟩
-- Strictly below 2% nationally, but exactly 5% in one region.
#guard moduleRequired .irrigation .y2023 0 [⟨500, 10000⟩, ⟨1000, 90000⟩]
#guard !moduleRequired .irrigation .y2023 0 [⟨499, 10000⟩, ⟨1000, 90000⟩]
#guard moduleRequired .irrigation .y2023 0 [⟨2000, 100000⟩]
#guard !moduleRequired .irrigation .y2023 0 [⟨1999, 100000⟩]
#guard !moduleRequired .irrigation .y2026 0 [⟨2000, 100000⟩]
#guard Topic.machinery.sourceAllowed 2023 2022
#guard Topic.orchard.sourceAllowed 2023 2024
#guard !Topic.soil.sourceAllowed 2023 2024
#guard !Topic.vineyard.sourceAllowed 2026 2024
#guard moduleRecordOK .vineyard .y2026 .france false 2025 (.sample true true) true true
#guard !moduleRecordOK .vineyard .y2026 .france false 2025 (.sample true true) true false

/-! ## Art. 10 and Art. 12 -/

private def calendar : Calendar := ⟨2026, ⟨2026, 5, 1⟩, ⟨2026, 9, 30⟩, ⟨2026, 6, 1⟩⟩

#guard (calendar.window (.land 2026)).isSome
#guard (calendar.window (.land 2025)).isNone
#guard calendar.window (.irrigationOrSoil ⟨2026, 2, 28⟩ true) ==
  some (⟨2025, 3, 1⟩, ⟨2026, 2, 28⟩)
#guard (calendar.window (.irrigationOrSoil ⟨2027, 1, 1⟩ true)).isNone
#guard (calendar.window (.livestockOrHousing ⟨2026, 5, 2⟩)).isNone
#guard (calendar.window (.manure ⟨2026, 5, 1⟩)).isSome
#guard (calendar.window (.manure ⟨2026, 4, 30⟩)).isNone
#guard calendar.window (.manure ⟨2027, 4, 30⟩) == some (⟨2026, 5, 1⟩, ⟨2027, 4, 30⟩)
#guard (calendar.window (.manure ⟨2027, 5, 1⟩)).isNone
#guard calendar.window (.labour ⟨2026, 9, 30⟩) == some (⟨2025, 10, 1⟩, ⟨2026, 9, 30⟩)
#guard calendar.window .ruralDevelopment == some (⟨2024, 1, 1⟩, ⟨2026, 12, 31⟩)
#guard (calendar.window (.other ⟨2026, 6, 1⟩)).isSome
#guard transmissionDeadline .first .greece true [] == ⟨2021, 3, 31⟩
#guard transmissionDeadline .first .france false [] == ⟨2022, 3, 31⟩
#guard transmissionDeadline .y2023 .france false [] == ⟨2024, 12, 31⟩
#guard transmissionDeadline .y2026 .portugal true [] == ⟨2027, 12, 31⟩

end EuLaw.Agriculture.IntegratedFarmStatistics.Tests
