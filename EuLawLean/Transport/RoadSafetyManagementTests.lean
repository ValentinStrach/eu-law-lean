import EuLawLean.Transport.RoadSafetyManagement

/-!
# Tests for Directive 2008/96/EC: road infrastructure safety management

Concrete cases: the four procedures, the deadlines of Arts. 5, 6, 8 and 14, the expert
team and the entry date.
-/

namespace EuLaw.Transport.RoadSafetyManagement

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the four procedures.
#guard procedures.length == 4

-- Art. 5: the first assessment and the three-year operation.
#guard assessmentInTime ⟨2024, 12, 31⟩ == true
#guard assessmentInTime ⟨2025, 1, 1⟩ == false
#guard sectionAnalysed 4 == true
#guard sectionAnalysed 3 == false

-- Art. 6(3): the six-year tunnel cycle.
#guard tunnelInTime ⟨2019, 1, 15⟩ ⟨2025, 1, 15⟩ == true
#guard tunnelInTime ⟨2019, 1, 15⟩ ⟨2025, 1, 16⟩ == false

-- Art. 8: the guidelines and their communication.
#guard guidelinesDeadline == ⟨2011, 12, 19⟩
#guard communicationDeadline == ⟨2012, 3, 19⟩

-- Art. 14: transposition.
#guard transposedBy ⟨2010, 12, 19⟩ == true
#guard transposedBy ⟨2010, 12, 20⟩ == false

end EuLaw.Transport.RoadSafetyManagement
