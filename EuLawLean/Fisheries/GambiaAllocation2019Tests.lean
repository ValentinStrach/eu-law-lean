import EuLawLean.Fisheries.GambiaAllocation2019

/-!
# Regulation (EU) 2019/1333: tests

Worked cases for `GambiaAllocation2019.lean`.
-/

namespace EuLaw.Fisheries.GambiaAllocation2019Tests

open EuLaw.Time EuLaw.Fisheries.GambiaAllocation2019

#guard totalFor .tunaSeiners == 28
#guard totalFor .poleAndLine == 10
#guard totalFor .tunaSeiners + totalFor .poleAndLine == 38
#guard stateVessels "Spain" == 24
#guard stateVessels "Spain" + stateVessels "France" == 38
#guard maxActiveTotal == 5
#guard (trawlerRows.map (·.tonnes)).foldl (· + ·) 0 == 750
#guard 625 * 6 == 5 * 750
#guard entryOn published == ⟨2019, 8, 9⟩
#guard decide (appliesFrom < entryOn published)
#guard (entryOn published).toDays - appliesFrom.toDays == 9

end EuLaw.Fisheries.GambiaAllocation2019Tests
