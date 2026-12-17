import EuLawLean.Institutions.RemunerationAdjustment2008

/-!
# Regulation (EC, Euratom) No 1323/2008: tests

Worked cases for `RemunerationAdjustment2008.lean`.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2008Tests

open EuLaw.Time EuLaw.Institutions.RemunerationAdjustment2008

#guard parentalLeave == 87832
#guard parentalLeave < parentalLeaveSingle
#guard householdAllowance < educationAllowance && educationAllowance < dependentChildAllowance
#guard subsistenceWithout < subsistenceWithHousehold
#guard installationLowerWithout < installationLowerWith
#guard unemploymentUpper == 2 * unemploymentLower + 1
#guard unemploymentStandard == parentalLeaveSingle
#guard servantUnemploymentStandard == parentalLeave
#guard shiftworkAllowances.length == 4
#guard amountsCoefficient == 5314614
#guard coefficient2005 < amountsCoefficient
#guard annex13Education < annex13Child
#guard fixedAllowanceC45 < fixedAllowanceC13
#guard publication == (⟨2008, 12, 23⟩ : Date)
#guard entryOn publication == (⟨2008, 12, 24⟩ : Date)
#guard (⟨2008, 7, 1⟩ : Date) < entryOn publication

end EuLaw.Institutions.RemunerationAdjustment2008Tests
