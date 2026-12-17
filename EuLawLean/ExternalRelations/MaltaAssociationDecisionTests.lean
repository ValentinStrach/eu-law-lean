import EuLawLean.ExternalRelations.MaltaAssociationDecision

/-!
# Regulation (EEC) No 2175/90: tests

Worked cases for `MaltaAssociationDecision.lean`.
-/

namespace EuLaw.ExternalRelations.MaltaAssociationDecisionTests

open EuLaw.Time EuLaw.ExternalRelations.MaltaAssociationDecision

#guard adoptionDate < publicationDate
#guard publicationDate < entryDate
#guard entryDate.toDays - publicationDate.toDays == 96
#guard applicable .inCommunity
#guard !applicable .outside

end EuLaw.ExternalRelations.MaltaAssociationDecisionTests
