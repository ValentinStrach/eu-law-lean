import EuLawLean.Trade.SalmonScope2009

namespace EuLaw.Trade.SalmonScope2009Tests

open EuLaw.Trade.SalmonScope2009
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 319/2009. -/

#guard farmedSalmonCodes.length == 6
#guard backboneCodes.length == 4
#guard notCovered 40 == true
#guard notCovered 41 == false
#guard notCovered 0 == true
#guard extendedTimeLimitYears == 5
#guard publicationDate == ⟨2009, 4, 21⟩
#guard entryDate == ⟨2009, 4, 22⟩
#guard retroactiveFrom == ⟨2006, 1, 21⟩

end EuLaw.Trade.SalmonScope2009Tests
