import EuLawLean.Customs.DutyFreeFuelTanks

/-! Tests for Directive 68/297/EEC on the duty-free admission of fuel. -/

namespace EuLaw.Customs.DutyFreeFuelTanks

-- Art. 2: commercial vehicles.
#guard isCommercial 2 true == true
#guard isCommercial 10 false == true
#guard isCommercial 9 false == false
#guard isRoadVehicle true == true
#guard isStandardTank true == true

-- Art. 3: duty-free quantities.
#guard allowanceLitres true == 200
#guard allowanceLitres false == 600
#guard dutyFree 200 200 == true
#guard dutyFree 201 200 == false
#guard totalAllowed 2 true == 400
#guard totalAllowed 1 false == 600

-- Art. 4: treatment.
#guard notLessFavourable 200 200 == true
#guard notLessFavourable 600 200 == true
#guard notLessFavourable 100 200 == false

-- Art. 1 and 1a: frontiers.
#guard commonFrontier true true == true
#guard commonFrontier true false == false

end EuLaw.Customs.DutyFreeFuelTanks
