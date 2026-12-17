import EuLawLean.Institutions.RemunerationAdjustment1996

/-!
# Regulation (ECSC, EC, Euratom) No 2485/96: tests

Worked cases for `RemunerationAdjustment1996.lean`.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1996Tests

open EuLaw.Time EuLaw.Institutions.RemunerationAdjustment1996

#guard allowanceC4C5 == 3856
#guard allowanceC1C3 == 5912
#guard newReferenceDate.toDays == oldReferenceDate.toDays + 366
#guard taxScaleWeightingMillionths == 3999750
#guard 4000000 - taxScaleWeightingMillionths == 250
#guard taxWeightingDate == oldReferenceDate
#guard taxWeightingDate < newReferenceDate
#guard shiftworkAllowances == [11177, 16870, 18446, 25148]
#guard publication == ⟨1996, 12, 28⟩
#guard entryOn publication == ⟨1996, 12, 29⟩

end EuLaw.Institutions.RemunerationAdjustment1996Tests
