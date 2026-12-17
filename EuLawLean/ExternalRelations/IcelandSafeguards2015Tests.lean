import EuLawLean.ExternalRelations.IcelandSafeguards2015

/-!
# Regulation (EU) 2015/475: tests

Worked cases for `IcelandSafeguards2015.lean`.
-/

namespace EuLaw.ExternalRelations.IcelandSafeguards2015Tests

open EuLaw.Time EuLaw.ExternalRelations.IcelandSafeguards2015

#guard referenceArticles.length == 4
#guard "25a" ∈ referenceArticles
#guard "24" ∉ referenceArticles
#guard tradeDefenceRegulations.length == 2
#guard examinationArticle != appealsArticle
#guard (procedure false).length > 0
#guard procedure false != procedure true
#guard entryOn publication == (⟨2015, 4, 16⟩ : Date)

end EuLaw.ExternalRelations.IcelandSafeguards2015Tests
