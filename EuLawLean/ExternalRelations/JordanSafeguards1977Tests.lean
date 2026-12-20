import EuLawLean.ExternalRelations.JordanSafeguards1977

namespace EuLaw.ExternalRelations.JordanSafeguards1977Tests

open EuLaw.ExternalRelations.JordanSafeguards1977
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 1659/77. -/

/-! ### The article pairs -/

#guard cooperationPair == (32, 24)
#guard dumpingPair == (30, 22)
#guard measurePairA == (31, 23)
#guard measurePairB == (40, 31)

/-! ### The procedure references -/

#guard antiDumpingRegulation == "459/68"
#guard safeguardRegulation == "1439/74"
#guard safeguardArticles == [13, 12, 14]

/-! ### Art. 4 and Art. 6 -/

#guard secondIndentApplies false == true
#guard secondIndentApplies true == false
#guard publicationDate == ⟨1977, 7, 26⟩
#guard entryDate == ⟨1977, 7, 27⟩

end EuLaw.ExternalRelations.JordanSafeguards1977Tests
