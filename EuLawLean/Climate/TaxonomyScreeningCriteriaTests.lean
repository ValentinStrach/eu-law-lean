import EuLawLean.Climate.TaxonomyScreeningCriteria

/-! Tests for Delegated Regulation (EU) 2021/2139 on the taxonomy screening criteria. -/

namespace EuLaw.Climate.TaxonomyScreeningCriteria

open EuLaw.Time

-- Arts. 1 and 2: Annexes.
#guard annexOf .mitigation == 1
#guard annexOf .adaptation == 2

-- Qualification structure.
#guard qualifies true true true == true
#guard qualifies true true false == false
#guard otherObjectives 6 == 5
#guard testsSameObjective 3 3 == true

-- Art. 2a: review.
#guard reviewedSections.length == 5
#guard takesIntoAccount "4.27" == true
#guard takesIntoAccount "4.29" == false

end EuLaw.Climate.TaxonomyScreeningCriteria
