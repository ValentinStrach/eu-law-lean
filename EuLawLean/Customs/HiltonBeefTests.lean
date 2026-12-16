import EuLawLean.Customs.HiltonBeef

/-!
# Tests for Regulation (EC) No 617/2009: autonomous tariff quota for high-quality beef

Concrete cases: the quota volumes, the duty-free treatment, the quota year and the dates
of Art. 3.
-/

namespace EuLaw.Customs.HiltonBeef

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: volumes and duty.
#guard quotaTonnes false == 21500
#guard quotaTonnes true == 48200
#guard increasedTonnes - initialTonnes == 26700
#guard quotaDutyBp == 0
#guard withinQuota 48200 48200 == true
#guard withinQuota 48201 48200 == false

-- Art. 1(3): the quota year.
#guard quotaYearStartYear ⟨2012, 7, 1⟩ == 2012
#guard quotaYearStartYear ⟨2013, 6, 30⟩ == 2012
#guard quotaYearStartYear ⟨2013, 7, 1⟩ == 2013

-- Art. 2: suspension without the MoU steps.
#guard suspended true false == true
#guard suspended false true == true
#guard suspended true true == false

-- Art. 3: entry into force on the third day after publication of 15 July 2009.
#guard entryDate == ⟨2009, 7, 18⟩
#guard appliesFrom == ⟨2009, 8, 1⟩

end EuLaw.Customs.HiltonBeef
