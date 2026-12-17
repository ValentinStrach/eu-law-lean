import EuLawLean.Agriculture.GuidancePremium

/-!
# Directive 73/131/EEC: tests

Worked cases for `GuidancePremium.lean`: the 50 % share, the yearly rates and ceilings, and the
cap.
-/

namespace EuLaw.Agriculture.GuidancePremiumTests

open EuLaw.Agriculture.GuidancePremium

/-! ## Eligibility -/

#guard !eligible 50
#guard eligible 51
#guard eligible 100
#guard !eligible 0

/-! ## Rates and ceilings -/

#guard ratePerHectare 1 == 45
#guard ratePerHectare 2 == 30
#guard ratePerHectare 3 == 15
#guard ceilingPerFarm 1 == 4000
#guard ceilingPerFarm 2 == 3000
#guard ceilingPerFarm 3 == 1500

/-! ## The capped premium -/

#guard premium 1 50 == 2250
#guard premium 1 88 == 3960
#guard premium 1 89 == 4000
#guard premium 1 100 == 4000
#guard premium 2 100 == 3000
#guard premium 3 100 == 1500
#guard premium 2 50 == 1500
#guard premium 3 10 == 150

end EuLaw.Agriculture.GuidancePremiumTests
