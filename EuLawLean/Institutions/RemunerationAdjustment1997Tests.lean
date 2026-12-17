import EuLawLean.Institutions.RemunerationAdjustment1997

/-!
# Regulation (ECSC, EC, Euratom) No 2591/97: tests

Worked cases for `RemunerationAdjustment1997.lean`.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1997Tests

open EuLaw.Time EuLaw.Institutions.RemunerationAdjustment1997

#guard replacements.length == 3
#guard replacements.all (fun r => decide (r.oldAmount < r.newAmount))
#guard replacements.map (·.newAmount) == nextYearOldAmounts
#guard oldReferenceDate < newReferenceDate
#guard continuedArticles.length == 8
#guard foreseenEffectDate < foreseenDeadline
#guard actualNextPublication < foreseenDeadline
#guard shiftworkAllowances.length == 4
#guard shiftworkAllowances.foldl max 0 == 25701
#guard amountsFactor == 4087745
#guard amountsFactor < nextYearFactor
#guard publication == (⟨1997, 12, 23⟩ : Date)
#guard entryOn publication == (⟨1997, 12, 24⟩ : Date)
#guard newReferenceDate < entryOn publication

end EuLaw.Institutions.RemunerationAdjustment1997Tests
