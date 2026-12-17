import EuLawLean.Health.HealthDataSpace2025

/-!
# Regulation (EU) 2025/327: tests

Worked cases for `HealthDataSpace2025.lean`.
-/

namespace EuLaw.Health.HealthDataSpace2025Tests

open EuLaw.Time EuLaw.Health.HealthDataSpace2025

#guard documentationDays == 30
#guard objectionMonths == 3
#guard shorterJustified true
#guard !shorterJustified false
-- A 30-day period from Thursday 1 January 2026: its end is at least 31 January 2026.
#guard (⟨2026, 1, 1⟩ : Date).toDays + 30 ≤ documentationDeadline [] ⟨2026, 1, 1⟩
#guard (⟨2026, 1, 1⟩ : Date).addDays 30 < (⟨2026, 1, 1⟩ : Date).addMonths 3

end EuLaw.Health.HealthDataSpace2025Tests
