import EuLawLean.Institutions.Weightings1987

/-!
# Tests for Regulation (EEC, Euratom, ECSC) No 2151/87: weightings

Concrete cases: the group sizes, the extremes, the parity arithmetic and the dates.
-/

namespace EuLaw.Institutions.Weightings1987

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the groups.
#guard group1.length == 4
#guard group2.length == 5
#guard group3.length == 8
#guard group1.length + group2.length + group3.length == 17

-- Art. 1: the extremes and the parity cases.
#guard ((group1 ++ group2 ++ group3).map (·.weighting)).foldl max 0 == 3278
#guard ((group1 ++ group2 ++ group3).map (·.weighting)).foldl min 100000 == 674
#guard aboveParity ⟨"Egypt", 3278⟩ == true
#guard aboveParity ⟨"Spain", 1010⟩ == true
#guard belowParity ⟨"Venezuela", 674⟩ == true
#guard weightedSalary 1000 1000 == 1000
#guard weightedSalary 1000 3278 == 3278
#guard weightedSalary 2000 765 == 1530

-- Art. 2: the dates.
#guard entryDate == ⟨1987, 7, 24⟩
#guard published == ⟨1987, 7, 23⟩

end EuLaw.Institutions.Weightings1987
