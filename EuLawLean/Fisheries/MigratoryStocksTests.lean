import EuLawLean.Fisheries.MigratoryStocks

/-!
# Tests for Regulation (EC) No 1936/2001: migratory stocks control

Concrete cases: the zones, the defined terms, the committee period and the repeals.
-/

namespace EuLaw.Fisheries.MigratoryStocks

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 2: the zones.
#guard zones.length == 2
#guard (zones.map (·.1)) == [1, 3]

-- Art. 3: the terms.
#guard definedTerms.length == 6
#guard definedTerms.eraseDups.length == 6

-- Arts. 23 to 25: the procedure and the repeals.
#guard implementedProvisions.length == 5
#guard committeeDeadline ⟨2026, 3, 1⟩ == ⟨2026, 6, 1⟩
#guard repealed.length == 2

end EuLaw.Fisheries.MigratoryStocks
