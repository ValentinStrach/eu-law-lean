import EuLawLean.Migration.PassengerData

/-!
# Directive 2004/82/EC (passenger data): tests

Invented but realistic cases checked with `#guard`: dates and the repeal by Regulation 2025/12
(Arts. 7, 8), the duty to transmit and the data items (Arts. 2, 3), sanctions and proceedings
(Arts. 4, 5) and deletion (Art. 6(1)).
-/

namespace EuLaw.Migration.PassengerData.Tests

open EuLaw.Time EuLaw.Migration.PassengerData

/-! ## Dates -/

#guard entryIntoForce == ⟨2004, 9, 5⟩
#guard transposedInTime ⟨2006, 9, 5⟩ && !transposedInTime ⟨2006, 9, 6⟩
-- If the router started operations on 1 March 2028, the repeal applies on 1 March 2030.
#guard repealDate ⟨2028, 3, 1⟩ == ⟨2030, 3, 1⟩
#guard inForce (some ⟨2028, 3, 1⟩) ⟨2030, 2, 28⟩
#guard !inForce (some ⟨2028, 3, 1⟩) ⟨2030, 3, 1⟩
-- Before the router date is fixed, the Directive stays in force.
#guard inForce none ⟨2026, 12, 11⟩
#guard !inForce none ⟨2004, 9, 4⟩

/-! ## Transmission (Arts. 2 and 3) -/

-- A flight from Istanbul to Vienna, data requested by the Austrian border police.
def istanbulVienna : Flight := { entryAtBorderCrossingPoint := true, requested := true }

#guard mustTransmit istanbulVienna
-- No request, no duty.
#guard !mustTransmit { istanbulVienna with requested := false }
-- A ferry operator is not a carrier under Art. 2(a).
#guard !mustTransmit { istanbulVienna with mode := .sea }
-- An internal Schengen flight crosses no external border crossing point.
#guard !mustTransmit { istanbulVienna with entryAtBorderCrossingPoint := false }

#guard complete required
-- The initial point of embarkation is missing.
#guard !complete (required.erase .initialEmbarkation)
-- Order does not matter.
#guard complete required.reverse
#guard art26DutiesRemain true

/-! ## Sanctions and proceedings (Arts. 4 and 5) -/

#guard sanctionable true .notTransmitted && sanctionable true .incomplete
#guard sanctionable true .falseData
#guard !sanctionable true .correct
-- A system failure at the airport, without fault of the carrier.
#guard !sanctionable false .notTransmitted

#guard ({ maxPerJourney := some 5000 } : SanctionScheme).compliant
#guard ({ minPerJourney := some 3000 } : SanctionScheme).compliant
#guard !({ maxPerJourney := some 4999, minPerJourney := some 2999 } : SanctionScheme).compliant
#guard !({ maxPerJourney := some 50000, dissuasive := false } : SanctionScheme).compliant

#guard otherSanctionsAllowed true && !otherSanctionsAllowed false
#guard proceedingsCompliant true true && !proceedingsCompliant false true

/-! ## Deletion (Art. 6(1)) -/

-- Passengers have entered: the police hold the data 24 hours, not 25.
#guard authorityMayHold true false 24 && !authorityMayHold true false 25
-- A passenger is under investigation: retention for the statutory need.
#guard authorityMayHold true true 72
-- The carrier must have deleted the data a day after the aircraft lands.
#guard carrierMayHold 24 && !carrierMayHold 25

end EuLaw.Migration.PassengerData.Tests
