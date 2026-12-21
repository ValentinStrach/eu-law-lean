import EuLawLean.Trade.FoodAidCereals696

/-!
# Tests for the food aid cereals mobilization

Concrete cases for Council Regulation (EEC) No 696/76, checked with `#guard`.
-/

namespace EuLaw.Trade.FoodAidCereals696

open EuLaw.Time

-- Art. 2: entry into force on 2 April 1976, the third day after the OJ of 30 March 1976.
#guard entryDate == ⟨1976, 4, 2⟩

-- Art. 1: fob and later stages covered, earlier not.
#guard stageCovered .fob == true
#guard stageCovered .laterThanFob == true
#guard stageCovered .earlierThanFob == false

-- Art. 1: the other procedure only in exceptional cases.
#guard otherProcedureAllowed false == false
#guard otherProcedureAllowed true == true

end EuLaw.Trade.FoodAidCereals696
