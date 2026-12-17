import EuLawLean.Institutions.ThirdCountryWeightings2007

/-!
# Regulation (EC) No 453/2007: tests

Worked cases for `ThirdCountryWeightings2007.lean`.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2007Tests

open EuLaw.Time EuLaw.Institutions.ThirdCountryWeightings2007

#guard appliesFrom == (⟨2006, 7, 1⟩ : Date)
#guard recoveryStart.addMonths 6 == (⟨2007, 4, 26⟩ : Date)
#guard recoveryStart.toDays - appliesFrom.toDays == 117
#guard (⟨2007, 4, 26⟩ : Date).addMonths 12 == spreadLimit
#guard publication == (⟨2007, 4, 26⟩ : Date)
#guard entryOn publication == publication
#guard appliesFrom < entryOn publication

end EuLaw.Institutions.ThirdCountryWeightings2007Tests
