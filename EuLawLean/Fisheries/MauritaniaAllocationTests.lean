import EuLawLean.Fisheries.MauritaniaAllocation

/-!
# Tests: Regulation (EU) 2021/2061 on the Mauritania fishing opportunities

Concrete cases for the allocated tonnages (Art. 1) and the application dates (Art. 2).
-/

namespace EuLaw.Fisheries.MauritaniaAllocation

open EuLaw.Time

#guard categoryCount == 8
#guard crustaceanTonnages.foldl (· + ·) 0 == 50000
#guard freezerTrawlerTonnages.foldl (· + ·) 0 == 55500
#guard pelagicTonnages.foldl (· + ·) 0 == 2325000
#guard quarterlyLicences.foldl (· + ·) 0 == 74
#guard seinerLicences.foldl (· + ·) 0 == 29
#guard longlinerLicences.foldl (· + ·) 0 == 15
#guard inForce.toDays == (⟨2021, 11, 27⟩ : Date).toDays
#guard appliesFrom.toDays < inForce.toDays

end EuLaw.Fisheries.MauritaniaAllocation
