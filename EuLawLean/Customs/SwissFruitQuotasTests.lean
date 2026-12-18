import EuLawLean.Customs.SwissFruitQuotas

/-! Concrete cases for Regulation 1151/2007. -/

open EuLaw.Customs.SwissFruitQuotas
open EuLaw.Time

-- Art. 1: the quotas and the period.
#guard volumesT.foldl (· + ·) 0 == 500
#guard orderNumbers.eraseDups.length == 2
#guard cnCodes.eraseDups.length == 2

-- Art. 1(3): the 2007 partial opening.
#guard opening2007.addMonths 4 == ⟨2008, 1, 1⟩
#guard closing2007.addDays 1 == ⟨2008, 1, 1⟩

-- Art. 3: entry into force and retroactive application.
#guard inForceOn == ⟨2007, 10, 7⟩
#guard opening2007.toDays < publishedOn.toDays
#guard publishedOn.toDays < inForceOn.toDays
