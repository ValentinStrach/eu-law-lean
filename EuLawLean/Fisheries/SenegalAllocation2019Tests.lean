import EuLawLean.Fisheries.SenegalAllocation2019

/-!
# Regulation (EU) 2019/1926: tests

Worked cases for `SenegalAllocation2019.lean`.
-/

namespace EuLaw.Fisheries.SenegalAllocation2019Tests

open EuLaw.Time EuLaw.Fisheries.SenegalAllocation2019

#guard allocations.length == 7
#guard totalFor .freezerSeiners == 28
#guard totalFor .poleAndLine == 10
#guard totalFor .longliners == 5
#guard totalFor .trawlers == 2
#guard totalFor .freezerSeiners + totalFor .poleAndLine + totalFor .longliners + totalFor .trawlers == 45
#guard stateTotal "Spain" == 29
#guard stateTotal "Spain" + stateTotal "France" + stateTotal "Portugal" == 45
#guard entryOn published == ⟨2019, 11, 21⟩
#guard appliesFrom ⟨2019, 11, 18⟩ == ⟨2019, 11, 18⟩

end EuLaw.Fisheries.SenegalAllocation2019Tests
