import EuLawLean.Customs.IsraelAgricultural1975

/-! Concrete cases for Regulation 2109/75. -/

open EuLaw.Customs.IsraelAgricultural1975
open EuLaw.Time

-- Art. 1: the products and the reductions.
#guard cctHeadings.length == 3
#guard reducedDuty 1200 1200 == 0
#guard reducedDuty 1200 1500 == 0
#guard reducedDuty 1200 500 == 700
#guard reductionApplies false == false

-- Arts. 1 and 2: the dates.
#guard inForceOn.toDays < appliesFrom.toDays
#guard publishedOn.toDays < inForceOn.toDays
