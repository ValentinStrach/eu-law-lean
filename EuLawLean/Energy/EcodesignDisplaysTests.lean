import EuLawLean.Energy.EcodesignDisplays

/-! Tests for Regulation (EU) 2019/2021 on ecodesign of electronic displays. -/

namespace EuLaw.Energy.EcodesignDisplays

open EuLaw.Time

-- Art. 11: dates.
#guard publication == ⟨2019, 12, 5⟩
#guard antiCircumventionDate == ⟨2019, 12, 25⟩
#guard applicationDate == ⟨2021, 3, 1⟩

-- Arts. 8 and 10: repeal and review.
#guard repealDate == applicationDate
#guard reviewLimit == ⟨2022, 12, 25⟩

-- Art. 12: transitional compliance.
#guard transitionStart == ⟨2020, 11, 1⟩
#guard transitionEnd == ⟨2021, 2, 28⟩
#guard transitionalCompliance false true == true
#guard transitionalCompliance true true == false

-- Art. 4: conformity.
#guard conformityValid true false == true
#guard conformityValid false false == false
#guard documentation.length == 2

-- Art. 6: circumvention.
#guard mayPlace true == false
#guard mayPlace false == true

-- Other provisions.
#guard excludedFromRequirements.length == 6
#guard verificationAnnex == 4
#guard benchmarkAnnex == 5
#guard amendedRegulation == "1275/2008"

end EuLaw.Energy.EcodesignDisplays
