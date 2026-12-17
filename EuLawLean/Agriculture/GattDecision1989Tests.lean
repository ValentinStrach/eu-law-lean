import EuLawLean.Agriculture.GattDecision1989

/-!
# Regulation (EEC) No 3488/89: tests

Worked cases for `GattDecision1989.lean`.
-/

namespace EuLaw.Agriculture.GattDecision1989Tests

open EuLaw.Time EuLaw.Agriculture.GattDecision1989

#guard (wineQuantities.map (·.2)).sum == 927000
#guard (wineQuantities.map (·.2)).foldl max 0 == 516000
#guard (orangeQuantities.map (·.2)).sum == 660000
#guard (orangeQuantities.map (·.2)).foldl max 0 == 293000
#guard tomatoApril + tomatoMay <= tomatoQuota
#guard otherAllocations.length == 6
#guard (⟨1989, 11, 26⟩ : Date).toDays == publication.toDays + 3
#guard entryOn publication == (⟨1989, 11, 27⟩ : Date)

end EuLaw.Agriculture.GattDecision1989Tests
