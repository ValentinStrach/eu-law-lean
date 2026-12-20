import EuLawLean.Customs.CountryNomenclature1999

/-! Concrete cases for Regulation 2543/1999. -/

open EuLaw.Customs.CountryNomenclature1999
open EuLaw.Time

-- Arts. 1 and 2: the dates.
#guard inForceOn == ⟨2000, 1, 1⟩
#guard adoptedOn.toDays < publishedOn.toDays
#guard publishedOn.toDays < inForceOn.toDays

-- Art. 2: the numeric codes.
#guard mayUseNumericCodes false == true
#guard mayUseNumericCodes true == false
