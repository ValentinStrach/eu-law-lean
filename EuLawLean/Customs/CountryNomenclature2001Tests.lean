import EuLawLean.Customs.CountryNomenclature2001

/-! Concrete cases for Regulation 2020/2001. -/

open EuLaw.Customs.CountryNomenclature2001
open EuLaw.Time

-- Arts. 1 and 2: the dates.
#guard validFrom == ⟨2002, 1, 1⟩
#guard adoptedOn.toDays < publishedOn.toDays
#guard publishedOn.toDays < inForceOn.toDays

-- Art. 2: the numeric codes.
#guard mayUseNumericCodes false == true
#guard mayUseNumericCodes true == false
