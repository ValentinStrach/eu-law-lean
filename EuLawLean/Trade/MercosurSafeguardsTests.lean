import EuLawLean.Trade.MercosurSafeguards

/-!
# Tests: Regulation (EU) 2026/687 on the Mercosur safeguard clauses

Concrete cases for the definitions (Art. 2), the conditions and cap (Art. 3), the prima facie
thresholds (Art. 6), the provisional measures (Art. 9), the duration (Art. 12), the committee
procedures (Art. 19) and entry into force (Art. 21).
-/

namespace EuLaw.Trade.MercosurSafeguards

open EuLaw.Time

/-! ## Arts. 2 and 3: definitions, conditions -/

#guard transitionYears < longTransitionYears
#guard industryShareOk 5000 false == false
#guard industryShareOk 2500 true == true
#guard conditionsMet true true false == false
#guard cappedRate 10 7 == 7
#guard cappedRate 3 9 == 3

/-! ## Art. 6: prima facie evidence -/

#guard volumeSurge 501 == true
#guard volumeSurge 500 == false
#guard priceBelow 95 100 == true
#guard priceBelow 96 100 == false
#guard primaFacie true false == false

/-! ## Arts. 8 and 9: surveillance, provisional measures -/

#guard sensitiveAdoptionDays < provisionalDays
#guard paraguayExempted false == true
#guard paraguayExempted true == false
#guard dutiesRefunded false == true

/-! ## Arts. 12 and 19: duration and procedures -/

#guard initialYears + maxExtensionYears == 4
#guard procedureFor .provisional == .advisory
#guard procedureFor .sensitiveProvisional == .urgency

/-! ## Art. 21: entry into force -/

#guard inForce.toDays == (⟨2026, 4, 8⟩ : Date).toDays

end EuLaw.Trade.MercosurSafeguards
