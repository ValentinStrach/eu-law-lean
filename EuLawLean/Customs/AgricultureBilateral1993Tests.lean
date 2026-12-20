import EuLawLean.Customs.AgricultureBilateral1993

/-! Concrete cases for Regulation 1108/93. -/

open EuLaw.Customs.AgricultureBilateral1993
open EuLaw.Time

-- Art. 1: the signatory lists as printed.
#guard recitalStates.length == 6
#guard articleStates.length == 5
#guard decide ("Switzerland" ∈ recitalStates)
#guard decide ("Switzerland" ∉ articleStates)

-- Art. 1: the procedure.
#guard procedureArticle true == "Article 30 of Regulation 804/68"

-- Art. 2: the dates.
#guard inForceOn == ⟨1993, 5, 8⟩
#guard appliesFrom.toDays < inForceOn.toDays
