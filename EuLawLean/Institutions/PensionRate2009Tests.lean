import EuLawLean.Institutions.PensionRate2009

/-!
# Tests for Regulation (EC, Euratom) No 1295/2009: pension contribution rate adjustment

Concrete cases: the 11,3 % rate of Art. 1, its retroactive effect from 1 July 2009 and the
entry into force of Art. 2.
-/

namespace EuLaw.Institutions.PensionRate2009

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the rate and the effect date.
#guard contributionRateBp == 1130
#guard contributionOn 5000000 == 565000
#guard rateAt ⟨2009, 7, 1⟩ == some 1130
#guard rateAt ⟨2009, 6, 30⟩ == none
#guard rateAt ⟨2010, 1, 15⟩ == some 1130

-- Art. 2: entry into force on 30 December 2009, six months after the effect date.
#guard entryDate == ⟨2009, 12, 30⟩
#guard effectDate == ⟨2009, 7, 1⟩

end EuLaw.Institutions.PensionRate2009
