import EuLawLean.Trade.NorwayTrade

namespace EuLaw.Trade.NorwayTradeTests

open EuLaw.Trade.NorwayTrade

-- The regulation's commencement is independent of the treaty's entry into force.
#guard regulation.effective = ⟨1973, 7, 1⟩
#guard !regulation.approves .tradeAgreementWithAnnexesProtocolsAndDeclarations ⟨1973, 6, 30⟩
#guard regulation.approves .tradeAgreementWithAnnexesProtocolsAndDeclarations ⟨1973, 7, 1⟩
#guard !regulation.approves .tradeAgreementAlone ⟨1973, 7, 1⟩
#guard regulation.presidentialMandate .tradeAgreementWithAnnexesProtocolsAndDeclarations ⟨1973, 7, 1⟩
    (.notifyUnderArticle 37) = none

#guard representationComplies true true
#guard !representationComplies true false
#guard !representationComplies false true

end EuLaw.Trade.NorwayTradeTests
