import EuLawLean.Trade.IcelandSupplement

namespace EuLaw.Trade.IcelandSupplementTests

open EuLaw.Trade.IcelandSupplement

-- The regulation's commencement is independent of the treaty's entry into force.
#guard regulation.effective = ⟨1975, 5, 1⟩
#guard !regulation.approves .supplementaryProtocol ⟨1975, 4, 30⟩
#guard regulation.approves .supplementaryProtocol ⟨1975, 5, 1⟩
#guard !regulation.approves .tradeAgreement ⟨1975, 5, 1⟩
#guard regulation.presidentialMandate .supplementaryProtocol ⟨1975, 5, 1⟩
    .designateWithoutPowers = none

end EuLaw.Trade.IcelandSupplementTests
