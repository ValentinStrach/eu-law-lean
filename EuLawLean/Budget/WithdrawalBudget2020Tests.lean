import EuLawLean.Budget.WithdrawalBudget2020

/-! Concrete cases for Regulation 2019/2234. -/

open EuLaw.Budget.WithdrawalBudget2020
open EuLaw.Time

-- Art. 2: the five conditions, the deadlines and the first payment share.
#guard continuedEligibility true true true true true == true
#guard continuedEligibility true true true false true == false
#guard confirmationDate.toDays < paymentDate.toDays
#guard confirmationDays < paymentDays
#guard deadlineMet false true == true
#guard firstPaymentNumerator < firstPaymentDenominator
#guard 4 * firstPaymentNumerator > firstPaymentDenominator
#guard instalments 1 == 11

-- Art. 3: continuation and cessation.
#guard eligibilityContinues true true true == true
#guard eligibilityContinues true false true == false
#guard ceases true == true
#guard scheduleDeadline.toDays < remainingPaymentDate.toDays

-- Art. 4: participation.
#guard mayReceive false false false == true
#guard mayReceive true false false == false

-- Art. 9: transitional eligibility.
#guard transitionalEligible true false == true
#guard transitionalEligible true true == false

-- Art. 10: entry into force.
#guard inForceOn == ⟨2019, 12, 31⟩
#guard applies true == false
