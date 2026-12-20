import EuLawLean.Agriculture.TranscaucasusAid1994

namespace EuLaw.Agriculture.TranscaucasusAid1994Tests

open EuLaw.Agriculture.TranscaucasusAid1994
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 1999/94. -/

/-! ### Art. 1 and Art. 3 -/

#guard recipientCountries == ["Georgia", "Armenia", "Azerbaijan", "Kyrgyzstan", "Tajikistan"]
#guard budgetEcu == 165000000

/-! ### Art. 2: the terms -/

#guard priceDoesNotDisturb 100 100 == true
#guard priceDoesNotDisturb 99 100 == false
#guard counterpartFundSetUp true == true
#guard supplierChoice false == .tendering
#guard supplierChoice true == .directAgreement
#guard communityPaysTransport false == true
#guard communityPaysTransport true == false
#guard refundGranted true == false
#guard refundGranted false == true

/-! ### Art. 6: entry into force -/

#guard publicationDate == ⟨1994, 8, 4⟩
#guard entryDate == ⟨1994, 8, 5⟩

end EuLaw.Agriculture.TranscaucasusAid1994Tests
