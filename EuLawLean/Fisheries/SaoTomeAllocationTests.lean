import EuLawLean.Fisheries.SaoTomeAllocation

/-!
# Tests: Regulation (EU) 2025/2257 on the São Tomé and Príncipe fishing opportunities

Concrete cases for the allocation (Art. 1) and the application dates (Art. 2).
-/

namespace EuLaw.Fisheries.SaoTomeAllocation

open EuLaw.Time

/-! ## Art. 1: the allocation -/

#guard allocations.length == 4
#guard totalFor .tunaSeiners == 26
#guard totalFor .surfaceLongliners == 9
#guard (memberStatesFor .tunaSeiners).contains "Portugal" == false

/-! ## Art. 2: dates -/

#guard inForce.toDays == (⟨2025, 11, 7⟩ : Date).toDays
#guard appliesFrom.toDays < inForce.toDays

end EuLaw.Fisheries.SaoTomeAllocation
