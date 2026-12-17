import EuLawLean.Agriculture.CessationOfFarming

/-!
# Directive 72/160/EEC: tests

Worked cases for `CessationOfFarming.lean`: the annuity age band and caps, the first-five-years
cases, main occupation, the spouse exception and the 85 % reallocation.
-/

namespace EuLaw.Agriculture.CessationOfFarmingTests

open EuLaw.Agriculture.CessationOfFarming

/-! ## Age band and caps (Art. 2(1)(a), (c)) -/

#guard !annuityAge 54
#guard annuityAge 55
#guard annuityAge 60
#guard annuityAge 65
#guard !annuityAge 66
#guard annuityCap true == 900
#guard annuityCap false == 600
#guard workerAnnuityCap == 600

/-! ## First five years -/

#guard !smallFarmCase 1500 10
#guard smallFarmCase 1501 10
#guard smallFarmCase 2000 15
#guard !smallFarmCase 2000 16
#guard !disabilityCase 50
#guard disabilityCase 51

/-! ## Premium against annuity -/

#guard !assistanceEligible true
#guard assistanceEligible false

/-! ## Main occupation (Art. 3(b)) -/

#guard !mainOccupation 4 10000 10000
#guard mainOccupation 5 5000 5000
#guard mainOccupation 10 8000 6000
#guard !mainOccupation 5 4999 10000
#guard !mainOccupation 5 10000 4999
#guard fiveYearCondition 5 0 false
#guard !fiveYearCondition 4 5 false
#guard fiveYearCondition 4 5 true
#guard !fiveYearCondition 4 4 true

/-! ## Reallocation (Art. 5(1)) -/

#guard reallocationOk 8500
#guard reallocationOk 9000
#guard !reallocationOk 8499

end EuLaw.Agriculture.CessationOfFarmingTests
