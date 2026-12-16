import EuLawLean.Agriculture.BelgianLessFavouredArea

/-!
# Tests for Directive 75/269/EEC: Belgian less-favoured area

Concrete cases: the single category, the single area and the addressee.
-/

namespace EuLaw.Agriculture.BelgianLessFavouredArea

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the single category and the single area.
#guard categories == ["Art. 3(4)"]
#guard listedAreas == 1
#guard categories.contains "Art. 3(3)" == false
#guard categories.contains "Art. 3(5)" == false

-- Art. 2: the addressee.
#guard addressees == ["Kingdom of Belgium"]

end EuLaw.Agriculture.BelgianLessFavouredArea
