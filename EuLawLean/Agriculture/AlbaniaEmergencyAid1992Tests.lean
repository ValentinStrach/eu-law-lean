import EuLawLean.Agriculture.AlbaniaEmergencyAid1992

namespace EuLaw.Agriculture.AlbaniaEmergencyAid1992Tests

open EuLaw.Agriculture.AlbaniaEmergencyAid1992
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 3106/92. -/

/-! ### Art. 1 and Art. 2: budget, prices and fund -/

#guard budgetEcu == 40000000
#guard priceDoesNotDisturb 100 100 == true
#guard priceDoesNotDisturb 99 100 == false
#guard priceDoesNotDisturb 150 100 == true
#guard counterpartFundSetUp true == true
#guard counterpartFundSetUp false == false

/-! ### Art. 2: supplier, transport and refunds -/

#guard supplierChoice false == .tendering
#guard supplierChoice true == .directAgreement
#guard communityPaysTransport false == true
#guard communityPaysTransport true == false
#guard noRefundNoMca false false == true
#guard noRefundNoMca true false == false

/-! ### Art. 6: entry into force -/

#guard publicationDate == ⟨1992, 10, 29⟩
#guard entryDate == ⟨1992, 10, 30⟩

end EuLaw.Agriculture.AlbaniaEmergencyAid1992Tests
