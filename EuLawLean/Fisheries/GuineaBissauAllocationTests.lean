import EuLawLean.Fisheries.GuineaBissauAllocation

/-!
# Tests: Regulation (EU) 2024/2591 on the Guinea-Bissau fishing opportunities

Concrete cases for the allocations (Arts. 2 and 3) and the application dates (Art. 4).
-/

namespace EuLaw.Fisheries.GuineaBissauAllocation

open EuLaw.Time

/-! ## Arts. 2 and 3: the allocations -/

#guard total shrimpTrawlers == 3700
#guard total finfishTrawlers == 3500
#guard total tunaVessels == 28
#guard total poleAndLine == 13

/-! ## Art. 4: dates -/

#guard inForce.toDays == (⟨2024, 10, 4⟩ : Date).toDays
#guard appliesFrom.toDays < inForce.toDays

end EuLaw.Fisheries.GuineaBissauAllocation
