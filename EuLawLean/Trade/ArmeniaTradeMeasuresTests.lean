import EuLawLean.Trade.ArmeniaTradeMeasures

/-!
# Tests: Regulation (EU) 2026/2269 on trade-liberalisation measures for Armenia

Concrete cases for the measures (Art. 1), the conditions (Art. 2), the suspension (Art. 3),
the safeguards (Art. 4), the committees (Art. 5) and the application dates (Art. 7).
-/

namespace EuLaw.Trade.ArmeniaTradeMeasures

open EuLaw.Time

/-! ## Arts. 1 to 3: measures, conditions, suspension -/

#guard admitted .fullExemption true false == true
#guard admitted .fullExemption false true == false
#guard admitted .quotaExemption false true == true
#guard entitled true true true true == true
#guard entitled true false true true == false
#guard maySuspend false == false

/-! ## Arts. 4 and 5: safeguards and committees -/

#guard provisionalAllowed true false == false
#guard viewsOpen 10 == true
#guard viewsOpen 11 == false
#guard committeeFor 3 == some .customsCode
#guard committeeFor 4 == some .safeguards

/-! ## Art. 7: dates -/

#guard inForce.toDays == (⟨2026, 10, 10⟩ : Date).toDays
#guard inForce.toDays < appliesUntil.toDays

end EuLaw.Trade.ArmeniaTradeMeasures
