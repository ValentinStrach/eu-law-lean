import EuLawLean.Customs.AircraftDutySuspension95

/-! Concrete cases for Regulation 3050/95. -/

open EuLaw.Customs.AircraftDutySuspension95
open EuLaw.Time

-- Art. 1: the weight boundary and the purposes.
#guard exceedsWeight 2000 == false
#guard exceedsWeight 2001 == true
#guard covered true false false == true
#guard covered false false false == false
#guard applicableDuty true 12 == 0
#guard applicableDuty false 12 == 12

-- Art. 3: deferral.
#guard deferMonths false == 3

-- Art. 4: entry into force and application.
#guard entryOn ⟨1995, 12, 30⟩ == ⟨1995, 12, 30⟩
#guard publishedOn.toDays < appliesFrom.toDays
