import EuLawLean.Fisheries.BlackSea2008

/-!
# Regulation (EC) No 1139/2008: tests

Worked cases for `BlackSea2008.lean`.
-/

namespace EuLaw.Fisheries.BlackSea2008Tests

open EuLaw.Time EuLaw.Fisheries.BlackSea2008

#guard !inScope true true true
#guard inScope true true false
#guard annexes.length == 2
#guard !mayRetain false true
#guard mayRetain true true
#guard countsAgainstQuota 1200
#guard entryOn publication == (⟨2008, 11, 19⟩ : Date)
#guard entryOn publication < appliesFrom
#guard appliesFrom.toDays - publication.toDays == 43

end EuLaw.Fisheries.BlackSea2008Tests
