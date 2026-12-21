import EuLawLean.Fisheries.KiribatiAllocation2012

/-!
# Regulation (EU) No 998/2012: tests

Worked cases for `KiribatiAllocation2012.lean`.
-/

namespace EuLaw.Fisheries.KiribatiAllocation2012Tests

open EuLaw.Time EuLaw.Fisheries.KiribatiAllocation2012

#guard allocations.length == 4
#guard totalFor .purseSeiners == 4
#guard totalFor .longLiners == 6
#guard totalFor .purseSeiners + totalFor .longLiners == 10
#guard allocated .longLiners "Spain" == allocated .longLiners "Portugal"
#guard stateTotal "Spain" == 6
#guard stateTotal "Spain" + stateTotal "France" + stateTotal "Portugal" == 10
#guard authorisationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2012, 10, 31⟩
#guard decide (appliesFrom < published)
#guard (entryOn published).toDays - appliesFrom.toDays == 45

end EuLaw.Fisheries.KiribatiAllocation2012Tests
