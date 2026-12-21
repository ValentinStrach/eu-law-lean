import EuLawLean.Fisheries.CapeVerdeAllocation2014

/-!
# Regulation (EU) No 1385/2014: tests

Worked cases for `CapeVerdeAllocation2014.lean`.
-/

namespace EuLaw.Fisheries.CapeVerdeAllocation2014Tests

open EuLaw.Time EuLaw.Fisheries.CapeVerdeAllocation2014

#guard allocations.length == 7
#guard totalFor .tunaSeiners == 28
#guard totalFor .surfaceLongliners == 30
#guard totalFor .poleAndLine == 13
#guard totalFor .tunaSeiners + totalFor .surfaceLongliners + totalFor .poleAndLine == 71
#guard stateTotal "Spain" == 46
#guard stateTotal "France" == 16
#guard stateTotal "Portugal" == 9
#guard stateTotal "Spain" + stateTotal "France" + stateTotal "Portugal" == 71
#guard confirmationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2014, 12, 25⟩
#guard appliesFrom ⟨2014, 11, 1⟩ == ⟨2014, 11, 1⟩

end EuLaw.Fisheries.CapeVerdeAllocation2014Tests
