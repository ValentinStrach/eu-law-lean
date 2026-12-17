import EuLawLean.Institutions.ThirdCountryWeightings2011

/-!
# Regulation (EU) No 964/2011: tests

Worked cases for `ThirdCountryWeightings2011.lean`.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2011Tests

open EuLaw.Time EuLaw.Institutions.ThirdCountryWeightings2011

#guard appliesFrom == (⟨2010, 7, 1⟩ : Date)
#guard appliesFrom.addMonths 15 == (⟨2011, 10, 1⟩ : Date)
#guard recoveryStart.addMonths 6 == (⟨2011, 9, 29⟩ : Date)
#guard recoveryStart.toDays - appliesFrom.toDays == 271
#guard (⟨2011, 9, 29⟩ : Date).toDays - recoveryStart.toDays == 184
#guard (⟨2011, 9, 29⟩ : Date).addMonths 12 == spreadLimit
#guard publication == (⟨2011, 9, 29⟩ : Date)
#guard appliesFrom < publication

end EuLaw.Institutions.ThirdCountryWeightings2011Tests
