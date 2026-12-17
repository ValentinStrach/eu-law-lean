import EuLawLean.Fisheries.MoroccoFPA2006

/-!
# Regulation (EC) No 764/2006: tests

Worked cases for `MoroccoFPA2006.lean`.
-/

namespace EuLaw.Fisheries.MoroccoFPA2006Tests

open EuLaw.Time EuLaw.Fisheries.MoroccoFPA2006

#guard approved
#guard totalLicences sampleLines == 30
#guard totalLicences [] == 0
#guard entryOn publication == (⟨2006, 5, 29⟩ : Date)

end EuLaw.Fisheries.MoroccoFPA2006Tests
