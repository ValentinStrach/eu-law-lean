import EuLawLean.Institutions.RemunerationAdjustment1988

/-!
# Regulation (ECSC, EEC, Euratom) No 3982/88: tests

Worked cases for `RemunerationAdjustment1988.lean`: the allowances, the weightings, the dates.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1988Tests

open EuLaw.Time EuLaw.Institutions.RemunerationAdjustment1988

#guard allowanceC4C5 == 3075
#guard allowanceC1C3 == 4713
#guard pensionRecalculationFrom == ⟨1988, 7, 1⟩
#guard oldReferenceDate == ⟨1987, 7, 1⟩
#guard newReferenceDate == ⟨1988, 7, 1⟩
#guard weightings.length == 15
#guard (weightings.map (·.2)).foldl max 0 == 13170
#guard (weightings.map (·.2)).foldl min 100000 == 7050
#guard shiftworkAllowances == [8911, 14705, 20049]
#guard taxScaleWeightingMillionths == 3188816
#guard publication == ⟨1988, 12, 22⟩
#guard entryOn publication == ⟨1988, 12, 23⟩
#guard pensionRecalculationFrom < entryOn publication

end EuLaw.Institutions.RemunerationAdjustment1988Tests
