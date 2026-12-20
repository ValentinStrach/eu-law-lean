import EuLawLean.Agriculture.EmergencySupplyRomania1990

namespace EuLaw.Agriculture.EmergencySupplyRomania1990Tests

open EuLaw.Agriculture.EmergencySupplyRomania1990
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 282/90. -/

/-! ### Art. 1 and the Annex -/

#guard supplies.length == 5
#guard supplies.map (·.tonnes) == [62500, 62500, 2500, 2500, 10000]
#guard (supplies.map (·.tonnes)).sum == 140000
#guard supplies.eraseDups.length == 5

/-! ### Art. 2: the terms -/

#guard noRefundNoMca false false == true
#guard noRefundNoMca true false == false
#guard noRefundNoMca false true == false
#guard paysTransport true == true
#guard paysTransport false == false

/-! ### Art. 4: entry into force -/

#guard publicationDate == ⟨1990, 2, 2⟩
#guard entryDate == publicationDate
#guard adoptionDate.toDays < entryDate.toDays

end EuLaw.Agriculture.EmergencySupplyRomania1990Tests
