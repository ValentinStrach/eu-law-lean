import EuLawLean.Food.CoffeeExtracts

/-!
# Tests: Directive 1999/4/EC on coffee and chicory extracts

Concrete cases for the scope (Art. 1), the labelling (Art. 2), the Annex dry matter contents
and the transposition dates (Art. 7).
-/

namespace EuLaw.Food.CoffeeExtracts

open EuLaw.Time

/-! ## Arts. 1 and 2: scope and labelling -/

#guard inScope true == false
#guard concentratedAllowed 26 25 == true
#guard concentratedAllowed 25 25 == false
#guard concentratedAllowed 46 45 == true
#guard decaffeinatedAllowed 30 == true
#guard decaffeinatedAllowed 31 == false

/-! ## Annex: dry matter contents -/

#guard inRange 7000 7000 8500 == true
#guard inRange 6900 7000 8500 == false
#guard inRange 8500 7000 8500 == true
#guard inRange 8600 7000 8500 == false
#guard coffeeLiquid.2 == chicoryLiquid.2
#guard coffeeSugarsMax < chicorySugarsMax

/-! ## Art. 7: transposition dates -/

#guard marketingFrom.toDays < prohibitionFrom.toDays

end EuLaw.Food.CoffeeExtracts
