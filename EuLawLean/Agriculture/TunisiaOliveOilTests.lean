import EuLawLean.Agriculture.TunisiaOliveOil

/-!
# Tests for Regulation (EU) 2016/580: Tunisia olive oil quota

Concrete cases: the quota, the conditions, the order of the quotas and the dates.
-/

namespace EuLaw.Agriculture.TunisiaOliveOil

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the quota.
#guard annualQuotaTons == 35000
#guard withinQuota 35000 == true
#guard withinQuota 35001 == false
#guard quotaYears.length * annualQuotaTons == 70000

-- Arts. 1 to 3: the conditions and the order of the quotas.
#guard admissible true true true == true
#guard admissible true false true == false
#guard emergencyQuotaAvailable true == true
#guard emergencyQuotaAvailable false == false

-- Art. 5: the suspension.
#guard maySuspend true == true
#guard maySuspend false == false

-- Art. 8: the dates.
#guard coveredUntil ⟨2017, 12, 31⟩ == true
#guard coveredUntil ⟨2018, 1, 1⟩ == false
#guard entryRule ⟨2016, 4, 21⟩ == ⟨2016, 4, 22⟩

end EuLaw.Agriculture.TunisiaOliveOil
