import EuLawLean.Institutions.EuropeanTrainingFoundation

/-! Tests for Regulation (EC) No 1339/2008 on the European Training Foundation. -/

namespace EuLaw.Institutions.EuropeanTrainingFoundation

open EuLaw.Time

-- Establishment and organs.
#guard established == true
#guard legalPersonality == true
#guard boardMinimum 27 == 30

-- The Director.
#guard directorYears == 5
#guard listValid 3 == true
#guard listValid 2 == false
#guard independent true true == true

-- Budget dates.
#guard provisionalLimit 2026 == ⟨2026, 3, 1⟩
#guard finalLimit 2026 == ⟨2026, 3, 31⟩

-- Third countries.
#guard openTo true == true
#guard openTo false == false

-- Repeal.
#guard repealedRead.length == 4
#guard repealedRead.contains "1360/90" == true

end EuLaw.Institutions.EuropeanTrainingFoundation
