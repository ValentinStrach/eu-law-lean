import EuLawLean.Statistics.LabourCosts

/-!
# Regulation (EC) No 23/97: tests

Worked cases for `LabourCosts.lean`.
-/

namespace EuLaw.Statistics.LabourCostsTests

open EuLaw.Time EuLaw.Statistics.LabourCosts

#guard referenceYear == 1996
#guard naceSections.length == 7
#guard "C" ∈ naceSections
#guard "A" ∉ naceSections
#guard partialEntries.length == 3
#guard collectedItems.length == 3
#guard costComponents.length == 4
#guard transmissionDeadline [] ⟨1996, 12, 31⟩ == (⟨1998, 6, 30⟩ : Date).toDays
#guard voteCount 27 2 == 27
#guard publication == ⟨1997, 1, 10⟩
#guard entryOn publication == ⟨1997, 1, 30⟩

end EuLaw.Statistics.LabourCostsTests
