import EuLawLean.Agriculture.FarmModernisation

/-!
# Directive 72/159/EEC: tests

Worked cases for `FarmModernisation.lean`: the 70 % accounts threshold, the 5 % interest floor,
the durations, the Luxembourg window and the transposition period.
-/

namespace EuLaw.Agriculture.FarmModernisationTests

open EuLaw.Time EuLaw.Agriculture.FarmModernisation

/-! ## Art. 11(1): accounts -/

#guard !accountsExempt 7000
#guard accountsExempt 7001
#guard accountsExempt 8500
#guard accountsAid == 450
#guard minimumYears == 4

/-! ## Art. 14(2): interest floor -/

#guard !aidAllowedOtherFarms 499
#guard aidAllowedOtherFarms 500
#guard aidAllowedOtherFarms 725

/-! ## Art. 16: duration and estimate -/

#guard estimatedYears == 10
#guard reexaminationYear == 5
#guard estimatedContribution == 432000000

/-! ## Arts. 21, 22: deadlines -/

#guard applicationDeadline 2025 == ⟨2026, 7, 1⟩
#guard reportDeadline 2026 == ⟨2026, 8, 1⟩

/-! ## Art. 23: Luxembourg -/

#guard luxembourgMayKeep ⟨1975, 12, 31⟩
#guard !luxembourgMayKeep ⟨1976, 1, 1⟩

/-! ## Art. 25: transposition -/

-- Notified on Monday 17 April 1972: one year later is Tuesday 17 April 1973.
#guard transpositionDeadline [] ⟨1972, 4, 17⟩ == (⟨1973, 4, 17⟩ : Date).toDays

end EuLaw.Agriculture.FarmModernisationTests
