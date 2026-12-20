import EuLawLean.Customs.FisheryQuotas2004

/-! Concrete cases for Regulation 379/2004. -/

open EuLaw.Customs.FisheryQuotas2004
open EuLaw.Time

-- Art. 1: the price condition and the suspension.
#guard coveredByQuota 1000 1000 == true
#guard coveredByQuota 999 1000 == false
#guard applicableDuty true 12 == 0

-- Arts. 2 and 3: management and cooperation.
#guard access 1 == true
#guard cooperating.length == 2

-- Art. 4: entry into force and retroactivity.
#guard inForceOn == ⟨2004, 3, 9⟩
#guard appliesFrom.toDays < publishedOn.toDays
#guard publishedOn.toDays - appliesFrom.toDays == 61
