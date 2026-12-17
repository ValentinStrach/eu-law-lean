import EuLawLean.Institutions.ThirdCountryWeightings2003

/-!
# Regulation (EC, Euratom) No 1338/2003: tests

Worked cases for `ThirdCountryWeightings2003.lean`.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2003Tests

open EuLaw.Time EuLaw.Institutions.ThirdCountryWeightings2003

#guard appliesFrom == (⟨2003, 1, 1⟩ : Date)
#guard rateMonth.addMonths 1 == appliesFrom
#guard recoveryStart.addMonths 6 == (⟨2003, 7, 29⟩ : Date)
#guard adjustmentStart < recoveryStart
#guard recoveryStart.toDays - adjustmentStart.toDays == 28
#guard (⟨2003, 7, 29⟩ : Date).addMonths 12 == spreadLimit
#guard publication == (⟨2003, 7, 29⟩ : Date)
#guard entryOn publication == publication
#guard appliesFrom < entryOn publication

end EuLaw.Institutions.ThirdCountryWeightings2003Tests
