import EuLawLean.Customs.MoroccoOliveOil

/-! Concrete cases for Regulation 2006/97. -/

open EuLaw.Customs.MoroccoOliveOil
open EuLaw.Time

-- Arts. 2 and 3: the reductions and the two cap readings.
#guard reduction .unrefined == 7245
#guard capWithPlus == 2 * capStrict
#guard specialStrict 50000 == 14600
#guard specialWithPlus 50000 == 29200
#guard specialWithPlus 10000 == specialStrict 10000

-- Art. 2: the proof.
#guard specialApplies false == false

-- Arts. 6 and 7: repeal and entry into force.
#guard inForce .reg1521_76 == false
#guard inForceOn == ⟨1997, 10, 17⟩
#guard publishedOn.toDays - appliesFrom.toDays == 107
