import EuLawLean.ExternalRelations.GreeceTurkeyTrade1988

namespace EuLaw.ExternalRelations.GreeceTurkeyTrade1988Tests

open EuLaw.ExternalRelations.GreeceTurkeyTrade1988
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 1059/88. -/

#guard parties == ["Greece", "Turkey"]
#guard repealedRegulation == "3555/80"
#guard protocolSigned == ⟨1988, 4, 20⟩
#guard publicationDate == ⟨1988, 4, 23⟩
#guard entryDate == ⟨1989, 1, 1⟩
#guard expiresWithProtocol false == false
#guard expiresWithProtocol true == true

end EuLaw.ExternalRelations.GreeceTurkeyTrade1988Tests
