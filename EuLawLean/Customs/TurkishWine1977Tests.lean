import EuLawLean.Customs.TurkishWine1977

/-!
# Regulation (EEC) No 1694/77: tests

Worked cases for `TurkishWine1977.lean`.
-/

namespace EuLaw.Customs.TurkishWine1977Tests

open EuLaw.Time EuLaw.Customs.TurkishWine1977

#guard reducedDuty 100 == 60
#guard reducedDuty 0 == 0
#guard reducedDuty 250 == 150
#guard dutyIf true 100 == some 60
#guard dutyIf false 100 == none
#guard temporaryApplies false
#guard !temporaryApplies true
#guard adoptionDate < publicationDate
#guard publicationDate < entryDate
#guard entryDate.toDays - publicationDate.toDays == 35

end EuLaw.Customs.TurkishWine1977Tests
