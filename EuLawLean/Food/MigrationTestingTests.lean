import EuLawLean.Food.MigrationTesting

/-!
# Tests: Directive 82/711/EEC on migration testing

Concrete cases for the plastics definition and multi-layer exclusion (Art. 1), the limits
(Art. 2), the worst-case test conditions (Art. 3), the Annex Table 3 bands and the food
simulants of Annex Chapter I.
-/

namespace EuLaw.Food.MigrationTesting

/-! ## Art. 1: plastics and multi-layer materials -/

#guard isPlastic .silicone == true
#guard isPlastic .rubber == false
#guard appliesToMultilayer { contactLayerPlastic := true, allLayersPlastic := false } == false
#guard appliesToMultilayer { contactLayerPlastic := true, allLayersPlastic := true } == true

/-! ## Arts. 2 and 3: limits and worst-case conditions -/

#guard withinLimit 10 10 == true
#guard withinLimit 11 10 == false
#guard covers 14400 40 60 20 == true
#guard covers 1440 20 60 70 == false
#guard covers 60 100 120 100 == false

/-! ## Annex Chapter I: food types and simulants -/

#guard foodTypeFor 45 false false == (FoodType.acidic)
#guard foodTypeFor 46 false false == (FoodType.aqueous)
#guard foodTypeFor 0 true false == (FoodType.alcoholic)
#guard foodTypeFor 0 false true == (FoodType.fatty)
#guard simulantOf .aqueous == (Simulant.a)

/-! ## Annex Chapter II: Table 3 -/

#guard testTimeMinutes 5 == none
#guard testTimeMinutes 6 == some 30
#guard testTimeMinutes 1440 == some 1440
#guard testTimeMinutes 1441 == some 14400
#guard testTempCelsius 5 == 5
#guard testTempCelsius 6 == 20
#guard testTempCelsius 101 == 121
#guard testTempCelsius 151 == 175

/-! ## Arts. 4 and Annex general rules -/

#guard mayAdapt 2 == true
#guard mayAdapt 1 == false
#guard substituteAllowed false == false
#guard mayOmit false == false

end EuLaw.Food.MigrationTesting
