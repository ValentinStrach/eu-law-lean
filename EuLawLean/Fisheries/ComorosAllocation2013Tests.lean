import EuLawLean.Fisheries.ComorosAllocation2013

/-!
# Regulation (EU) No 1390/2013: tests

Worked cases for `ComorosAllocation2013.lean`.
-/

namespace EuLaw.Fisheries.ComorosAllocation2013Tests

open EuLaw.Time EuLaw.Fisheries.ComorosAllocation2013

#guard allocations.length == 5
#guard totalFor .tunaSeiners == 42
#guard totalFor .surfaceLongliners == 20
#guard totalFor .tunaSeiners + totalFor .surfaceLongliners == 62
#guard allocated .surfaceLongliners "France" == 9
#guard stateTotal "Spain" == 29
#guard stateTotal "France" == 30
#guard stateTotal "Spain" + stateTotal "France" + stateTotal "Portugal" == 62
#guard confirmationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2013, 12, 22⟩
#guard entryOn published < appliesFrom
#guard appliesFrom.toDays - (entryOn published).toDays == 10

end EuLaw.Fisheries.ComorosAllocation2013Tests
