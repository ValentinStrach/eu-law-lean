import EuLawLean.Institutions.FoundationStaff1976

/-!
# Regulation (ECSC, EEC, Euratom) No 1860/76: tests

Worked cases for `FoundationStaff1976.lean`.
-/

namespace EuLaw.Institutions.FoundationStaff1976Tests

open EuLaw.Time EuLaw.Institutions.FoundationStaff1976

#guard inLeaveBand 24
#guard !inLeaveBand 23
#guard inLeaveBand 30
#guard !inLeaveBand 31
#guard weeksBefore * 7 == 42
#guard (⟨2026, 4, 20⟩ : Date).addDays 42 == ⟨2026, 6, 1⟩
#guard (⟨2026, 6, 1⟩ : Date).addDays 70 == ⟨2026, 8, 10⟩
#guard !certificateRequired 3
#guard certificateRequired 4
#guard (⟨2026, 4, 10⟩ : Date).addMonths 3 == ⟨2026, 7, 10⟩
#guard (⟨2026, 7, 10⟩ : Date).addDays 21 == ⟨2026, 7, 31⟩

end EuLaw.Institutions.FoundationStaff1976Tests
