import EuLawLean.Food.Sugars

/-!
# Tests: Directive 2001/111/EC on certain sugars

Concrete cases for the scope (Art. 1), the labelling (Art. 2), the ratios and invert sugar
ranges of Annex A, and the transposition dates (Arts. 7 and 8).
-/

namespace EuLaw.Food.Sugars

open EuLaw.Time

/-! ## Arts. 1 and 2: scope and labelling -/

#guard inScope .icing == false
#guard inScope .ordinary == true
#guard netWeightRequired 20 == true
#guard netWeightRequired 19 == false
#guard renamed 500 == false
#guard renamed 501 == true

/-! ## Annex A: ratios and invert sugar -/

#guard ratioWithin 2 8 == true
#guard ratioWithin 1 8 == false
#guard isInvertSolution 5000 == true
#guard isInvertSolution 5001 == false
#guard isInvertSyrup 5001 == true
#guard isInvertSyrup 5000 == false

/-! ## Arts. 7 and 8: dates -/

#guard marketingFrom.toDays < prohibitionFrom.toDays
#guard published.toDays < marketingFrom.toDays

end EuLaw.Food.Sugars
