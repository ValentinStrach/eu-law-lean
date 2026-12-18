import EuLawLean.Agriculture.MilkFreezingPoint1989

namespace EuLaw.Agriculture.MilkFreezingPoint1989Tests

open EuLaw.Agriculture.MilkFreezingPoint

/-! Concrete cases for Council Directive 89/384/EEC. -/

/-! ### Art. 1(1): sampling stage -/

-- A single holding delivering directly is sampled at collection.
#guard sampleStage true == .collectionFromHolding
-- Several holdings delivering together are sampled on entry to the establishment or centre.
#guard sampleStage false == .establishmentEntry

/-! ### Art. 1(1): authentic sample interval -/

#guard authenticSampleWindow 10 == false
#guard authenticSampleWindow 11 == true
#guard authenticSampleWindow 12 == true
#guard authenticSampleWindow 13 == true
#guard authenticSampleWindow 14 == false

/-! ### Art. 1(1) and 1(2): consequences -/

#guard actionFor .suspectWater == .authenticSampleOnHolding
#guard actionFor .standardExceeded == .sampleAllHoldings
#guard actionFor .refuted == .mayUseForHeatTreatedMilk
#guard (actionFor .refuted == .mayUseForHeatTreatedMilk) == true
#guard (actionFor .suspectWater == .mayUseForHeatTreatedMilk) == false

/-! ### Art. 2: transposition deadline -/

-- 20 June 1989 to 1 July 1990 is 376 days.
#guard (transpositionDeadline.toDays - adoptionDate.toDays) == 376
#guard adoptionDate.toDays < transpositionDeadline.toDays

end EuLaw.Agriculture.MilkFreezingPoint1989Tests
