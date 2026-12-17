import EuLawLean.ExternalRelations.NorwayExchangeLetters

/-!
# Regulation (EEC) No 3476/73: tests

Worked cases for `NorwayExchangeLetters.lean`.
-/

namespace EuLaw.ExternalRelations.NorwayExchangeLettersTests

open EuLaw.Time EuLaw.ExternalRelations.NorwayExchangeLetters

#guard adoptionDate == ⟨1973, 12, 3⟩
#guard lettersDate == ⟨1973, 12, 21⟩
#guard adoptionDate < lettersDate
#guard lettersDate.toDays - adoptionDate.toDays == 18
#guard rectifiedArticle == 3
#guard publication == ⟨1973, 12, 28⟩
#guard entryDeadline [] publication == (⟨1974, 1, 1⟩ : Date).toDays

end EuLaw.ExternalRelations.NorwayExchangeLettersTests
