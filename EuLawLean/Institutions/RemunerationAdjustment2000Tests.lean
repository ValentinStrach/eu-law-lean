import EuLawLean.Institutions.RemunerationAdjustment2000

/-!
# Regulation (EC, ECSC, Euratom) No 2804/2000: tests

Worked cases for `RemunerationAdjustment2000.lean`.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2000Tests

open EuLaw.Time EuLaw.Institutions.RemunerationAdjustment2000

#guard replacements.length == 4
#guard replacements.all (fun r => decide (r.oldAmount < r.newAmount))
#guard replacements.map (·.oldAmount) == previousYearNewAmounts
#guard fixedAllowanceC45 < fixedAllowanceC13
#guard accruedBy ⟨2000, 7, 1⟩
#guard !accruedBy ⟨2000, 7, 2⟩
#guard irelandWeighting == 11890
#guard irelandFrom < generalDate
#guard shiftworkAllowances.foldl max 0 == 68074
#guard amountsFactor == 4367713
#guard factor1999 < amountsFactor
#guard publication == (⟨2000, 12, 22⟩ : Date)
#guard entryOn publication == (⟨2000, 12, 23⟩ : Date)
#guard entryOn publication < greekEuroPayment
#guard generalDate < entryOn publication

end EuLaw.Institutions.RemunerationAdjustment2000Tests
