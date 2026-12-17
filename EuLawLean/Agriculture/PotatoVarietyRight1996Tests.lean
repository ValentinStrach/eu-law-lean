import EuLawLean.Agriculture.PotatoVarietyRight1996

/-!
# Regulation (EC) No 2470/96: tests

Worked cases for `PotatoVarietyRight1996.lean`.
-/

namespace EuLaw.Agriculture.PotatoVarietyRight1996Tests

open EuLaw.Time EuLaw.Agriculture.PotatoVarietyRight1996

#guard extensionYears == 5
#guard reducedExtension 0 == 5
#guard reducedExtension 1 == 4
#guard reducedExtension 5 == 0
#guard reducedExtension 10 == 0
#guard totalDuration 25 0 == 30
#guard totalDuration 25 3 == 27
#guard referencedProvisions.length == 2
#guard entryOn publication == (⟨1996, 12, 25⟩ : Date)

end EuLaw.Agriculture.PotatoVarietyRight1996Tests
