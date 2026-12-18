import EuLawLean.Fisheries.BlackSeaOpportunities2011

/-! Concrete cases for Regulation 1256/2010. -/

open EuLaw.Fisheries.BlackSeaOpportunities2011
open EuLaw.Time

-- Annex: the allocations.
#guard bulgariaTurbot + romaniaTurbot == euTurbot
#guard bulgariaSprat + romaniaSprat == euSprat
#guard euTurbot < euSprat
#guard bulgariaTurbot == 432

-- Annex: the closure.
#guard closureEnd.toDays - closureStart.toDays + 1 == 62

-- Art. 8: the dates.
#guard appliesFrom.toDays - adoptedOn.toDays == 15
