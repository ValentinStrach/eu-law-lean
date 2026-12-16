import EuLawLean.Agriculture.EaggfPortugal

/-!
# Tests for Regulation (EEC) No 3151/90: EAGGF checks contribution for Portugal

Concrete cases: the two caps of Art. 1(3) and where each binds, the instalment rule and
conversion of Art. 2, and the entry date of Art. 4.
-/

namespace EuLaw.Agriculture.EaggfPortugal

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1(3): the caps.
#guard contribution 0 == 0
#guard contribution 100000000 = 70000000
#guard contribution 500000000 == 350000000
#guard contribution 571428572 == 400000000
#guard contribution 1000000000 == 400000000
#guard contribution 9999999999 == 400000000

-- Art. 2: instalments and conversion.
#guard instalmentsOk 350000000 350000000 == true
#guard instalmentsOk 350000001 350000000 == false
#guard penultimateWorkingDay 20 == 19
#guard escudosAmount 100 200 == 200

-- Art. 4: entry into force on the day of publication.
#guard entryDate == ⟨1990, 10, 31⟩

end EuLaw.Agriculture.EaggfPortugal
