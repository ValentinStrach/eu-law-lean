import EuLawLean.Trade.NorthwestAtlantic

namespace EuLaw.Trade.NorthwestAtlanticTests

open EuLaw.Trade.NorthwestAtlantic

-- The regulation's commencement is independent of the treaty's entry into force.
#guard regulation.effective = ⟨1978, 12, 31⟩
#guard !regulation.approves .northwestAtlanticConvention ⟨1978, 12, 30⟩
#guard regulation.approves .northwestAtlanticConvention ⟨1978, 12, 31⟩
#guard !regulation.approves .bilateralFisheriesAgreement ⟨1978, 12, 31⟩
#guard regulation.presidentialMandate .northwestAtlanticConvention ⟨1978, 12, 31⟩
    .depositApprovalElsewhere = none

end EuLaw.Trade.NorthwestAtlanticTests
