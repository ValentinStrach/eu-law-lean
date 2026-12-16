import EuLawLean.Fisheries.GabonAllocation

/-!
# Tests: Regulation (EU) 2021/1116 on the Gabon fishing opportunities

Concrete cases for the allocation (Art. 1) and the entry into force (Art. 2).
-/

namespace EuLaw.Fisheries.GabonAllocation

open EuLaw.Time

#guard allocations.length == 5
#guard totalFor .tunaSeiners == 27
#guard totalFor .poleAndLine == 6
#guard totalFor .trawlers == 4
#guard inForce.toDays == (⟨2021, 7, 9⟩ : Date).toDays

end EuLaw.Fisheries.GabonAllocation
