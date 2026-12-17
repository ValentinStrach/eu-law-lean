import EuLawLean.ExternalRelations.EgyptCooperationDecision2

/-!
# Regulation (EEC) No 3172/89: tests

Worked cases for `EgyptCooperationDecision2.lean`.
-/

namespace EuLaw.ExternalRelations.EgyptCooperationDecision2Tests

open EuLaw.Time EuLaw.ExternalRelations.EgyptCooperationDecision2

#guard adoptionDate < entryDate
#guard applicationDate < entryDate
#guard applicationDate.addMonths 25 < entryDate
#guard entryDate < applicationDate.addMonths 26
#guard entryDate.toDays - applicationDate.toDays == 786
#guard applicable .inCommunity
#guard !applicable .outside

end EuLaw.ExternalRelations.EgyptCooperationDecision2Tests
