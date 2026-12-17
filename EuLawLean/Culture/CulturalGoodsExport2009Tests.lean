import EuLawLean.Culture.CulturalGoodsExport2009

/-!
# Regulation (EC) No 116/2009: tests

Worked cases for `CulturalGoodsExport2009.lean`.
-/

namespace EuLaw.Culture.CulturalGoodsExport2009Tests

open EuLaw.Time EuLaw.Culture.CulturalGoodsExport2009

#guard thresholds.length == 15
#guard (thresholds.map (·.category)).eraseDups.length == 15
#guard covered 1 0
#guard thresholdOf 3 == 15000000
#guard covered 3 15000000
#guard !covered 3 14999999
#guard thresholdOf 7 == 5000000
#guard ageCriteria.length == 6
#guard (ageCriteria.map (·.years)).foldl max 0 == 200
#guard penaltyQualities.length == 3
#guard publication == (⟨2009, 2, 10⟩ : Date)
#guard entryOn publication == (⟨2009, 3, 2⟩ : Date)

end EuLaw.Culture.CulturalGoodsExport2009Tests
