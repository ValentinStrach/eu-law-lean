import EuLawLean.Finance.TaxonomyDisclosures

/-! Tests for Delegated Regulation (EU) 2021/2178 on taxonomy disclosures. -/

namespace EuLaw.Finance.TaxonomyDisclosures

open EuLaw.Time

-- Art. 1: definitions.
#guard aligned true == true
#guard transitional true == true
#guard enabling true == true

-- Arts. 2 to 6: entities and Annexes.
#guard mainAnnex .nonFinancial == "Annex I"
#guard mainAnnex .creditInstitution == "Annex V"
#guard mainAnnex .investmentFirm == "Annex VII"
#guard mainAnnex .insurance == "Annex IX"
#guard undertakings.length == 4

-- Arts. 7 and 8: key performance indicators.
#guard netOfExcluded 100 30 == 70
#guard netOfExcluded 100 0 == 100
#guard netOfExcluded 100 150 == 0
#guard kpiShare 100 100 == some 10000
#guard kpiShare 50 100 == some 5000
#guard kpiShare 101 100 == none
#guard kpiNames.length == 3

-- Art. 10: dates.
#guard transitionStart == ⟨2022, 1, 1⟩
#guard transitionEnd == ⟨2022, 12, 31⟩

end EuLaw.Finance.TaxonomyDisclosures
