import EuLawLean.Fisheries.GuineaBissauAllocation2011

/-!
# Regulation (EU) No 1385/2011: tests

Worked cases for `GuineaBissauAllocation2011.lean`.
-/

namespace EuLaw.Fisheries.GuineaBissauAllocation2011Tests

open EuLaw.Time EuLaw.Fisheries.GuineaBissauAllocation2011

#guard grtFor .shrimp == 4400
#guard grtFor .finFish == 4400
#guard grtFor .shrimp == grtFor .finFish
#guard allocatedGrt .shrimp "Italy" == 1776
#guard vesselsFor .tunasAndLongliners == 23
#guard vesselsFor .poleAndLine == 14
#guard vesselsFor .tunasAndLongliners + vesselsFor .poleAndLine == 37
#guard stateVessels "Spain" == 20
#guard stateVessels "Spain" + stateVessels "France" + stateVessels "Portugal" == 37
#guard authorisationDeadlineWorkingDays == 10
#guard otherMemberStateMayApply false == true
#guard entryOn published == published
#guard decide (appliesFrom < entryOn published)
#guard published.toDays - appliesFrom.toDays == 195

end EuLaw.Fisheries.GuineaBissauAllocation2011Tests
