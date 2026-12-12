import EuLawLean.Trade.Asean

namespace EuLaw.Trade.AseanTests

open EuLaw.Trade.Asean

-- The regulation's commencement is independent of the treaty's entry into force.
#guard regulation.effective = ⟨1980, 6, 11⟩
#guard !regulation.approves .cooperationAgreement ⟨1980, 6, 10⟩
#guard regulation.approves .cooperationAgreement ⟨1980, 6, 11⟩
#guard !regulation.approves .bruneiExtension ⟨1980, 6, 11⟩
#guard regulation.presidentialMandate .cooperationAgreement ⟨1980, 6, 11⟩
    (.notifyUnderArticle 9) = none

end EuLaw.Trade.AseanTests
