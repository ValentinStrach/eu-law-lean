import EuLawLean.Trade.AlbaniaFoodSupply3860

/-!
# Tests for the emergency food supply to Albania

Concrete cases for Council Regulation (EEC) No 3860/91, checked with `#guard`.
-/

namespace EuLaw.Trade.AlbaniaFoodSupply3860

open EuLaw.Time

-- Art. 5: entry into force on the publication day, 31 December 1991.
#guard entryDate == ⟨1991, 12, 31⟩

-- Art. 1: the 35 million ECU limit at its boundary.
#guard withinBudget 35000000 == true
#guard withinBudget 35000001 == false

-- Art. 2(3): direct agreement only when urgent.
#guard procedureAllowed false .directAgreement == false
#guard procedureAllowed true .directAgreement == true

-- Art. 2(4): no reimbursement without proof of delivery.
#guard reimbursed false == false

end EuLaw.Trade.AlbaniaFoodSupply3860
