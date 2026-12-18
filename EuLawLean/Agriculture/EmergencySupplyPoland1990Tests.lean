import EuLawLean.Agriculture.EmergencySupplyPoland1990

namespace EuLaw.Agriculture.EmergencySupplyPoland1990Tests

open EuLaw.Agriculture.EmergencySupplyPoland1990
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 457/90. -/

/-! ### Art. 2: quantity, quality and terms -/

#guard maySupply 300000 == true
#guard maySupply 300001 == false
#guard maySupply 0 == true
#guard breadMakingQuality true == true
#guard breadMakingQuality false == false
#guard supplierChoice == .tendering
#guard deliveryPaidByCommunity == true
#guard noRefundNoMca false false == true
#guard noRefundNoMca true false == false

/-! ### Art. 5: entry into force -/

#guard publicationDate == ⟨1990, 2, 24⟩
#guard entryDate == publicationDate
#guard adoptionDate.toDays < entryDate.toDays

end EuLaw.Agriculture.EmergencySupplyPoland1990Tests
