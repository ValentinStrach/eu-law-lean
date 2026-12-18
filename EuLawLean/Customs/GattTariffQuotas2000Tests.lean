import EuLawLean.Customs.GattTariffQuotas2000

/-! Concrete cases for Regulation 32/2000. -/

open EuLaw.Customs.GattTariffQuotas2000
open EuLaw.Time

-- Art. 2: newsprint.
#guard increaseT 600000 == 30000
#guard autonomousBlocks 30000 == false
#guard autonomousBlocks 30001 == true
#guard mayIncrease true false == true

-- Arts. 3 to 5: access and direct transport.
#guard quotaAccess true true == true
#guard quotaAccess true false == false
#guard directTransport true true == true

-- Arts. 6 and 7: withdrawal and stamps.
#guard mayWithdraw true false == true
#guard stampValid false == false

-- Arts. 9 and 10b: powers and delegation.
#guard mayAdopt "timetable change" == false
#guard delegationEnd == ⟨2024, 2, 9⟩
#guard objectionMonths true == 4

-- Arts. 11 and 12: repeal and entry.
#guard inForce .reg1808_95 == false
#guard inForceOn == ⟨2000, 1, 15⟩
#guard inForceOn.toDays - appliesFrom.toDays == 14
