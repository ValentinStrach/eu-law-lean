import EuLawLean.Fisheries.MauritaniaAllocation2012

/-!
# Regulation (EU) No 1259/2012: tests

Worked cases for `MauritaniaAllocation2012.lean`.
-/

namespace EuLaw.Fisheries.MauritaniaAllocation2012Tests

open EuLaw.Time EuLaw.Fisheries.MauritaniaAllocation2012

#guard maxVessels .crustaceans == 36
#guard maxPelagicVessels == 19
#guard transferableQuarterlyLicences == 16
#guard tonnageRows.length == 15
#guard tonnageFor .crustaceans == 5000
#guard tonnageFor .pelagicFreezer == 285000
#guard tonnageFor .nonFreezerPelagic == 15000
#guard licencesFor .tunaSeiners == 25
#guard licencesFor .poleAndLine == 19
#guard licencesFor .tunaSeiners + licencesFor .poleAndLine == 44
#guard (quarterlyRows.map (·.quarters)).foldl (· + ·) 0 == 152
#guard (quarterlyRows.map (·.quarters)).foldl max 0 == 44
#guard confirmationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2013, 1, 1⟩
#guard appliesFrom ⟨2012, 11, 1⟩ == ⟨2012, 11, 1⟩

end EuLaw.Fisheries.MauritaniaAllocation2012Tests
