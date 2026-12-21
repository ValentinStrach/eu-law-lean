import EuLawLean.Trade.PolyesterFibresReview554

/-!
# Tests for the polyester staple fibres review termination

Concrete cases for Council Implementing Regulation (EU) No 554/2011, checked with `#guard`.
-/

namespace EuLaw.Trade.PolyesterFibresReview554

open EuLaw.Time

-- Art. 2: entry into force on 10 June 2011, the day after the OJ of 9 June 2011.
#guard entryDate == ⟨2011, 6, 10⟩

-- Art. 1, recital 1: the duty band runs from 4,9 % to 49,7 %.
#guard dutyInBand 49 == true
#guard dutyInBand 497 == true
#guard dutyInBand 48 == false
#guard dutyInBand 498 == false

-- Art. 1: terminated after withdrawal without a Union-interest obstacle.
#guard terminated ⟨true, false⟩ == true
#guard terminated ⟨true, true⟩ == false

-- Chronology: request, initiation, withdrawal.
#guard reviewRequested.toDays < reviewInitiated.toDays
#guard reviewInitiated.toDays < withdrawn.toDays

end EuLaw.Trade.PolyesterFibresReview554
