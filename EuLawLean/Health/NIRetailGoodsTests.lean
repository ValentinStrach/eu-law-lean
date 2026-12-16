import EuLawLean.Health.NIRetailGoods

/-!
# Tests: Regulation (EU) 2023/1231 on goods and pets entering Northern Ireland

Concrete cases for the flows (Art. 1), the retail goods (Art. 2), the marking (Art. 6), the
pets (Art. 12), the prohibition (Art. 13), the transitional marking (Art. 19) and entry into
force (Art. 20).
-/

namespace EuLaw.Health.NIRetailGoods

open EuLaw.Time

#guard coveredFlows.length == 3
#guard retailGoodsCategories.length == 6
#guard markingSteps.length == 3
#guard markingKindFor true == .general
#guard markingKindFor false == .individual
#guard cateringMarking true == false
#guard petGuarantees.length == 6
#guard petMovementAllowed true true false == false
#guard movedToMemberState true == false
#guard firstTransitionalEnd.toDays == firstMarking.toDays + 30
#guard inForce.toDays == (⟨2023, 7, 2⟩ : Date).toDays

end EuLaw.Health.NIRetailGoods
