import EuLawLean.Institutions.RemunerationAdjustment1993

/-!
# Regulation (Euratom, ECSC, EC) No 3608/93: tests

Worked cases for `RemunerationAdjustment1993.lean`.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1993Tests

open EuLaw.Time EuLaw.Institutions.RemunerationAdjustment1993

#guard allowanceC4C5 == 3743
#guard allowanceC1C3 == 5738
#guard newReferenceDate.toDays == oldReferenceDate.toDays + 365
#guard weightings16May.length == 7
#guard (weightings16May.map (·.2)).foldl max 0 == 12280
#guard (weightings16May.map (·.2)).foldl min 100000 == 9410
#guard (⟨1993, 5, 16⟩ : Date) < ⟨1993, 7, 1⟩
#guard shiftworkAllowances == [10849, 16374, 17903, 24409]
#guard taxScaleWeightingMillionths == 3882198
#guard publication == ⟨1993, 12, 29⟩
#guard entryOn publication == ⟨1993, 12, 30⟩

end EuLaw.Institutions.RemunerationAdjustment1993Tests
