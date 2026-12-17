import EuLawLean.Customs.SmallConsignments1974

/-!
# Regulation (EEC) No 3301/74: tests

Worked cases for `SmallConsignments1974.lean`.
-/

namespace EuLaw.Customs.SmallConsignments1974Tests

open EuLaw.Time EuLaw.Customs.SmallConsignments1974

#guard dutyRelieved true true true
#guard !dutyRelieved false true true
#guard !dutyRelieved true false true
#guard !dutyRelieved true true false
#guard agriculturalAmountsRelieved true
#guard !agriculturalAmountsRelieved false
#guard adoptionDate < publicationDate
#guard publicationDate < entryDate
#guard entryDate.toDays - publicationDate.toDays == 92

end EuLaw.Customs.SmallConsignments1974Tests
