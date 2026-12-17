import EuLawLean.ExternalRelations.EgyptCooperationDecision

/-!
# Regulation (EEC) No 3171/89: tests

Worked cases for `EgyptCooperationDecision.lean`.
-/

namespace EuLaw.ExternalRelations.EgyptCooperationDecisionTests

open EuLaw.Time EuLaw.ExternalRelations.EgyptCooperationDecision

#guard adoptionDate < publicationDate
#guard publicationDate < entryDate
#guard entryDate < applicationDate
#guard applicationDate.toDays - entryDate.toDays == 66
#guard (⟨1986, 1, 1⟩ : Date) < adoptionDate
#guard applicable .inCommunity
#guard !applicable .outside

end EuLaw.ExternalRelations.EgyptCooperationDecisionTests
