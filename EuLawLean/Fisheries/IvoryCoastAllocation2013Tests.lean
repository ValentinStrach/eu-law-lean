import EuLawLean.Fisheries.IvoryCoastAllocation2013

/-!
# Regulation (EU) No 591/2013: tests

Worked cases for `IvoryCoastAllocation2013.lean`.
-/

namespace EuLaw.Fisheries.IvoryCoastAllocation2013Tests

open EuLaw.Time EuLaw.Fisheries.IvoryCoastAllocation2013

#guard (lines.map (·.licences)).sum == 38
#guard licencesOf "Spain" + licencesOf "France" + licencesOf "Portugal" == 38
#guard licencesOf "Spain" == 23
#guard (lines.map (·.vesselType)).eraseDups.length == 2
#guard entryOn publication == (⟨2013, 6, 23⟩ : Date)
#guard entryOn publication < appliesFrom

end EuLaw.Fisheries.IvoryCoastAllocation2013Tests
