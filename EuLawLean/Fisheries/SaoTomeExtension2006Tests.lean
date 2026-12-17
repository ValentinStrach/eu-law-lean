import EuLawLean.Fisheries.SaoTomeExtension2006

/-!
# Regulation (EC) No 1124/2006: tests

Worked cases for `SaoTomeExtension2006.lean`.
-/

namespace EuLaw.Fisheries.SaoTomeExtension2006Tests

open EuLaw.Time EuLaw.Fisheries.SaoTomeExtension2006

#guard periodStart.addMonths 12 == (⟨2006, 6, 1⟩ : Date)
#guard (lines.map (·.licences)).sum == 63
#guard licencesOf "Spain" == 38
#guard licencesOf "France" + licencesOf "Portugal" == 25
#guard (lines.map (·.vesselType)).eraseDups.length == 3
#guard entryOn publication == (⟨2006, 7, 25⟩ : Date)
#guard periodEnd < entryOn publication

end EuLaw.Fisheries.SaoTomeExtension2006Tests
