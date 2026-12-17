import EuLawLean.Institutions.RemunerationAdjustment2006

/-!
# Regulation (EC, Euratom) No 1895/2006: tests

Worked cases for `RemunerationAdjustment2006.lean`.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2006Tests

open EuLaw.Time EuLaw.Institutions.RemunerationAdjustment2006

#guard parentalLeave < parentalLeaveSingle
#guard householdAllowance < educationAllowance && educationAllowance < dependentChildAllowance
#guard installationLowerWithout < installationLowerWith
#guard installationLowerWithout == 61152
#guard unemploymentUpper == 2 * unemploymentLower + 1
#guard unemploymentStandard == parentalLeaveSingle
#guard servantUnemploymentUpper == 2 * servantUnemploymentLower - 1
#guard servantUnemploymentStandard == parentalLeave
#guard sloveniaCoefficient.negative
#guard sloveniaCoefficient.magnitudeBps < 10000
#guard shiftworkAllowances.length == 4
#guard amountsCoefficient == 5088579
#guard childAllowancesByPeriod.length == 3
#guard childAllowancesByPeriod == [30232, 31611, 32989]
#guard fixedAllowanceC45 < fixedAllowanceC13
#guard publication == (⟨2006, 12, 30⟩ : Date)
#guard entryOn publication == (⟨2006, 12, 31⟩ : Date)
#guard entryOn publication < (⟨2007, 1, 1⟩ : Date)

end EuLaw.Institutions.RemunerationAdjustment2006Tests
