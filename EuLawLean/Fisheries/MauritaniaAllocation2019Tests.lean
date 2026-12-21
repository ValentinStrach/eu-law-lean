import EuLawLean.Fisheries.MauritaniaAllocation2019

/-!
# Regulation (EU) 2019/1919: tests

Worked cases for `MauritaniaAllocation2019.lean`.
-/

namespace EuLaw.Fisheries.MauritaniaAllocation2019Tests

open EuLaw.Time EuLaw.Fisheries.MauritaniaAllocation2019

#guard maxVessels .crustaceans == 25
#guard maxVessels .pelagicFreezer == 19
#guard referenceTonnage .tunaSeiners == 12500
#guard referenceTonnage .poleAndLine == 7500
#guard tonnageFor .crustaceans == 5000
#guard tonnageFor .pelagicFreezer == 2325000
#guard tonnageFor .pelagicFreezer / 10 == 232500
#guard licencesFor .tunaSeiners == 25
#guard licencesFor .poleAndLine == 15
#guard (quarterlyRows.map (·.quarters)).foldl (· + ·) 0 == 74
#guard entryOn published == ⟨2019, 11, 19⟩
#guard appliesFrom ⟨2019, 10, 1⟩ == ⟨2019, 10, 1⟩

end EuLaw.Fisheries.MauritaniaAllocation2019Tests
