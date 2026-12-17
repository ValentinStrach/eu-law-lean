import EuLawLean.Institutions.Weightings1995

/-!
# Regulation (EC, Euratom, ECSC) No 2357/95: tests

Worked cases for `Weightings1995.lean`.
-/

namespace EuLaw.Institutions.Weightings1995Tests

open EuLaw.Time EuLaw.Institutions.Weightings1995

#guard weightings.length == 2
#guard (weightings.map (·.2)).foldl max 0 == 9660
#guard (weightings.map (·.2)).foldl min 100000 == 8280
#guard effectiveFrom == ⟨1995, 1, 1⟩
#guard publication == ⟨1995, 10, 10⟩
#guard entryOn publication == ⟨1995, 10, 11⟩
#guard effectiveFrom < entryOn publication
#guard fixedHere .remuneration
#guard !fixedHere .pension
#guard continuedArticles.length == 8
#guard 10 ∈ continuedArticles
#guard 1 ∉ continuedArticles

end EuLaw.Institutions.Weightings1995Tests
