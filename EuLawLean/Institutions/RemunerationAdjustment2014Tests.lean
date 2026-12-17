import EuLawLean.Institutions.RemunerationAdjustment2014

/-!
# Regulation (EU, Euratom) No 422/2014: tests

Worked cases for `RemunerationAdjustment2014.lean`.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2014Tests

open EuLaw.Time EuLaw.Institutions.RemunerationAdjustment2014

#guard oldReferenceDate < newReferenceDate
#guard coefficientDates.length == 5
#guard (⟨2011, 5, 16⟩ : Date) <= ⟨2011, 7, 1⟩ && (⟨2011, 5, 16⟩ : Date) <= ⟨2012, 1, 1⟩
#guard parentalLeave == 91173
#guard parentalLeaveSingle == 121563
#guard householdAllowance == 17052
#guard rateFor 200 == 0
#guard rateFor 201 == 37900
#guard rateFor 1001 == 63160
#guard rateFor 2001 == 37900
#guard rateFor 3001 == 12620
#guard rateFor 4001 == 6090
#guard rateFor 10001 == 0
#guard supplementMedium == 18948
#guard supplementLong == 37893
#guard subsistenceWithHousehold == 3917
#guard installationLowerWith == 111499
#guard unemploymentUpper == 2 * unemploymentLower + 1
#guard servantUnemploymentUpper < 2 * servantUnemploymentLower
#guard shiftworkAllowances.length == 4
#guard amountsCoefficient == 5516766
#guard fixedAllowanceC45 == 13184
#guard fixedAllowanceC13 == 20214
#guard gradeSalaries.length == 19
#guard (gradeSalaries.zip (gradeSalaries.drop 1)).all (fun p => p.1 < p.2)
#guard publication == (⟨2014, 5, 22⟩ : Date)
#guard entryOn publication == (⟨2014, 5, 23⟩ : Date)
#guard newReferenceDate < entryOn publication

end EuLaw.Institutions.RemunerationAdjustment2014Tests
