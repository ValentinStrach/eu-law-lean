import EuLawLean.Food.IrradiatedFoods

/-!
# Tests: Directive 1999/2/EC on foods treated with ionising radiation

Concrete cases for the exclusions (Art. 1), the sources (Art. 3, Annex II), the maximum dose
(Art. 5), labelling (Art. 6), facilities (Art. 7), imports (Art. 9), the safeguard (Art. 14),
entry into force (Art. 16) and the dosimetry (Annex III).
-/

namespace EuLaw.Food.IrradiatedFoods

open EuLaw.Time

/-! ## Art. 1: exclusions -/

#guard inspectionExcluded .neutron 14 10 == true
#guard inspectionExcluded .neutron 14 11 == false
#guard inspectionExcluded .other 5 500 == true
#guard inspectionExcluded .other 5 501 == false

/-! ## Art. 3 and Annex II: sources -/

#guard sourceAllowed .xray 5 == true
#guard sourceAllowed .xray 6 == false
#guard sourceAllowed .electrons 10 == true
#guard sourceAllowed .electrons 11 == false
#guard sourceAllowed .gamma 100 == true

/-! ## Arts. 5 and 6: maximum dose and labelling -/

#guard withinMaxDose 1000 1000 == true
#guard withinMaxDose 1001 1000 == false
#guard chemicalTreatmentAllowed true == false
#guard ordinaryIngredientLabelled 10 == false
#guard irradiatedIngredientLabelled 10 == true
#guard irradiatedIngredientLabelled 24 == true

/-! ## Arts. 7 to 10: facilities and imports -/

#guard facilityApproved { codexCompliant := true, responsiblePerson := false } == false
#guard importAllowed true false == false
#guard importAllowed false true == false
#guard packagingSuitable false == false

/-! ## Art. 14: safeguard -/

#guard maySuspend false == false
#guard adaptationAllowed true false == false
#guard mayMaintain false == true

/-! ## Arts. 15 and 16: transposition and entry into force -/

#guard permitBy.toDays < prohibitBy.toDays
#guard inForce.toDays == (⟨1999, 3, 20⟩ : Date).toDays
#guard inForce.toDays < permitBy.toDays

/-! ## Annex III: dosimetry -/

#guard proportionalAssumed 10000 == true
#guard proportionalAssumed 10001 == false
#guard ratioOk 30 10 == true
#guard ratioOk 31 10 == false
#guard validationCount 2 == false
#guard validationCount 3 == true
#guard validationCount 5 == true
#guard validationCount 6 == false

end EuLaw.Food.IrradiatedFoods
