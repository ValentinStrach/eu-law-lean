import EuLawLean.Fisheries.MadagascarAllocation2012

/-!
# Regulation (EU) No 1258/2012: tests

Worked cases for `MadagascarAllocation2012.lean`.
-/

namespace EuLaw.Fisheries.MadagascarAllocation2012Tests

open EuLaw.Time EuLaw.Fisheries.MadagascarAllocation2012

#guard allocations.length == 8
#guard totalFor .tunaSeiners == 40
#guard totalFor .over100Longliners == 34
#guard totalFor .upTo100Longliners == 22
#guard totalFor .tunaSeiners + totalFor .over100Longliners + totalFor .upTo100Longliners == 96
#guard stateTotal "France" == 49
#guard stateTotal "Spain" == 38
#guard (sharkStates.map sharkTonnes).foldl (· + ·) 0 == 200
#guard sharkTonnes .spain == 166
#guard confirmationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2013, 1, 1⟩
#guard appliesFrom ⟨2012, 12, 1⟩ == earliest
#guard appliesFrom ⟨2013, 2, 1⟩ == ⟨2013, 2, 1⟩

end EuLaw.Fisheries.MadagascarAllocation2012Tests
