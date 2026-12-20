import EuLawLean.Agriculture.UrgentSupplyRomaniaBulgaria1991

namespace EuLaw.Agriculture.UrgentSupplyRomaniaBulgaria1991Tests

open EuLaw.Agriculture.UrgentSupplyRomaniaBulgaria1991
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 597/91. -/

/-! ### Art. 1: the budget -/

#guard totalBudgetEcu == 100000000
#guard medicalBudgetEcu == 20000000
#guard agriculturalBudgetEcu == 80000000
#guard agriculturalBudgetEcu + medicalBudgetEcu == totalBudgetEcu
#guard recipientCountries == ["Romania", "Bulgaria"]

/-! ### Art. 2: the terms -/

#guard mayMobiliseOnMarket false == false
#guard mayMobiliseOnMarket true == true
#guard supplierChoice false == .tendering
#guard supplierChoice true == .directAgreement
#guard communityPaysTransport false == true
#guard communityPaysTransport true == false
#guard noRefundNoMca false false == true
#guard noRefundNoMca true false == false
#guard noRefundNoMca false true == false

/-! ### Art. 6: entry into force -/

#guard publicationDate == ⟨1991, 3, 14⟩
#guard entryDate == ⟨1991, 3, 15⟩
#guard adoptionDate.toDays < entryDate.toDays

end EuLaw.Agriculture.UrgentSupplyRomaniaBulgaria1991Tests
