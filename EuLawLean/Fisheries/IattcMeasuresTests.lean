import EuLawLean.Fisheries.IattcMeasures

/-!
# Tests: Regulation (EU) 2021/56 on the IATTC measures

Concrete cases for the protected species (Arts. 8 to 13), the seabird area (Art. 15),
the observer coverage (Art. 18) and entry into force (Art. 31).
-/

namespace EuLaw.Fisheries.IattcMeasures

open EuLaw.Time

#guard buoyInteractionAllowed == false
#guard mayRetain true == false
#guard setAllowed true == false
#guard sharkLinesAllowed true == false
#guard inSeabirdArea .north 23 == true
#guard inSeabirdArea .north 22 == false
#guard inSeabirdArea .south 30 == true
#guard inSeabirdArea .south 29 == false
#guard coverageOk 500 == true
#guard coverageOk 499 == false
#guard inForce.toDays == (⟨2021, 2, 15⟩ : Date).toDays

end EuLaw.Fisheries.IattcMeasures
