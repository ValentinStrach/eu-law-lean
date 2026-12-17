import EuLawLean.Energy.CapacityAllocation2017

/-!
# Regulation (EU) 2017/459: tests

Worked cases for `CapacityAllocation2017.lean`.
-/

namespace EuLaw.Energy.CapacityAllocation2017Tests

open EuLaw.Energy.CapacityAllocation2017

#guard inSetAsideBand 10
#guard !inSetAsideBand 9
#guard inSetAsideBand 20
#guard !inSetAsideBand 21
#guard inSetAsideBand 15
#guard !inPublicationWindow 0
#guard inPublicationWindow 1
#guard inPublicationWindow 2
#guard !inPublicationWindow 3
#guard maxOfferYears * 12 == 180

end EuLaw.Energy.CapacityAllocation2017Tests
