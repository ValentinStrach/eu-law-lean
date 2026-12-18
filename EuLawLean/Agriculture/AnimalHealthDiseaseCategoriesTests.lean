import EuLawLean.Agriculture.AnimalHealthDiseaseCategories

/-! Concrete cases for Regulation 2018/1882. -/

open EuLaw.Agriculture.AnimalHealthDiseaseCategories
open EuLaw.Time

-- Art. 1: the five categories.
#guard categories.length == 5
#guard articleOf .A == "9(1)(a)"
#guard articleOf .E == "9(1)(e)"
#guard normallyOccurs .A == false
#guard eradicationGoal .C == false

-- Art. 2: a disease in several categories.
#guard footAndMouth.length == 3
#guard japaneseEncephalitis.length == 1
#guard footAndMouth.eraseDups != japaneseEncephalitis.eraseDups

-- Art. 3: the application date.
#guard (⟨2018, 12, 31⟩ : Date).toDays < appliesFrom.toDays
