import EuLawLean.Customs.AlgeriaOliveOil

/-! Concrete cases for Regulation 2005/97. -/

open EuLaw.Customs.AlgeriaOliveOil
open EuLaw.Time

-- Arts. 2 and 3: the reductions.
#guard reduction .unrefined == 7245
#guard reduction .refined1509 == 4661
#guard reduction .refined1510 == 8754
#guard specialReduction 100000 == 14600
#guard specialReduction 5000 == 5000

-- Art. 2: the proof.
#guard specialApplies false == false

-- Arts. 6 and 7: repeal and entry into force.
#guard inForce .reg1514_76 == false
#guard inForceOn == ⟨1997, 10, 17⟩
#guard publishedOn.toDays - appliesFrom.toDays == 107
