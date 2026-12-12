import EuLawLean.Trade.NorwayFisheries

namespace EuLaw.Trade.NorwayFisheriesTests

open EuLaw.Trade.NorwayFisheries

-- The regulation's commencement is independent of the treaty's entry into force.
#guard regulation.effective = ⟨1980, 9, 1⟩
#guard !regulation.approves .fisheriesAgreement ⟨1980, 8, 31⟩
#guard regulation.approves .fisheriesAgreement ⟨1980, 9, 1⟩
#guard !regulation.approves .tradeAgreement ⟨1980, 9, 1⟩
#guard regulation.presidentialMandate .fisheriesAgreement ⟨1980, 9, 1⟩
    (.notifyUnderArticle 13) = none

end EuLaw.Trade.NorwayFisheriesTests
