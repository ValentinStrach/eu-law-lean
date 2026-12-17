import EuLawLean.Fisheries.AnchovyBayOfBiscay2012

/-!
# Regulation (EU) No 694/2012: tests

Worked cases for `AnchovyBayOfBiscay2012.lean`.
-/

namespace EuLaw.Fisheries.AnchovyBayOfBiscay2012Tests

open EuLaw.Time EuLaw.Fisheries.AnchovyBayOfBiscay2012

#guard spainQuota + franceQuota == tac
#guard spainQuota * 10 == tac * 9
#guard franceQuota * 10 == tac
#guard conditionsArticles.length == 3
#guard regulation847Provisions.length == 3
#guard seasonStart.addMonths 12 == (⟨2013, 7, 1⟩ : Date)
#guard entryOn publication == (⟨2012, 8, 1⟩ : Date)
#guard (entryOn publication).toDays - seasonStart.toDays == 31

end EuLaw.Fisheries.AnchovyBayOfBiscay2012Tests
