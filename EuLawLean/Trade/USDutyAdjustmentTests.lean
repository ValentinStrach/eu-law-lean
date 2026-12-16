import EuLawLean.Trade.USDutyAdjustment

/-!
# Tests: Regulation (EU) 2026/1455 on the adjustment of customs duties for United States goods

Concrete cases for the duty components (Art. 1), the suspension ceiling (Art. 3), the
safeguard requests and industry share (Art. 4), origin (Art. 6) and the application dates
(Art. 8).
-/

namespace EuLaw.Trade.USDutyAdjustment

open EuLaw.Time

/-! ## Art. 1: duty components -/

#guard adValoremDuty .annexI 12 == 0
#guard specificDuty .annexI 5 == 0
#guard adValoremDuty .annexII 12 == 0
#guard specificDuty .annexII 5 == 5
#guard adValoremDuty .unlisted 12 == 12

/-! ## Arts. 3 and 4: suspension and safeguards -/

#guard aboveCeiling 1500 == false
#guard aboveCeiling 1501 == true
#guard requestSufficient 2 == false
#guard requestSufficient 3 == true
#guard industryShareOk 5000 false == false
#guard industryShareOk 2500 true == true

/-! ## Arts. 6 and 8: origin and dates -/

#guard nonPreferential false == true
#guard inForce.toDays == (⟨2026, 7, 1⟩ : Date).toDays
#guard inForce.toDays == appliesFrom.toDays

end EuLaw.Trade.USDutyAdjustment
