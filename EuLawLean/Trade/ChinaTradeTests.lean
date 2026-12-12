import EuLawLean.Trade.ChinaTrade

namespace EuLaw.Trade.ChinaTradeTests

open EuLaw.Trade.ChinaTrade

-- The regulation's commencement is independent of the treaty's entry into force.
#guard regulation.effective = ⟨1985, 9, 22⟩
#guard !regulation.approves .tradeAndCooperationAgreement ⟨1985, 9, 21⟩
#guard regulation.approves .tradeAndCooperationAgreement ⟨1985, 9, 22⟩
#guard !regulation.approves .otherTradeAgreement ⟨1985, 9, 22⟩
#guard regulation.presidentialMandate .tradeAndCooperationAgreement ⟨1985, 9, 22⟩
    (.notifyUnderArticle 19) = none

#guard representationComplies true true
#guard !representationComplies true false
#guard !representationComplies false true

end EuLaw.Trade.ChinaTradeTests
