import EuLawLean.Trade.Brunei

namespace EuLaw.Trade.BruneiTests

open EuLaw.Trade.Brunei

-- The regulation's commencement is independent of the treaty's entry into force.
#guard regulation.effective = ⟨1985, 3, 26⟩
#guard !regulation.approves .bruneiExtension ⟨1985, 3, 25⟩
#guard regulation.approves .bruneiExtension ⟨1985, 3, 26⟩
#guard !regulation.approves .originalCooperationAgreement ⟨1985, 3, 26⟩
#guard regulation.presidentialMandate .bruneiExtension ⟨1985, 3, 26⟩
    .appointSignatory = none

end EuLaw.Trade.BruneiTests
