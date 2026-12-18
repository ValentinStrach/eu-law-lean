import EuLawLean.Fisheries.AnchovyBiscay2011

/-! Concrete cases for Regulation 716/2011. -/

open EuLaw.Fisheries.AnchovyBiscay2011
open EuLaw.Time

-- Art. 1: the allocation and the shares.
#guard spainT + franceT == euT
#guard spainT * 100 == euT * 90
#guard franceT * 100 == euT * 10
#guard spainT > franceT

-- Art. 1: the season.
#guard seasonStart.addMonths 12 == ⟨2012, 7, 1⟩

-- Art. 2: retroactive application.
#guard seasonStart.toDays < adoptedOn.toDays
#guard adoptedOn.toDays - seasonStart.toDays == 18
