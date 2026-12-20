import EuLawLean.ExternalRelations.IsraelSafeguards1975

namespace EuLaw.ExternalRelations.IsraelSafeguards1975Tests

open EuLaw.ExternalRelations.IsraelSafeguards1975
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 1625/75. -/

/-! ### Art. 1 to Art. 3: references -/

#guard agreementArticles == [12, 13, 14, 15, 16, 25]
#guard procedureReferences == [(13, 2), (13, 3), (12, 2), (12, 3)]
#guard antiDumpingRegulation == "459/68"
#guard safeguardRegulation == "1439/74"

/-! ### Art. 4: agricultural products -/

#guard secondIndentApplies false == true
#guard secondIndentApplies true == false

/-! ### Art. 6: entry into force -/

#guard publicationDate == ⟨1975, 6, 28⟩
#guard entryDate == ⟨1975, 7, 1⟩
#guard adoptionDate.toDays < publicationDate.toDays

end EuLaw.ExternalRelations.IsraelSafeguards1975Tests
