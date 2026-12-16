import EuLawLean.Trade.JordanOriginRules

/-!
# Tests for Regulation (EEC) No 3579/91: EEC-Jordan origin decision

Concrete cases: the application boundaries and the entry rule.
-/

namespace EuLaw.Trade.JordanOriginRules

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 2: the application boundaries.
#guard appliesOn ⟨1992, 1, 1⟩ == true
#guard appliesOn ⟨1991, 12, 31⟩ == false

-- Art. 2: the entry rule.
#guard entryRule ⟨1991, 11, 25⟩ == ⟨1991, 11, 26⟩

-- The Agreement predates the application.
#guard (⟨1977, 1, 18⟩ : Date).toDays < appliesFrom.toDays

end EuLaw.Trade.JordanOriginRules
