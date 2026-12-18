import EuLawLean.Customs.FisheryTariffQuotas2000

/-! Concrete cases for Regulation 2448/2000. -/

open EuLaw.Customs.FisheryTariffQuotas2000
open EuLaw.Time

-- Art. 1: the price condition and the suspension.
#guard coveredByQuota 1000 1000 == true
#guard coveredByQuota 999 1000 == false
#guard applicableDuty true 12 == 0
#guard applicableDuty false 12 == 12

-- Art. 2: management.
#guard access 5 == true

-- Arts. 3 and 4: cooperation and entry into force.
#guard cooperating.length == 2
#guard publishedOn.toDays - appliesFrom.toDays == 7
