import EuLawLean.Chemicals.AgencyFees

/-!
# Tests: Regulation (EC) No 340/2008 on the ECHA fees and charges

Concrete cases for the enterprise sizes (Arts. 2 and 12), the registration fees and their
payment (Arts. 3 and 4), the free updates (Art. 5), the per-item and authorisation fees
(Arts. 6 and 8), the appeals (Art. 10), the charges (Art. 11), the reductions (Art. 13), the
transfers (Art. 14), payments and refunds (Arts. 17 to 20) and entry into force (Art. 23).
-/

namespace EuLaw.Chemicals.AgencyFees

open EuLaw.Time

/-! ## Arts. 2 and 12: enterprise sizes -/

#guard isSme .large == false
#guard isSme .medium == true
#guard smeReductionOnlyRep .large .micro == false
#guard smeReductionOnlyRep .micro .large == true

/-! ## Arts. 3 and 4: registration fees -/

#guard registrationFeeDue 9 true == false
#guard registrationFeeDue 9 false == true
#guard registrationFeeDue 10 true == true
#guard jointFeeReduction true false == true
#guard jointFeeReduction true true == false
#guard jointFeeReduction false false == false

/-! ## Arts. 3 and 5: payment -/

#guard invoiceDays true == 30
#guard invoiceDays false == 14
#guard rejectedForNonPayment false false == true
#guard rejectedForNonPayment false true == false
#guard rejectedForNonPayment true false == false
#guard feeCents 2000 500 false == 2000
#guard feeCents 2000 500 true == 500
#guard freeUpdates.length == 11
#guard extensionGranted false == false

/-! ## Arts. 6, 8 and 10: per-item, authorisation and appeal fees -/

#guard perItemFee 2 300 == 600
#guard reducedFeeTable .large == none
#guard reducedFeeTable .micro == some 4
#guard authorisationFee 1 1000 100 100 2 1 == 1100
#guard authorisationFee 5 1000 100 100 2 1 == 1100
#guard appealFeeRefunded false true == true
#guard appealReceived false == false

/-! ## Art. 11: other charges -/

#guard chargeDeadline .administrative == 30
#guard chargeDeadline .technical == 0
#guard chargeable false true == false
#guard chargeable false false == true

/-! ## Arts. 13 and 14: reductions and transfers -/

#guard reductionGranted false true == false
#guard amountOwed 1000 500 false == 1000
#guard amountOwed 1000 500 true == 500
#guard transferTasks.length == 6
#guard (transferShares true 100).1 + (transferShares true 100).2 == 100
#guard (transferShares false 100).1 + (transferShares false 100).2 == 100

/-! ## Arts. 17 to 20: payments and refunds -/

#guard paymentValid false true == true
#guard paymentValid false false == false
#guard timely true false == false
#guard timely true true == true
#guard deadlineObserved 99 100 == false
#guard deadlineObserved 100 100 == true
#guard excessRefunded 9999 false == false
#guard excessRefunded 9999 true == true
#guard excessRefunded 10000 false == true

/-! ## Art. 22: review -/

#guard indexedFee 1000 250 == 1025

/-! ## Art. 23: entry into force -/

#guard inForce.toDays == published.toDays + 3
#guard inForce.toDays == (⟨2008, 4, 20⟩ : Date).toDays

end EuLaw.Chemicals.AgencyFees
