import EuLawLean.Trade.IcelandFisheries

namespace EuLaw.Trade.IcelandFisheriesTests

open EuLaw.Trade.IcelandFisheries

-- The regulation's commencement is independent of the treaty's entry into force.
#guard regulation.effective = ⟨1993, 7, 5⟩
#guard !regulation.approves .fisheriesAndMarineEnvironmentExchange ⟨1993, 7, 4⟩
#guard regulation.approves .fisheriesAndMarineEnvironmentExchange ⟨1993, 7, 5⟩
#guard !regulation.approves .tradeAgreement ⟨1993, 7, 5⟩
#guard regulation.presidentialMandate .fisheriesAndMarineEnvironmentExchange ⟨1993, 7, 5⟩
    .notifyCompletion = none

end EuLaw.Trade.IcelandFisheriesTests
