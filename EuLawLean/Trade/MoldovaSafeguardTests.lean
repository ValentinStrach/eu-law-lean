import EuLawLean.Trade.MoldovaSafeguard

/-!
# Tests for Regulation (EU) 2016/400: safeguard clause and anti-circumvention mechanism of
the EU-Moldova Association Agreement

Concrete cases: the Art. 3 grounds and the duty cap, the durations of Arts. 6 to 10, the
anti-circumvention trigger of Art. 12, the report deadlines of Art. 14 and the dates of
Art. 15.
-/

namespace EuLaw.Trade.MoldovaSafeguard

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 3: grounds and the cap of the increase.
#guard safeguardGrounds ⟨true, false, true⟩ == true
#guard safeguardGrounds ⟨false, true, true⟩ == true
#guard safeguardGrounds ⟨false, false, true⟩ == false
#guard safeguardGrounds ⟨true, true, false⟩ == false
#guard increaseOk 50 60 70 == true
#guard increaseOk 60 60 70 == true
#guard increaseOk 61 60 70 == false
#guard increaseOk 70 80 70 == true
#guard increaseOk 71 80 70 == false

-- Arts. 6, 7 and 10: durations.
#guard surveillanceOk 18 == true
#guard surveillanceOk 19 == false
#guard provisionalOk 200 == true
#guard provisionalOk 201 == false
#guard durationOk 2 2 == true
#guard durationOk 3 1 == false
#guard durationOk 1 3 == false
#guard totalMaxYears == 4

-- Art. 12: the anti-circumvention trigger and suspension.
#guard urgencyActRequired ⟨true, false⟩ == true
#guard urgencyActRequired ⟨true, true⟩ == false
#guard urgencyActRequired ⟨false, false⟩ == false
#guard suspensionDeadline ⟨2019, 5, 20⟩ == ⟨2019, 11, 20⟩
#guard liftAllowed true == true
#guard liftAllowed false == false

-- Art. 14: the deadlines.
#guard epInviteInTime ⟨2019, 4, 15⟩ ⟨2019, 5, 15⟩ == true
#guard epInviteInTime ⟨2019, 4, 15⟩ ⟨2019, 5, 16⟩ == false
#guard publicInTime ⟨2019, 4, 15⟩ ⟨2019, 7, 15⟩ == true
#guard publicInTime ⟨2019, 4, 15⟩ ⟨2019, 7, 16⟩ == false

-- Art. 15: entry into force the day after publication.
#guard entryDate == ⟨2016, 3, 24⟩

end EuLaw.Trade.MoldovaSafeguard
