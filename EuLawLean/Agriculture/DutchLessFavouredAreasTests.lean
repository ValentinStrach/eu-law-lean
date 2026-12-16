import EuLawLean.Agriculture.DutchLessFavouredAreas

/-!
# Tests for Directive 75/275/EEC: Dutch less-favoured areas

Concrete cases: the single category (specific handicaps), the addressee and the dates.
-/

namespace EuLaw.Agriculture.DutchLessFavouredAreas

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the categories.
#guard categories == ["Art. 3(5)"]
#guard categories.contains "Art. 3(3)" == false
#guard categories.contains "Art. 3(4)" == false

-- Art. 2: the addressee.
#guard addressees == ["Kingdom of the Netherlands"]

-- The dates.
#guard (⟨1975, 5, 19⟩ : Date).toDays - (⟨1975, 4, 28⟩ : Date).toDays == 21

end EuLaw.Agriculture.DutchLessFavouredAreas
