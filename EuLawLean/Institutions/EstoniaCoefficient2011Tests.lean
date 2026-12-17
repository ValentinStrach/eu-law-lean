import EuLawLean.Institutions.EstoniaCoefficient2011

/-!
# Regulation (EU, Euratom) No 699/2011: tests

Worked cases for `EstoniaCoefficient2011.lean`.
-/

namespace EuLaw.Institutions.EstoniaCoefficient2011Tests

open EuLaw.Time EuLaw.Institutions.EstoniaCoefficient2011

#guard estoniaCoefficient == 7850
#guard estoniaCoefficient < brusselsReference
#guard brusselsReference - estoniaCoefficient == 2150
#guard estoniaCoefficient < weightings2007
#guard staffRegulationsArticle == 64
#guard publication == (⟨2011, 7, 21⟩ : Date)
#guard entryOn publication == (⟨2011, 7, 22⟩ : Date)
#guard appliesFrom < entryOn publication

end EuLaw.Institutions.EstoniaCoefficient2011Tests
