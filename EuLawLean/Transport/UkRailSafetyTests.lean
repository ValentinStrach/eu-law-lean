import EuLawLean.Transport.UkRailSafety

/-!
# Tests for Regulation (EU) 2019/503: UK railway safety

Concrete cases: the nine-month validity, the conditional application, the withdrawal of
the benefit and the entry date.
-/

namespace EuLaw.Transport.UkRailSafety

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 3: the validity.
#guard validityEnd ⟨2020, 2, 1⟩ == ⟨2020, 11, 1⟩
#guard stillValid ⟨2020, 2, 1⟩ ⟨2020, 11, 1⟩ == true
#guard stillValid ⟨2020, 2, 1⟩ ⟨2020, 11, 2⟩ == false

-- Art. 8: application and sunset.
#guard applies true false == true
#guard applies true true == false
#guard ceaseDate ⟨2021, 1, 1⟩ == ⟨2021, 10, 1⟩

-- Art. 5: withdrawal of the benefit.
#guard mayWithdraw true true == true
#guard mayWithdraw true false == false

-- Art. 8(1): entry into force on 28 March 2019.
#guard entryDate == ⟨2019, 3, 28⟩

end EuLaw.Transport.UkRailSafety
