import EuLawLean.Finance.ShortSellingRules

/-! Tests for Delegated Regulation (EU) No 918/2012 on short selling. -/

namespace EuLaw.Finance.ShortSellingRules

open EuLaw.Time

-- Arts. 5 to 10: net short positions.
#guard netShort 10 4 == 6
#guard netShort 4 10 == -6
#guard sameMethod "delta" "delta" == true
#guard sameMethod "delta" "other" == false
#guard irreleventInstrumentForm "swap" == true

-- Arts. 8, 11 and 21: sovereign debt.
#guard pricing 3 == true
#guard sovereignNetShort 10 4 == 6

-- Art. 23: significant fall in value.
#guard shareThresholdBp true true 30 == 1000
#guard shareThresholdBp false false 50 == 2000
#guard shareThresholdBp false false 49 == 4000
#guard significantShareFall false false 50 2000 == true
#guard significantShareFall false false 49 2000 == false
#guard significantShareFall false false 49 4000 == true
#guard sovereignThresholdBp == 700
#guard corporateThresholdBp == 1000
#guard yieldSignificant 700 700 == true
#guard yieldSignificant 700 699 == false

end EuLaw.Finance.ShortSellingRules
