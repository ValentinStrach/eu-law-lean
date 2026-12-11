import EuLawLean.Migration.CarrierLiability

/-!
# Directive 2001/51/EC (carrier liability): tests

Invented but realistic cases checked with `#guard`: dates (Arts. 7, 8), the duty to return and
its cost (Arts. 2, 3), national penalty schemes (Art. 4), other measures and proceedings
(Arts. 5, 6).
-/

namespace EuLaw.Migration.CarrierLiability.Tests

open EuLaw.Time EuLaw.Migration.CarrierLiability

/-! ## Dates (Arts. 7 and 8) -/

#guard entryIntoForce == ⟨2001, 8, 9⟩
#guard transposedInTime ⟨2003, 2, 11⟩ && !transposedInTime ⟨2003, 2, 12⟩

/-! ## Duty to return (Arts. 2 and 3) -/

-- A passenger refused entry on arrival at Frankfurt is returned by the airline.
#guard mustReturn .atArrival
-- A passenger in transit at Schiphol whom the connecting airline will not board.
#guard mustReturn .onwardCarrierRefused
-- A passenger turned back by the State of destination and flown back to the transit State.
#guard mustReturn .sentBackByDestination
-- A transit passenger refused for another reason falls outside Art. 2.
#guard !mustReturn .otherTransit

-- The carrier can fly the person back itself.
#guard duty true false == .returnPerson
-- No return seat for a week, but another airline can take the person today.
#guard duty false true == .onwardTransportAtOwnCost
-- Neither: the carrier pays the stay and the later return.
#guard duty false false == .stayAndReturnCosts

/-! ## Penalties (Art. 4) -/

-- State A: up to EUR 5 000 per person carried.
def stateA : PenaltyScheme := { maxPerPerson := some 5000 }
-- State B: at least EUR 3 000 per person carried.
def stateB : PenaltyScheme := { minPerPerson := some 3000 }
-- State C: a lump sum of up to EUR 500 000 per infringement.
def stateC : PenaltyScheme := { maxLumpSum := some 500000 }
-- State D: up to EUR 4 000 per person, from EUR 1 000, lump sum up to EUR 400 000.
def stateD : PenaltyScheme :=
  { maxPerPerson := some 4000, minPerPerson := some 1000, maxLumpSum := some 400000 }

#guard stateA.compliant && stateB.compliant && stateC.compliant
-- State D meets none of the three floors.
#guard !stateD.compliant
-- One floor is enough: raising State D's maximum to EUR 5 000 makes it compliant.
#guard ({ stateD with maxPerPerson := some 5000 } : PenaltyScheme).compliant
-- Figures just below each floor.
#guard !({ maxPerPerson := some 4999 } : PenaltyScheme).compliant
#guard !({ minPerPerson := some 2999 } : PenaltyScheme).compliant
#guard !({ maxLumpSum := some 499999 } : PenaltyScheme).compliant
-- High figures do not save penalties that are not dissuasive in practice.
#guard !({ stateA with dissuasive := false } : PenaltyScheme).compliant

-- Art. 4(2): a passenger who asks for asylum on arrival, where the State's protection
-- obligations bar the penalty.
#guard !penaltyMayApply true true
#guard penaltyMayApply true false && penaltyMayApply false true

/-! ## Other measures and proceedings (Arts. 5 and 6) -/

#guard otherMeasureAllowed .immobilisation && otherMeasureAllowed .licenceWithdrawal
#guard proceedingsCompliant true true
#guard !proceedingsCompliant true false && !proceedingsCompliant false true

end EuLaw.Migration.CarrierLiability.Tests
