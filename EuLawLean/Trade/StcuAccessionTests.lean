import EuLawLean.Trade.StcuAccession

/-!
# Tests for Regulation (EC) No 1766/98: accession to the STCU

Concrete cases: the parties, the representation groups, the majorities and the entry date.
-/

namespace EuLaw.Trade.StcuAccession

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 1 and 3: the parties and the representation.
#guard foundingParties.length == 4
#guard accedingCommunities == ["European Community", "Euratom"]
#guard boardAppointers.length == 2
#guard (matterGroups.map (·.2)) == [.presidency, .commission]

-- Art. 3(4): the majorities.
#guard majorityFor true == .qualified
#guard majorityFor false == .simple

-- Art. 5: entry into force on 15 August 1998.
#guard entryDate == ⟨1998, 8, 15⟩

end EuLaw.Trade.StcuAccession
