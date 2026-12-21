import EuLawLean.Fisheries.CookIslandsAllocation2016

/-!
# Regulation (EU) 2016/777: tests

Worked cases for `CookIslandsAllocation2016.lean`.
-/

namespace EuLaw.Fisheries.CookIslandsAllocation2016Tests

open EuLaw.Time EuLaw.Fisheries.CookIslandsAllocation2016

#guard allocations.length == 2
#guard total == 4
#guard allocated "Spain" == 3
#guard allocated "France" == 1
#guard allocated "Spain" == 3 * allocated "France"
#guard allocated "Spain" + allocated "France" == 4
#guard confirmationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == published
#guard appliesFrom ⟨2016, 4, 1⟩ == ⟨2016, 4, 1⟩

end EuLaw.Fisheries.CookIslandsAllocation2016Tests
