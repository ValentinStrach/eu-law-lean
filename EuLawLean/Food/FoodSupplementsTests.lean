import EuLawLean.Food.FoodSupplements

/-!
# Tests for the Food Supplements Directive 2002/46/EC

Realistic cases for Arts. 2, 4, 5, 6, 8 and 10 and Annexes I and II.
-/

namespace EuLaw.Food.FoodSupplementsTests

open EuLaw.Time EuLaw.Food.FoodSupplements

-- Annex I: 13 vitamins and 17 minerals.
#guard allVitamins.length = 13
#guard allMinerals.length = 17
#guard Vitamin.unit .e = "mg α-TE"
#guard Mineral.unit .selenium = "μg"

-- Annex II Part A: four forms of vitamin A, calcidiol monohydrate added by Reg 2025/352.
#guard (annexIIA .a).length = 4
#guard (annexIIA .d).contains "calcidiol monohydrate"
#guard (annexIIA .niacin).contains "nicotinamide riboside chloride"
#guard !(annexIIA .b12).contains "adenosylcobalamin"

-- Annex II Part B: magnesium L-threonate and organic silicon are listed; colloidal silver is not.
#guard annexIIB.contains "magnesium L-threonate"
#guard annexIIB.contains "organic silicon (monomethylsilanetriol)"
#guard !annexIIB.contains "colloidal silver"

-- Art. 2(a): a bulk protein powder is not in dose form; a sachet of powder is.
def bulk : Supplement := { vitaminC with form := .notDoseForm }
#guard bulk.isFoodSupplement = false
#guard vitaminC.isFoodSupplement = true
#guard ({ vitaminC with form := .sachetOfPowder } : Supplement).isFoodSupplement = true

-- Art. 1(2): a medicinal product is outside the scope.
def medicine : Supplement := { vitaminC with medicinalProduct := true }
#guard medicine.inScope = false
#guard compliant ⟨2026, 12, 11⟩ noLimits medicine = false

-- Art. 1(1): only pre-packaged.
def loose : Supplement := { vitaminC with prepacked := false }
#guard compliant ⟨2026, 12, 11⟩ noLimits loose = false

-- Art. 4(6): dossier submitted too late (13 July 2005), or EFSA unfavourable.
def lateDossier : Derogation := ⟨true, true, some ⟨2005, 7, 13⟩, false⟩
def efsaNo : Derogation := ⟨true, true, some ⟨2005, 7, 1⟩, true⟩
def inTime : Derogation := ⟨true, true, some ⟨2005, 7, 12⟩, false⟩
#guard derogationApplies ⟨2008, 1, 1⟩ (some lateDossier) = false
#guard derogationApplies ⟨2008, 1, 1⟩ (some efsaNo) = false
#guard derogationApplies ⟨2009, 12, 31⟩ (some inTime) = true
#guard derogationApplies ⟨2010, 1, 1⟩ (some inTime) = false

-- Art. 4(1): vitamin B12 as "adenosylcobalamin" (not the Annex II wording) fails after 2009.
def b12Wrong : Ingredient := ⟨.vitamin .b12 "adenosylcobalamin", 250, none⟩
#guard art4Ok ⟨2026, 1, 1⟩ b12Wrong = false
#guard art4Ok ⟨2026, 1, 1⟩ ⟨.mineral .magnesium "magnesium bisglycinate", 18750, none⟩ = true

-- Art. 5: a national-style maximum of 1000 mg vitamin C per daily portion.
def cMax : Limits := ⟨fun n => if n = .vitamin .c then some 100000 else none, fun _ => none⟩
#guard amountOk cMax ⟨.vitamin .c "L-ascorbic acid", 8000, none⟩ = true
#guard amountOk cMax ⟨.vitamin .c "L-ascorbic acid", 200000, none⟩ = false
#guard compliant ⟨2026, 12, 11⟩ cMax vitaminC = true

-- Art. 8(3) and Annex XIII Part A: 10 μg vitamin D is 200 %; 5,6 mg zinc is 56 %;
-- sodium has no reference value.
#guard percentRV (.vitamin .d) 1000 = some 200
#guard percentRV (.mineral .zinc) 560 = some 56
#guard percentRV (.mineral .sodium) 5000 = none
#guard percentRV (.vitamin .b1) 110 = some 100

-- Art. 8(3): a wrong percentage breaks the declaration.
def wrongPercent : Supplement :=
  { vitaminC with label := { vitaminC.label with declarations := [⟨.nutrient (.vitamin .c), 8000, true, some 90⟩] } }
#guard declarationsOk wrongPercent = false
#guard compliant ⟨2026, 12, 11⟩ noLimits wrongPercent = false

-- Art. 8(2): amounts per 100 g instead of per daily portion fail.
def per100g : Supplement :=
  { vitaminC with label := { vitaminC.label with declarations := [⟨.nutrient (.vitamin .c), 8000, false, some 100⟩] } }
#guard declarationsOk per100g = false

-- Art. 6(3)(e): missing the out-of-reach statement.
def noChildWarning : Supplement :=
  { vitaminC with label := { vitaminC.label with outOfReachStatement := false } }
#guard particularsOk noChildWarning.label = false
#guard compliant ⟨2026, 12, 11⟩ noLimits noChildWarning = false

-- Art. 6(2): "cures colds" breaches; a health claim does not breach Art. 6(2).
def curesColds : Supplement :=
  { vitaminC with label := { vitaminC.label with claims := [.cures] } }
def healthClaim : Supplement :=
  { vitaminC with label := { vitaminC.label with claims := [.nutritionOrHealthClaim] } }
#guard compliant ⟨2026, 12, 11⟩ noLimits curesColds = false
#guard compliant ⟨2026, 12, 11⟩ noLimits healthClaim = true

-- Art. 7: "your diet cannot give you enough vitamins".
def dietClaim : Supplement :=
  { vitaminC with label := { vitaminC.label with claims := [.dietCannotProvide] } }
#guard art7Ok dietClaim.label = false

-- Art. 10: notification required but not made.
#guard notificationOk true false = false
#guard notificationOk true true = true

-- Arts. 4(6) and 15: the vanadium supplement under the derogation.
#guard compliant ⟨2009, 12, 31⟩ noLimits vanadium = true
#guard compliant ⟨2010, 1, 1⟩ noLimits vanadium = false

end EuLaw.Food.FoodSupplementsTests
