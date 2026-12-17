import EuLawLean.Digital.DectBand

/-!
# Directive 91/287/EEC: tests

Worked cases for `DectBand.lean`.
-/

namespace EuLaw.Digital.DectBandTests

open EuLaw.Time EuLaw.Digital.DectBand

#guard !inBand 1879
#guard inBand 1880
#guard inBand 1890
#guard inBand 1900
#guard !inBand 1901
#guard bandHigh - bandLow == 20
#guard isDect ⟨true, true⟩
#guard !isDect ⟨true, false⟩
#guard !isDect ⟨false, true⟩
#guard hasPriority .dect
#guard !hasPriority .otherService
#guard transpositionDeadline < designationDate
#guard designationDate < reportDate

end EuLaw.Digital.DectBandTests
