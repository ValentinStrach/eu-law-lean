import EuLawLean.Fisheries.Baltic2008

/-!
# Regulation (EC) No 1322/2008: tests

Worked cases for `Baltic2008.lean`.
-/

namespace EuLaw.Fisheries.Baltic2008Tests

open EuLaw.Time EuLaw.Fisheries.Baltic2008

#guard articleYear != titleYear
#guard appliesFrom.year == articleYear
#guard !inScope true true true
#guard inScope true true false
#guard annexes.length == 3
#guard !mayRetain false true
#guard !mayRetain true false
#guard mayRetain true true
#guard publication == (⟨2008, 12, 23⟩ : Date)
#guard entryOn publication < appliesFrom
#guard appliesFrom.toDays - publication.toDays == 9

end EuLaw.Fisheries.Baltic2008Tests
