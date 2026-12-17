import EuLawLean.Institutions.RemunerationAdjustment2005

/-!
# Regulation (EC, Euratom) No 2104/2005: tests

Worked cases for `RemunerationAdjustment2005.lean`.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2005Tests

open EuLaw.Time EuLaw.Institutions.RemunerationAdjustment2005

#guard parentalLeave == 82206
#guard parentalLeave < parentalLeaveSingle
#guard householdAllowance < dependentChildAllowance
#guard subsistenceWithout < subsistenceWithHousehold
#guard installationLowerWithout < installationLowerWith
#guard unemploymentUpper == 2 * unemploymentLower + 1
#guard unemploymentStandard == parentalLeaveSingle
#guard servantUnemploymentStandard == parentalLeave
#guard rateFor 200 == 0
#guard rateFor 201 == 34170
#guard rateFor 1001 == 56950
#guard rateFor 2001 == 34170
#guard rateFor 3001 == 11390
#guard rateFor 4001 == 5480
#guard rateFor 10001 == 0
#guard supplementMedium < supplementLong && supplementLong < 2 * supplementMedium
#guard shiftworkAllowances.length == 4
#guard amountsCoefficient == 4974173
#guard (childAllowancesByYear.zip (childAllowancesByYear.drop 1)).all (fun p => p.1 < p.2)
#guard (educationAllowances.zip (educationAllowances.drop 1)).all (fun p => p.1 < p.2)
#guard fixedAllowanceC45 < fixedAllowanceC13
#guard publication == (⟨2005, 12, 22⟩ : Date)
#guard entryOn publication == (⟨2005, 12, 23⟩ : Date)
#guard (⟨2005, 7, 1⟩ : Date) < entryOn publication

end EuLaw.Institutions.RemunerationAdjustment2005Tests
