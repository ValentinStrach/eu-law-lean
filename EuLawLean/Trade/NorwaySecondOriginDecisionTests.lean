import EuLawLean.Trade.NorwaySecondOriginDecision

/-! Tests for Regulation (EEC) No 3618/82 on the second EEC-Norway Joint Committee Decision. -/

namespace EuLaw.Trade.NorwaySecondOriginDecision

open EuLaw.Time

#guard decisionNumber == "3/82"
#guard partner == "Norway"
#guard applies true == true
#guard applies false == false
#guard norwayDecisions.length == 2
#guard publication == ⟨1982, 12, 31⟩
#guard applicationDate == ⟨1982, 1, 1⟩
#guard publication.toDays - applicationDate.toDays == 364

end EuLaw.Trade.NorwaySecondOriginDecision
