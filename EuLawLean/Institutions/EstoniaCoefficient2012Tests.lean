import EuLawLean.Institutions.EstoniaCoefficient2012

/-!
# Regulation (EU, Euratom) No 577/2012: tests

Worked cases for `EstoniaCoefficient2012.lean`.
-/

namespace EuLaw.Institutions.EstoniaCoefficient2012Tests

open EuLaw.Time EuLaw.Institutions.EstoniaCoefficient2012

#guard estoniaCoefficient == 7780
#guard estoniaCoefficient < brusselsReference
#guard brusselsReference - estoniaCoefficient == 2220
#guard estoniaCoefficient < coefficient2011
#guard staffRegulationsArticle == 64
#guard publication == (⟨2012, 6, 30⟩ : Date)
#guard entryOn publication == (⟨2012, 7, 1⟩ : Date)
#guard appliesFrom.addMonths 6 == entryOn publication

end EuLaw.Institutions.EstoniaCoefficient2012Tests
