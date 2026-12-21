import EuLawLean.Fisheries.MoroccoAllocation2013

/-!
# Regulation (EU) No 1270/2013: tests

Worked cases for `MoroccoAllocation2013.lean`.
-/

namespace EuLaw.Fisheries.MoroccoAllocation2013Tests

open EuLaw.Time EuLaw.Fisheries.MoroccoAllocation2013

#guard licenceRows.length == 11
#guard licencesFor .northBottomLonglinersUnder40 == 32
#guard licencesFor .poleAndLine == 27
#guard stateLicences "Spain" == 90
#guard stateLicences "Portugal" == 14
#guard stateLicences "Spain" + stateLicences "Portugal" + stateLicences "France" + stateLicences "Italy" == 108
#guard (tonnageRows.map (·.tonnes)).foldl (· + ·) 0 == annualQuota
#guard (tonnageRows.map (·.tonnes)).foldl max 0 == 24567
#guard monthlyCeiling < monthlyCeilingAugustOctober
#guard annualQuota < 12 * monthlyCeiling
#guard largeVessels + mediumVessels + smallVessels == 18
#guard confirmationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2013, 12, 8⟩
#guard appliesFrom ⟨2013, 11, 1⟩ == ⟨2013, 11, 1⟩

end EuLaw.Fisheries.MoroccoAllocation2013Tests
