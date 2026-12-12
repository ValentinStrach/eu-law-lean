import EuLawLean.Agriculture.AgriculturalInputOutput

/-!
# Regulation (EU) 2022/2379, boundary cases

The sample concerns a Member State with 10 000 LSU and 110 000 ha UAA, including
10 000 ha of kitchen gardens. Union area and national professional use are distinct.
-/

namespace EuLaw.Agriculture.AgriculturalInputOutput.Tests

open EuLaw.Time

-- Art. 2(1), Art. 3 and Annex (a).
#guard agriculturalActivity true .maintenance016
#guard !agriculturalActivity true .other016
#guard agriculturalActivity true .semiDomesticatedOrOtherLiveAnimals0149
#guard !agriculturalActivity true .insects0149
#guard agriculturalActivity true .apiculture0149
#guard !agriculturalActivity false .apiculture0149
#guard inFrame false .commonLand && inFrame false .processing
#guard !inFrame false .nonFarmEnterpriseTrade && inFrame true .nonFarmEnterpriseTrade
#guard !hatcheryProductionInScope 999
#guard !hatcheryProductionInScope 1000
#guard hatcheryProductionInScope 1001

/-- Art. 4(2)-(5). National use here is measured in grams of active substances.
Market data cover 500 distinct products. Union UAA is 160 million hectares. -/
private def sample : Evidence where
  representative := true
  livestock := ⟨9_500_000, 10_000_000⟩
  area := ⟨1_100_000_000, 100_000_000, 950_000_000⟩
  related := true
  fertilisingProducts := true
  market := ⟨500, 500⟩
  allMarketSubstances := true
  useData := ⟨true, true, ⟨1_200_000_000_000, 1_600_000_000_000⟩, ⟨850_000, 1_000_000⟩⟩

/-- Art. 4. Check a scheduled series under the current reading for 2028. -/
private def check (t : Detail) (e : Evidence) := coverage t (currentDuties false) 2028 e

-- Art. 4(1)-(2). A milli-LSU matters. The 95 % floor is inclusive.
#guard check .livestock {sample with livestock := ⟨9_499_999, 10_000_000⟩} = some false
#guard check .livestock sample = some true
#guard check .livestock {sample with livestock := ⟨9_500_001, 10_000_000⟩} = some true
#guard check .meat {sample with related := false} = some false
#guard check .farmMilk {sample with area := ⟨100, 0, 0⟩} = some true
#guard !(Share.mk 19 21).meets 95 && (Share.mk 20 21).meets 95
#guard (Share.mk 0 0).meets 95 && !(Share.mk 1 0).meets 95

-- Art. 4(3)-(4). The same land test applies to crops and fertiliser nutrients.
-- Counting gardens in the denominator would wrongly reject the sample.
#guard check .permanentCrops {sample with livestock := ⟨0, 100⟩} = some true
#guard check .arableAndPermanentGrass sample = some true
#guard check .grassManagement {sample with related := false} = some false
#guard check .horticulture {sample with area := {sample.area with coveredOutsideGardens := 949_999_999}} = some false
#guard check .horticulture {sample with area := {sample.area with coveredOutsideGardens := 950_000_001}} = some true
#guard !(NationalArea.mk 100 101 0).meets
#guard !(NationalArea.mk 100 10 91).meets
#guard check .organicFertilisers {sample with area := ⟨1100, 100, 949⟩} = some false
#guard check .organicFertilisers sample = some true
#guard check .inorganicFertilisers {sample with area := ⟨1100, 100, 951⟩} = some true
#guard check .inorganicFertilisers {sample with related := false} = some false
#guard check .inorganicFertilisers {sample with fertilisingProducts := false} = some false
#guard check .cereals {sample with fertilisingProducts := false} = some true

-- Art. 4(1), (4). A nutrient balance or a price is not the fertiliser nutrients topic.
#guard check .nitrogenDeposition {sample with area := ⟨100, 0, 0⟩} = some true
#guard check .fertiliserPrices {sample with fertilisingProducts := false} = some true
#guard check .livestockExcretion {sample with representative := false} = some false
#guard check .priceIndices {sample with representative := false} = some false

