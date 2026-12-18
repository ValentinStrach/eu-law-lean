import EuLawLean.Customs.TurkeyOliveOil

/-! Concrete cases for Regulation 2008/97. -/

open EuLaw.Customs.TurkeyOliveOil
open EuLaw.Time

-- Arts. 2 and 3: the percentage reductions.
#guard reducedRate unrefinedReductionBp 1200 == 1080
#guard reducedRate refinedReductionBp 1200 == 1140

-- Arts. 4 to 6: the specific amounts and the rye cap.
#guard maltCents < durumWheatCents
#guard ryeReduction 20000 == 11680
#guard ryeReduction 5000 == 5000

-- Art. 8a: the delegation.
#guard delegationEnd == ⟨2019, 4, 9⟩
#guard objectionMonths true == 4

-- Art. 8b: the written procedure.
#guard writtenEnded false false == false
