import EuLawLean.Trade.FaroesSalmon

namespace EuLaw.Trade.FaroesSalmonTests

open EuLaw.Trade.FaroesSalmon

-- The regulation's commencement is independent of the treaty's entry into force.
#guard regulation.effective = ⟨1985, 5, 7⟩
#guard !regulation.approves .salmonExchange ⟨1985, 5, 6⟩
#guard regulation.approves .salmonExchange ⟨1985, 5, 7⟩
#guard !regulation.approves .generalFisheriesAgreement ⟨1985, 5, 7⟩
#guard regulation.presidentialMandate .salmonExchange ⟨1985, 5, 7⟩
    .notifyCompletion = none

end EuLaw.Trade.FaroesSalmonTests
