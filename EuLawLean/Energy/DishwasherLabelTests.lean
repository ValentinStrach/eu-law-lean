import EuLawLean.Energy.DishwasherLabel

/-!
# Tests for Regulation (EU) 2019/2017: dishwasher energy label

Concrete cases: the scope exclusions, the classes, the actors and the dates.
-/

namespace EuLaw.Energy.DishwasherLabel

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the scope.
#guard covered none == true
#guard covered (some .machinery) == false
#guard covered (some .separateConverter) == false

-- The classes.
#guard classes.length == 7
#guard better "A" "B" == true
#guard better "B" "A" == false

-- Arts. 4 and 5: the actors.
#guard dealerInformed true false == true
#guard platformDuty false == false

-- Arts. 10 and 11: the dates.
#guard entryDate == ⟨2019, 12, 25⟩
#guard inTransitional ⟨2019, 12, 25⟩ == true
#guard inTransitional ⟨2021, 2, 28⟩ == true
#guard inTransitional ⟨2021, 3, 1⟩ == false
#guard repealDate == ⟨2021, 3, 1⟩

end EuLaw.Energy.DishwasherLabel
