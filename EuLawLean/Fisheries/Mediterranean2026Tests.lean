import EuLawLean.Fisheries.Mediterranean2026

/-!
# Tests: Regulation (EU) 2026/266 on Mediterranean and Black Sea fishing opportunities

Concrete cases for the fishing zones (Art. 3), the eel closure (Art. 4), the dolphinfish
recreational limits (Art. 6), the compensation mechanism (Art. 8), Norway lobster (Arts. 9
and 10), the seabream closure (Art. 19) and the turbot rules (Arts. 22 and 23).
-/

namespace EuLaw.Fisheries.Mediterranean2026

open EuLaw.Time

/-! ## Art. 3: fishing zones -/

#guard mediterranean.length == 27
#guard westernMediterranean.length == 9
#guard subset adriatic mediterranean == true
#guard subset blackSea mediterranean == false
#guard subset alboran westernMediterranean == false

/-! ## Arts. 4 and 6: eel and dolphinfish -/

#guard prohibitedEel 12 == false
#guard prohibitedEel 13 == true
#guard recreationalAllowed 10 5 == true
#guard recreationalAllowed 10 6 == false
#guard recreationalAllowed 11 5 == false

/-! ## Arts. 8 to 10: compensation and Norway lobster -/

#guard compensationConditions.length == 14
#guard bonus true 20 == 10
#guard bonus false 20 == 20
#guard lobsterOk 25 == true
#guard lobsterOk 24 == false

/-! ## Arts. 19, 22 and 23: seabream and turbot -/

#guard closureDaysOk 60 == true
#guard closureDaysOk 59 == false
#guard daysOk 180 == true
#guard daysOk 181 == false
#guard turbotClosureStart.toDays < turbotClosureEnd.toDays

end EuLaw.Fisheries.Mediterranean2026
