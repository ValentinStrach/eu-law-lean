import EuLawLean.IP.LisbonGeneva

/-!
# Tests for Regulation (EU) 2019/1753: the Lisbon Geneva Act action

Concrete cases: the four-month limits, the opposition admissibility, the actors and the
dates.
-/

namespace EuLaw.IP.LisbonGeneva

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 5 and 6: the four-month limits.
#guard assessmentDeadline ⟨2026, 1, 1⟩ == ⟨2026, 5, 1⟩
#guard oppositionDeadline ⟨2026, 1, 1⟩ == ⟨2026, 5, 1⟩
#guard oppositionInTime ⟨2026, 1, 1⟩ ⟨2026, 5, 1⟩ == true
#guard oppositionInTime ⟨2026, 1, 1⟩ ⟨2026, 5, 2⟩ == false

-- Art. 6(2): admissibility.
#guard admissible true true == true
#guard admissible false true == false
#guard admissible true false == false

-- Arts. 5 to 7: the actors.
#guard craftActor == .office
#guard foodActor == .commission

-- Arts. 16 and 17: entry and review.
#guard entryDate == ⟨2019, 11, 13⟩
#guard reviewDeadline == ⟨2021, 11, 14⟩

end EuLaw.IP.LisbonGeneva
