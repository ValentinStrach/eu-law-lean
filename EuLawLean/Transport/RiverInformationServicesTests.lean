import EuLawLean.Transport.RiverInformationServices

/-!
# Directive 2005/44/EC: tests

Worked cases for `RiverInformationServices.lean`.
-/

namespace EuLaw.Transport.RiverInformationServicesTests

open EuLaw.Transport.RiverInformationServices

#guard minimumData.length == 7
#guard minimumData.head? == some .waterwayAxis
#guard minimumData.getLast? == some .alternativeFuels
#guard dimensions.length == 4
#guard Dimension.airDraught ∈ dimensions
#guard upToDate true
#guard !upToDate false

end EuLaw.Transport.RiverInformationServicesTests
