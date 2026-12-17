import EuLawLean.Security.EDIP2025

/-!
# Regulation (EU) 2025/2643: tests

Worked cases for `EDIP2025.lean`.
-/

namespace EuLaw.Security.EDIP2025Tests

open EuLaw.Time EuLaw.Security.EDIP2025

#guard budgetEur == 1200000000
#guard periodStart.addMonths 24 == ⟨2027, 12, 30⟩
#guard withinCap 350 1000 outsideComponentsCapPct
#guard !withinCap 351 1000 outsideComponentsCapPct
#guard withinCap 150 1000 unionContributionCapPct
#guard !withinCap 151 1000 unionContributionCapPct
#guard unionContributionCapPct < outsideComponentsCapPct
#guard share11 + share12 + share35 <= 100
#guard share11 < share12

end EuLaw.Security.EDIP2025Tests
