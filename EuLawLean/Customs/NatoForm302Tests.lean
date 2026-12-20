import EuLawLean.Customs.NatoForm302

/-! Concrete cases for Regulation 3648/91. -/

open EuLaw.Customs.NatoForm302
open EuLaw.Time

-- Art. 2: the single territory and the recovery rule.
#guard leavesTerritory false == false
#guard recoveryRule true == .byStateWhereCommitted
#guard recoveryRule false == .byStateWhereNoted
#guard difference 100 150 == 50
#guard difference 150 150 == 0

-- Arts. 1 and 3: the repeals.
#guard provisionApplies .communityMovementCarnet false == true
#guard provisionApplies .communityMovementCarnet true == false
#guard provisionApplies .other4283 false == false

-- Art. 4: entry into force.
#guard inForceOn == ⟨1991, 12, 20⟩
#guard inForceOn.toDays < appliesFrom.toDays
