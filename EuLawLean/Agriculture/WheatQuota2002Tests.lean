import EuLawLean.Agriculture.WheatQuota2002

namespace EuLaw.Agriculture.WheatQuota2002Tests

open EuLaw.Agriculture.WheatQuota2002
open EuLaw.Time

/-! Concrete cases for Commission Regulation (EC) No 2375/2002. -/

/-! ### Art. 1: the quota boundary -/

#guard withinQuota 100 100 == true
#guard withinQuota 101 100 == false
#guard withinQuota 0 100 == true

/-! ### Art. 2 and Art. 3: the quota table -/

#guard totalQuotaTonnes == 2989240
#guard usSubquotaTonnes + canadaSubquotaTonnes + otherSubquotaTonnes == totalQuotaTonnes
#guard quarterlyQuantities.sum == otherSubquotaTonnes
#guard subquotaSerialNumbers.length == 3
#guard dutyCentsPerTonne == 1200
#guard securityCentsPerTonne == 3000
#guard applicableRegulations.length == 3

/-! ### Art. 5 and Art. 9 -/

#guard admissible 1 == true
#guard admissible 2 == false
#guard (⟨2003, 1, 3⟩ : Date).weekday == .friday
#guard (⟨2003, 1, 6⟩ : Date).weekday == .monday
-- Notification Monday 6 January 2003: the fourth working day is Friday 10 January.
#guard licenceIssueDay ⟨2003, 1, 6⟩ == (⟨2003, 1, 10⟩ : Date).toDays
#guard singleOrigin ["CL"] == true
#guard singleOrigin ["CL", "US"] == false

/-! ### Art. 12: entry into force and application -/

-- 31 December 2002 (a Tuesday) plus three days is Friday 3 January 2003.
#guard entryDay == (⟨2003, 1, 3⟩ : Date).toDays
#guard applicationDate.toDays < entryDay

end EuLaw.Agriculture.WheatQuota2002Tests
