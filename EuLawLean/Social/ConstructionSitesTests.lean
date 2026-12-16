import EuLawLean.Social.ConstructionSites

/-!
# Tests for Directive 92/57/EEC: construction sites

Concrete cases: the coordinator threshold, the prior-notice thresholds, the plan stages
and the dates.
-/

namespace EuLaw.Social.ConstructionSites

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 3(1): the coordinator threshold.
#guard coordinatorsRequired 0 == false
#guard coordinatorsRequired 1 == false
#guard coordinatorsRequired 2 == true

-- Art. 3(3): the prior-notice thresholds.
#guard noticeRequired 31 21 0 == true
#guard noticeRequired 31 20 0 == false
#guard noticeRequired 30 99 0 == false
#guard noticeRequired 1 1 500 == false
#guard noticeRequired 1 1 501 == true
#guard noticeRequired 5 2 600 == true

-- Art. 8: the self-employed.
#guard selfEmployedCovered true == true
#guard selfEmployedCovered false == false

-- Arts. 13a and 14: the delegation dates and the transposition deadline.
#guard delegationEnd == ⟨2024, 7, 26⟩
#guard transposedBy ⟨1993, 12, 31⟩ == true
#guard transposedBy ⟨1994, 1, 1⟩ == false

end EuLaw.Social.ConstructionSites
