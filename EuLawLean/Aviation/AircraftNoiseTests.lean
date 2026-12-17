import EuLawLean.Aviation.AircraftNoise

/-!
# Directive 2006/93/EC: tests

Worked cases for `AircraftNoise.lean`: the scope thresholds, the territory, the exemptions, the
penalties and the entry into force.
-/

namespace EuLaw.Aviation.AircraftNoiseTests

open EuLaw.Time EuLaw.Aviation.AircraftNoise

/-! ## Scope (Art. 1(2)) -/

#guard !inScope 33999 19
#guard inScope 34000 19
#guard inScope 33999 20
#guard passengerSeats 25 6 == 19
#guard passengerSeats 188 8 == 180

-- A 180-seat airliner with 8 crew seats is in scope by the seats even when light.
#guard inScope 30000 (passengerSeats 188 8)
-- A light 19-seat commuter is out of scope, a 19-seat one at 34 t is in.
#guard !inScope 7000 19
#guard inScope 34000 19

/-! ## Territory (Art. 2(2)) -/

#guard airportCovered false
#guard !airportCovered true

/-! ## Exemptions (Art. 3) -/

#guard exemptionRecognised 12 12
#guard !exemptionRecognised 12 13
#guard !temporaryUseAllowed ⟨false, false⟩
#guard temporaryUseAllowed ⟨true, false⟩
#guard temporaryUseAllowed ⟨false, true⟩

/-! ## Penalties (Art. 5) -/

#guard penaltyAdequate true true true
#guard !penaltyAdequate false true true
#guard !penaltyAdequate true false true
#guard !penaltyAdequate true true false

/-! ## Repeal and entry into force (Arts. 6, 7) -/

#guard transpositionDeadlines.length == 3
#guard publication == ⟨2006, 12, 27⟩
#guard entryOn publication == ⟨2007, 1, 16⟩

end EuLaw.Aviation.AircraftNoiseTests
