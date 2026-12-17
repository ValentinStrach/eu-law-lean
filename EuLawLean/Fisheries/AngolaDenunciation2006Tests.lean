import EuLawLean.Fisheries.AngolaDenunciation2006

/-!
# Regulation (EC) No 1185/2006: tests

Worked cases for `AngolaDenunciation2006.lean`.
-/

namespace EuLaw.Fisheries.AngolaDenunciation2006Tests

open EuLaw.Time EuLaw.Fisheries.AngolaDenunciation2006

#guard signedOn.addMonths 204 < entryOn publication
#guard entryOn publication == (⟨2006, 8, 11⟩ : Date)
#guard derogationApplies true && !derogationApplies false
#guard countsAsExitWithAid

end EuLaw.Fisheries.AngolaDenunciation2006Tests
