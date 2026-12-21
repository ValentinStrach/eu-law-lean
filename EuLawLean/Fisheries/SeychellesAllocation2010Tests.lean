import EuLawLean.Fisheries.SeychellesAllocation2010

/-!
# Regulation (EU) No 1263/2010: tests

Worked cases for `SeychellesAllocation2010.lean`.
-/

namespace EuLaw.Fisheries.SeychellesAllocation2010Tests

open EuLaw.Time EuLaw.Fisheries.SeychellesAllocation2010

#guard allocations.length == 6
#guard totalFor .tunaSeiners == 48
#guard totalFor .surfaceLongliners == 12
#guard totalFor .tunaSeiners + totalFor .surfaceLongliners == 60
#guard allocated .tunaSeiners "France" == 23
#guard stateTotal "France" == 28
#guard stateTotal "Spain" == 24
#guard stateTotal "France" + stateTotal "Spain" + stateTotal "Portugal" + stateTotal "Italy" == 60
#guard authorisationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2010, 12, 31⟩
#guard entryOn published < appliesFrom
#guard appliesFrom.toDays - (entryOn published).toDays == 18

end EuLaw.Fisheries.SeychellesAllocation2010Tests
