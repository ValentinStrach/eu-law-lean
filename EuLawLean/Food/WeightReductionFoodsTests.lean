import EuLawLean.Food.WeightReductionFoods

/-!
# Tests for the foods for weight reduction

Concrete cases for Commission Directive 96/8/EC, checked with `#guard`.
-/

namespace EuLaw.Food.WeightReductionFoods

open EuLaw.Time

-- Art. 7: entry into force on 26 March 1996, twenty days after the OJ of 6 March 1996.
#guard entryDate == ⟨1996, 3, 26⟩

-- Art. 5(1): the two sales names.
#guard salesName .totalDietReplacement == "Total diet replacement for weight control"
#guard salesName .mealReplacement == "Meal replacement for weight control"

-- Art. 4: the single package only for the total diet replacement.
#guard samePackageRequired .totalDietReplacement == true
#guard samePackageRequired .mealReplacement == false

-- Art. 5(2)(d): the polyol statement above 20 g per day only.
#guard polyolStatementRequired 20 == false
#guard polyolStatementRequired 21 == true

-- Art. 6: the trade dates.
#guard transpositionDeadline == ⟨1997, 9, 30⟩
#guard tradePermitted == ⟨1997, 10, 1⟩
#guard tradeProhibited == ⟨1999, 3, 31⟩

end EuLaw.Food.WeightReductionFoods
