import EuLawLean.Trade.GeorgiaCircumvention

/-!
# Tests for Regulation (EU) 2016/401: anti-circumvention mechanism of the EU-Georgia
Association Agreement

Concrete cases: the trigger of Art. 2(1), the six-month suspension of Art. 2(2), the
report deadlines of Art. 4 and the entry into force of Art. 5.
-/

namespace EuLaw.Trade.GeorgiaCircumvention

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: scope.
#guard inScope .georgia == true
#guard inScope .other == false

-- Art. 2: the trigger and the outcomes.
#guard urgencyActRequired ⟨true, false⟩ == true
#guard urgencyActRequired ⟨true, true⟩ == false
#guard urgencyActRequired ⟨false, false⟩ == false
#guard decideUrgency true == .suspendPreferential
#guard decideUrgency false == .noSuspension

-- Art. 2(2): the six-month suspension and the early lift.
#guard suspensionDeadline ⟨2019, 5, 20⟩ == ⟨2019, 11, 20⟩
#guard withinSuspension ⟨2019, 5, 20⟩ ⟨2019, 11, 20⟩ == true
#guard withinSuspension ⟨2019, 5, 20⟩ ⟨2019, 11, 21⟩ == false
#guard liftAllowed true == true
#guard liftAllowed false == false

-- Art. 4: the deadlines.
#guard epInviteInTime ⟨2019, 4, 15⟩ ⟨2019, 5, 15⟩ == true
#guard epInviteInTime ⟨2019, 4, 15⟩ ⟨2019, 5, 16⟩ == false
#guard publicInTime ⟨2019, 4, 15⟩ ⟨2019, 7, 15⟩ == true
#guard publicInTime ⟨2019, 4, 15⟩ ⟨2019, 7, 16⟩ == false

-- Art. 5: entry into force the day after publication.
#guard entryDate == ⟨2016, 3, 24⟩

end EuLaw.Trade.GeorgiaCircumvention
