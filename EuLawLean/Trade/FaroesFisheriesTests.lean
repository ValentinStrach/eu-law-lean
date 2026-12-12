import EuLawLean.Trade.FaroesFisheries

namespace EuLaw.Trade.FaroesFisheriesTests

open EuLaw.Trade.FaroesFisheries

-- The regulation's commencement is independent of the treaty's entry into force.
#guard regulation.effective = ⟨1980, 8, 30⟩
#guard !regulation.approves .fisheriesAgreement ⟨1980, 8, 29⟩
#guard regulation.approves .fisheriesAgreement ⟨1980, 8, 30⟩
#guard !regulation.approves .salmonExchange ⟨1980, 8, 30⟩
#guard regulation.presidentialMandate .fisheriesAgreement ⟨1980, 8, 30⟩
    (.notifyUnderArticle 12) = none

end EuLaw.Trade.FaroesFisheriesTests
