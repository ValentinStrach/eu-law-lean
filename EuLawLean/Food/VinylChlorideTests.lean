import EuLawLean.Food.VinylChloride

/-!
# Tests: Directive 78/142/EEC on vinyl chloride in food contact materials

Concrete cases for the scope (Art. 1), the material maximum and migration rule (Art. 2,
Annexes I and II), the method (Art. 3, Annex II), the dates (Arts. 4 and 6), the deferral
(Art. 6) and the addressees (Art. 7).
-/

namespace EuLaw.Food.VinylChloride

open EuLaw.Time

/-! ## Arts. 1 and 2: scope, maximum level and migration -/

#guard inScope true true == true
#guard inScope false true == false
#guard withinMaterialLimit 1 == true
#guard withinMaterialLimit 2 == false
#guard detectable 0 == false
#guard detectable 1 == true
#guard noMigration 1 == false
#guard noMigration 0 == true

/-! ## Art. 3 and Annex II: method and simulants -/

#guard methodValid false == false
#guard simulantAllowed false == false
#guard simulantAllowed true == true

/-! ## Arts. 5 and 6: national options and deferral -/

#guard deferralPossible true == false
#guard deferralPossible false == true

/-! ## Art. 7: addressees -/

#guard addressed false == false

end EuLaw.Food.VinylChloride
