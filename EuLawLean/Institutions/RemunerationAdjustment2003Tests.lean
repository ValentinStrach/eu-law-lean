import EuLawLean.Institutions.RemunerationAdjustment2003

/-!
# Regulation (EC, ECSC, Euratom) No 2182/2003: tests

Worked cases for `RemunerationAdjustment2003.lean`.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2003Tests

open EuLaw.Time EuLaw.Institutions.RemunerationAdjustment2003

#guard replacements.length == 4
#guard replacements.all (fun r => decide (r.oldAmount < r.newAmount))
#guard fixedAllowanceC45 < fixedAllowanceC13
#guard accruedBy ⟨2004, 1, 1⟩
#guard !accruedBy ⟨2004, 1, 2⟩
#guard earlyWeightings.length == 0
#guard earlyDate < generalDate
#guard shiftworkAllowances.foldl max 0 == 75331
#guard amountsFactor == 4833264
#guard factor2002 < amountsFactor
#guard publication == (⟨2003, 12, 16⟩ : Date)
#guard entryOn publication == (⟨2003, 12, 17⟩ : Date)
#guard entryOn publication < generalDate

end EuLaw.Institutions.RemunerationAdjustment2003Tests
