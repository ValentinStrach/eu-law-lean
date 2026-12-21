import EuLawLean.Fisheries.MauritiusAllocation2012

/-!
# Regulation (EU) No 999/2012: tests

Worked cases for `MauritiusAllocation2012.lean`.
-/

namespace EuLaw.Fisheries.MauritiusAllocation2012Tests

open EuLaw.Time EuLaw.Fisheries.MauritiusAllocation2012

#guard allocations.length == 7
#guard totalFor .tunaSeiners == 41
#guard totalFor .surfaceLongliners == 45
#guard totalFor .tunaSeiners + totalFor .surfaceLongliners == 86
#guard stateTotal "France" == 45
#guard stateTotal "Spain" == 34
#guard stateTotal "France" + stateTotal "Spain" + stateTotal "Portugal" + stateTotal "Italy" + stateTotal "United Kingdom" == 86
#guard authorisationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2012, 10, 31⟩
#guard appliesFrom ⟨2012, 10, 1⟩ == ⟨2012, 10, 1⟩

end EuLaw.Fisheries.MauritiusAllocation2012Tests
