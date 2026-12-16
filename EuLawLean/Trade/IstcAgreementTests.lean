import EuLawLean.Trade.IstcAgreement

/-!
# Tests for Regulation (EEC) No 3955/92: the ISTC Agreement

Concrete cases: the parties, the representation groups, the capacities and the entry date.
-/

namespace EuLaw.Trade.IstcAgreement

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the parties.
#guard parties.length == 4
#guard europeanPartyMembers == ["Euratom", "EEC"]

-- Art. 3: representation.
#guard boardAppointers.length == 2
#guard matterGroups.length == 2
#guard (matterGroups.map (·.2)) == [.presidency, .commission]

-- Art. 4: the capacities.
#guard capacities.length == 3

-- Art. 5: entry into force on 3 January 1993.
#guard entryDate == ⟨1993, 1, 3⟩

end EuLaw.Trade.IstcAgreement
