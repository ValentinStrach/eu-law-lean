import EuLawLean.Customs.NorwayFisheryDuties

/-!
# Regulation (EEC) No 102/76: tests

Worked cases for `NorwayFisheryDuties.lean`.
-/

namespace EuLaw.Customs.NorwayFisheryDutiesTests

open EuLaw.Customs.NorwayFisheryDuties

#guard importGroups.length == 3
#guard reductionApplies true
#guard !reductionApplies false
#guard permittedNames.length == 2
#guard FishName.sprats ∈ permittedNames
#guard FishName.brisling ∈ permittedNames
#guard FishName.norwaySardines ∉ permittedNames
#guard FishName.anchovies ∉ permittedNames
#guard FishName.herrings ∉ permittedNames
#guard !applies true
#guard applies false
#guard adoptionDate < entryDate

end EuLaw.Customs.NorwayFisheryDutiesTests
