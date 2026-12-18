import EuLawLean.Customs.BovineQuotaReduction

/-! Concrete cases for Regulation 2345/97. -/

open EuLaw.Customs.BovineQuotaReduction
open EuLaw.Time

-- Recital 1: the quota and the tariff.
#guard quotaHead == 169000
#guard adValoremBp == 1600
#guard specificCents == 58200

-- Art. 1: the origins.
#guard listedCountries.length == 9
#guard reductionApplies "Poland" == true
#guard reductionApplies "Canada" == true

-- Art. 3: entry into force and retroactivity.
#guard inForceOn == ⟨1997, 12, 1⟩
#guard licencePeriodEnd.toDays < inForceOn.toDays
