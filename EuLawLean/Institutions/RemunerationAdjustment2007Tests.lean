import EuLawLean.Institutions.RemunerationAdjustment2007

/-!
# Regulation (EC, Euratom) No 1558/2007: tests

Worked cases for `RemunerationAdjustment2007.lean`.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2007Tests

open EuLaw.Time EuLaw.Institutions.RemunerationAdjustment2007

#guard parentalLeave < parentalLeaveSingle
#guard householdAllowance < educationAllowance1 && educationAllowance1 < dependentChildAllowance
#guard subsistenceWithout < subsistenceWithHousehold
#guard installationLowerWithout < installationLowerWith
#guard unemploymentUpper == 2 * unemploymentLower + 2
#guard unemploymentStandard == parentalLeaveSingle
#guard servantUnemploymentStandard == parentalLeave
#guard shiftworkAllowances.length == 4
#guard 5000000 < amountsCoefficient && amountsCoefficient < 6000000
#guard amountsCoefficient < coefficient2008
#guard childAllowance2007 < childAllowance2008
#guard educationAllowanceEarly < educationAllowanceLate
#guard fixedAllowanceC45 < fixedAllowanceC13
#guard publication == (⟨2007, 12, 22⟩ : Date)
#guard entryOn publication == (⟨2007, 12, 23⟩ : Date)
#guard entryOn publication < (⟨2008, 1, 1⟩ : Date)

end EuLaw.Institutions.RemunerationAdjustment2007Tests
