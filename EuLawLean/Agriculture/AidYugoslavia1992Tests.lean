import EuLawLean.Agriculture.AidYugoslavia1992

namespace EuLaw.Agriculture.AidYugoslavia1992Tests

open EuLaw.Agriculture.AidYugoslavia1992
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 2793/92. -/

/-! ### Art. 1: the limit -/

#guard totalLimitTenths == 725
#guard earlierAmountTenths == 350
#guard remainingTenths == 375
#guard purchaseCounts ⟨1991, 10, 15⟩ == false
#guard purchaseCounts ⟨1991, 10, 16⟩ == true

/-! ### Art. 2: the terms -/

#guard maySupply .unprocessed == true
#guard maySupply .processed == true
#guard costProcedure false == .tender
#guard costProcedure true == .directAgreement
#guard mayReimburse true true == true
#guard mayReimburse true false == false
#guard mayReimburse false true == false
#guard noRefundNoMca false false == true
#guard noRefundNoMca true false == false

/-! ### Art. 5: entry into force -/

#guard publicationDate == ⟨1992, 9, 26⟩
#guard entryDate == publicationDate

end EuLaw.Agriculture.AidYugoslavia1992Tests
