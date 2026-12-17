import EuLawLean.Fisheries.SaoTomeAllocation2014

/-!
# Regulation (EU) No 607/2014: tests

Worked cases for `SaoTomeAllocation2014.lean`.
-/

namespace EuLaw.Fisheries.SaoTomeAllocation2014Tests

open EuLaw.Time EuLaw.Fisheries.SaoTomeAllocation2014

#guard totalFirst == totalLast
#guard totalFirst == 34
#guard longlinersSpainFirst + longlinersPortugalFirst == longlinersSpainLast + longlinersPortugalLast
#guard tunaSeinersSpain + tunaSeinersFrance == 28
#guard entryOn publication == (⟨2014, 6, 8⟩ : Date)

end EuLaw.Fisheries.SaoTomeAllocation2014Tests
