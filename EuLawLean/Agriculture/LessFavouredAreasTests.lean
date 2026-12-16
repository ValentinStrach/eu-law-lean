import EuLawLean.Agriculture.LessFavouredAreas

/-!
# Tests for Directive 75/273/EEC: less-favoured farming areas (Italy)

Concrete cases: the three categories, the communication deadline and the addressee.
-/

namespace EuLaw.Agriculture.LessFavouredAreas

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the categories.
#guard categories == ["Art. 3(3)", "Art. 3(4)", "Art. 3(5)"]
#guard lessFavoured true == true
#guard categoryOf .specificHandicap == "Art. 3(5)"

-- Art. 2: the communication.
#guard communicatedBy ⟨1975, 12, 31⟩ == true
#guard communicatedBy ⟨1976, 1, 1⟩ == false

-- Art. 3: the addressee.
#guard addressees == ["Italian Republic"]

end EuLaw.Agriculture.LessFavouredAreas
