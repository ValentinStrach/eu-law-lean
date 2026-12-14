import EuLawLean.Regional.CooperationEligibleExpenditure

/-! Tests for Delegated Regulation (EU) No 481/2014 on eligible expenditure. -/

namespace EuLaw.Regional.CooperationEligibleExpenditure

open EuLaw.Time

-- Arts. 1 and 2: categories and ineligible costs.
#guard categories.length == 5
#guard costEligible .finesAndLitigation 0 == false
#guard costEligible .exchangeRate 0 == false
#guard costEligible .gift 50 == true
#guard costEligible .gift 51 == false
#guard costEligible .other 0 == true
#guard simplifiedAgreed true == true

-- Arts. 3 and 4: staff and office costs.
#guard employmentForms.length == 4
#guard partTimeCost 1000 5000 == 500
#guard partTimeCost 1000 0 == 0
#guard officeElements.length == 11

-- Arts. 5 to 7: travel, expertise and equipment.
#guard reimbursed true == false
#guard reimbursed false == true
#guard travelElements.length == 5
#guard secondHandEligible true true true == true
#guard secondHandEligible true true false == false
#guard expertiseProvider false == true

end EuLaw.Regional.CooperationEligibleExpenditure
