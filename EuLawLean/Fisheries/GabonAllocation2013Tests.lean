import EuLawLean.Fisheries.GabonAllocation2013

/-!
# Regulation (EU) No 897/2013: tests

Worked cases for `GabonAllocation2013.lean`.
-/

namespace EuLaw.Fisheries.GabonAllocation2013Tests

open EuLaw.Time EuLaw.Fisheries.GabonAllocation2013

#guard allocations.length == 4
#guard totalFor .freezerSeiners == 27
#guard totalFor .poleAndLine == 8
#guard totalFor .freezerSeiners + totalFor .poleAndLine == 35
#guard stateTotal "Spain" == 22
#guard stateTotal "France" == 13
#guard stateTotal "Spain" + stateTotal "France" == 35
#guard confirmationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2013, 9, 21⟩
#guard appliesFrom ⟨2013, 4, 24⟩ == ⟨2013, 4, 24⟩

end EuLaw.Fisheries.GabonAllocation2013Tests
