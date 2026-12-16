import EuLawLean.Company.VoluntaryStandard2026

/-!
# Tests for Regulation (EU) 2026/1560: voluntary standard and value chain cap

Concrete cases: the 1 000-employee threshold, the cap's datapoint list, the voluntary
scope and the dates of Art. 4.
-/

namespace EuLaw.Company.VoluntaryStandard2026

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the cap threshold.
#guard capCovers 999 == true
#guard capCovers 1000 == true
#guard capCovers 1001 == false

-- Art. 3: the datapoints.
#guard mayRequire ["revenue"] "revenue" == true
#guard mayRequire ["revenue"] "scope3" == false

-- Art. 2: the voluntary scope.
#guard voluntaryAllowed false == true
#guard voluntaryAllowed true == false

-- Art. 4: entry into force and the cap's application.
#guard entryDate == ⟨2026, 9, 24⟩
#guard capYearCovered ⟨2027, 1, 1⟩ == true
#guard capYearCovered ⟨2026, 12, 31⟩ == false

end EuLaw.Company.VoluntaryStandard2026
