import EuLawLean.Agriculture.LuxembourgLessFavouredAreas

/-!
# Tests for Directive 75/274/EEC: Luxembourg less-favoured areas

Concrete cases: the two categories (no hill areas), the addressee and the dates.
-/

namespace EuLaw.Agriculture.LuxembourgLessFavouredAreas

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the categories.
#guard categories == ["Art. 3(4)", "Art. 3(5)"]
#guard categories.contains "Art. 3(3)" == false

-- Art. 2: the addressee.
#guard addressees == ["Grand Duchy of Luxembourg"]

-- The dates.
#guard (⟨1975, 5, 19⟩ : Date).toDays - (⟨1975, 4, 28⟩ : Date).toDays == 21

end EuLaw.Agriculture.LuxembourgLessFavouredAreas
