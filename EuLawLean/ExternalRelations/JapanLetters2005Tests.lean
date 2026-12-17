import EuLawLean.ExternalRelations.JapanLetters2005

/-!
# Regulation (EC) No 2174/2005: tests

Worked cases for `JapanLetters2005.lean`.
-/

namespace EuLaw.ExternalRelations.JapanLetters2005Tests

open EuLaw.Time EuLaw.ExternalRelations.JapanLetters2005

#guard lines.length == 3
#guard (lines.map (·.rateBps)).eraseDups.length == 3
#guard (lines.map (·.rateBps)).foldl max 0 == 1250
#guard (lines.map (·.rateBps)).foldl min 100000 == 120
#guard entryOn publication == (⟨2005, 12, 31⟩ : Date)
#guard (entryOn publication).addMonths 48 == (⟨2009, 12, 31⟩ : Date)
#guard effectiveEnd ⟨2008, 1, 1⟩ ⟨2009, 12, 31⟩ == (⟨2008, 1, 1⟩ : Date)

end EuLaw.ExternalRelations.JapanLetters2005Tests
