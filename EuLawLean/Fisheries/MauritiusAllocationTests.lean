import EuLawLean.Fisheries.MauritiusAllocation

/-!
# Tests: Regulation (EU) 2022/2584 on the Mauritius fishing opportunities

Concrete cases for the allocation (Art. 1) and the application dates (Art. 2).
-/

namespace EuLaw.Fisheries.MauritiusAllocation

open EuLaw.Time

#guard allocations.length == 6
#guard totalFor .purseSeiners == 40
#guard totalFor .surfaceLongliners == 45
#guard inForce.toDays == (⟨2022, 12, 31⟩ : Date).toDays
#guard appliesFrom.toDays < inForce.toDays

end EuLaw.Fisheries.MauritiusAllocation
