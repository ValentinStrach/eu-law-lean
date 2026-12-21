import EuLawLean.Fisheries.CapeVerdeAllocation2019

/-!
# Regulation (EU) 2019/952: tests

Worked cases for `CapeVerdeAllocation2019.lean`.
-/

namespace EuLaw.Fisheries.CapeVerdeAllocation2019Tests

open EuLaw.Time EuLaw.Fisheries.CapeVerdeAllocation2019

#guard allocations.length == 7
#guard totalFor .tunaSeiners == 28
#guard totalFor .surfaceLongliners == 27
#guard totalFor .poleAndLine == 14
#guard totalFor .tunaSeiners + totalFor .surfaceLongliners + totalFor .poleAndLine == 69
#guard stateTotal "Spain" == 45
#guard stateTotal "Spain" + stateTotal "France" + stateTotal "Portugal" == 69
#guard entryOn published == ⟨2019, 6, 13⟩
#guard decide (appliesFrom < entryOn published)
#guard (entryOn published).toDays - appliesFrom.toDays == 24

end EuLaw.Fisheries.CapeVerdeAllocation2019Tests
