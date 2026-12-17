import EuLawLean.Fisheries.BlackSea2014

/-!
# Regulation (EU) No 24/2014: tests

Worked cases for `BlackSea2014.lean`.
-/

namespace EuLaw.Fisheries.BlackSea2014Tests

open EuLaw.Time EuLaw.Fisheries.BlackSea2014

#guard inScope true true
#guard !inScope true false
#guard gfcmSubarea == 29
#guard !mayRetain true false
#guard dataArticles.length == 2
#guard entryOn publication == (⟨2014, 1, 15⟩ : Date)
#guard appliesFrom < entryOn publication
#guard (entryOn publication).toDays - appliesFrom.toDays == 14

end EuLaw.Fisheries.BlackSea2014Tests
