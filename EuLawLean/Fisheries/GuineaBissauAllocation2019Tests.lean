import EuLawLean.Fisheries.GuineaBissauAllocation2019

/-!
# Regulation (EU) 2019/1089: tests

Worked cases for `GuineaBissauAllocation2019.lean`.
-/

namespace EuLaw.Fisheries.GuineaBissauAllocation2019Tests

open EuLaw.Time EuLaw.Fisheries.GuineaBissauAllocation2019

#guard excludedFamilies.length == 2
#guard excludedSpecies.length == 5
#guard usesCatchLimits 2 == false
#guard usesCatchLimits 3 == true
#guard grtFor .shrimp == 3700
#guard grtFor .finFishCephalopod == 3500
#guard grtFor .smallPelagic == 15000
#guard grtFor .shrimp + grtFor .finFishCephalopod + grtFor .smallPelagic == 22200
#guard tacFor .shrimp == 2500
#guard tacFor .finFish == 11000
#guard tacFor .cephalopod == 1500
#guard tacFor .smallPelagic == 18000
#guard tacFor .shrimp + tacFor .finFish + tacFor .cephalopod + tacFor .smallPelagic == 33000
#guard vesselsFor .tunasAndLongliners == 28
#guard vesselsFor .poleAndLine == 13
#guard stateVessels "Spain" + stateVessels "France" + stateVessels "Portugal" == 41
#guard entryOn published == ⟨2019, 6, 28⟩
#guard decide (appliesFrom < entryOn published)
#guard (entryOn published).toDays - appliesFrom.toDays == 13

end EuLaw.Fisheries.GuineaBissauAllocation2019Tests
