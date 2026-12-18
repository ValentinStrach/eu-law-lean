import EuLawLean.Food.CaseinsCaseinates2015

namespace EuLaw.Food.CaseinsCaseinates2015Tests

open EuLaw.Food.CaseinsCaseinates2015
open EuLaw.Time

/-! Concrete cases for Directive (EU) 2015/2203. -/

/-! ### Art. 2 and Art. 3 -/

#guard definedProducts.length == 3
#guard mayMarket true == true
#guard mayMarket false == false
#guard mayUseForFood true == true
#guard mayUseForFood false == false

/-! ### Art. 4: labelling -/

#guard labelParticulars.length == 6
#guard canBeInAccompanyingDocument.length == 4
#guard canBeInAccompanyingDocument.all (fun p => labelParticulars.contains p) == true
#guard mayMarketLabelled true false == true
#guard mayMarketLabelled false true == true
#guard mayMarketLabelled false false == false
#guard exceedsMinimum 9000 8999 == false
#guard exceedsMinimum 9000 9000 == false
#guard exceedsMinimum 9000 9001 == true

/-! ### Annexes: standards -/

#guard acidCaseinStandard == ⟨1200, 9000, 200, 100, 750⟩
#guard rennetCaseinStandard == ⟨1200, 8400, 200, 100, 750⟩
#guard caseinateStandard == ⟨800, 8800, 200, 100, 750⟩
#guard caseinatePhMin < caseinatePhMax

/-! ### Art. 5 and Art. 6: delegation -/

#guard delegationYears == 5
#guard delegationStart == ⟨2015, 12, 21⟩
#guard delegationEnd == ⟨2020, 12, 21⟩

/-! ### Art. 7 to Art. 9 -/

#guard publicationDate == ⟨2015, 12, 1⟩
#guard entryDate == ⟨2015, 12, 21⟩
#guard transpositionDeadline == ⟨2016, 12, 22⟩
#guard repealEffective == transpositionDeadline

end EuLaw.Food.CaseinsCaseinates2015Tests
