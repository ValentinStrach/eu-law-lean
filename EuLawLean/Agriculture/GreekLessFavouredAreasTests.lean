import EuLawLean.Agriculture.GreekLessFavouredAreas

/-!
# Tests for Directive 81/645/EEC: Greek less-favoured areas

Concrete cases: the three categories, the one-year deadline and the addressee.
-/

namespace EuLaw.Agriculture.GreekLessFavouredAreas

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the categories.
#guard categories.length == 3

-- Art. 2: the one-year deadline.
#guard communicationDeadline == ⟨1982, 7, 20⟩
#guard communicatedBy ⟨1982, 7, 20⟩ == true
#guard communicatedBy ⟨1982, 7, 21⟩ == false

-- Art. 3: the addressee.
#guard addressees == ["Hellenic Republic"]

end EuLaw.Agriculture.GreekLessFavouredAreas
