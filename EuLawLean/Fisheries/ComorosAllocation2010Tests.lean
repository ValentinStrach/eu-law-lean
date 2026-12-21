import EuLawLean.Fisheries.ComorosAllocation2010

/-!
# Regulation (EU) No 1212/2010: tests

Worked cases for `ComorosAllocation2010.lean`.
-/

namespace EuLaw.Fisheries.ComorosAllocation2010Tests

open EuLaw.Time EuLaw.Fisheries.ComorosAllocation2010

#guard allocations.length == 6
#guard totalFor .tunaSeiners == 45
#guard totalFor .surfaceLongliners == 25
#guard totalFor .tunaSeiners + totalFor .surfaceLongliners == 70
#guard authorisationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2010, 12, 19⟩
#guard entryOn published < appliesFrom
#guard appliesFrom.toDays - (entryOn published).toDays == 13

end EuLaw.Fisheries.ComorosAllocation2010Tests
