import EuLawLean.Fisheries.AnchovyBiscay2010

/-! Concrete cases for Regulation 685/2010. -/

open EuLaw.Fisheries.AnchovyBiscay2010
open EuLaw.Time

-- Art. 1: the season TAC and the 90/10 split.
#guard spainT + franceT == euT
#guard spainT * 100 == euT * 90

-- Art. 2: the amended entry for 1 January to 30 June 2010.
#guard spainAmendedT + franceAmendedT == euAmendedT
#guard euAmendedT < euT

-- Arts. 1 to 3: the periods and the retroactive application.
#guard amendedStart.addMonths 6 == seasonStart
#guard adoptedOn.toDays - seasonStart.toDays == 25
