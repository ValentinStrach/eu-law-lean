import EuLawLean.Fisheries.DeepSea2008

/-!
# Regulation (EC) No 1359/2008: tests

Worked cases for `DeepSea2008.lean`.
-/

namespace EuLaw.Fisheries.DeepSea2008Tests

open EuLaw.Time EuLaw.Fisheries.DeepSea2008

#guard years.length == 2
#guard twoYearStart.addMonths 24 == (⟨2011, 1, 1⟩ : Date)
#guard zoneSystems.length == 2
#guard !mayRetain true false
#guard transitAllowed true 0
#guard transitAllowed false 80
#guard !transitAllowed false 79
#guard entryOn publication == (⟨2009, 1, 7⟩ : Date)
#guard twoYearStart < entryOn publication

end EuLaw.Fisheries.DeepSea2008Tests
