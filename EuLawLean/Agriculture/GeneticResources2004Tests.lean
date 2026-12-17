import EuLawLean.Agriculture.GeneticResources2004

/-!
# Regulation (EC) No 870/2004: tests

Worked cases for `GeneticResources2004.lean`.
-/

namespace EuLaw.Agriculture.GeneticResources2004Tests

open EuLaw.Time EuLaw.Agriculture.GeneticResources2004

#guard lastYear - firstYear + 1 == 3
#guard coversYear 2004 && coversYear 2006
#guard !coversYear 2007 && !coversYear 2003
#guard resourceKinds.length == 3
#guard actionTypes.length == 3
#guard (actionTypes.map (·.1)).eraseDups.length == 3
#guard thirdCountries.length == 2
#guard 50 < 80 && 80 < 100
#guard withinCap 80 80
#guard !withinCap 81 80
#guard entryOn publication == (⟨2004, 5, 7⟩ : Date)

end EuLaw.Agriculture.GeneticResources2004Tests