-- Art. 4(5)(a). A single missing product or substance defeats complete coverage.
#guard check .placedOnMarket {sample with market := ⟨499, 500⟩} = some false
#guard check .placedOnMarket sample = some true
#guard check .placedOnMarket {sample with market := ⟨501, 500⟩} = some false
#guard check .placedOnMarket {sample with allMarketSubstances := false} = some false

/-- Art. 4(5)(b) and Art. 14. Vary one national or Union numerator at a time. -/
private def useSample (national union : Nat) : Evidence :=
  {sample with useData := {sample.useData with
    nationalUse := ⟨national, 1_000_000⟩, unionArea := ⟨union, 1_600_000⟩}}

-- Art. 14(1). The harvest year is 2026 only. Placement remains annual.
#guard coverage .useInAgriculture (currentDuties false) 2025 sample = none
#guard coverage .useInAgriculture (currentDuties false) 2026 (useSample 0 1_199_999) = some false
#guard coverage .useInAgriculture (currentDuties false) 2026 (useSample 0 1_200_000) = some true
#guard coverage .useInAgriculture (currentDuties false) 2026 (useSample 0 1_200_001) = some true
#guard coverage .useInAgriculture (currentDuties false) 2027 sample = none
#guard coverage .placedOnMarket (currentDuties false) 2025 sample = some true
#guard coverage .placedOnMarket (currentDuties false) 2027 sample = some true
#guard transitionalDeadline .placedOnMarket 2024 = none
#guard transitionalDeadline .placedOnMarket 2025 = some ⟨2026, 12, 31⟩
#guard transitionalDeadline .placedOnMarket 2027 = some ⟨2028, 12, 31⟩
#guard transitionalDeadline .placedOnMarket 2028 = none
#guard transitionalDeadline .useInAgriculture 2025 = none
#guard transitionalDeadline .useInAgriculture 2026 = some ⟨2027, 12, 31⟩
#guard transitionalDeadline .useInAgriculture 2027 = none

-- Art. 4(5)(b). Both percentages and the list must pass in ordinary years.
#guard check .useInAgriculture (useSample 849_999 1_200_000) = some false
#guard check .useInAgriculture sample = some true
#guard check .useInAgriculture (useSample 850_001 1_200_000) = some true
#guard check .useInAgriculture (useSample 1_000_000 1_199_999) = some false
#guard check .useInAgriculture (useSample 1_000_000 1_200_001) = some true
#guard check .useInAgriculture {sample with useData := {sample.useData with commonCropsIncluded := false}} = some false
#guard check .useInAgriculture {sample with useData := {sample.useData with areasAndSubstances := false}} = some false

/-- Art. 4(5)(b). Hypothetical duty to transmit electronically from 31 December 2029. -/
private def mandate : RecordDuties := ⟨some ⟨2027, 1, 1⟩, some ⟨2029, 12, 31⟩⟩

#guard useRule mandate 2028 = some .ordinary
#guard useRule mandate 2029 = some .ordinary
#guard useRule mandate 2030 = some .increased
#guard useRule {mandate with transmitToAuthorities := some ⟨2030, 1, 1⟩} 2030 = some .ordinary
#guard coverage .useInAgriculture mandate 2030 (useSample 949_999 1_200_000) = some false
#guard coverage .useInAgriculture mandate 2030 (useSample 950_000 1_200_000) = some true
#guard coverage .useInAgriculture mandate 2030 (useSample 950_001 1_200_000) = some true

-- Art. 14(2). One day late means fallback, with annual reporting once timely.
#guard useRule ⟨some ⟨2026, 12, 31⟩, none⟩ 2028 = some .ordinary
#guard useRule (currentDuties true) 2028 = some .ordinary
#guard useRule ⟨some ⟨2027, 1, 2⟩, none⟩ 2028 = some .commonList
#guard useRule ⟨some ⟨2027, 1, 2⟩, none⟩ 2029 = some .ordinary
#guard useRule ⟨none, none⟩ 2029 = none
#guard useRule ⟨none, some ⟨2026, 1, 1⟩⟩ 2030 = some .commonList
#guard applicableSeries .useInAgriculture mandate 2026 = [⟨.once, .year, true, false⟩]
#guard applicableSeries .useInAgriculture ⟨none, none⟩ 2028 = [⟨.biennial, .year, true, false⟩]
#guard applicableSeries .useInAgriculture mandate 2028 = [⟨.annual, .year, true, false⟩]

