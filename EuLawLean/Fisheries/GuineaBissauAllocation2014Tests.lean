import EuLawLean.Fisheries.GuineaBissauAllocation2014

/-!
# Regulation (EU) No 1210/2014: tests

Worked cases for `GuineaBissauAllocation2014.lean`.
-/

namespace EuLaw.Fisheries.GuineaBissauAllocation2014Tests

open EuLaw.Time EuLaw.Fisheries.GuineaBissauAllocation2014

#guard grtRows.length == 6
#guard grtFor .shrimpTrawlers == 3700
#guard grtFor .finFishTrawlers == 3500
#guard grtFor .shrimpTrawlers + grtFor .finFishTrawlers == 7200
#guard vesselRows.length == 5
#guard vesselsFor .tunasAndLongliners == 28
#guard vesselsFor .poleAndLine == 12
#guard vesselsFor .tunasAndLongliners + vesselsFor .poleAndLine == 40
#guard stateVessels "Spain" == 23
#guard stateVessels "Spain" + stateVessels "France" + stateVessels "Portugal" == 40
#guard confirmationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == ⟨2014, 11, 14⟩
#guard appliesFrom ⟨2014, 10, 1⟩ == ⟨2014, 10, 1⟩

end EuLaw.Fisheries.GuineaBissauAllocation2014Tests
