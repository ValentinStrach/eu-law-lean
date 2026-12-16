import EuLawLean.Fisheries.MadagascarAllocation

/-!
# Tests: Regulation (EU) 2023/1478 on the Madagascar fishing opportunities

Concrete cases for the allocation (Art. 1) and the application dates (Art. 2).
-/

namespace EuLaw.Fisheries.MadagascarAllocation

open EuLaw.Time

#guard allocations.length == 7
#guard totalFor .tunaSeiners == 32
#guard totalFor .longlinersOver100 == 13
#guard totalFor .longlinersUpTo100 == 20
#guard over100Tonnes 101 == true
#guard over100Tonnes 100 == false
#guard appliesFrom.toDays < published.toDays

end EuLaw.Fisheries.MadagascarAllocation
