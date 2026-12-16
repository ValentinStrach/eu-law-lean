import EuLawLean.Food.JamsAndMarmalades

/-!
# Tests: Directive 2001/113/EC on jams, jellies and marmalades

Concrete cases for the scope (Art. 1), the labelling (Art. 2), the ingredients (Art. 4), the
delegation (Art. 6), the dates (Arts. 8 and 9) and the Annex I minimum fruit contents.
-/

namespace EuLaw.Food.JamsAndMarmalades

open EuLaw.Time

/-! ## Arts. 1 and 2: scope and labelling -/

#guard inScope true true == false
#guard inScope true false == true
#guard descending [3, 2, 1] == true
#guard descending [3, 1, 2] == false
#guard mixedFruitAllowed 2 == false
#guard mixedFruitAllowed 3 == true
#guard fruitPer100g 450 == 45
#guard fruitPer100g 500 == 50

/-! ## Arts. 3 and 4: national provisions and ingredients -/

#guard nationalProvisionAllowed false == false
#guard usable false false == false
#guard usable false true == true

/-! ## Annex I: minimum fruit contents -/

#guard minFruitPerKg false .general == 450
#guard minFruitPerKg true .general == 500
#guard minFruitPerKg false .ginger == 180
#guard minFruitPerKg true .passionFruit == 100
#guard fruitsNotMixedInExtraJam.length == 9
#guard treatedAsFruit.length == 8

/-! ## Arts. 8 and 9: dates -/

#guard marketingFrom.toDays < prohibitionFrom.toDays
#guard published.toDays < marketingFrom.toDays

end EuLaw.Food.JamsAndMarmalades
