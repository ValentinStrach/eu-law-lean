import EuLawLean.Agriculture.FrenchHillAreas

/-!
# Tests for Directive 75/271/EEC: French hill areas

Concrete cases: the single category, the communication deadline and the addressee.
-/

namespace EuLaw.Agriculture.FrenchHillAreas

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the single category.
#guard categories == ["Art. 3(3)"]

-- Art. 2: the communication.
#guard communicatedBy ⟨1975, 12, 31⟩ == true
#guard communicatedBy ⟨1976, 1, 1⟩ == false

-- Art. 3: the addressee.
#guard addressees == ["French Republic"]

end EuLaw.Agriculture.FrenchHillAreas
