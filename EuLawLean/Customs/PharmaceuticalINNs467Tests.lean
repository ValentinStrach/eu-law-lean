import EuLawLean.Customs.PharmaceuticalINNs467

/-! Concrete cases for Regulation 467/97. -/

open EuLaw.Customs.PharmaceuticalINNs467
open EuLaw.Time

-- Art. 1: the INN family.
#guard innFamily true false false false == true
#guard innFamily false true false false == true
#guard innFamily false false false false == false

-- Art. 3: prefixes and suffixes.
#guard innEligible true false false == true
#guard innEligible false false true == true

-- Art. 4: withdrawal.
#guard benefits true == false
#guard benefits false == true

-- Art. 5 and the dates.
#guard inForceOn == ⟨1997, 3, 14⟩
#guard inForceOn.toDays < treatmentFrom.toDays
#guard adoptedOn.toDays < publishedOn.toDays
