import EuLawLean.Customs.PharmaceuticalINNs1110

/-! Concrete cases for Regulation 1110/1999. -/

open EuLaw.Customs.PharmaceuticalINNs1110
open EuLaw.Time

-- Arts. 1 and 3: the INN family and affixes.
#guard innFamily true false false false == true
#guard innFamily false false false true == true
#guard innFamily false false false false == false
#guard combinedEligible false true == true

-- Art. 4: entry into force.
#guard inForceOn == ⟨1999, 6, 5⟩
#guard inForceOn.toDays < treatmentFrom.toDays
#guard adoptedOn.toDays < publishedOn.toDays
