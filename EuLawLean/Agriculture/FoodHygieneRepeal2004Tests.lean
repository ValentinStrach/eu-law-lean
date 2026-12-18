import EuLawLean.Agriculture.FoodHygieneRepeal2004

namespace EuLaw.Agriculture.FoodHygieneRepeal2004Tests

open EuLaw.Agriculture.FoodHygieneRepeal2004
open EuLaw.Time

/-! Concrete cases for Directive 2004/41/EC. -/

/-! ### Art. 2: the repealed Directives -/

#guard repealedDirectives.length == 16
#guard repealedDirectives.eraseDups.length == 16
#guard repealedDirectives.contains "64/433" == true
#guard repealedDirectives.contains "94/65" == true
#guard repealedDirectives.contains "85/73" == false

/-! ### Art. 3, 4 and 6: lists -/

#guard amendments92118.length == 3
#guard successorActs.length == 3
#guard continuingActs.length == 4
#guard annexAChapters.length == 2

/-! ### Art. 4(2): criteria pending adoption -/

#guard criteriaContinue false == true
#guard criteriaContinue true == false

/-! ### Art. 5: live animals only from 2005 -/

#guard keepsAnimalHealthRules .liveAnimals == true
#guard keepsAnimalHealthRules .meat == false
#guard liveAnimalsOnlyDate == ⟨2005, 1, 1⟩
#guard adoptionDate == ⟨2004, 4, 21⟩

/-! ### Art. 7 and Art. 8: boundaries at the relevant date -/

#guard decisionApplies ⟨2006, 1, 1⟩ ⟨2006, 1, 1⟩ == true
#guard decisionApplies ⟨2006, 1, 2⟩ ⟨2006, 1, 1⟩ == false
#guard transposesBy ⟨2006, 1, 1⟩ ⟨2006, 1, 1⟩ == true
#guard transposesBy ⟨2006, 1, 2⟩ ⟨2006, 1, 1⟩ == false

/-! ### Art. 9: entry into force -/

#guard entryDate == ⟨2004, 4, 30⟩
#guard entryDate.toDays < liveAnimalsOnlyDate.toDays

end EuLaw.Agriculture.FoodHygieneRepeal2004Tests
