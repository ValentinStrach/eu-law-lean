import EuLawLean.Trade.IcelandOriginDecision

/-! Tests for Regulation (EEC) No 1531/82 on the EEC-Iceland Joint Committee Decision. -/

namespace EuLaw.Trade.IcelandOriginDecision

open EuLaw.Time

#guard decisionNumber == "5/81"
#guard applies true == true
#guard applies false == false
#guard amendedProtocols == [1, 2]
#guard publication == ⟨1982, 6, 21⟩
#guard applicationDate == ⟨1982, 1, 1⟩

end EuLaw.Trade.IcelandOriginDecision
