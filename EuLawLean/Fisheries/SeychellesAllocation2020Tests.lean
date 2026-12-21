import EuLawLean.Fisheries.SeychellesAllocation2020

/-!
# Regulation (EU) 2020/271: tests

Worked cases for `SeychellesAllocation2020.lean`.
-/

namespace EuLaw.Fisheries.SeychellesAllocation2020Tests

open EuLaw.Time EuLaw.Fisheries.SeychellesAllocation2020

#guard allocations.length == 6
#guard totalFor .purseSeiners == 40
#guard totalFor .surfaceLongliners == 8
#guard totalFor .purseSeiners + totalFor .surfaceLongliners == 48
#guard stateTotal "Spain" == 24
#guard stateTotal "France" == 20
#guard stateTotal "Spain" + stateTotal "France" + stateTotal "Italy" + stateTotal "Portugal" == 48
#guard entryOn published == ⟨2020, 2, 29⟩
#guard decide (appliesFrom < entryOn published)
#guard (entryOn published).toDays - appliesFrom.toDays == 5

end EuLaw.Fisheries.SeychellesAllocation2020Tests
