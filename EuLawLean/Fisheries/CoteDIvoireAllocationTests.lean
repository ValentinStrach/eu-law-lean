import EuLawLean.Fisheries.CoteDIvoireAllocation

/-!
# Tests: Regulation (EU) 2025/1193 on the Côte d'Ivoire fishing opportunities

Concrete cases for the allocation (Art. 1) and the application dates (Art. 2).
-/

namespace EuLaw.Fisheries.CoteDIvoireAllocation

open EuLaw.Time

/-! ## Art. 1: the allocation -/

#guard allocations.length == 4
#guard totalFor .tunaSeiners == 25
#guard totalFor .surfaceLongliners == 7

/-! ## Art. 2: dates -/

#guard entryOn published == published
#guard appliesFrom.toDays < published.toDays

end EuLaw.Fisheries.CoteDIvoireAllocation
