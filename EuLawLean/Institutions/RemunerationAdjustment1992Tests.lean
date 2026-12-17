import EuLawLean.Institutions.RemunerationAdjustment1992

/-!
# Regulation (EEC, Euratom, ECSC) No 3761/92: tests

Worked cases for `RemunerationAdjustment1992.lean`.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1992Tests

open EuLaw.Time EuLaw.Institutions.RemunerationAdjustment1992

#guard allowanceC4C5 == 3710
#guard allowanceC1C3 == 5687
#guard newReferenceDate.toDays == oldReferenceDate.toDays + 366
#guard weightings16May.length == 3
#guard (weightings16May.map (·.2)).foldl max 0 == 12010
#guard (weightings16May.map (·.2)).foldl min 100000 == 9370
#guard (⟨1992, 5, 16⟩ : Date) < ⟨1992, 7, 1⟩
#guard shiftworkAllowances == [10752, 16228, 17743, 24191]
#guard taxScaleWeightingMillionths == 3847570
#guard publication == ⟨1992, 12, 29⟩
#guard entryOn publication == ⟨1992, 12, 30⟩

end EuLaw.Institutions.RemunerationAdjustment1992Tests
