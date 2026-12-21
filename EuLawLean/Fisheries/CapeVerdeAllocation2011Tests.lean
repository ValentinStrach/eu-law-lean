import EuLawLean.Fisheries.CapeVerdeAllocation2011

/-!
# Regulation (EU) No 660/2011: tests

Worked cases for `CapeVerdeAllocation2011.lean`.
-/

namespace EuLaw.Fisheries.CapeVerdeAllocation2011Tests

open EuLaw.Time EuLaw.Fisheries.CapeVerdeAllocation2011

#guard allocations.length == 6
#guard totalFor .tunaSeiners == 28
#guard totalFor .surfaceLongliners == 35
#guard totalFor .poleAndLine == 11
#guard totalFor .tunaSeiners + totalFor .surfaceLongliners + totalFor .poleAndLine == 74
#guard stateTotal "Spain" == 49
#guard stateTotal "France" == 16
#guard stateTotal "Spain" + stateTotal "France" + stateTotal "Portugal" == 74
#guard authorisationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2011, 7, 10⟩
#guard entryOn published < appliesFrom
#guard appliesFrom.toDays - (entryOn published).toDays == 53

end EuLaw.Fisheries.CapeVerdeAllocation2011Tests
