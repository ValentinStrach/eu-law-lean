import EuLawLean.ExternalRelations.MoroccoSardines1998

namespace EuLaw.ExternalRelations.MoroccoSardines1998Tests

open EuLaw.ExternalRelations.MoroccoSardines1998
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 2825/98. -/

#guard coveredCnCodes == ["1604 13 11", "1604 13 19", "ex 1604 20 50"]
#guard exempt true == true
#guard exempt false == false
#guard publicationDate == ⟨1998, 12, 29⟩
#guard applicationDate == ⟨1999, 1, 1⟩
#guard appliesUntil false == true
#guard appliesUntil true == false

end EuLaw.ExternalRelations.MoroccoSardines1998Tests
