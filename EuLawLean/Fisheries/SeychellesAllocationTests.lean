import EuLawLean.Fisheries.SeychellesAllocation

/-!
# Tests: Regulation (EU) 2026/1933 on the Seychelles fishing opportunities

Concrete cases for the allocation table (Art. 1) and the application dates (Art. 2).
-/

namespace EuLaw.Fisheries.SeychellesAllocation

open EuLaw.Time

/-! ## Art. 1: the allocation -/

#guard allocations.length == 6
#guard totalFor .tunaPurseSeine == 30
#guard totalFor .surfaceLongliner == 8
#guard (memberStatesFor .tunaPurseSeine).length == 3

/-! ## Art. 2: dates -/

#guard inForce.toDays == (⟨2026, 8, 12⟩ : Date).toDays
#guard appliesFrom.toDays < inForce.toDays

end EuLaw.Fisheries.SeychellesAllocation
