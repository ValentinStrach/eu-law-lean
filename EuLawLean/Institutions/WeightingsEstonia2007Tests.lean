import EuLawLean.Institutions.WeightingsEstonia2007

/-!
# Regulation (EC, Euratom) No 723/2007: tests

Worked cases for `WeightingsEstonia2007.lean`.
-/

namespace EuLaw.Institutions.WeightingsEstonia2007Tests

open EuLaw.Time EuLaw.Institutions.WeightingsEstonia2007

#guard estoniaWeighting == 8340
#guard estoniaWeighting < brusselsReference
#guard brusselsReference - estoniaWeighting == 1660
#guard staffRegulationsArticle == 64
#guard publication == (⟨2007, 6, 27⟩ : Date)
#guard entryOn publication == (⟨2007, 6, 28⟩ : Date)
#guard appliesFrom < entryOn publication

end EuLaw.Institutions.WeightingsEstonia2007Tests
