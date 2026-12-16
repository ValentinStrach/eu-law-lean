import EuLawLean.Fisheries.FishingEffort

/-!
# Tests for Regulation (EC) No 1415/2004: maximum fishing effort

Concrete cases: the effort arithmetic, the transiting rule, the lower ceiling and the
entry rule.
-/

namespace EuLaw.Fisheries.FishingEffort

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Effort: kW times days.
#guard effort 300 200 == 60000
#guard effort 100 10 + effort 50 10 == effort 150 10

-- Art. 3: transit effort and the reference period.
#guard usableForFishing true == false
#guard withinReference 1000 1000 == true
#guard withinReference 1001 1000 == false

-- Art. 5: the lower ceiling.
#guard effectiveCeiling 1000 800 == 800
#guard effectiveCeiling 800 1000 == 800
#guard effectiveCeiling 900 900 == 900

end EuLaw.Fisheries.FishingEffort
