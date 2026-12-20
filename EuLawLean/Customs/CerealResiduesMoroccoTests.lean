import EuLawLean.Customs.CerealResiduesMorocco

/-! Concrete cases for Regulation 1526/76. -/

open EuLaw.Customs.CerealResiduesMorocco
open EuLaw.Time

-- Art. 1: the 60 % reduction.
#guard reductionPercent == 60
#guard reductionAmount 1000 == 600
#guard reductionAmount 50 == 30

-- Art. 2: the proof.
#guard mayApplyReduction false == false

-- Art. 4: the fixed component.
#guard fixedComponent == 0

-- Art. 5: application.
#guard appliesFrom ⟨1976, 7, 1⟩ == ⟨1976, 7, 1⟩
