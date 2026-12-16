import EuLawLean.Agriculture.PlantVarietyRights

/-!
# Tests: Regulation (EU) 2021/1873 on the extension of plant variety rights

Concrete cases for the extension (Art. 1), the reduction (Art. 2) and entry into force
(Art. 3).
-/

namespace EuLaw.Agriculture.PlantVarietyRights

open EuLaw.Time

#guard coveredVarieties.length == 4
#guard extendedTerm false == 30
#guard extendedTerm true == 35
#guard reducedExtension 0 == 5
#guard reducedExtension 3 == 2
#guard reducedExtension 5 == 0
#guard reducedExtension 7 == 0
#guard effectiveExtension 5 true == 5
#guard effectiveExtension 5 false == 0
#guard inForce.toDays == (⟨2021, 11, 15⟩ : Date).toDays

end EuLaw.Agriculture.PlantVarietyRights
