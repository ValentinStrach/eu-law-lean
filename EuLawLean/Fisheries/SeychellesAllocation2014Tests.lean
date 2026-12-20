import EuLawLean.Fisheries.SeychellesAllocation2014

/-!
# Regulation (EU) No 11/2014: tests

Worked cases for `SeychellesAllocation2014.lean`.
-/

namespace EuLaw.Fisheries.SeychellesAllocation2014Tests

open EuLaw.Time EuLaw.Fisheries.SeychellesAllocation2014

#guard allocations.length == 6
#guard totalFor .tunaSeiners == 40
#guard totalFor .surfaceLongliners == 6
#guard totalFor .tunaSeiners + totalFor .surfaceLongliners == 46
#guard allocated .tunaSeiners "Spain" == 22
#guard allocated .surfaceLongliners "Portugal" == 2
#guard stateTotal "Spain" == 24
#guard stateTotal "France" == 18
#guard stateTotal "Spain" + stateTotal "France" + stateTotal "Italy" + stateTotal "Portugal" == 46
#guard confirmationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2014, 1, 10⟩
#guard entryOn published < appliesFrom
#guard appliesFrom.toDays - (entryOn published).toDays == 8

end EuLaw.Fisheries.SeychellesAllocation2014Tests
