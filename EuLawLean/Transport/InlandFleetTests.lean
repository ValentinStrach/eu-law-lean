import EuLawLean.Transport.InlandFleet

/-!
# Tests for Regulation (EC) No 718/1999: inland waterway fleet capacity

Concrete cases: the exemptions and thresholds, the Fund, the old-for-new mechanism, the
voyage qualification and the dates.
-/

namespace EuLaw.Transport.InlandFleet

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 2: the exemptions and thresholds.
#guard exemptions.length == 9
#guard pusherExempt 300 == true
#guard pusherExempt 301 == false
#guard stateMayExclude 449 == true
#guard stateMayExclude 450 == false

-- Art. 3: the Fund.
#guard fundRequired 100000 == false
#guard fundRequired 100001 == true
#guard reserveAccounts.length == 3

-- Art. 4: the old-for-new rule.
#guard ratioActive ⟨2003, 4, 28⟩ false == true
#guard ratioActive ⟨2003, 4, 30⟩ false == false
#guard ratioActive ⟨2003, 4, 30⟩ true == true
#guard capacityUnit true == "motive power"

-- Art. 6: the voyage qualification.
#guard voyageQualifies 100 70 == true
#guard voyageQualifies 50 90 == false
#guard voyageQualifies 100 69 == false
#guard voyagesOk 10 == true
#guard voyagesOk 9 == false

-- Arts. 1 and 10: the four-year policy ends on 29 April 2003.
#guard capacityPolicyEnd == ⟨2003, 4, 29⟩

end EuLaw.Transport.InlandFleet
