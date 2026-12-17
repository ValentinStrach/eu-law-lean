import EuLawLean.Institutions.RemunerationAdjustment1989

/-!
# Regulation (ECSC, EEC, Euratom) No 3728/89: tests

Worked cases for `RemunerationAdjustment1989.lean`.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1989Tests

open EuLaw.Time EuLaw.Institutions.RemunerationAdjustment1989

#guard allowanceC4C5 == 3170
#guard allowanceC1C3 == 4859
#guard newReferenceDate.toDays == oldReferenceDate.toDays + 365
#guard weightings.length == 15
#guard (weightings.map (·.2)).foldl max 0 == 12920
#guard (weightings.map (·.2)).foldl min 100000 == 7820
#guard greeceWeightingLate < greeceWeightingEarly
#guard shiftworkAllowances == [9187, 13867, 15160, 20670]
#guard taxScaleWeightingMillionths == 3287614
#guard publication == ⟨1989, 12, 14⟩
#guard entryOn publication == ⟨1989, 12, 15⟩
#guard newReferenceDate < entryOn publication

end EuLaw.Institutions.RemunerationAdjustment1989Tests
