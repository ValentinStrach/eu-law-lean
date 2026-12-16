import EuLawLean.Company.BrisSpecs

/-!
# Tests for Regulation (EU) 2021/1042: BRIS technical specifications

Concrete cases: the superseded Regulations of Art. 2, the security measures of the Annex
and the entry date of Art. 3.
-/

namespace EuLaw.Company.BrisSpecs

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 2: the superseded Regulations.
#guard supersededRegulations == ["2015/884", "2020/2244"]

-- Annex: the directions and the security measures.
#guard directions.length == 2
#guard securityMeasures.length == 5
#guard allMeasuresMet [true, true, true, true, true] == true
#guard allMeasuresMet [true, true, false, true, true] == false
#guard allMeasuresMet [true, true, true, true] == false

-- Art. 3: entry into force on the twentieth day after publication of 25 June 2021.
#guard entryDate == ⟨2021, 7, 15⟩

end EuLaw.Company.BrisSpecs
