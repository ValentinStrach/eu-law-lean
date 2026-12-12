import EuLawLean.Trade.SwissAccession

namespace EuLaw.Trade.SwissAccessionTests

open EuLaw.Trade.SwissAccession

-- The regulation's commencement is independent of the treaty's entry into force.
#guard regulation.effective = ⟨1980, 12, 31⟩
#guard !regulation.approves .greekAccessionProtocol ⟨1980, 12, 30⟩
#guard regulation.approves .greekAccessionProtocol ⟨1980, 12, 31⟩
#guard !regulation.approves .tradeAgreement ⟨1980, 12, 31⟩
#guard regulation.presidentialMandate .greekAccessionProtocol ⟨1980, 12, 31⟩
    (.notifyUnderArticle 13) = none

end EuLaw.Trade.SwissAccessionTests
