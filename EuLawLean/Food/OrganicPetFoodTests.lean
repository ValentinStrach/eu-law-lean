import EuLawLean.Food.OrganicPetFood

/-!
# Tests: Regulation (EU) 2023/2419 on the labelling of organic pet food

Concrete cases for the 95 % threshold (Art. 3), the logo (Art. 4), the transitional window
(Art. 5) and entry into force (Art. 6).
-/

namespace EuLaw.Food.OrganicPetFood

open EuLaw.Time

#guard inSalesDescription 9500 == true
#guard inSalesDescription 9499 == false
#guard inIngredientList 9499 == true
#guard huntingLabelling true false == false
#guard samePresentation true true false == false
#guard logoAllowed 9499 == false
#guard inTransition ⟨2021, 12, 31⟩ == false
#guard inTransition ⟨2022, 1, 1⟩ == true
#guard inTransition ⟨2023, 10, 30⟩ == true
#guard inTransition ⟨2023, 10, 31⟩ == false
#guard inForce.toDays == (⟨2023, 10, 30⟩ : Date).toDays
#guard inForce.toDays < logoMandatoryFrom.toDays

end EuLaw.Food.OrganicPetFood
