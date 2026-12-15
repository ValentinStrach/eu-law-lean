import EuLawLean.Energy.EcodesignRefrigeration

/-! Tests for Regulation (EU) 2015/1095 on ecodesign of refrigeration equipment. -/

namespace EuLaw.Energy.EcodesignRefrigeration

open EuLaw.Time

-- Arts. 1 to 3: product groups and Annexes.
#guard productGroups.length == 4
#guard requirementAnnex .storageCabinets == 2
#guard requirementAnnex .condensingUnits == 5
#guard requirementAnnex .processChillers == 7
#guard mainsOperated true == true

-- Art. 5: verification Annexes.
#guard verificationAnnex 2 == 9
#guard verificationAnnex 5 == 10
#guard verificationAnnex 7 == 11

-- Art. 4: conformity assessment.
#guard conformityValid true false == true
#guard conformityValid false true == true
#guard conformityValid false false == false

-- Arts. 6 and 7: benchmarks and review.
#guard benchmarkAnnex == 12
#guard reviewYears == 5
#guard toConsultationForum true == true

end EuLaw.Energy.EcodesignRefrigeration