-- Art. 5 and Annex. The two livestock windows carry different dimensions.
#guard Detail.livestock.series.take 2 =
  [⟨.twiceAYear, .mayOrJune, false, false⟩, ⟨.twiceAYear, .novemberOrDecember, true, true⟩]
#guard Detail.animalDelivery.series.map Series.period = [.fourQuarters, .threeHalfYears, .twoHalfYears]
#guard Detail.horticulture.series = [⟨.subannual, .year, false, false⟩, ⟨.annual, .year, true, false⟩]
#guard Detail.energyPrices.series.map Series.frequency = [.annual, .everyFiveYears]
#guard Detail.organicFertilisers.series = [⟨.everyThreeYears, .year, false, false⟩]
#guard Detail.grassManagement.series = [⟨.threePerDecade, .year, false, false⟩]
#guard Detail.manureWithdrawals.series = [⟨.everyFiveYears, .year, false, false⟩]
#guard regularReturn ⟨.twiceAYear, .mayOrJune, false, false⟩ .france 0
  true true false true true true true
#guard !regularReturn ⟨.twiceAYear, .mayOrJune, false, false⟩ .france 0
  true false false true true true true

/-- Art. 5(5). An otherwise complete farm milk return. -/
private def milkReturn (state : EuLaw.Institutions.MemberState) (level : Nat) (organic : Bool) :=
  regularReturn ⟨.annual, .year, true, true⟩ state level true true organic true true true true

#guard milkReturn .germany 1 true && milkReturn .germany 2 true
#guard !milkReturn .germany 3 true
#guard !milkReturn .france 1 true && milkReturn .france 2 true
#guard !milkReturn .france 2 false
#guard mayOmit true true && !mayOmit true false && !mayOmit false true

-- Art. 5(8), (10)-(11). Five-year caps, date freeze and initial 101-day interval.
#guard topicChangeLimits 3 0 && topicChangeLimits 4 1 && !topicChangeLimits 5 1
#guard !topicChangeLimits 4 2 && !topicChangeLimits 0 1
#guard variableLimit true 99 10 && variableLimit true 100 10 && !variableLimit true 101 10
#guard variableLimit false 101 0 && variableLimit true 101 101
#guard !deadlineChange ⟨2029, 12, 31⟩ 100 110 true true
#guard !deadlineChange ⟨2030, 1, 1⟩ 100 79 true false
#guard deadlineChange ⟨2030, 1, 1⟩ 100 80 true false
#guard deadlineChange ⟨2030, 1, 2⟩ 100 81 true false
#guard !deadlineChange ⟨2030, 1, 2⟩ 101 80 true false
#guard deadlineChange ⟨2030, 1, 2⟩ 101 81 true false
#guard !deadlineChange ⟨2030, 1, 2⟩ 101 70 false true
#guard deadlineChange ⟨2030, 1, 2⟩ 101 70 true true

-- Arts. 4, 5, 6, 7, 9 and 14. Twelve months' notice and ad hoc collections.
#guard timelySpecification ⟨2025, 12, 31⟩ ⟨2027, 1, 1⟩
#guard timelySpecification ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩
#guard !timelySpecification ⟨2026, 1, 2⟩ ⟨2027, 1, 1⟩
#guard timelySpecification ⟨2027, 2, 28⟩ ⟨2028, 2, 29⟩
#guard !adHocLimits 2023 49 none ⟨2023, 5, 1⟩ []
#guard adHocLimits 2024 49 none ⟨2024, 5, 1⟩ []
#guard adHocLimits 2025 50 none ⟨2025, 5, 1⟩ []
#guard !adHocLimits 2025 51 none ⟨2025, 5, 1⟩ []
#guard !adHocLimits 2028 50 (some ⟨2026, 3, 1⟩) ⟨2028, 2, 29⟩ []
#guard !adHocLimits 2028 50 (some ⟨2026, 3, 1⟩) ⟨2028, 3, 1⟩ []
#guard adHocLimits 2028 50 (some ⟨2026, 3, 1⟩) ⟨2028, 3, 2⟩ []

