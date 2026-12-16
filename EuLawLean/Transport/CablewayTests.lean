import EuLawLean.Transport.Cableway

/-!
# Tests for Regulation (EU) 2016/424: cableway installations

Concrete cases: the subsystem groups, the five modules, the notified-body and safeguard
periods and the application dates.
-/

namespace EuLaw.Transport.Cableway

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Annex I: the subsystem groups.
#guard subsystemGroups.length == 5
#guard installationParts == 6

-- Annexes III to VII: the modules.
#guard modules == ["B", "D", "F", "G", "H1"]
#guard annexes.length == 10

-- Art. 30: the comment periods.
#guard commentPeriodDays true == 14
#guard commentPeriodDays false == 60

-- Art. 40: the objection window.
#guard objectionInTime ⟨2026, 1, 1⟩ ⟨2026, 4, 1⟩ == true
#guard objectionInTime ⟨2026, 1, 1⟩ ⟨2026, 4, 2⟩ == false

-- Art. 48: the dates.
#guard entryDate == ⟨2016, 4, 20⟩
#guard earlierApplication == ⟨2016, 10, 21⟩
#guard article45Application == ⟨2018, 3, 21⟩
#guard generalApplication == ⟨2018, 4, 21⟩

end EuLaw.Transport.Cableway
