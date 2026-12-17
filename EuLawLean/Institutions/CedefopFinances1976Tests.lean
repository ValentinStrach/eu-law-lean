import EuLawLean.Institutions.CedefopFinances1976

/-!
# Regulation (EEC) No 1416/76: tests

Worked cases for `CedefopFinances1976.lean`.
-/

namespace EuLaw.Institutions.CedefopFinances1976Tests

open EuLaw.Time EuLaw.Institutions.CedefopFinances1976

#guard (⟨2026, 1, 1⟩ : Date).addMonths 12 == ⟨2027, 1, 1⟩
#guard (⟨2024, 1, 1⟩ : Date).addMonths 12 == ⟨2025, 1, 1⟩
#guard mayUse 2026 2026 false
#guard !mayUse 2026 2027 false
#guard mayUse 2026 2027 true
#guard localUsageException true true
#guard !localUsageException false true
#guard !localUsageException true false

end EuLaw.Institutions.CedefopFinances1976Tests