-- Art. 7. Two national losses can jointly exceed the Union ceiling.
#guard frequencyExemptionPossible true true 49 1000
#guard frequencyExemptionPossible true true 50 1000
#guard !frequencyExemptionPossible true true (25 + 26) 1000
#guard !frequencyExemptionPossible false true 1 1000
#guard !frequencyExemptionPossible true false 1 1000
#guard productionExemptionPossible .meat true true
#guard !productionExemptionPossible .landRents true true
#guard !productionExemptionPossible .permanentCrops true false

-- Arts. 8 and 9. Notice in the preceding year and price index bases.
#guard sourceConditions true false 2028 none
#guard !sourceConditions true true 2028 (some ⟨2026, 12, 31⟩)
#guard sourceConditions true true 2028 (some ⟨2027, 1, 1⟩)
#guard sourceConditions true true 2028 (some ⟨2027, 12, 31⟩)
#guard !sourceConditions true true 2028 (some ⟨2028, 1, 1⟩)
#guard !sourceConditions false false 2028 none
#guard !priceBaseYear 2024 && priceBaseYear 2025 && !priceBaseYear 2026 && priceBaseYear 2030

-- Arts. 10 and 18. Distinguish the first deadline from the earliest first return.
#guard qualityDeadline .landPrices 0 = some ⟨2028, 6, 30⟩
#guard qualityDeadline .placedOnMarket 1 = some ⟨2031, 6, 30⟩
#guard qualityDeadline .priceIndices 0 = none && qualityDeadline .rebasing 1 = none
#guard !indexReport ⟨2028, 12, 30⟩ ⟨2028, 12, 30⟩ 0 true
#guard indexReport ⟨2028, 12, 31⟩ ⟨2028, 12, 31⟩ 0 true
#guard indexReport ⟨2029, 1, 1⟩ ⟨2029, 1, 1⟩ 0 true
#guard !indexReport ⟨2029, 1, 1⟩ ⟨2033, 1, 1⟩ 1 true
#guard indexReport ⟨2029, 1, 1⟩ ⟨2034, 1, 1⟩ 1 true
#guard !indexReport ⟨2029, 1, 1⟩ ⟨2034, 1, 1⟩ 1 false
#guard !indexReport ⟨2029, 1, 1⟩ ⟨2035, 1, 1⟩ 1 true
#guard implementationDeadline 0 = ⟨2029, 12, 31⟩
#guard implementationDeadline 1 = ⟨2034, 12, 31⟩

-- Arts. 13 and 16. Cents, whole months and a three-month request deadline.
#guard withinGrantCap 9499 10000 && withinGrantCap 9500 10000 && !withinGrantCap 9501 10000
#guard requestDeadline entryDate [] = ⟨2023, 3, 27⟩
#guard requestDeadline entryDate [⟨2023, 3, 27⟩] = ⟨2023, 3, 28⟩
#guard derogationPossible false true true entryDate ⟨2023, 3, 26⟩ [] 35
#guard derogationPossible false true true entryDate ⟨2023, 3, 27⟩ [] 36
#guard !derogationPossible false true true entryDate ⟨2023, 3, 28⟩ [] 36
#guard !derogationPossible false true true entryDate ⟨2023, 3, 27⟩ [] 37
#guard !derogationPossible true true true entryDate ⟨2023, 3, 27⟩ [] 12
#guard !derogationPossible false false true entryDate ⟨2023, 3, 27⟩ [] 12
#guard !derogationPossible false true false entryDate ⟨2023, 3, 27⟩ [] 12

-- Arts. 21 and 22. A straddling period still engages the former reporting rules.
#guard entryDate = ⟨2022, 12, 27⟩
#guard appliesFrom = ⟨2025, 1, 1⟩
#guard oldReportingSurvives ⟨2024, 12, 31⟩
#guard !oldReportingSurvives ⟨2025, 1, 1⟩ && !oldReportingSurvives ⟨2025, 1, 2⟩
#guard coverage .meat mandate 2024 sample = none
#guard coverage .meat mandate 2025 sample = some true
#guard applicableSeries .farmMilk mandate 2024 = []
#guard applicableSeries .farmMilk mandate 2025 = [⟨.annual, .year, true, true⟩]

end EuLaw.Agriculture.AgriculturalInputOutput.Tests
