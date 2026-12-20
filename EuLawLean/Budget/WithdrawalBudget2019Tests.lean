import EuLawLean.Budget.WithdrawalBudget2019

/-! Concrete cases for Regulation 2019/1197. -/

open EuLaw.Budget.WithdrawalBudget2019
open EuLaw.Time

-- Art. 2: eligibility conditions and instalments.
#guard continuedEligibility true true true true == true
#guard continuedEligibility false true true true == false
#guard instalments 3 == 9
#guard instalments 12 == 0
#guard confirmationDeadline.toDays < firstPaymentDeadline.toDays

-- Art. 3: continuation and cessation.
#guard eligibilityContinues true true true == true
#guard eligibilityContinues true false true == false
#guard ceases true == true
#guard scheduleDeadline.toDays < remainingPaymentDate.toDays

-- Arts. 4 and 5: participation and committees.
#guard mayParticipate false false == true
#guard mayParticipate true false == false
#guard maySitInCommittee false == false

-- Arts. 7 and 9: objection and entry into force.
#guard objectionMonths true == 2
#guard inForceOn == ⟨2019, 7, 16⟩
#guard applies true == false
