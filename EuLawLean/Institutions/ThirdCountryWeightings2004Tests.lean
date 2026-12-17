import EuLawLean.Institutions.ThirdCountryWeightings2004

/-!
# Regulation (EC, Euratom) No 64/2004: tests

Worked cases for `ThirdCountryWeightings2004.lean`.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2004Tests

open EuLaw.Time EuLaw.Institutions.ThirdCountryWeightings2004

#guard appliesFrom == (⟨2003, 7, 1⟩ : Date)
#guard rateMonth.addMonths 1 == appliesFrom
#guard recoveryStart.addMonths 6 == (⟨2004, 1, 16⟩ : Date)
#guard adjustmentStart < recoveryStart
#guard recoveryStart.toDays - adjustmentStart.toDays == 15
#guard (⟨2004, 1, 16⟩ : Date).addMonths 12 == spreadLimit
#guard publication == (⟨2004, 1, 16⟩ : Date)
#guard entryOn publication == publication
#guard appliesFrom < entryOn publication

end EuLaw.Institutions.ThirdCountryWeightings2004Tests
