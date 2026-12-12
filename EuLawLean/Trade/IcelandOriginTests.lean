import EuLawLean.Trade.IcelandOrigin

namespace EuLaw.Trade.IcelandOriginTests

open EuLaw.Trade.IcelandOrigin

-- The regulation's commencement is independent of the treaty's entry into force.
#guard regulation.effective = ⟨1984, 12, 12⟩
#guard !regulation.approves .protocolThreeExchange ⟨1984, 12, 11⟩
#guard regulation.approves .protocolThreeExchange ⟨1984, 12, 12⟩
#guard !regulation.approves .otherProtocol ⟨1984, 12, 12⟩
#guard regulation.presidentialMandate .protocolThreeExchange ⟨1984, 12, 12⟩
    .notifyCompletion = none

end EuLaw.Trade.IcelandOriginTests
