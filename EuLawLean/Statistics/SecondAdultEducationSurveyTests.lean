import EuLawLean.Statistics.SecondAdultEducationSurvey

/-! Tests for Regulation (EU) No 1175/2014 on the second adult education survey. -/

namespace EuLaw.Statistics.SecondAdultEducationSurvey

open EuLaw.Time

-- Art. 2: age ranges.
#guard inCore 25 == true
#guard inCore 64 == true
#guard inCore 24 == false
#guard inCore 65 == false
#guard inOptional 18 == true
#guard inOptional 24 == true
#guard inOptional 65 == true
#guard inOptional 69 == true
#guard inOptional 17 == false

-- Arts. 1 and 6: periods.
#guard collectionStart == ⟨2016, 7, 1⟩
#guard collectionEnd == ⟨2017, 3, 31⟩
#guard referenceMonths == 12
#guard microDataMonths == 6
#guard qualityReportMonths == 3

-- Arts. 7 and 8.
#guard furtherRequirement true == true
#guard repealedRegulation == "823/2010"

end EuLaw.Statistics.SecondAdultEducationSurvey
