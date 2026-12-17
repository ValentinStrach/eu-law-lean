import EuLawLean.ExternalRelations.CyprusAssociationDecision

/-!
# Regulation (EEC) No 3203/90: tests

Worked cases for `CyprusAssociationDecision.lean`.
-/

namespace EuLaw.ExternalRelations.CyprusAssociationDecisionTests

open EuLaw.Time EuLaw.ExternalRelations.CyprusAssociationDecision

#guard adoptionDate < entryDate
#guard entryDate < publicationDate
#guard publicationDate.toDays - entryDate.toDays == 6
#guard applicable .inCommunity
#guard !applicable .outside

end EuLaw.ExternalRelations.CyprusAssociationDecisionTests
