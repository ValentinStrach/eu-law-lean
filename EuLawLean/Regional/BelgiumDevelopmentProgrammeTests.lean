import EuLawLean.Regional.BelgiumDevelopmentProgramme

/-!
# Regulation (EEC) No 1941/81: tests

Worked cases for `BelgiumDevelopmentProgramme.lean`: the cumulation exclusion, the duration, the
35 % cap and the entry date.
-/

namespace EuLaw.Regional.BelgiumDevelopmentProgrammeTests

open EuLaw.Time EuLaw.Regional.BelgiumDevelopmentProgramme

/-! ## Art. 9: cumulation -/

#guard !inScope true
#guard inScope false

/-! ## Art. 10: duration and estimate -/

#guard durationYears == 5
#guard measureEnd ⟨2026, 1, 1⟩ == ⟨2031, 1, 1⟩
#guard progressReportYear == 4
#guard estimatedCost == 5000000

/-! ## Art. 11(2): the 35 % cap -/

-- 35 % of 1 000.00 accepted, one cent more refused.
#guard grantWithinCap 100000 35000
#guard !grantWithinCap 100000 35001
#guard grantWithinCap 200000 70000
#guard grantWithinCap 100000 0
-- 34.99 % is well inside.
#guard grantWithinCap 100000 34999

/-! ## Art. 14: entry into force -/

#guard publication == ⟨1981, 7, 20⟩
#guard entryDeadline [] publication == (⟨1981, 7, 23⟩ : Date).toDays

end EuLaw.Regional.BelgiumDevelopmentProgrammeTests
