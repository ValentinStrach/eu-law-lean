import EuLawLean.Trade.SwitzerlandOriginDecision

/-! Tests for Regulation (EEC) No 1534/82 on the EEC-Switzerland Joint Committee Decision. -/

namespace EuLaw.Trade.SwitzerlandOriginDecision

open EuLaw.Time

#guard decisionNumber == "5/81"
#guard partner == "Switzerland"
#guard applies true == true
#guard applies false == false
#guard amendedProtocols == [1, 2]
#guard decisions.length == 3
#guard (decisions.map (·.partner)).contains "Switzerland" == true
#guard publication == ⟨1982, 6, 21⟩
#guard applicationDate == ⟨1982, 1, 1⟩

end EuLaw.Trade.SwitzerlandOriginDecision
