import EuLawLean.Customs.TIRAnnexes1976

/-!
# Regulation (EEC) No 3237/76: tests

Worked cases for `TIRAnnexes1976.lean`.
-/

namespace EuLaw.Customs.TIRAnnexes1976Tests

open EuLaw.Time EuLaw.Customs.TIRAnnexes1976

#guard annexes.length == 6
#guard notesApply "1"
#guard !notesApply "6"
#guard !notesApply "8"
#guard convention1959 < convention1975
#guard entryOn publication == (⟨1977, 1, 1⟩ : Date)
#guard entryOn publication == appliesFrom

end EuLaw.Customs.TIRAnnexes1976Tests
