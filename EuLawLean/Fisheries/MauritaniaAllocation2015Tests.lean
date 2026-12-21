import EuLawLean.Fisheries.MauritaniaAllocation2015

/-!
# Regulation (EU) 2015/2192: tests

Worked cases for `MauritaniaAllocation2015.lean`.
-/

namespace EuLaw.Fisheries.MauritaniaAllocation2015Tests

open EuLaw.Time EuLaw.Fisheries.MauritaniaAllocation2015

#guard maxVessels .crustaceans == 25
#guard maxVessels .pelagicFreezer == 19
#guard tonnageRows.length == 17
#guard tonnageFor .crustaceans == 5000
#guard tonnageFor .pelagicFreezer == 232500
#guard tonnageFor .blackHakeFreezer == 5550
#guard licencesFor .tunaSeiners == 25
#guard licencesFor .poleAndLine == 15
#guard (quarterlyRows.map (·.quarters)).foldl (· + ·) 0 == 76
#guard (quarterlyRows.map (·.quarters)).foldl max 0 == 22
#guard confirmationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2015, 12, 2⟩
#guard appliesFrom ⟨2015, 11, 1⟩ == ⟨2015, 11, 1⟩

end EuLaw.Fisheries.MauritaniaAllocation2015Tests
