import EuLawLean.Trade.NorwayOriginDecision

/-! Tests for Regulation (EEC) No 1532/82 on the EEC-Norway Joint Committee Decision. -/

namespace EuLaw.Trade.NorwayOriginDecision

open EuLaw.Time

#guard decisionNumber == "5/81"
#guard partner == "Norway"
#guard applies true == true
#guard applies false == false
#guard amendedProtocols == [1, 2]
#guard publication == ⟨1982, 6, 21⟩
#guard applicationDate == ⟨1982, 1, 1⟩

end EuLaw.Trade.NorwayOriginDecision
