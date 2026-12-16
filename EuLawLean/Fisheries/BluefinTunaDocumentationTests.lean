import EuLawLean.Fisheries.BluefinTunaDocumentation

/-!
# Tests: Regulation (EU) 2023/2833 on bluefin tuna catch documentation

Concrete cases for the documented operations and the lot (Art. 3), the validation conditions
and thresholds (Art. 4), and entry into force (Art. 17).
-/

namespace EuLaw.Fisheries.BluefinTunaDocumentation

open EuLaw.Time

#guard documentedOperations.length == 10
#guard iccatLanguages.length == 3
#guard sameLot true true false == false
#guard groupedCases.length == 2
#guard mayValidate true true false == false
#guard mayValidate true true true == true
#guard validationRequired true == false
#guard smallQuantity 999 10 == true
#guard smallQuantity 1000 3 == false
#guard sevenDaysOk 7 == true
#guard sevenDaysOk 8 == false
#guard inForce.toDays == (⟨2024, 1, 9⟩ : Date).toDays

end EuLaw.Fisheries.BluefinTunaDocumentation
