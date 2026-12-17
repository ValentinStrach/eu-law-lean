import EuLawLean.Institutions.GreeceWeighting1997

/-!
# Regulation (ECSC, EC, Euratom) No 1329/97: tests

Worked cases for `GreeceWeighting1997.lean`: the weighting, the retroactivity, the two
weightings and the continued articles.
-/

namespace EuLaw.Institutions.GreeceWeighting1997Tests

open EuLaw.Time EuLaw.Institutions.GreeceWeighting1997

#guard greeceWeightingBp == 8920
#guard greeceWeightingBp == 892 * tenthOfPctBp
#guard greeceWeightingBp < 10000
#guard effectiveFrom == ⟨1997, 1, 1⟩
#guard publication == ⟨1997, 7, 11⟩
#guard entryOn publication == ⟨1997, 7, 12⟩
#guard effectiveFrom < entryOn publication
#guard fixedHere .remuneration
#guard !fixedHere .pension
#guard continuedArticles.length == 8
#guard 3 ∈ continuedArticles
#guard 10 ∈ continuedArticles
#guard 1 ∉ continuedArticles
#guard 11 ∉ continuedArticles

end EuLaw.Institutions.GreeceWeighting1997Tests
