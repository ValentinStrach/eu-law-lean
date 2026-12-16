import EuLawLean.Economy.HaitiClaims

/-!
# Tests for Regulation (EC) No 1264/94: Haiti claims blocking

Concrete cases: the prohibition and its exceptions, the onus rule and the entry date.
-/

namespace EuLaw.Economy.HaitiClaims

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 2 and 3: the prohibition and the exceptions.
#guard prohibited true true false == true
#guard prohibited true true true == false
#guard prohibited false true false == false
#guard exceptionsNeedCourt.length == 3

-- Art. 4: the onus.
#guard onusHolder == "person seeking the enforcement of the claim"

-- Art. 6: entry into force on the publication day.
#guard entryDate == ⟨1994, 6, 2⟩

end EuLaw.Economy.HaitiClaims
