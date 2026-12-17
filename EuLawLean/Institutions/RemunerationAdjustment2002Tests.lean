import EuLawLean.Institutions.RemunerationAdjustment2002

/-!
# Regulation (EC, ECSC, Euratom) No 2265/2002: tests

Worked cases for `RemunerationAdjustment2002.lean`.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2002Tests

open EuLaw.Time EuLaw.Institutions.RemunerationAdjustment2002

#guard replacements.length == 4
#guard replacements.all (fun r => decide (r.oldAmount < r.newAmount))
#guard fixedAllowanceC45 < fixedAllowanceC13
#guard accruedBy ⟨2002, 7, 1⟩
#guard !accruedBy ⟨2002, 7, 2⟩
#guard earlyWeightings.length == 0
#guard earlyDate < generalDate
#guard shiftworkAllowances.foldl max 0 == 72147
#guard amountsFactor == 4628955
#guard factor2000 < amountsFactor
#guard publication == (⟨2002, 12, 20⟩ : Date)
#guard entryOn publication == (⟨2002, 12, 21⟩ : Date)
#guard generalDate < entryOn publication

end EuLaw.Institutions.RemunerationAdjustment2002Tests
