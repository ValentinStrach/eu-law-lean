import EuLawLean.Trade.FittingsReview320

/-!
# Tests for the fittings review termination

Concrete cases for Council Regulation (EC) No 320/2003, checked with `#guard`.
-/

namespace EuLaw.Trade.FittingsReview320

open EuLaw.Time

-- Art. 2: entry into force on 22 February 2003, the day after the OJ of 21 February 2003.
#guard entryDate == ⟨2003, 2, 22⟩

-- Art. 1: six countries concerned.
#guard countries.length == 6

-- Recitals: the review scope needs both the challenged methodology and a full reply.
#guard inReviewScope true true == true
#guard inReviewScope true false == false
#guard inReviewScope false true == false

end EuLaw.Trade.FittingsReview320
