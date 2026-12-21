import EuLawLean.Trade.AlbaniaEmergencySupply1991

/-!
# Tests for the emergency supply to Albania

Concrete cases for Council Regulation (EEC) No 2938/91, checked with `#guard`.
-/

namespace EuLaw.Trade.AlbaniaEmergencySupply1991

open EuLaw.Time

-- Art. 5: entry into force on the publication day, 8 October 1991.
#guard entryDate == ⟨1991, 10, 8⟩

-- Art. 2(1): the 100 000 tonne cap at its boundary.
#guard withinCap 100000 == true
#guard withinCap 100001 == false

-- Art. 2(3): no export refund for the emergency supply.
#guard refundGranted true == false
#guard refundGranted false == true

-- Art. 4(2): a rule needs the committee.
#guard ruleValid true false == false

end EuLaw.Trade.AlbaniaEmergencySupply1991
