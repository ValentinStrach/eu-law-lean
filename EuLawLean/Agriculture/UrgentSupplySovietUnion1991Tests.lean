import EuLawLean.Agriculture.UrgentSupplySovietUnion1991

namespace EuLaw.Agriculture.UrgentSupplySovietUnion1991Tests

open EuLaw.Agriculture.UrgentSupplySovietUnion1991
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 598/91. -/

/-! ### Art. 1 and Art. 2 -/

#guard totalBudgetEcu == 250000000
#guard mayMobiliseOnMarket false == false
#guard supplierChoice false == .tendering
#guard supplierChoice true == .directAgreement
#guard communityPaysTransport false == true
#guard communityPaysTransport true == false
#guard noRefundNoMca false false == true
#guard noRefundNoMca true false == false
#guard noRefundNoMca false true == false

/-! ### Art. 5: the committee -/

#guard voteCount 10 3 == 10
#guard voteCount 0 1 == 0
#guard deferralMonths == 2

/-! ### Art. 6: entry into force -/

#guard publicationDate == ⟨1991, 3, 14⟩
#guard entryDate == ⟨1991, 3, 15⟩
#guard adoptionDate.toDays < entryDate.toDays

end EuLaw.Agriculture.UrgentSupplySovietUnion1991Tests
