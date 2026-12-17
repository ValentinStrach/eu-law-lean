import EuLawLean.Fisheries.DataCollection2017

/-!
# Regulation (EU) 2017/1004: tests

Worked cases for `DataCollection2017.lean`.
-/

namespace EuLaw.Fisheries.DataCollection2017Tests

open EuLaw.Time EuLaw.Fisheries.DataCollection2017

#guard dataKinds.length == 4
#guard dataKinds.eraseDups.length == 4
#guard correspondentCount 27 == 27
#guard entryOn publication == (⟨2017, 7, 10⟩ : Date)
#guard repealEffective == entryOn publication

end EuLaw.Fisheries.DataCollection2017Tests
