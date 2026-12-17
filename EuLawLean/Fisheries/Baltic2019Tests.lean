import EuLawLean.Fisheries.Baltic2019

/-!
# Regulation (EU) 2018/1628: tests

Worked cases for `Baltic2019.lean`.
-/

namespace EuLaw.Fisheries.Baltic2019Tests

open EuLaw.Time EuLaw.Fisheries.Baltic2019

#guard codMayRetain 7
#guard !codMayRetain 8
#guard !beyondBaseline 40
#guard beyondBaseline 41
#guard byCatchWithinLimit 3 97
#guard !byCatchWithinLimit 4 96
#guard analyticalArticles.length == 3
#guard entryOn publication == (⟨2018, 11, 1⟩ : Date)
#guard entryOn publication < appliesFrom
#guard point1AppliesFrom < entryOn publication
#guard point2AppliesFrom == entryOn publication

end EuLaw.Fisheries.Baltic2019Tests
