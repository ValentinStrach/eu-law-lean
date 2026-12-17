import EuLawLean.Institutions.ThirdCountryWeightings2006

/-!
# Regulation (EC, Euratom) No 351/2006: tests

Worked cases for `ThirdCountryWeightings2006.lean`.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2006Tests

open EuLaw.Time EuLaw.Institutions.ThirdCountryWeightings2006

#guard weightings.length == 137
#guard weightingOf "Guinea-Bissau" == some 13920
#guard weightingOf "Sudan" == some 4340
#guard weightingOf "Germany" == none
#guard unavailable.length == 5
#guard "Somalia" ∈ unavailable
#guard (weightings.filter (·.2 == 0)).map (·.1) == unavailable
#guard (weightings.map (·.2)).foldl max 0 == 13920
#guard ((weightings.filter (·.2 != 0)).map (·.2)).foldl min 100000 == 4340
#guard (weightings.filter (·.2 > 10000)).length == 30
#guard (weightings.filter (·.2 == 10000)).length == 0
#guard newMemberStatesFrom.addMonths 15 == newMemberStatesLimit
#guard appliesFrom < newMemberStatesLimit
#guard recoveryStart.addMonths 6 == (⟨2006, 3, 1⟩ : Date)
#guard recoveryStart.toDays - adjustmentStart.toDays == 62
#guard (⟨2006, 3, 1⟩ : Date).addMonths 12 == spreadLimit
#guard publication == (⟨2006, 3, 1⟩ : Date)
#guard appliesFrom < publication

end EuLaw.Institutions.ThirdCountryWeightings2006Tests
