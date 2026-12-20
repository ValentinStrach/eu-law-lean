import EuLawLean.Customs.TurkeyAssociationAmendment1973

/-! Concrete cases for Regulation 3573/73. -/

open EuLaw.Customs.TurkeyAssociationAmendment1973
open EuLaw.Time

-- Art. 2: the deleted subparagraph.
#guard secondSubparagraphInForce true == false
#guard secondSubparagraphInForce false == true

-- Art. 3: entry into force and application.
#guard inForceOn == ⟨1973, 12, 31⟩
#guard appliesFrom.toDays - inForceOn.toDays == 1
#guard (⟨1973, 2, 5⟩ : Date).toDays < adoptedOn.toDays
