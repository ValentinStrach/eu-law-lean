import EuLawLean.Customs.FisheryTariffQuotas2803

/-! Concrete cases for Regulation 2803/2000. -/

open EuLaw.Customs.FisheryTariffQuotas2803
open EuLaw.Time

-- Art. 1: the price condition and the suspension.
#guard coveredByQuota 1000 1000 == true
#guard coveredByQuota 999 1000 == false
#guard applicableDuty true 12 == 0

-- Arts. 2 and 3: management and cooperation.
#guard access 1 == true
#guard cooperating.length == 2

-- Art. 4: entry into force before the application.
#guard inForceOn == ⟨2000, 12, 28⟩
#guard inForceOn.toDays < appliesFrom.toDays
#guard appliesFrom.toDays - inForceOn.toDays == 4
