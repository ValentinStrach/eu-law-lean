import EuLawLean.Fisheries.CoteDIvoireAllocation2018

/-!
# Regulation (EU) 2018/1095: tests

Worked cases for `CoteDIvoireAllocation2018.lean`.
-/

namespace EuLaw.Fisheries.CoteDIvoireAllocation2018Tests

open EuLaw.Time EuLaw.Fisheries.CoteDIvoireAllocation2018

#guard allocations.length == 4
#guard totalFor .tunaSeiners == 28
#guard totalFor .surfaceLongliners == 8
#guard totalFor .tunaSeiners + totalFor .surfaceLongliners == 36
#guard stateTotal "Spain" == 22
#guard stateTotal "Spain" + stateTotal "France" + stateTotal "Portugal" == 36
#guard entryOn published == ⟨2018, 8, 4⟩
#guard decide (appliesFrom < entryOn published)
#guard (entryOn published).toDays - appliesFrom.toDays == 3

end EuLaw.Fisheries.CoteDIvoireAllocation2018Tests
