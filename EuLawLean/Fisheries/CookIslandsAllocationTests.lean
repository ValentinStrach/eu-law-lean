import EuLawLean.Fisheries.CookIslandsAllocation

/-!
# Tests: Regulation (EU) 2025/2627 on the Cook Islands fishing opportunities

Concrete cases for the allocation (Art. 1) and the application dates (Art. 2).
-/

namespace EuLaw.Fisheries.CookIslandsAllocation

open EuLaw.Time

/-! ## Art. 1: the allocation -/

#guard allocations.length == 2
#guard totalVessels == 4
#guard (allocations.map (·.vessels)).head? == some 3

/-! ## Art. 2: dates -/

#guard inForce.toDays == (⟨2025, 12, 24⟩ : Date).toDays
#guard appliesFrom.toDays < inForce.toDays

end EuLaw.Fisheries.CookIslandsAllocation
