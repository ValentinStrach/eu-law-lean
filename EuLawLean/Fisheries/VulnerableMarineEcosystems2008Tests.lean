import EuLawLean.Fisheries.VulnerableMarineEcosystems2008

/-!
# Regulation (EC) No 734/2008: tests

Worked cases for `VulnerableMarineEcosystems2008.lean`.
-/

namespace EuLaw.Fisheries.VulnerableMarineEcosystems2008Tests

open EuLaw.Time EuLaw.Fisheries.VulnerableMarineEcosystems2008

#guard !inScope false false
#guard inScope true false
#guard !inScope true true
#guard definedTerms.length == 4
#guard !mayFish false
#guard mayFish true
#guard !permitValid false
#guard !bottomGearAllowed false
#guard !mayResume 4
#guard mayResume 5
#guard relocationsNeeded [true, true, false] == 2
#guard relocationsNeeded [false] == 0
#guard treatedAsNoPermit true false
#guard !treatedAsNoPermit true true
#guard firstHalfEnd.addMonths 3 == firstDeadline
#guard secondHalfEnd.addMonths 3 == secondDeadline
#guard inTime firstDeadline ⟨2008, 9, 30⟩
#guard !inTime firstDeadline ⟨2008, 10, 1⟩
#guard publication == (⟨2008, 7, 30⟩ : Date)
#guard entryOn publication == (⟨2008, 8, 29⟩ : Date)
#guard entryOn publication < reviewDeadline

end EuLaw.Fisheries.VulnerableMarineEcosystems2008Tests
