import EuLawLean.Customs.PostalFeesAbolition

/-! Concrete cases for Regulation 1797/86. -/

open EuLaw.Customs.PostalFeesAbolition
open EuLaw.Time

-- Art. 1: abolition and its limits.
#guard postalFee true true 500 == 0
#guard postalFee false true 500 == 500
#guard postalFee true false 500 == 500
#guard inFreeCirculation true == true

-- Art. 2: the Spain and Portugal derogation.
#guard derogation true true == true
#guard derogation false true == false
#guard derogation true false == false

-- Art. 3: the dates.
#guard publishedOn.toDays < inForceOn.toDays
#guard 365 < inForceOn.toDays - adoptedOn.toDays
