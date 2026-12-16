import EuLawLean.Energy.GasBalancing

/-!
# Tests for Regulation (EU) No 312/2014: gas balancing

Concrete cases: the neutrality flows, the within-day limits, the tolerances and the dates.
-/

namespace EuLaw.Energy.GasBalancing

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 29 and Art. 30: the neutrality.
#guard neutralityHolds 100 100 == true
#guard neutralityHolds 100 120 == false
#guard chargedToUsers 120 100 == 20
#guard paidToUsers 100 120 == 20

-- Art. 25: the limits.
#guard keepsWithinLimits 80 100 == true
#guard keepsWithinLimits 120 100 == false

-- Art. 50: the tolerances.
#guard toleranceAllowed false false false == false
#guard toleranceAllowed false true false == true
#guard sameToleranceForAll [50, 50, 50] == true
#guard sameToleranceForAll [50, 60] == false

-- Arts. 38 and 53: the dates.
#guard entryDate == ⟨2014, 4, 16⟩
#guard cbaDeadline == ⟨2016, 4, 16⟩
#guard cbaInTime ⟨2016, 4, 16⟩ == true
#guard cbaInTime ⟨2016, 4, 17⟩ == false

end EuLaw.Energy.GasBalancing
