import EuLawLean.Economy.ClaimsBlocking94

/-!
# Tests for Regulation (EC) No 1733/94: claims blocking

Concrete cases: the prohibition and its exceptions, the onus rule and the entry date.
-/

namespace EuLaw.Economy.ClaimsBlocking94

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 2 and 3: the prohibition and the exceptions.
#guard prohibited true true false == true
#guard prohibited true true true == false
#guard prohibited true false false == false
#guard exceptionsNeedCourt.length == 3

-- Arts. 4 and 5: the onus and the sanctions.
#guard onusHolder == "person seeking the enforcement of the claim"
#guard sanctionDeterminedBy "Member State" == "Member State"

-- Art. 6: entry into force on the publication day.
#guard entryDate == ⟨1994, 7, 16⟩

end EuLaw.Economy.ClaimsBlocking94
