import EuLawLean.Institutions.Weightings1996

/-!
# Regulation (Euratom, ECSC, EC) No 1548/96: tests

Worked cases for `Weightings1996.lean`.
-/

namespace EuLaw.Institutions.Weightings1996Tests

open EuLaw.Time EuLaw.Institutions.Weightings1996

#guard weightings.length == 2
#guard (weightings.map (·.2)).foldl max 0 == 8370
#guard (weightings.map (·.2)).foldl min 100000 == 8170
#guard effectiveFrom == ⟨1996, 1, 1⟩
#guard publication == ⟨1996, 8, 2⟩
#guard entryOn publication == ⟨1996, 8, 3⟩
#guard effectiveFrom < entryOn publication
#guard fixedHere .remuneration
#guard !fixedHere .pension
#guard continuedArticles.length == 8
#guard 3 ∈ continuedArticles
#guard 1 ∉ continuedArticles

end EuLaw.Institutions.Weightings1996Tests
