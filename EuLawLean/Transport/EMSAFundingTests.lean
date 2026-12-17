import EuLawLean.Transport.EMSAFunding

/-!
# Regulation (EC) No 2038/2006: tests

Worked cases for `EMSAFunding.lean`.
-/

namespace EuLaw.Transport.EMSAFundingTests

open EuLaw.Time EuLaw.Transport.EMSAFunding

#guard actionGroups.length == 3
#guard actionGroups.contains .operationalAssistance
#guard envelopeEur == 154000000
#guard fundingStart.addMonths 84 == fundingEnd.addDays 1
#guard fundingEnd.year - fundingStart.year + 1 == 7
#guard annualAverageEur == 22000000
#guard 7 * annualAverageEur == envelopeEur
#guard !penaltyAdequate false true true
#guard !penaltyAdequate true false true
#guard !penaltyAdequate true true false
#guard penaltyAdequate true true true
#guard evaluatedEnd < midTermReportBy
#guard midTermReportBy < fundingEnd
#guard publication == ⟨2006, 12, 30⟩
#guard entryOn publication == ⟨2006, 12, 31⟩
#guard entryOn publication < fundingStart

end EuLaw.Transport.EMSAFundingTests
