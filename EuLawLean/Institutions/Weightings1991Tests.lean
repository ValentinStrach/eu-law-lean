import EuLawLean.Institutions.Weightings1991

/-!
# Regulation (ECSC, EEC, Euratom) No 2380/91: tests

Worked cases for `Weightings1991.lean`.
-/

namespace EuLaw.Institutions.Weightings1991Tests

open EuLaw.Time EuLaw.Institutions.Weightings1991

#guard weightings.length == 6
#guard (weightings.map (·.basisPoints)).foldl max 0 == 11400
#guard (weightings.map (·.basisPoints)).foldl min 100000 == 8830
#guard (⟨1990, 1, 1⟩ : Date) < ⟨1990, 11, 16⟩
#guard publication == ⟨1991, 8, 7⟩
#guard entryOn publication == ⟨1991, 8, 8⟩
#guard (⟨1990, 11, 16⟩ : Date) < entryOn publication
#guard (⟨1990, 1, 1⟩ : Date) < entryOn publication
#guard continuedArticles.length == 8
#guard 10 ∈ continuedArticles
#guard 1 ∉ continuedArticles

end EuLaw.Institutions.Weightings1991Tests
