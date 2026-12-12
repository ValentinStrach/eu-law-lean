import EuLawLean.Trade.Tir

namespace EuLaw.Trade.TirTests

open EuLaw.Trade.Tir

-- The regulation's commencement is independent of the treaty's entry into force.
#guard regulation.effective = ⟨1978, 10, 4⟩
#guard !regulation.approves .tirConvention ⟨1978, 10, 3⟩
#guard regulation.approves .tirConvention ⟨1978, 10, 4⟩
#guard !regulation.approves .otherCustomsConvention ⟨1978, 10, 4⟩
#guard regulation.presidentialMandate .tirConvention ⟨1978, 10, 4⟩
    .depositAccession = none

end EuLaw.Trade.TirTests
