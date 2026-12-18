import EuLawLean.Customs.SolubleCoffeeQuota

/-! Concrete cases for Regulation 1555/2005. -/

open EuLaw.Customs.SolubleCoffeeQuota
open EuLaw.Time

-- Arts. 1 and 2: the closure.
#guard quotaApplies ⟨2005, 12, 31⟩ == true
#guard quotaApplies ⟨2006, 1, 1⟩ == false
#guard oldRegulationInForce ⟨2006, 1, 1⟩ == false

-- Art. 1: origin neutrality.
#guard eligibleFor "Canada" ⟨2006, 1, 1⟩ == false
#guard eligibleFor "Brazil" ⟨2005, 6, 1⟩ == true

-- Art. 3: entry into force.
#guard inForceOn == ⟨2005, 9, 27⟩
#guard inForceOn.toDays < closureDate.toDays
