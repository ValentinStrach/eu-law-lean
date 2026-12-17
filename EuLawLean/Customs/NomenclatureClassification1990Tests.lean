import EuLawLean.Customs.NomenclatureClassification1990

/-!
# Regulation (EEC) No 28/90: tests

Worked cases for `NomenclatureClassification1990.lean`.
-/

namespace EuLaw.Customs.NomenclatureClassification1990Tests

open EuLaw.Time EuLaw.Customs.NomenclatureClassification1990

#guard annexCodes == titleCodes
#guard annexCodes.length == 4
#guard headingOf "11081300" == "1108"
#guard annexCodes.eraseDups.length == 4
#guard publication < entryDate
#guard entryDate.toDays - publication.toDays == 54
#guard publication.addDays 20 != entryDate

end EuLaw.Customs.NomenclatureClassification1990Tests
