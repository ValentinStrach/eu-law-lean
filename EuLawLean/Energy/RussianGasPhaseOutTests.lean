import EuLawLean.Energy.RussianGasPhaseOut

/-!
# Tests: Regulation (EU) 2026/261 on phasing out Russian natural gas imports

Concrete cases for the country of production (Art. 2), the prohibitions (Art. 3), the
exemption dates (Art. 4), the authorisation thresholds (Art. 5), the penalties (Art. 8), the
suspension (Art. 13) and the application dates (Art. 14).
-/

namespace EuLaw.Energy.RussianGasPhaseOut

open EuLaw.Time

/-! ## Arts. 2 and 3: origin and prohibitions -/

#guard producedInRussia false true == true
#guard producedInRussia true false == true
#guard producedInRussia false false == false
#guard prohibited true == true
#guard mixtureProhibited false == false

/-! ## Art. 4: dates of the exemptions -/

#guard (prohibitionDate .shortTerm .lng).toDays < (prohibitionDate .longTerm .lng).toDays
#guard (prohibitionDate .shortTerm .pipeline).toDays < (prohibitionDate .longTerm .pipeline).toDays
#guard (prohibitionDate .longTerm .pipeline).toDays < fallbackDate.toDays

/-! ## Arts. 5 and 8: thresholds and penalties -/

#guard aboveThreshold 5 == false
#guard aboveThreshold 6 == true
#guard exempted false true true == false
#guard exempted true false true == true
#guard penaltySufficient 40 40 40 40 == true
#guard penaltySufficient 39 40 40 40 == false

/-! ## Arts. 13 and 14: suspension and application dates -/

#guard renewed false == false
#guard inForce.toDays == (⟨2026, 2, 3⟩ : Date).toDays
#guard inForce.toDays < art5From.toDays
#guard art5From.toDays < art3From.toDays

end EuLaw.Energy.RussianGasPhaseOut
