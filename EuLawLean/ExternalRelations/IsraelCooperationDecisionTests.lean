import EuLawLean.ExternalRelations.IsraelCooperationDecision

/-!
# Regulation (EEC) No 2231/91: tests

Worked cases for `IsraelCooperationDecision.lean`.
-/

namespace EuLaw.ExternalRelations.IsraelCooperationDecisionTests

open EuLaw.Time EuLaw.ExternalRelations.IsraelCooperationDecision

#guard adoptionDate < publicationDate
#guard publicationDate < entryDate
#guard entryDate.toDays - publicationDate.toDays == 154
#guard (⟨1991, 7, 31⟩ : Date).addMonths 5 < entryDate
#guard (⟨1991, 7, 31⟩ : Date).addMonths 5 == ⟨1991, 12, 31⟩
#guard applicable .inCommunity
#guard !applicable .outside

end EuLaw.ExternalRelations.IsraelCooperationDecisionTests
