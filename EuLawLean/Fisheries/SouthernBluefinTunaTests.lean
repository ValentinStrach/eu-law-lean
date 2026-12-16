import EuLawLean.Fisheries.SouthernBluefinTuna

/-!
# Tests: Regulation (EU) 2023/675 on southern bluefin tuna

Concrete cases for the by-catch rule (Art. 4), the Record of Vessels (Art. 5), the tags
(Art. 6), trade (Arts. 8 to 11), records (Art. 14), port transhipment (Art. 15) and entry
into force (Art. 27).
-/

namespace EuLaw.Fisheries.SouthernBluefinTuna

open EuLaw.Time

#guard targetingAllowed == false
#guard operationAllowed false == false
#guard vesselInfoItems.length == 11
#guard coldResistant 60 == true
#guard coldResistant 59 == false
#guard tagRequirements.length == 6
#guard tradeAllowed true false == false
#guard formRequired false == false
#guard wholeAccepted false == false
#guard validated true false == false
#guard recordsKept 2 == false
#guard recordsKept 3 == true
#guard transhipmentAllowed false == false
#guard inForce.toDays == (⟨2023, 4, 13⟩ : Date).toDays

end EuLaw.Fisheries.SouthernBluefinTuna
