import EuLawLean.Fisheries.MadagascarAllocation2014

/-!
# Regulation (EU) No 1350/2014: tests

Worked cases for `MadagascarAllocation2014.lean`.
-/

namespace EuLaw.Fisheries.MadagascarAllocation2014Tests

open EuLaw.Time EuLaw.Fisheries.MadagascarAllocation2014

#guard allocations.length == 7
#guard totalFor .tunaSeiners == 40
#guard totalFor .over100Longliners == 32
#guard totalFor .upTo100Longliners == 22
#guard totalFor .tunaSeiners + totalFor .over100Longliners + totalFor .upTo100Longliners == 94
#guard stateTotal "France" == 50
#guard stateTotal "Spain" == 38
#guard (sharkStates.map sharkTonnes).foldl (· + ·) 0 == 250
#guard sharkTonnes .spain == 207
#guard confirmationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2014, 12, 20⟩
#guard appliesFrom ⟨2014, 12, 1⟩ == earliest
#guard appliesFrom ⟨2015, 2, 1⟩ == ⟨2015, 2, 1⟩

end EuLaw.Fisheries.MadagascarAllocation2014Tests
