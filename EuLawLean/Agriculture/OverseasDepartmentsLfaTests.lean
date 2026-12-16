import EuLawLean.Agriculture.OverseasDepartmentsLfa

/-!
# Tests for Directive 76/631/EEC: less-favoured areas of the French overseas departments

Concrete cases: the four departments, the communication deadline and the addressee.
-/

namespace EuLaw.Agriculture.OverseasDepartmentsLfa

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the departments.
#guard departments.length == 4
#guard departments.contains "Guadeloupe" == true
#guard departments.contains "Loiret" == false
#guard categories.length == 3

-- Art. 2: the communication.
#guard communicatedBy ⟨1976, 12, 31⟩ == true
#guard communicatedBy ⟨1977, 1, 1⟩ == false

-- Art. 3: the addressee.
#guard addressees == ["French Republic"]

end EuLaw.Agriculture.OverseasDepartmentsLfa
