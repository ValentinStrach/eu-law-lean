import EuLawLean.Agriculture.DurumMorocco1976

/-!
# Regulation (EEC) No 1520/76: tests

Worked cases for `DurumMorocco1976.lean`.
-/

namespace EuLaw.Agriculture.DurumMorocco1976Tests

open EuLaw.Time EuLaw.Agriculture.DurumMorocco1976

#guard applicableLevy 100 == 95
#guard applicableLevy 5 == 0
#guard applicableLevy 3 == 0
#guard eligible true true
#guard !eligible true false
#guard entryOn publication == (⟨1976, 7, 1⟩ : Date)

end EuLaw.Agriculture.DurumMorocco1976Tests
