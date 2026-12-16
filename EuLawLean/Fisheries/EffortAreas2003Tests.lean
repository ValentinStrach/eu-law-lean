import EuLawLean.Fisheries.EffortAreas2003

/-!
# Tests for Regulation (EC) No 1954/2003: effort management

Concrete cases: the areas, the thresholds, the deadlines and the leap day.
-/

namespace EuLaw.Fisheries.EffortAreas2003

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the areas.
#guard icesAreas.length == 6
#guard cecafDivisions.length == 3

-- Arts. 3, 4 and 6: the thresholds.
#guard atLeast15 15 == true
#guard atLeast15 14 == false
#guard atLeast10 12 == true

-- Arts. 10 and 11: the chain.
#guard deadlineChain == [⟨2003, 11, 30⟩, ⟨2004, 2, 29⟩, ⟨2004, 5, 31⟩, ⟨2004, 7, 31⟩]
#guard (⟨2004, 2, 29⟩ : Date).toDays + 1 == (⟨2004, 3, 1⟩ : Date).toDays

-- Art. 12: the adjustment.
#guard adjustmentDeadline ⟨2005, 1, 15⟩ == ⟨2005, 2, 15⟩

end EuLaw.Fisheries.EffortAreas2003
