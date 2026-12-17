import EuLawLean.Finance.ShortSellingFallValue

/-!
# Delegated Regulation (EU) No 919/2012: tests

Worked cases for `ShortSellingFallValue.lean`.
-/

namespace EuLaw.Finance.ShortSellingFallValueTests

open EuLaw.Time EuLaw.Finance.ShortSellingFallValue

#guard fellBy 1000 900 1000
#guard !fellBy 1000 901 1000
#guard fellBy 1000 899 1000
#guard !fellBy 1000 1000 1000
#guard !fellBy 1000 1200 1000
#guard !fellBy (1000 / 2) 500 1000
#guard fellBy 1000 500 1000
#guard bases.length == 3
#guard publication == ⟨2012, 10, 9⟩
#guard entryDate == ⟨2012, 10, 10⟩
#guard applicationDate == ⟨2012, 11, 1⟩
#guard applicationDate.toDays - entryDate.toDays == 22

end EuLaw.Finance.ShortSellingFallValueTests
