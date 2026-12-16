import EuLawLean.Energy.WashingMachineLabel

/-!
# Tests for Regulation (EU) 2019/2014: washing machine energy label

Concrete cases: the class scale, the obligated actors, the transitional period and the
repeal date.
-/

namespace EuLaw.Energy.WashingMachineLabel

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- The classes.
#guard classes == ["A", "B", "C", "D", "E", "F", "G"]
#guard rank "A" == 0
#guard rank "G" == 6
#guard better "A" "B" == true
#guard better "G" "A" == false

-- Arts. 4 and 5: the dealers and platforms.
#guard dealerInformed true false == true
#guard platformDuty true == true

-- Arts. 10 and 11: the dates.
#guard entryDate == ⟨2019, 12, 25⟩
#guard inTransitional ⟨2019, 12, 25⟩ == true
#guard inTransitional ⟨2021, 2, 28⟩ == true
#guard inTransitional ⟨2021, 3, 1⟩ == false
#guard repealDate == ⟨2021, 3, 1⟩

end EuLaw.Energy.WashingMachineLabel
