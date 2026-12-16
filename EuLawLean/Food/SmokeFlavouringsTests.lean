import EuLawLean.Food.SmokeFlavourings

/-!
# Tests: Regulation (EC) No 2065/2003 on smoke flavourings

Concrete cases for the products (Art. 3), the authorisation and marketing (Art. 4), the wood
rule (Art. 5), the application and opinion deadlines (Arts. 7 and 8), the ten-year validity
(Art. 9), the renewal extension (Art. 12), traceability (Art. 13), confidentiality and data
protection (Arts. 15 and 16) and entry into force (Art. 21).
-/

namespace EuLaw.Food.SmokeFlavourings

open EuLaw.Time

/-! ## Arts. 3 to 5: products, authorisation, wood -/

#guard isPrimary .primaryTarFraction == true
#guard isPrimary .derivedSmokeFlavourings == false
#guard authorisationConditions true false == false
#guard mayMarketFlavouring false false true == false
#guard mayMarketFlavouring true false true == true
#guard woodAllowed false false == true
#guard woodAllowed true false == false
#guard oilyPhaseAllowed true == false

/-! ## Arts. 7 to 9: application, opinion, authorisation -/

#guard acknowledgedInTime 14 == true
#guard acknowledgedInTime 15 == false
#guard validApplication false == false
#guard validWithin 10 == true
#guard validWithin 11 == false

/-! ## Arts. 12 to 16: renewal, traceability, confidentiality -/

#guard extended false 1 == true
#guard extended true 1 == false
#guard traceInfo true true true false == false
#guard traceInfo false true true false == true
#guard confidentialityGranted true false == false
#guard confidentialityGranted true true == true
#guard mayUseForAnother false == false

/-! ## Arts. 18a, 20 and 21: delegation, transition, entry into force -/

#guard extendedObjectionMonths == 2 * objectionMonths
#guard transitionalApplication.toDays < transitionalEnd.toDays
#guard inForce.toDays == (⟨2003, 12, 16⟩ : Date).toDays
#guard inForce.toDays < transitionalApplication.toDays

end EuLaw.Food.SmokeFlavourings
