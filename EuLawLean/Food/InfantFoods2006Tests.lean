import EuLawLean.Food.InfantFoods2006

/-!
# Tests for the infant and baby foods

Concrete cases for Commission Directive 2006/125/EC, checked with `#guard`.
-/

namespace EuLaw.Food.InfantFoods2006

open EuLaw.Time

-- Art. 10: entry into force on 26 December 2006, twenty days after the OJ of 6 December 2006.
#guard entryDate == ⟨2006, 12, 26⟩

-- Art. 1: four cereal categories, milks excluded.
#guard cerealCategories.length == 4
#guard appliesTo .milks == false

-- Art. 2: 11 months is an infant, 36 months a young child, 37 not.
#guard isInfant 11 == true
#guard isYoungChild 36 == true
#guard isYoungChild 37 == false

-- Art. 7: the default maximum is 10 micrograms per kg, the control level 3.
#guard maxResidue none == 10
#guard controlLevelMicrograms == 3

-- Art. 8: the four-month minimum age and the gluten statement below six months.
#guard ageAllowed 4 == true
#guard ageAllowed 3 == false
#guard glutenInfoRequired 5 == true
#guard glutenInfoRequired 6 == false

-- Art. 8(2)(b): the 15 % threshold for percentage declarations.
#guard mayDeclarePercentage 14 == false
#guard mayDeclarePercentage 15 == true

end EuLaw.Food.InfantFoods2006
