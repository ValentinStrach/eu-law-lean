import EuLawLean.Institutions.RailAgencyFees

/-! Concrete cases for Regulation 2018/764. -/

open EuLaw.Institutions.RailAgencyFees
open EuLaw.Time

-- Art. 3: fees, OSS fee and SME reduction.
#guard processingFee 1 hourlyRateCents 0 == 26500
#guard ossFees.length == 5
#guard ossFees.foldl max 0 == 464
#guard smeFee 1000 == 800
#guard smeFee 0 == 0

-- Art. 4: estimate exceedance.
#guard exceedsBy15 11500 10000 == false
#guard exceedsBy15 11501 10000 == true

-- Arts. 5 and 6: payment.
#guard nsaStatementDays < invoiceDays
#guard minimumNoticeDays < 20
#guard interestBp 200 == 1000
#guard guaranteeDays == 15

-- Art. 7: appeal fee.
#guard appealFee 500000 == 500000
#guard appealFee 2000000 == 1000000

-- Art. 10: indexation.
#guard indexedFrom 2022 == false
#guard indexedFrom 2023 == true
