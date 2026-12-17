import EuLawLean.Fisheries.NonSustainableFishing2012

/-!
# Regulation (EU) No 1026/2012: tests

Worked cases for `NonSustainableFishing2012.lean`.
-/

namespace EuLaw.Fisheries.NonSustainableFishing2012Tests

open EuLaw.Time EuLaw.Fisheries.NonSustainableFishing2012

#guard !identified false true true
#guard identified true true false
#guard identified true false true
#guard measures.length == 11
#guard admissible true true true
#guard !admissible true true false
#guard !measuresCease false true true
#guard measuresCease true true true
#guard (⟨2012, 11, 17⟩ : Date).toDays == publication.toDays + 3
#guard entryOn publication == (⟨2012, 11, 19⟩ : Date)

end EuLaw.Fisheries.NonSustainableFishing2012Tests
