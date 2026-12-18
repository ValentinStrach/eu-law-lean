import EuLawLean.Agriculture.AvilamycinAuthorisation

/-! Concrete cases for Regulation 355/2003. -/

open EuLaw.Agriculture.AvilamycinAuthorisation
open EuLaw.Time

-- Art. 1: the authorisation.
#guard avilamycinStatus == .authorised
#guard additiveGroup == "Antibiotics"
#guard mayUse false == false

-- Art. 2: entry into force.
#guard inForceOn == ⟨2003, 3, 1⟩
#guard publishedOn.toDays < inForceOn.toDays
