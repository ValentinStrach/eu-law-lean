import EuLawLean.Institutions.WeightingsLithuania2006

/-!
# Regulation (EC, Euratom) No 1067/2006: tests

Worked cases for `WeightingsLithuania2006.lean`.
-/

namespace EuLaw.Institutions.WeightingsLithuania2006Tests

open EuLaw.Time EuLaw.Institutions.WeightingsLithuania2006

#guard lithuaniaWeighting == 8010
#guard lithuaniaWeighting < brusselsReference
#guard brusselsReference - lithuaniaWeighting == 1990
#guard staffRegulationsArticle == 64
#guard publication == (⟨2006, 7, 14⟩ : Date)
#guard entryOn publication == (⟨2006, 7, 15⟩ : Date)
#guard appliesFrom < entryOn publication

end EuLaw.Institutions.WeightingsLithuania2006Tests
