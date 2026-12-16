import EuLawLean.Institutions.StandbyAllowance

/-!
# Tests for Regulation (EEC, Euratom, ECSC) No 495/77: standby-duty allowances

Concrete cases: the points per hour, the 14-hour threshold, the retention and the dates.
-/

namespace EuLaw.Institutions.StandbyAllowance

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1(1)(b): the points per hour.
#guard workplacePoints == (11, 22)
#guard homePoints == (215, 430)
#guard 8 * workplacePoints.1 == 88
#guard 8 * workplacePoints.2 == 176

-- Art. 1(2): the 14-hour threshold.
#guard homeAllowance 14 == true
#guard homeAllowance 13 == false

-- Art. 1(3): the retention and the absence points.
#guard retained 30 == true
#guard retained 31 == false
#guard 30 * absencePointsPerDay == 1260

-- Arts. 2 and 3: the categories and the report.
#guard staffCategories.length == 4
#guard reportDate 2026 == ⟨2026, 4, 1⟩

end EuLaw.Institutions.StandbyAllowance
