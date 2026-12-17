import EuLawLean.Institutions.ThirdCountryWeightings2010

/-!
# Regulation (EU) No 768/2010: tests

Worked cases for `ThirdCountryWeightings2010.lean`.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2010Tests

open EuLaw.Time EuLaw.Institutions.ThirdCountryWeightings2010

#guard weightings.length == 138
#guard weightingOf "Japan (Tokyo)" == some 12630
#guard weightingOf "Egypt" == some 3920
#guard weightingOf "Germany" == none
#guard unavailable.length == 4
#guard (weightings.filter (·.2 == 0)).map (·.1) == unavailable
#guard (weightings.map (·.2)).foldl max 0 == 12630
#guard ((weightings.filter (·.2 != 0)).map (·.2)).foldl min 100000 == 3920
#guard (weightings.filter (·.2 > 10000)).length == 18
#guard recoveryStart.addMonths 6 == (⟨2010, 8, 28⟩ : Date)
#guard (⟨2010, 8, 31⟩ : Date) < (⟨2010, 3, 1⟩ : Date).addMonths 6
#guard recoveryStart.toDays - appliesFrom.toDays == 242
#guard adjustmentEnd.addMonths 12 == spreadLimit
#guard appliesFrom < publication

end EuLaw.Institutions.ThirdCountryWeightings2010Tests
