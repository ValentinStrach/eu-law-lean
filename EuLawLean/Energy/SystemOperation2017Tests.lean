import EuLawLean.Energy.SystemOperation2017

/-!
# Regulation (EU) 2017/1485: tests

Worked cases for `SystemOperation2017.lean`.
-/

namespace EuLaw.Energy.SystemOperation2017Tests

open EuLaw.Energy.SystemOperation2017

#guard nominalFrequencyMhz == 50000
#guard inStandardRange 50000 0
#guard inStandardRange 49800 200
#guard inStandardRange 50200 200
#guard !inStandardRange 49799 200
#guard inStandardRange 50400 500
#guard !inStandardRange 50400 200
#guard 200 < 1000

end EuLaw.Energy.SystemOperation2017Tests
