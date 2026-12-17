import EuLawLean.Agriculture.OrganicProduction2008

/-!
# Regulation (EC) No 889/2008: tests

Worked cases for `OrganicProduction2008.lean`.
-/

namespace EuLaw.Agriculture.OrganicProduction2008Tests

open EuLaw.Agriculture.OrganicProduction2008

#guard manureNitrogenLimit == 170
#guard !exceedsLimit 170
#guard exceedsLimit 171
#guard !exceedsLimit 0
#guard stockingNitrogenLimit == 170
#guard openAirSufficient 12 36
#guard !openAirSufficient 11 36
#guard openAirSufficient 20 36

end EuLaw.Agriculture.OrganicProduction2008Tests
