import EuLawLean.Economy.ECBCapitalIncrease

/-! Tests for Regulation (EC) No 1009/2000 on ECB capital increases. -/

namespace EuLaw.Economy.ECBCapitalIncrease

open EuLaw.Time

#guard additionalCapMillions == 5000
#guard allowed 5000 == true
#guard allowed 5001 == false
#guard allowed 1000 == true
#guard decidedBy "Governing Council" == true
#guard decidedBy "Council" == false
#guard cumulativeAllowed 3000 2000 == true
#guard cumulativeAllowed 3000 3000 == false

end EuLaw.Economy.ECBCapitalIncrease
