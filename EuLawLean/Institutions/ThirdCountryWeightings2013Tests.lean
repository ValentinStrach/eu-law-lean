import EuLawLean.Institutions.ThirdCountryWeightings2013

/-!
# Regulation (EU) No 679/2013: tests

Worked cases for `ThirdCountryWeightings2013.lean`.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2013Tests

open EuLaw.Time EuLaw.Institutions.ThirdCountryWeightings2013

#guard firstFrom.addMonths 12 == secondFrom
#guard firstTo.toDays + 1 == secondFrom.toDays
#guard rateDates.length == 2
#guard recoveryStart.addMonths 6 == (⟨2013, 7, 18⟩ : Date)
#guard recoveryStart.toDays - adjustmentStart.toDays == 567
#guard (⟨2013, 7, 18⟩ : Date).addMonths 12 == spreadLimit
#guard publication == (⟨2013, 7, 18⟩ : Date)
#guard firstFrom.addMonths 24 == (⟨2013, 7, 1⟩ : Date)
#guard firstFrom.addMonths 24 < publication
#guard secondFrom < publication

end EuLaw.Institutions.ThirdCountryWeightings2013Tests
