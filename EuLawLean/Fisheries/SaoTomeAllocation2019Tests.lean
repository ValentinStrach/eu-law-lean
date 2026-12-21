import EuLawLean.Fisheries.SaoTomeAllocation2019

/-!
# Regulation (EU) 2019/2219: tests

Worked cases for `SaoTomeAllocation2019.lean`.
-/

namespace EuLaw.Fisheries.SaoTomeAllocation2019Tests

open EuLaw.Time EuLaw.Fisheries.SaoTomeAllocation2019

#guard allocations.length == 4
#guard totalFor .tunaSeiners == 28
#guard totalFor .surfaceLongliners == 6
#guard totalFor .tunaSeiners + totalFor .surfaceLongliners == 34
#guard stateTotal "Spain" == 21
#guard stateTotal "Spain" + stateTotal "France" + stateTotal "Portugal" == 34
#guard entryOn published == ⟨2019, 12, 28⟩
#guard decide (appliesFrom < entryOn published)
#guard (entryOn published).toDays - appliesFrom.toDays == 9

end EuLaw.Fisheries.SaoTomeAllocation2019Tests
