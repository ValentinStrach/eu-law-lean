import EuLawLean.Trade.JordanSpainOriginRules

/-!
# Tests for Regulation (EEC) No 3580/91: EEC-Jordan origin decision after the Spain
and Portugal accession

Concrete cases: the application boundaries and the entry rule.
-/

namespace EuLaw.Trade.JordanSpainOriginRules

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 2: the application boundaries.
#guard appliesOn ⟨1992, 1, 1⟩ == true
#guard appliesOn ⟨1991, 12, 31⟩ == false

-- Art. 2: entry on the publication day itself.
#guard entryRule ⟨1991, 11, 25⟩ == ⟨1991, 11, 25⟩
#guard entryRule ⟨2000, 5, 1⟩ == ⟨2000, 5, 1⟩

end EuLaw.Trade.JordanSpainOriginRules
