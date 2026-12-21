import EuLawLean.Transport.AviationSecurityMeasures

/-!
# Tests for the supplementary aviation security measures

Concrete cases for Commission Regulation (EC) No 272/2009, checked with `#guard`.
-/

namespace EuLaw.Transport.AviationSecurityMeasures

open EuLaw.Time

-- Art. 3: entry into force on 23 April 2009, twenty days after the OJ of 3 April 2009.
#guard entryDate == ⟨2009, 4, 23⟩

-- Art. 3: the application date is capped at 29 April 2010.
#guard applicationDate ⟨2009, 6, 1⟩ == ⟨2009, 6, 1⟩
#guard applicationDate ⟨2011, 1, 1⟩ == ⟨2010, 4, 29⟩

-- Art. 1: eleven purposes, supplies in part H.
#guard purposes.length == 11
#guard annexPart .supplies == 'H'

-- Art. 2(2): cabin baggage is not an in-flight supply.
#guard isInFlightSupply .cabinBaggage == false

-- Art. 2(3) to (5): aircraft only for the regulated in-flight supplier, restricted area only
-- for the airport supplier.
#guard mayDeliverToAircraft .knownInFlight == false
#guard mayDeliverToAircraft .regulatedInFlight == true
#guard mayDeliverToRestrictedArea .knownAirport == true
#guard mayDeliverToAirCarrier .knownAirport == false

end EuLaw.Transport.AviationSecurityMeasures
