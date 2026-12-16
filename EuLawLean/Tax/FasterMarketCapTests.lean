import EuLawLean.Tax.FasterMarketCap

/-!
# Tests for Regulation (EU) 2026/110: market capitalisation methodology

Concrete cases: the 100-transaction cap, the aggregation, the ratio bounds and the entry
date.
-/

namespace EuLaw.Tax.FasterMarketCap

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1(3): the transactions used.
#guard transactionsUsed 0 == 0
#guard transactionsUsed 40 == 40
#guard transactionsUsed 100 == 100
#guard transactionsUsed 250 == 100

-- Art. 1(4) and (6): counting and inclusion.
#guard counted true false == true
#guard counted true true == false
#guard counted false false == false
#guard shareIncluded false == true
#guard shareIncluded true == false

-- Arts. 1 and 2: aggregation and ratio.
#guard shareValue 100 250 == 25000
#guard entityCap [10, 20, 5] == 35
#guard stateCap [35, 15] == 50
#guard ratioBp 500 1000 == 5000
#guard ratioBp 1000 1000 == 10000
#guard ratioBp 0 1000 == 0

-- Art. 3: entry into force on the twentieth day after publication of 21 April 2026.
#guard entryDate == ⟨2026, 5, 11⟩

end EuLaw.Tax.FasterMarketCap
