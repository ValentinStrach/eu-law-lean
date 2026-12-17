import EuLawLean.Institutions.ThirdCountryWeightings2004b

/-!
# Regulation (EC, Euratom) No 1785/2004: tests

Worked cases for `ThirdCountryWeightings2004b.lean`.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2004bTests

open EuLaw.Time EuLaw.Institutions.ThirdCountryWeightings2004b

#guard weightings.length == 130
#guard weightingOf "Democratic Republic of the Congo" == some 14090
#guard weightingOf "The Gambia" == some 3550
#guard weightingOf "Germany" == none
#guard unavailable.length == 6
#guard (weightings.filter (·.2 == 0)).map (·.1) == unavailable
#guard (weightings.map (·.2)).foldl max 0 == 14090
#guard ((weightings.filter (·.2 != 0)).map (·.2)).foldl min 100000 == 3550
#guard (weightings.filter (·.2 > 10000)).length == 20
#guard recoveryStart.addMonths 6 == (⟨2004, 10, 16⟩ : Date)
#guard recoveryStart.toDays - appliesFrom.toDays == 106
#guard (⟨2004, 10, 16⟩ : Date).addMonths 12 == spreadLimit
#guard publication == (⟨2004, 10, 16⟩ : Date)
#guard appliesFrom < publication

end EuLaw.Institutions.ThirdCountryWeightings2004bTests
