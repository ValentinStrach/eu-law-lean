import EuLawLean.Agriculture.EaggfOperators

/-!
# Tests for Regulation (EC) No 1469/95: unreliable EAGGF operators

Concrete cases: the measures by kind of operator, the hearing rules of Art. 4 and the
dates of Arts. 7 and 8.
-/

namespace EuLaw.Agriculture.EaggfOperators

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 3: the measures by kind.
#guard measuresFor .establishedIrregularity == [.reinforcedChecking, .suspensionOfPayment, .exclusion]
#guard measuresFor .preliminaryReport == [.reinforcedChecking, .suspensionOfPayment]
#guard (measuresFor .preliminaryReport).contains .exclusion == false

-- Art. 4: the hearing rules.
#guard hearingRequired .exclusion false == true
#guard hearingRequired .suspensionOfPayment true == true
#guard hearingRequired .suspensionOfPayment false == false
#guard hearingRequired .reinforcedChecking true == false

-- Arts. 7 and 8: entry on 6 July 1995 and the report two years later.
#guard entryDate == ⟨1995, 7, 6⟩
#guard reportDeadline == ⟨1997, 7, 6⟩

end EuLaw.Agriculture.EaggfOperators
