import EuLawLean.Fisheries.CcamlrMeasures

/-!
# Tests for Regulation (EC) No 600/2004: CCAMLR technical measures

Concrete cases: the gunnari trigger, the avoidance rule, the closure and the mesh sizes.
-/

namespace EuLaw.Fisheries.CcamlrMeasures

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 12: the size and the percentage.
#guard small 239 == true
#guard small 240 == false
#guard smallPct 15 100 == 15
#guard smallPct 10 100 == 10
#guard smallPct 0 0 == 0

-- Art. 12: the haul trigger.
#guard triggersMovement 150 11 100 == true
#guard triggersMovement 100 11 100 == false
#guard triggersMovement 150 10 100 == false

-- Art. 12: the avoidance.
#guard mayReturn 5 5 == true
#guard mayReturn 4 5 == false
#guard mayReturn 5 4 == false

-- Art. 12: the closure.
#guard inClosure2026 ⟨2026, 3, 1⟩ == true
#guard inClosure2026 ⟨2026, 5, 31⟩ == true
#guard inClosure2026 ⟨2026, 6, 1⟩ == false

-- Art. 4: the mesh sizes.
#guard meshAllowed 80 80 == true
#guard meshAllowed 80 79 == false

end EuLaw.Fisheries.CcamlrMeasures
