import EuLawLean.Customs.CustomsProgramme

/-! Tests for Regulation (EU) 2021/444 on the Customs programme. -/

namespace EuLaw.Customs.CustomsProgramme

open EuLaw.Time

-- Arts. 1 and 4: duration and budget.
#guard startDate == ⟨2021, 1, 1⟩
#guard endDate == ⟨2027, 12, 31⟩
#guard budget == 950000000
#guard budget < cceiBudget

-- Arts. 3, 6 and 7: objectives and actions.
#guard actingAsOne "x" == true
#guard directManagement "x" == true
#guard eligible true == true
#guard eligible false == false
#guard expertSelected true == true
#guard inPersonalCapacity true == true

-- Arts. 9 and 10: award and co-financing.
#guard withoutCall true true == true
#guard withoutCall true false == false
#guard principles true true == true
#guard principles true false == false
#guard within 100 100 == true
#guard within 101 100 == false

-- Arts. 11 to 15.
#guard jointly true true == true
#guard workProgramme true == true
#guard indicatorsReported "x" == true
#guard interimEvaluation true == true
#guard protectionExtended "CH" == true

-- Arts. 16 to 21.
#guard delegation 5 false == true
#guard examinationArticle == 5
#guard voteCount 10 3 == 10
#guard acknowledged true == true
#guard continues "action" == true
#guard repealDate == applicationDate
#guard applicationDate == startDate

end EuLaw.Customs.CustomsProgramme
