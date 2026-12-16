import EuLawLean.Fisheries.KiribatiAllocation

/-!
# Tests: Regulation (EU) 2023/2186 on the Kiribati fishing opportunities

Concrete cases for the allocation (Art. 1) and the application dates (Art. 2).
-/

namespace EuLaw.Fisheries.KiribatiAllocation

open EuLaw.Time

#guard allocations.length == 2
#guard totalVessels == 4
#guard inForce.toDays == (⟨2023, 10, 19⟩ : Date).toDays
#guard appliesFrom.toDays < inForce.toDays

end EuLaw.Fisheries.KiribatiAllocation
