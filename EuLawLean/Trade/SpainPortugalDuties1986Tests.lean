import EuLawLean.Trade.SpainPortugalDuties1986

/-!
# Tests for the Spain and Portugal anti-dumping duties

Concrete cases for Council Regulation (EEC) No 2336/86, checked with `#guard`.
-/

namespace EuLaw.Trade.SpainPortugalDuties1986

open EuLaw.Time

-- Art. 2: entry into force on 29 July 1986, the third day after the OJ of 26 July 1986.
#guard entryDate == ⟨1986, 7, 29⟩

-- Art. 1: full collection while the national duty is not above the tariff duty, reduced after.
#guard collected 5 20 10 == 20
#guard collected 10 20 10 == 20
#guard collected 12 20 10 == 18

-- Art. 1: never more than the anti-dumping duty.
#guard collected 30 20 10 == 0

-- Art. 2: the refund is the excess, nil without excess.
#guard refundDue 30 20 == 10
#guard refundDue 20 30 == 0

end EuLaw.Trade.SpainPortugalDuties1986
