import EuLawLean.Institutions.RemunerationAdjustment1994

/-!
# Regulation (ECSC, EC, Euratom) No 3161/94: tests

Worked cases for `RemunerationAdjustment1994.lean`.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1994Tests

open EuLaw.Time EuLaw.Institutions.RemunerationAdjustment1994

#guard allowanceC4C5 == 3762
#guard allowanceC1C3 == 5767
#guard newReferenceDate.toDays == oldReferenceDate.toDays + 365
#guard weightings.length == 17
#guard (weightings.map (·.2)).foldl max 0 == 12030
#guard (weightings.map (·.2)).foldl min 100000 == 8020
#guard accessionWeightings.length == 3
#guard accessionWeightings.all (fun e => e.2 = 100)
#guard shiftworkAllowances == [10903, 16456, 17993, 24531]
#guard taxScaleWeightingMillionths == 3901609
#guard publication == ⟨1994, 12, 23⟩
#guard entryOn publication == ⟨1994, 12, 24⟩

end EuLaw.Institutions.RemunerationAdjustment1994Tests
