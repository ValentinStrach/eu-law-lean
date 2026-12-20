import EuLawLean.Agriculture.OliveOilRefunds1972

/-! Concrete cases for Regulation 616/72. -/

open EuLaw.Agriculture.OliveOilRefunds1972
open EuLaw.Time

-- Art. 1: the fatty acid threshold and mixtures.
#guard refundEligible 30 == true
#guard refundEligible 31 == false
#guard refundableQuantity 100 50 == 50

-- Art. 4: the levy.
#guard levyApplies false == false
#guard examinationMonths == 1

-- Arts. 5 and 6: repeal and entry into force.
#guard inForce .reg154_69 == false
#guard inForceOn == ⟨1972, 4, 1⟩
