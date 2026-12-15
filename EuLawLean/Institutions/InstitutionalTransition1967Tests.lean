import EuLawLean.Institutions.InstitutionalTransition1967

/-! Tests for Regulation No 423/67 on the emoluments during the 1967 institutional merger. -/

namespace EuLaw.Institutions.InstitutionalTransition1967

open EuLaw.Time

-- The merger.
#guard predecessors.length == 3
#guard singleCommissionCount == 1
#guard mergerArticle == 32

-- The transitional period.
#guard startDate == ⟨1967, 8, 1⟩
#guard endDate == ⟨1967, 12, 31⟩
#guard within ⟨1967, 10, 1⟩ == true
#guard within ⟨1968, 1, 1⟩ == false

-- The deduction.
#guard payable 1000 400 == 600
#guard payable 1000 0 == 1000
#guard payable 1000 1200 == 0

-- The applicable provisions.
#guard applicableArticles.length == 9
#guard laterArticles.length == 3
#guard laterDate == ⟨1968, 1, 1⟩

end EuLaw.Institutions.InstitutionalTransition1967
