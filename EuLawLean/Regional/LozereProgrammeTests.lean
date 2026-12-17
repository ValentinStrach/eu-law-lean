import EuLawLean.Regional.LozereProgramme

/-!
# Regulation (EEC) No 1940/81: tests

Worked cases for `LozereProgramme.lean`: the durations, the amounts of the Fund, the 40 %
reimbursement and the application deadline.
-/

namespace EuLaw.Regional.LozereProgrammeTests

open EuLaw.Time EuLaw.Regional.LozereProgramme

/-! ## Durations (Arts. 3(1), 6(1)) -/

#guard programmeMaxYears == 5
#guard measureMaxYears == 7
#guard measureEnd ⟨2026, 1, 1⟩ == ⟨2033, 1, 1⟩
#guard measureEnd ⟨2000, 6, 15⟩ == ⟨2007, 6, 15⟩

/-! ## Art. 6(2): report and extension decision -/

#guard progressReportYear == 4
#guard extensionDecisionBeforeYear == 5

/-! ## Amounts (Arts. 6(3), 7) -/

#guard estimatedFundCost == 8000000
#guard maxEligibleExpenditure == 20000000
#guard maxPreparationCost == 604500
-- 40 % of 20 million is exactly the 8 million estimate.
#guard reimbursement maxEligibleExpenditure == estimatedFundCost
#guard reimbursement 1000000 == 400000
#guard reimbursement 0 == 0
#guard eligibleForAid 5000000 == 5000000
#guard eligibleForAid 25000000 == 20000000
#guard inScope false
#guard !inScope true

/-! ## Art. 9(1): application deadline -/

#guard applicationDeadline 2026 == ⟨2027, 7, 1⟩
#guard (⟨2026, 12, 31⟩ : Date) < applicationDeadline 2026

end EuLaw.Regional.LozereProgrammeTests
