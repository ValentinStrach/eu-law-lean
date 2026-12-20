import EuLawLean.ExternalRelations.SyriaSafeguards1977

namespace EuLaw.ExternalRelations.SyriaSafeguards1977Tests

open EuLaw.ExternalRelations.SyriaSafeguards1977
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 1660/77. -/

/-! ### The article pairs -/

#guard cooperationPair == (33, 25)
#guard dumpingPair == (31, 23)
#guard measurePairA == (32, 24)
#guard measurePairB == (41, 32)

/-! ### The procedure references -/

#guard antiDumpingRegulation == "459/68"
#guard safeguardRegulation == "1439/74"
#guard safeguardArticles == [13, 12, 14]

/-! ### Art. 4 and Art. 6 -/

#guard secondIndentApplies false == true
#guard secondIndentApplies true == false
#guard publicationDate == ⟨1977, 7, 26⟩
#guard entryDate == ⟨1977, 7, 27⟩

end EuLaw.ExternalRelations.SyriaSafeguards1977Tests
