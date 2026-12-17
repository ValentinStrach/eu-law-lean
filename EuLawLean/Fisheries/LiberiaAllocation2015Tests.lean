import EuLawLean.Fisheries.LiberiaAllocation2015

/-!
# Regulation (EU) 2015/2313: tests

Worked cases for `LiberiaAllocation2015.lean`.
-/

namespace EuLaw.Fisheries.LiberiaAllocation2015Tests

open EuLaw.Time EuLaw.Institutions.AccessToDocuments
  EuLaw.Fisheries.LiberiaAllocation2015

#guard (allocations.map (·.vessels)).sum == 34
#guard ((allocations.filter (·.memberState == "Spain")).map (·.vessels)).sum == 22
#guard (allocations.map (·.memberState)).eraseDups.length == 2
#guard otherMemberStateMayApply false
#guard !otherMemberStateMayApply true
#guard addWorkingDays [] (⟨2000, 1, 3⟩ : Date).toDays 10 == (⟨2000, 1, 17⟩ : Date).toDays
#guard entryOn publication == (⟨2015, 12, 13⟩ : Date)

end EuLaw.Fisheries.LiberiaAllocation2015Tests
