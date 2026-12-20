import EuLawLean.ExternalRelations.YugoslaviaSafeguards1980

namespace EuLaw.ExternalRelations.YugoslaviaSafeguards1980Tests

open EuLaw.ExternalRelations.YugoslaviaSafeguards1980
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 1661/80. -/

/-! ### The article pairs -/

#guard dumpingPair == (35, 22)
#guard measurePairA == (36, 23)
#guard measurePairB == (55, 36)
#guard notificationPair == (38, 25)

/-! ### The procedure references -/

#guard antiDumpingRegulation == "3017/79"
#guard safeguardRegulation == "926/79"
#guard safeguardArticles == [13, 12, 14]

/-! ### Art. 3 and Art. 5 -/

#guard secondIndentApplies false == true
#guard secondIndentApplies true == false
#guard publicationDate == ⟨1980, 6, 30⟩
#guard entryDate == ⟨1980, 7, 1⟩

end EuLaw.ExternalRelations.YugoslaviaSafeguards1980Tests
