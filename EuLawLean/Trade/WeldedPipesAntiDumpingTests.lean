import EuLawLean.Trade.WeldedPipesAntiDumping

/-!
# Tests: Regulation (EU) 2021/635 on the welded pipes anti-dumping duty

Concrete cases for the product (Art. 1(1)), the rates (Art. 1(2)) and entry into force
(Art. 2).
-/

namespace EuLaw.Trade.WeldedPipesAntiDumping

open EuLaw.Time

#guard withinDiameter 1683 == true
#guard withinDiameter 1684 == false
#guard isProduct 1000 false == true
#guard isProduct 2000 false == false
#guard inForce.toDays == (⟨2021, 4, 20⟩ : Date).toDays

end EuLaw.Trade.WeldedPipesAntiDumping
