import EuLawLean.Institutions.RemunerationAdjustment2001

/-!
# Regulation (EC, ECSC, Euratom) No 2581/2001: tests

Worked cases for `RemunerationAdjustment2001.lean`.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2001Tests

open EuLaw.Time EuLaw.Institutions.RemunerationAdjustment2001

#guard replacements.length == 4
#guard replacements.all (fun r => decide (r.oldAmount < r.newAmount))
#guard fixedAllowanceC45 < fixedAllowanceC13
#guard accruedBy ⟨2001, 7, 1⟩
#guard !accruedBy ⟨2001, 7, 2⟩
#guard 10000 < irelandWeighting
#guard greeceWeighting < 10000
#guard earlyDate < generalDate
#guard shiftworkAllowances.foldl max 0 == 70732
#guard amountsFactor == 4538191
#guard publication == (⟨2001, 12, 29⟩ : Date)
#guard entryOn publication == (⟨2001, 12, 30⟩ : Date)
#guard generalDate < entryOn publication

end EuLaw.Institutions.RemunerationAdjustment2001Tests
