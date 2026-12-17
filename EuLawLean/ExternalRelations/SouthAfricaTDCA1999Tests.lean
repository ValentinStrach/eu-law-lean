import EuLawLean.ExternalRelations.SouthAfricaTDCA1999

/-!
# Regulation (EC) No 2793/1999: tests

Worked cases for `SouthAfricaTDCA1999.lean`.
-/

namespace EuLaw.ExternalRelations.SouthAfricaTDCA1999Tests

open EuLaw.Time EuLaw.ExternalRelations.SouthAfricaTDCA1999

#guard lowestRate 700 500 == 500
#guard lowestRate 300 900 == 300
#guard cheeseCodes.length == 18
#guard cheeseCodes.eraseDups.length == 18
#guard headingOf "04069099" == "0406"
#guard grow 1001 5 == 1052
#guard 1001 * 105 / 100 == 1051
#guard grow 1000 0 == 1000
#guard (⟨1999, 12, 31⟩ : Date).addMonths 3 == (⟨2000, 3, 31⟩ : Date)
#guard entryOn publication == (⟨1999, 12, 31⟩ : Date)
#guard entryOn publication < appliesFrom

end EuLaw.ExternalRelations.SouthAfricaTDCA1999Tests
