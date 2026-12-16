import EuLawLean.Trade.IstcProvisional

/-!
# Tests for Regulation (EC) No 500/94: provisional application of the ISTC Agreement

Concrete cases: the provisional-application rule, the reused provisions and the entry
date.
-/

namespace EuLaw.Trade.IstcProvisional

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the provisional application.
#guard provisionalApplies false == true
#guard provisionalApplies true == false

-- Art. 3: the reused provisions.
#guard reusedArticles == ["Art. 3", "Art. 4"]
#guard boardMembers == 2
#guard centreCapacities.length == 3

-- Art. 4: entry into force on 11 March 1994.
#guard entryDate == ⟨1994, 3, 11⟩

end EuLaw.Trade.IstcProvisional
