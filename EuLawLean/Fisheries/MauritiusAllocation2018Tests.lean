import EuLawLean.Fisheries.MauritiusAllocation2018

/-!
# Regulation (EU) 2018/76: tests

Worked cases for `MauritiusAllocation2018.lean`.
-/

namespace EuLaw.Fisheries.MauritiusAllocation2018Tests

open EuLaw.Time EuLaw.Fisheries.MauritiusAllocation2018

#guard allocations.length == 6
#guard totalFor .tunaSeiners == 40
#guard totalFor .surfaceLongLiners == 45
#guard totalFor .tunaSeiners + totalFor .surfaceLongLiners == 85
#guard stateTotal "France" == 45
#guard stateTotal "Spain" == 34
#guard stateTotal "France" + stateTotal "Spain" + stateTotal "Portugal" + stateTotal "Italy" == 85
#guard authorisationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2018, 1, 22⟩
#guard decide (appliesFrom < entryOn published)
#guard (entryOn published).toDays - appliesFrom.toDays == 45

end EuLaw.Fisheries.MauritiusAllocation2018Tests
