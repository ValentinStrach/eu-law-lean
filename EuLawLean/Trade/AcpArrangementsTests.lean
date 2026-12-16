import EuLawLean.Trade.AcpArrangements

/-!
# Tests for Regulation (EU) 2016/1076: ACP arrangements

Concrete cases: the Chapter eligibility, the zero-duty headings, the safeguard durations
and the delegation dates.
-/

namespace EuLaw.Trade.AcpArrangements

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 4: the Chapters.
#guard chapterEligible 92 == true
#guard chapterEligible 93 == false
#guard chapterEligible 97 == true
#guard chapterEligible 98 == false

-- Arts. 7 and 8: the zero-duty headings.
#guard zeroDutyHeadings == ["1006", "1701"]

-- Art. 17: the safeguard durations.
#guard maxInitialYears false == 2
#guard maxInitialYears true == 4
#guard maxTotalYears false == 4
#guard maxTotalYears true == 8

-- Art. 22: the delegation dates.
#guard delegationEnd == ⟨2024, 7, 26⟩

end EuLaw.Trade.AcpArrangements
