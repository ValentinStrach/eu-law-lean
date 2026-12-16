import EuLawLean.Agriculture.AdvisoryServices

/-!
# Tests for Regulation (EEC) No 270/79: advisory services in Italy

Concrete cases: the reimbursement rates and amounts, the share and review thresholds and
the dates.
-/

namespace EuLaw.Agriculture.AdvisoryServices

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 11: the rates and amounts.
#guard ratePct true == 50
#guard ratePct false == 40
#guard standardEcu * ratePct true / 100 == 6250
#guard standardEcu * ratePct false / 100 == 5000
#guard withinMaxYears 6 == true
#guard withinMaxYears 7 == false
#guard mezzogiornoShareOk 6000 == true
#guard mezzogiornoShareOk 5999 == false

-- Art. 2: the review.
#guard reviewOk 4 == true
#guard reviewOk 5 == false

-- Arts. 12, 13 and 15: the dates.
#guard reimbursementDeadline 1994 == ⟨1995, 7, 1⟩
#guard entryDate == ⟨1979, 2, 17⟩

end EuLaw.Agriculture.AdvisoryServices
