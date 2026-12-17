import EuLawLean.Institutions.CorrectionCoefficients2013

/-!
# Regulation (EU, Euratom) No 1416/2013: tests

Worked cases for `CorrectionCoefficients2013.lean`.
-/

namespace EuLaw.Institutions.CorrectionCoefficients2013Tests

open EuLaw.Time EuLaw.Institutions.CorrectionCoefficients2013

#guard columnDates.length == 3
#guard columnDates[0]? == columnDates[2]?
#guard sampleRows.length == 4
#guard sampleRows[0]? == some ⟨"Bulgaria", 5750, 5680, 10000⟩
#guard sampleRows[1]? == some ⟨"Denmark", 13480, 13220, 13220⟩
#guard (sampleRows.map (·.remuneration)).foldl max 0 == 13920
#guard (sampleRows.map (·.remuneration)).foldl min 100000 == 5750
#guard publication == (⟨2013, 12, 28⟩ : Date)
#guard entryOn publication == (⟨2013, 12, 29⟩ : Date)
#guard (⟨2013, 7, 1⟩ : Date) < entryOn publication
#guard entryOn publication < (⟨2014, 1, 1⟩ : Date)

end EuLaw.Institutions.CorrectionCoefficients2013Tests
