import EuLawLean.Fisheries.BlackSeaOpportunities2008

/-! Concrete cases for Regulation 1579/2007. -/

open EuLaw.Fisheries.BlackSeaOpportunities2008
open EuLaw.Time

-- Annex I: the allocations.
#guard bulgariaTurbotT + romaniaTurbotT == ecTurbotT
#guard ecTurbotT < spratT
#guard spratVesselAllowed false == false

-- Art. 5: the exceptions.
#guard allocationExceptions.length == 4

-- Annex II: the closure and the mesh.
#guard closureEnd.toDays - closureStart.toDays + 1 == 62
#guard transitionalAllowed 199 == true
#guard transitionalAllowed 200 == false
#guard minLandingCm == 45
