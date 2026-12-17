import EuLawLean.ExternalRelations.KoreaLetters2005

/-!
# Regulation (EC) No 2114/2005: tests

Worked cases for `KoreaLetters2005.lean`.
-/

namespace EuLaw.ExternalRelations.KoreaLetters2005Tests

open EuLaw.Time EuLaw.ExternalRelations.KoreaLetters2005

#guard lines.length == 4
#guard (lines.map (·.rateBps)).eraseDups.length == 4
#guard (lines.map (·.rateBps)).foldl max 0 == 1300
#guard (lines.map (·.rateBps)).foldl min 100000 == 400
#guard (lines.filter (·.years == 4)).map (·.cn) == ["85254099"]
#guard entryDate.addMonths 36 == (⟨2008, 12, 24⟩ : Date)
#guard entryDate.addMonths 48 == (⟨2009, 12, 24⟩ : Date)
#guard effectiveEnd ⟨2007, 1, 1⟩ ⟨2008, 12, 24⟩ == (⟨2007, 1, 1⟩ : Date)
#guard effectiveEnd ⟨2010, 1, 1⟩ ⟨2008, 12, 24⟩ == (⟨2008, 12, 24⟩ : Date)
#guard entryOn publication == entryDate

end EuLaw.ExternalRelations.KoreaLetters2005Tests
