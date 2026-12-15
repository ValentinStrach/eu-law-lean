import EuLawLean.Customs.CustomsEquipmentInstrument

/-! Tests for Regulation (EU) 2021/1077 on the customs control equipment instrument. -/

namespace EuLaw.Customs.CustomsEquipmentInstrument

open EuLaw.Time

-- Arts. 1 to 4: instruments, authorities and budget.
#guard fundInstruments.length == 2
#guard uccReference == "Regulation (EU) No 952/2013"
#guard harmonisedApplication "x" == true
#guard budget == 1006407000

-- Arts. 6 and 7: actions and entities.
#guard actionEligible true true == true
#guard actionEligible true false == false
#guard primarilyForCustoms true == true
#guard eligibleEntity "customs authorities" == true
#guard eligibleEntity "a private firm" == false

-- Arts. 8 and 9: co-financing.
#guard within 80 100 == true
#guard within 81 100 == false
#guard aboveCeilingAllowed true == true
#guard costEligible true == true

-- Arts. 10 to 13: award, work programme, monitoring and evaluation.
#guard awardWithoutCall true == true
#guard principles true true true == true
#guard principles true true false == false
#guard evaluationCommittee true == true
#guard workProgramme "x" == true
#guard indicatorsReported "x" == true
#guard interimEvaluation true == true

-- Arts. 15, 16 and 18.
#guard examinationArticle == 5
#guard voteCount 10 3 == 10
#guard acknowledged true == true

end EuLaw.Customs.CustomsEquipmentInstrument
