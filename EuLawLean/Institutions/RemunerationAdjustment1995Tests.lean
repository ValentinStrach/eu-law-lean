import EuLawLean.Institutions.RemunerationAdjustment1995

/-!
# Regulation (ECSC, EC, Euratom) No 2963/95: tests

Worked cases for `RemunerationAdjustment1995.lean`.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1995Tests

open EuLaw.Time EuLaw.Institutions.RemunerationAdjustment1995

#guard allowanceC4C5 == 3803
#guard allowanceC1C3 == 5830
#guard newReferenceDate.toDays == oldReferenceDate.toDays + 365
#guard recoverySpreadOk 12
#guard !recoverySpreadOk 13
#guard shiftworkAllowances == [11023, 16637, 18191, 24801]
#guard taxScaleWeightingMillionths == 3944527
#guard publication == ⟨1995, 12, 22⟩
#guard entryOn publication == ⟨1995, 12, 23⟩

end EuLaw.Institutions.RemunerationAdjustment1995Tests
