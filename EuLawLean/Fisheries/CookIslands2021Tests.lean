import EuLawLean.Fisheries.CookIslands2021

/-!
# Tests: Regulation (EU) 2021/2317 on the Cook Islands fishing opportunities

Concrete cases for the allocation (Art. 1) and the application dates (Art. 2).
-/

namespace EuLaw.Fisheries.CookIslands2021

open EuLaw.Time

#guard allocations.length == 2
#guard totalVessels == 4
#guard inForce.toDays == (⟨2021, 12, 29⟩ : Date).toDays
#guard appliesFrom.toDays < inForce.toDays
#guard previousProtocolEnd.toDays < appliesFrom.toDays

end EuLaw.Fisheries.CookIslands2021
