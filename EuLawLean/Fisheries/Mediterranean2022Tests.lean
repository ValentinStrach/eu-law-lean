import EuLawLean.Fisheries.Mediterranean2022

/-!
# Tests: Regulation (EU) 2022/110 on the 2022 Mediterranean and Black Sea opportunities

Concrete cases for the zones (Art. 4), the eel closure (Art. 5), the coral and dolphinfish (Arts. 6 and 7), the gears (Art. 14), the turbot (Arts. 17 and 18) and the dates (Art. 21).
-/

namespace EuLaw.Fisheries.Mediterranean2022

open EuLaw.Time

#guard mediterranean.length == 27
#guard subset blackSea mediterranean == false
#guard closureLongEnough 3 == true
#guard closureLongEnough 2 == false
#guard communicatedBefore (⟨2022, 2, 1⟩ : Date) == true
#guard communicatedBefore (⟨2022, 1, 15⟩ : Date) == false
#guard transhipmentAllowed true == false
#guard gearCovered true false false == true
#guard gearCovered false false true == false
#guard turbotDaysOk 180 == true
#guard turbotDaysOk 181 == false
#guard inForce.toDays == (⟨2022, 2, 1⟩ : Date).toDays
#guard appliesFrom.toDays < inForce.toDays

end EuLaw.Fisheries.Mediterranean2022
