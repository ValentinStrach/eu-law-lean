import EuLawLean.Health.NIMedicines

/-!
# Tests: Regulation (EU) 2023/1182 on medicinal products in Northern Ireland

Concrete cases for imports (Art. 3), placing on the market (Art. 4), movement (Art. 7),
guarantees (Art. 8), consultations (Art. 9), transition (Art. 12) and application dates
(Art. 14).
-/

namespace EuLaw.Health.NIMedicines

open EuLaw.Time

#guard importAllowed true false == false
#guard safetyFeaturesAbsent true == false
#guard mayPlace true true false == false
#guard guaranteesValid true false == false
#guard movementAllowed true == false
#guard consultationMonths false == 3
#guard consultationMonths true == 6
#guard transitionApplies true false == false
#guard firstOfNextMonth ⟨2025, 1, 15⟩ == ⟨2025, 2, 1⟩
#guard inForce.toDays == (⟨2023, 6, 21⟩ : Date).toDays

end EuLaw.Health.NIMedicines
