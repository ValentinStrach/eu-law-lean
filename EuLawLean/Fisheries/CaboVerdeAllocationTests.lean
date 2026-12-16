import EuLawLean.Fisheries.CaboVerdeAllocation

/-!
# Tests: Regulation (EU) 2024/2158 on the Cabo Verde fishing opportunities

Concrete cases for the allocation (Art. 1) and the application dates (Art. 2).
-/

namespace EuLaw.Fisheries.CaboVerdeAllocation

open EuLaw.Time

#guard allocations.length == 7
#guard totalFor .tunaSeiners == 24
#guard totalFor .poleAndLine == 10
#guard totalFor .surfaceLongliners == 22
#guard inForce.toDays == (⟨2024, 8, 24⟩ : Date).toDays
#guard appliesFrom.toDays < inForce.toDays

end EuLaw.Fisheries.CaboVerdeAllocation
