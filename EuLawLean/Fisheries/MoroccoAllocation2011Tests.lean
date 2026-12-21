import EuLawLean.Fisheries.MoroccoAllocation2011

/-!
# Regulation (EU) No 779/2011: tests

Worked cases for `MoroccoAllocation2011.lean`.
-/

namespace EuLaw.Fisheries.MoroccoAllocation2011Tests

open EuLaw.Time EuLaw.Fisheries.MoroccoAllocation2011

#guard licenceRows.length == 11
#guard licencesFor .northBottomLonglinersUnder40 == 27
#guard licencesFor .poleAndLine == 27
#guard stateLicences "Spain" == 100
#guard stateLicences "Spain" + stateLicences "Portugal" + stateLicences "France" + stateLicences "Italy" == 119
#guard (tonnageRows.map (·.tonnes)).foldl (· + ·) 0 == pelagicQuota
#guard (tonnageRows.map (·.tonnes)).foldl max 0 == 19400
#guard authorisationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2011, 8, 6⟩
#guard decide (appliesFrom < entryOn published)
#guard (entryOn published).toDays - appliesFrom.toDays == 159

end EuLaw.Fisheries.MoroccoAllocation2011Tests
