import EuLawLean.Transport.VehicleSoundLevel

/-! Concrete cases for Directive 70/157/EEC. -/

open EuLaw.Transport.VehicleSoundLevel
open EuLaw.Time

-- Art. 1: the vehicle boundary.
#guard isVehicle true 4 26 false false false == true
#guard isVehicle true 4 25 false false false == false
#guard isVehicle true 3 100 false false false == false
#guard isVehicle true 4 100 true false false == false

-- Arts. 2 and 2a: refusal and prohibition.
#guard mayRefuse true == false
#guard mayProhibit "sale" true == false
#guard mayProhibit "sale" false == true
#guard mayProhibit "export" false == false
#guard mayProhibitUnit true == false

-- Art. 3: fixed Annex I items.
#guard amendable "5.2.2.1" == false
#guard amendable "5.2.2.5" == false
#guard amendable "5.2.2.2" == true

-- Art. 4: eighteen months from notification.
#guard transpositionDeadline ⟨1970, 2, 1⟩ == ⟨1971, 8, 1⟩
#guard transpositionDeadline ⟨1970, 12, 31⟩ == ⟨1972, 6, 30⟩
