import EuLawLean.Institutions.RemunerationAdjustment1998

/-!
# Regulation (EC, ECSC, Euratom) No 2762/98: tests

Worked cases for `RemunerationAdjustment1998.lean`.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1998Tests

open EuLaw.Time EuLaw.Institutions.RemunerationAdjustment1998

#guard replacements.length == 4
#guard replacements.all (fun r => decide (r.oldAmount < r.newAmount))
#guard (replacements.map (fun r => r.newAmount - r.oldAmount)).foldl max 0 == 287
#guard accruedBy ⟨1998, 7, 1⟩
#guard !accruedBy ⟨1998, 7, 2⟩
#guard oldReferenceDate < newReferenceDate
#guard unitedKingdomWeighting == 15360
#guard unitedKingdomFrom < generalWeightingDate
#guard continuedArticles.length == 8
#guard shiftworkAllowances.length == 4
#guard shiftworkAllowances.foldl max 0 == 26189
#guard 11640 < 17569 && 17569 < 19210 && 19210 < 26189
#guard amountsFactor == 4165412
#guard publication == (⟨1998, 12, 22⟩ : Date)
#guard entryOn publication == (⟨1998, 12, 23⟩ : Date)
#guard unitedKingdomFrom < entryOn publication
#guard generalWeightingDate < entryOn publication

end EuLaw.Institutions.RemunerationAdjustment1998Tests
