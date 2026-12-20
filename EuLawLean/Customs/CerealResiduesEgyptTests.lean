import EuLawLean.Customs.CerealResiduesEgypt

/-! Concrete cases for Regulation 1251/77. -/

open EuLaw.Customs.CerealResiduesEgypt
open EuLaw.Time

-- Art. 1: the 60 % reduction.
#guard reductionPercent == 60
#guard reductionAmount 1000 == 600
#guard reductionAmount 0 == 0

-- Art. 2: the proof condition.
#guard mayApplyReduction false == false

-- Art. 4: entry into force.
#guard inForceOn == ⟨1977, 5, 24⟩
#guard inForceOn.toDays < (⟨1977, 7, 1⟩ : Date).toDays
