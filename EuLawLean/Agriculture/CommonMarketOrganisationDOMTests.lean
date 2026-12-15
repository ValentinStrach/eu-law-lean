import EuLawLean.Agriculture.CommonMarketOrganisationDOM

/-! Tests for Regulation (EEC) No 1795/76 on the French overseas departments. -/

namespace EuLaw.Agriculture.CommonMarketOrganisationDOM

open EuLaw.Time

#guard covered .guidance == true
#guard covered .guarantee == false
#guard appliesTo "French overseas departments" == true
#guard appliesTo "another territory" == false
#guard appliedArticle == 40
#guard appliedParagraph == 4

end EuLaw.Agriculture.CommonMarketOrganisationDOM
