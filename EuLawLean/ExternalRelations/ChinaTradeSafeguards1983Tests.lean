import EuLawLean.ExternalRelations.ChinaTradeSafeguards1983

namespace EuLaw.ExternalRelations.ChinaTradeSafeguards1983Tests

open EuLaw.ExternalRelations.ChinaTradeSafeguards1983
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 3421/83. -/

/-! ### Art. 1: the regimes -/

#guard applicableRegulation .liberalisedAtCommunityLevel == "1766/82"
#guard applicableRegulation .otherProducts == "3420/83"

/-! ### Art. 2 and Art. 3: the procedures -/

#guard procedures1766 == [12, 11, 13]
#guard procedures3420 == [7, 8, 9, 10]
#guard jointMeeting.length == 2

/-! ### Art. 5: entry into force -/

-- 8 December 1983 was a Thursday: the third day is Sunday 11, so the period ends on
-- Monday 12 December 1983.
#guard entryDay == (⟨1983, 12, 12⟩ : Date).toDays

end EuLaw.ExternalRelations.ChinaTradeSafeguards1983Tests
