import EuLawLean.Fisheries.MozambiqueAllocation2012

/-!
# Regulation (EU) No 134/2012: tests

Worked cases for `MozambiqueAllocation2012.lean`.
-/

namespace EuLaw.Fisheries.MozambiqueAllocation2012Tests

open EuLaw.Time EuLaw.Fisheries.MozambiqueAllocation2012

#guard allocations.length == 7
#guard totalFor .tunaSeiners == 43
#guard totalFor .surfaceLongliners == 32
#guard totalFor .tunaSeiners + totalFor .surfaceLongliners == 75
#guard stateTotal "Spain" == 38
#guard stateTotal "France" == 28
#guard stateTotal "Spain" + stateTotal "France" + stateTotal "Italy" + stateTotal "Portugal" + stateTotal "United Kingdom" == 75
#guard confirmationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2012, 2, 18⟩
#guard appliesFrom < entryOn published
#guard (entryOn published).toDays - appliesFrom.toDays == 17

end EuLaw.Fisheries.MozambiqueAllocation2012Tests
