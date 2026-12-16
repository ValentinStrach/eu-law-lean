import EuLawLean.Customs.SwissMeatQuota

/-!
# Tests for Regulation (EC) No 1355/2007: Swiss meat and sausage quota

Concrete cases: the quota volume, the order number, the product list and the period.
-/

namespace EuLaw.Customs.SwissMeatQuota

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1 and Annex: the quota.
#guard annualQuotaTonnes == 1900
#guard quotaDuty == 0
#guard withinQuota 1900 == true
#guard withinQuota 1901 == false
#guard admissibleOver 2500 2 == true
#guard orderNumber == "09.4180"

-- Annex: the products.
#guard cnCodes.length == 4
#guard cnCodes.contains "ex 1601 00" == true

-- Art. 1: the dates.
#guard (periodStart 2008).toDays < (periodEndDate 2009).toDays

end EuLaw.Customs.SwissMeatQuota
