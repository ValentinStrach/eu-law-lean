import EuLawLean.Trade.BilateralSafeguards2019

namespace EuLaw.Trade.BilateralSafeguards2019Tests

open EuLaw.Trade.BilateralSafeguards2019
open EuLaw.Time

/-! Concrete cases for Regulation (EU) 2019/287. -/

/-! ### Art. 2 and Art. 3 -/

#guard transitionYears == 10
#guard measureRate 3 6 == 3
#guard measureRate 6 3 == 3
#guard measureRate 4 4 == 4

/-! ### Art. 7 and Art. 8 -/

#guard surveillanceValidityMonths == 12
-- Request on Monday 6 March 2017: five working days later is Monday 13 March.
#guard decisionDeadline ⟨2017, 3, 6⟩ == (⟨2017, 3, 13⟩ : Date).toDays
#guard provisionalMaxDays == 200

/-! ### Art. 11 -/

#guard maxTotalYears == 4
#guard initialYears == 2
#guard extensionYears == 2

/-! ### Art. 17 and Art. 18 -/

#guard committeeProcedures.length == 3
#guard entryPeriodDays == 20

end EuLaw.Trade.BilateralSafeguards2019Tests
