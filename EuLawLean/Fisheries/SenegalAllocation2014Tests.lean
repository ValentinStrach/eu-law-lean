import EuLawLean.Fisheries.SenegalAllocation2014

/-!
# Regulation (EU) No 1118/2014: tests

Worked cases for `SenegalAllocation2014.lean`.
-/

namespace EuLaw.Fisheries.SenegalAllocation2014Tests

open EuLaw.Time EuLaw.Fisheries.SenegalAllocation2014

#guard allocations.length == 5
#guard totalFor .tunaSeiners == 28
#guard totalFor .poleAndLine == 8
#guard totalFor .trawlers == 2
#guard totalFor .tunaSeiners + totalFor .poleAndLine + totalFor .trawlers == 38
#guard stateTotal "Spain" == 25
#guard stateTotal "France" == 13
#guard stateTotal "Spain" + stateTotal "France" == 38
#guard confirmationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2014, 10, 24⟩
#guard appliesFrom ⟨2014, 9, 1⟩ == ⟨2014, 9, 1⟩

end EuLaw.Fisheries.SenegalAllocation2014Tests
