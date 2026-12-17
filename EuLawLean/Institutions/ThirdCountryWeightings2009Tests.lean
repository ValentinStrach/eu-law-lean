import EuLawLean.Institutions.ThirdCountryWeightings2009

/-!
# Regulation (EC) No 613/2009: tests

Worked cases for `ThirdCountryWeightings2009.lean`.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2009Tests

open EuLaw.Time EuLaw.Institutions.ThirdCountryWeightings2009

#guard appliesFrom == (⟨2008, 7, 1⟩ : Date)
#guard recoveryStart.addMonths 6 == (⟨2009, 7, 14⟩ : Date)
#guard recoveryStart.toDays - appliesFrom.toDays == 197
#guard (⟨2009, 7, 14⟩ : Date).addMonths 12 == spreadLimit
#guard publication == (⟨2009, 7, 14⟩ : Date)
#guard entryOn publication == publication
#guard appliesFrom < entryOn publication

end EuLaw.Institutions.ThirdCountryWeightings2009Tests
