import EuLawLean.Customs.LebanonOliveOil

/-! Concrete cases for Regulation 2007/97. -/

open EuLaw.Customs.LebanonOliveOil
open EuLaw.Time

-- Art. 2: the reductions.
#guard baseReduction == 7245
#guard specialCap == 57960
#guard specialReduction 10000 == 10000
#guard specialReduction 100000 == 57960
#guard totalReduction 0 == 7245
#guard totalReduction 100000 == 65205

-- Art. 2: the proof.
#guard specialApplies false == false

-- Arts. 5 and 6: repeal and entry into force.
#guard inForce .reg1620_77 == false
#guard inForceOn == ⟨1997, 10, 17⟩
#guard publishedOn.toDays - appliesFrom.toDays == 107
