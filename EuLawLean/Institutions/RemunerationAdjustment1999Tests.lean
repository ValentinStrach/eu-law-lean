import EuLawLean.Institutions.RemunerationAdjustment1999

/-!
# Regulation (EC, ECSC, Euratom) No 2700/1999: tests

Worked cases for `RemunerationAdjustment1999.lean`.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1999Tests

open EuLaw.Time EuLaw.Institutions.RemunerationAdjustment1999

#guard replacements.length == 4
#guard replacements.all (fun r => decide (r.oldAmount < r.newAmount))
#guard fixedAllowanceC45 < fixedAllowanceC13
#guard accruedBy ⟨1999, 7, 1⟩
#guard !accruedBy ⟨1999, 7, 2⟩
#guard irelandWeighting == 11270
#guard irelandFrom < generalDate
#guard continuedArticles.length == 8
#guard shiftworkAllowances.length == 4
#guard shiftworkAllowances.foldl max 0 == 66674
#guard amountsFactor == 4277878
#guard factor1997 < factor1998 && factor1998 < amountsFactor
#guard publication == (⟨1999, 12, 21⟩ : Date)
#guard entryOn publication == (⟨1999, 12, 22⟩ : Date)
#guard irelandFrom < entryOn publication
#guard generalDate < entryOn publication

end EuLaw.Institutions.RemunerationAdjustment1999Tests
