import EuLawLean.Fisheries.MicronesiaAllocation2011

/-!
# Regulation (EU) No 156/2011: tests

Worked cases for `MicronesiaAllocation2011.lean`.
-/

namespace EuLaw.Fisheries.MicronesiaAllocation2011Tests

open EuLaw.Time EuLaw.Fisheries.MicronesiaAllocation2011

#guard allocations.length == 3
#guard totalFor .tunaSeiners == 6
#guard totalFor .surfaceLongliners == 12
#guard totalFor .tunaSeiners + totalFor .surfaceLongliners == 18
#guard stateTotal "Spain" == 17
#guard stateTotal "Spain" + stateTotal "France" == 18
#guard authorisationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2011, 2, 26⟩

end EuLaw.Fisheries.MicronesiaAllocation2011Tests
