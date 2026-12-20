import EuLawLean.Customs.HighQualityBeefQuotas2006

/-! Concrete cases for Regulation 1532/2006. -/

open EuLaw.Customs.HighQualityBeefQuotas2006
open EuLaw.Time

-- Art. 1 and Annex: the quotas and suppliers.
#guard quotaVolumes.length == 3
#guard quotaVolumes.foldl (· + ·) 0 == 20000
#guard supplier 11000 == some "Argentina"
#guard supplier 5000 == some "Brazil"
#guard supplier 4000 == some "Uruguay"
#guard supplier 6000 == none
#guard cnCodes.length == 4

-- Art. 2: entry into force.
#guard inForceOn == ⟨2006, 10, 21⟩
