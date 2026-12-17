import EuLawLean.Institutions.CorrectionCoefficients2010

/-!
# Regulation (EU, Euratom) No 564/2010: tests

Worked cases for `CorrectionCoefficients2010.lean`.
-/

namespace EuLaw.Institutions.CorrectionCoefficients2010Tests

open EuLaw.Time EuLaw.Institutions.CorrectionCoefficients2010

#guard remunerationCoefficients.length == 2
#guard transferCoefficients.length == 1
#guard (remunerationCoefficients ++ transferCoefficients).all (fun w => decide (w.2 < 10000))
#guard 7330 < 7960
#guard firstOfNextMonth ⟨2010, 6, 30⟩ == (⟨2010, 7, 1⟩ : Date)
#guard firstOfNextMonth ⟨2010, 12, 5⟩ == (⟨2011, 1, 1⟩ : Date)
#guard entryOn publication == (⟨2010, 7, 1⟩ : Date)
#guard firstOfNextMonth publication == entryOn publication
#guard jan2010.addMonths 6 == entryOn publication

end EuLaw.Institutions.CorrectionCoefficients2010Tests
