import EuLawLean.Institutions.Weightings1992

/-!
# Regulation (EEC, Euratom, ECSC) No 2014/92: tests

Worked cases for `Weightings1992.lean`.
-/

namespace EuLaw.Institutions.Weightings1992Tests

open EuLaw.Time EuLaw.Institutions.Weightings1992

#guard weightings.length == 3
#guard (weightings.map (·.basisPoints)).foldl max 0 == 11220
#guard (weightings.map (·.basisPoints)).foldl min 100000 == 8880
#guard publication == ⟨1992, 7, 22⟩
#guard entryOn publication == ⟨1992, 7, 23⟩
#guard (⟨1991, 11, 16⟩ : Date) < entryOn publication
#guard (⟨1992, 1, 1⟩ : Date) < entryOn publication
#guard continuedArticles.length == 8
#guard 10 ∈ continuedArticles
#guard 1 ∉ continuedArticles

end EuLaw.Institutions.Weightings1992Tests
