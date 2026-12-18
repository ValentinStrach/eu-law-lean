import EuLawLean.ExternalRelations.EgyptSafeguards1977

namespace EuLaw.ExternalRelations.EgyptSafeguards1977Tests

open EuLaw.ExternalRelations.EgyptSafeguards1977
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 1658/77. -/

/-! ### The corresponding articles -/

#guard safeguardArticle true == 35
#guard safeguardArticle false == 27
#guard dumpingArticle true == 33
#guard dumpingArticle false == 25
#guard measureArticleA true == 34
#guard measureArticleA false == 26
#guard measureArticleB true == 43
#guard measureArticleB false == 33

/-! ### Art. 3: procedure references -/

#guard procedureReferences == [(13, 2), (13, 3), (12, 2), (12, 3)]
#guard interimMeasureArticle == 14

/-! ### Art. 4 and Art. 5 -/

#guard secondIndentApplies false == true
#guard secondIndentApplies true == false
#guard notifiedBodies.length == 2

/-! ### Art. 6: entry into force -/

#guard publicationDate == ⟨1977, 7, 26⟩
#guard entryDate == ⟨1977, 7, 27⟩

end EuLaw.ExternalRelations.EgyptSafeguards1977Tests
