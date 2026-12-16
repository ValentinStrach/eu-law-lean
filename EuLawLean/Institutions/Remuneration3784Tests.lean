import EuLawLean.Institutions.Remuneration3784

/-!
# Tests for Regulation No 3784/87: annual remuneration adjustment

Concrete cases: the amounts, the fixed and shiftwork allowances, the weighting factors and
the dates.
-/

namespace EuLaw.Institutions.Remuneration3784

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 1 and 9: the amounts.
#guard annexAmounts1986 == [4814, 6201, 11076, 5540]
#guard annexAmounts1987 == [4939, 6362, 11364, 5684]
#guard annexAmounts1986[0]? == some 4814

-- Arts. 3 and 11: the fixed allowances.
#guard fixedAllowance1986 == (2890, 4430)
#guard fixedAllowance1987 == (2965, 4545)

-- Arts. 7 and 16: the shiftwork allowances.
#guard shift1986 == [8375, 13820, 18844]
#guard shift1987 == [8593, 14179, 19334]

-- Arts. 8 and 17: the weighting factors.
#guard weighted 100 weightingFactor1986 == 299
#guard weighted 100 weightingFactor1987 == 307

-- Art. 18: entry into force on 30 October 1987, retroactive to 1 May 1986.
#guard entryDate == ⟨1987, 10, 30⟩

end EuLaw.Institutions.Remuneration3784
