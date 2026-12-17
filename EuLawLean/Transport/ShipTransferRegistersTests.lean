import EuLawLean.Transport.ShipTransferRegisters

/-!
# Regulation (EC) No 789/2004: tests

Worked cases for `ShipTransferRegisters.lean`.
-/

namespace EuLaw.Transport.ShipTransferRegistersTests

open EuLaw.Time EuLaw.Transport.ShipTransferRegisters

#guard !isPassengerShip 12
#guard isPassengerShip 13
#guard cargoBuildThreshold < passengerBuildThreshold
#guard builtOnOrAfter cargoBuildThreshold ⟨1980, 5, 25⟩
#guard !builtOnOrAfter cargoBuildThreshold ⟨1980, 5, 24⟩
#guard cargoCovered ⟨1975, 1, 1⟩ true
#guard !cargoCovered ⟨1975, 1, 1⟩ false
#guard !cargoShipInScope 499
#guard cargoShipInScope 500
#guard !withinLookback ⟨2026, 7, 1⟩ ⟨2023, 7, 1⟩
#guard withinLookback ⟨2026, 7, 1⟩ ⟨2023, 7, 2⟩
#guard governmentShipExcluded true true
#guard !governmentShipExcluded true false
#guard !governmentShipExcluded false true
#guard applies false
#guard !applies true

end EuLaw.Transport.ShipTransferRegistersTests
