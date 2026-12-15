import EuLawLean.Trade.LebanonOriginDecision

/-! Tests for Regulation (EEC) No 2742/80 on the EEC-Lebanon Cooperation Council Decision. -/

namespace EuLaw.Trade.LebanonOriginDecision

open EuLaw.Time

#guard decisionNumber == "3/80"
#guard applies true == true
#guard applies false == false
#guard publication == ⟨1980, 10, 29⟩
#guard applicationDate == ⟨1980, 11, 1⟩

end EuLaw.Trade.LebanonOriginDecision
