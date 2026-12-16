import EuLawLean.Agriculture.AgriculturalResearchCoordination

/-!
# Tests for Regulation (EEC) No 1728/74: coordination of agricultural research

Concrete cases: the exchange forms, the Council measures, the committee period and the
report contents.
-/

namespace EuLaw.Agriculture.AgriculturalResearchCoordination

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 4: the exchange forms.
#guard exchangeForms.length == 4

-- Art. 5: the Council measures.
#guard councilMeasures.length == 2

-- Arts. 7 and 8: the committee.
#guard committeeComposition.length == 2
#guard committeeDeadline ⟨2026, 3, 1⟩ == ⟨2026, 4, 1⟩

-- Art. 10: the financial contribution.
#guard financialDecider == "Council"

-- Art. 11: the report.
#guard reportContents.length == 4
#guard reportAddressees.length == 2

end EuLaw.Agriculture.AgriculturalResearchCoordination
