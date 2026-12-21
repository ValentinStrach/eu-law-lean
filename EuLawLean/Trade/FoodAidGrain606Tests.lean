import EuLawLean.Trade.FoodAidGrain606

/-!
# Tests for the grain apportionment

Concrete cases for Council Regulation (EC) No 606/2000, checked with `#guard`.
-/

namespace EuLaw.Trade.FoodAidGrain606

open EuLaw.Time

-- Art. 2: entry into force on 23 March 2000, the day after the OJ of 22 March 2000.
#guard entryDate == ⟨2000, 3, 23⟩

-- Art. 1: the shares.
#guard communityTonnes == 1040800
#guard memberStateTonnes == 714200

-- The aid period: twelve months from 1 July 1998.
#guard periodStart.addMonths 12 == ⟨1999, 7, 1⟩
#guard periodLastDay == ⟨1999, 6, 30⟩

end EuLaw.Trade.FoodAidGrain606
