import EuLawLean.Fisheries.AnchovyBayOfBiscay2013

/-!
# Regulation (EU) No 713/2013: tests

Worked cases for `AnchovyBayOfBiscay2013.lean`.
-/

namespace EuLaw.Fisheries.AnchovyBayOfBiscay2013Tests

open EuLaw.Time EuLaw.Fisheries.AnchovyBayOfBiscay2013

#guard spainQuota + franceQuota == tac
#guard spainQuota * 10 == tac * 9
#guard tac < tac2012
#guard tac2012 - tac == 3600
#guard conditionsArticles.length == 2
#guard stockCode.length == 7
#guard seasonStart.addMonths 12 == (⟨2014, 7, 1⟩ : Date)
#guard entryOn publication == (⟨2013, 7, 27⟩ : Date)
#guard (entryOn publication).toDays - seasonStart.toDays == 26

end EuLaw.Fisheries.AnchovyBayOfBiscay2013Tests
