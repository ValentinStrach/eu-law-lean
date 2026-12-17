import EuLawLean.ExternalRelations.MexicoTariffQuotas2000

/-!
# Regulation (EC) No 1362/2000: tests

Worked cases for `MexicoTariffQuotas2000.lean`.
-/

namespace EuLaw.ExternalRelations.MexicoTariffQuotas2000Tests

open EuLaw.Time EuLaw.ExternalRelations.MexicoTariffQuotas2000

#guard mfn 1200 800 == 800
#guard mfn 500 900 == 500
#guard quotaIncrease 0 == 0
#guard quotaIncrease 5 == 2500
#guard quotaIncrease 1 - quotaIncrease 0 == 500
#guard decisionArticles.length == 2
#guard (⟨2000, 7, 1⟩ : Date).addMonths 3 == (⟨2000, 10, 1⟩ : Date)
#guard surveillanceArticle == 308
#guard entryOn publication == (⟨2000, 7, 1⟩ : Date)

end EuLaw.ExternalRelations.MexicoTariffQuotas2000Tests
