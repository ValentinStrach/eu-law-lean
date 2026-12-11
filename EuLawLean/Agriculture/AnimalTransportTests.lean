import EuLawLean.Agriculture.AnimalTransport

/-!
# Tests: Council Regulation (EC) No 1/2005 on the protection of animals during transport

Realistic cases for scope (Art. 1), authorisations (Arts. 6, 10, 11), journey logs (Art. 5(4)),
certificates of competence (Arts. 6(5), 17), fitness (Annex I, Chapter I) and journey times
(Annex I, Chapter V).
-/

namespace EuLaw.Agriculture.AnimalTransport.Tests

open EuLaw.Time
open EuLaw.Agriculture.AnimalTransport

-- Art. 1(2)(b): a farmer takes his own heifers 30 km to summer grazing in his own trailer.
def farmerTrip : Transport :=
  { economicActivity := true, byFarmer := true, ownAnimals := true, ownMeans := true,
    distanceFromHolding := 30000 }
#guard applicability farmerTrip == .onlyArts3And27

-- Art. 1(2)(b): the same trip over 60 km falls under the whole Regulation.
def farmerLongTrip : Transport := { farmerTrip with distanceFromHolding := 60000 }
#guard applicability farmerLongTrip == .full

-- Art. 1(5): a private owner taking a pet horse to a show, no economic activity.
def privateTrip : Transport := { economicActivity := false, distanceFromHolding := 200000 }
#guard applicability privateTrip == .none

-- Art. 1(5): a dealer's cow taken directly to a veterinary clinic on veterinary advice.
def vetTrip : Transport :=
  { economicActivity := true, toOrFromVeterinarian := true, distanceFromHolding := 80000 }
#guard applicability vetTrip == .none

-- Art. 1(2)(a): seasonal transhumance by a farmer.
def transhumance : Transport :=
  { economicActivity := true, byFarmer := true, seasonalTranshumance := true,
    distanceFromHolding := 120000 }
#guard applicability transhumance == .onlyArts3And27

-- Art. 2(m): exactly 8 hours is not a long journey; 8 hours and one minute is.
#guard isLongJourney 480 == false
#guard isLongJourney 481 == true

-- Arts. 6(1), 10(2), 11(3): authorisations.
#guard requiredAuthorisation 50000 600 == none
#guard requiredAuthorisation 300000 300 == some .type1
#guard requiredAuthorisation 900000 900 == some .type2
#guard authorisedFor (some .type1) 300000 300 == true
#guard authorisedFor (some .type1) 900000 900 == false
#guard authorisedFor (some .type2) 900000 900 == true
#guard authorisedFor none 66000 60 == false

-- Arts. 10(2), 11(3): a type 2 authorisation issued 1 March 2023 for five years.
def auth2023 : Issued := { issued := ⟨2023, 3, 1⟩, expires := ⟨2028, 3, 1⟩ }
#guard auth2023.lawful == true
#guard auth2023.validOn ⟨2026, 12, 11⟩ == true
#guard auth2023.validOn ⟨2028, 3, 1⟩ == false
-- Arts. 10(2), 11(3): an expiry six years after issue is unlawful.
def authTooLong : Issued := { issued := ⟨2023, 3, 1⟩, expires := ⟨2029, 3, 1⟩ }
#guard authTooLong.lawful == false
#guard authTooLong.validOn ⟨2026, 12, 11⟩ == false

-- Art. 5(4): journey logs.
#guard journeyLogRequired .bovine false .betweenMemberStates 1200 == true
#guard journeyLogRequired .bovine false .domestic 1200 == false
#guard journeyLogRequired .equine true .thirdCountry 1200 == false
#guard journeyLogRequired .porcine false .thirdCountry 400 == false
#guard journeyLogRequired .dog false .betweenMemberStates 1200 == false

-- Arts. 6(5), 6(7), 17(2), 37: certificates of competence.
#guard competenceRequired .poultry true 120000 ⟨2026, 12, 11⟩ == true
#guard competenceRequired .bovine true 40000 ⟨2026, 12, 11⟩ == false
#guard competenceRequired .bovine true 120000 ⟨2007, 6, 1⟩ == false
#guard competenceRequired .dog true 120000 ⟨2026, 12, 11⟩ == false

-- Art. 7(1), Art. 18(4): approval of road vehicles.
#guard vehicleApprovalRequired true 600 false == true
#guard vehicleApprovalRequired true 600 true == false
#guard vehicleApprovalRequired true 780 true == true
#guard vehicleApprovalRequired true 300 false == false

-- Art. 6(9): navigation system for a lorry first in service in 2005, on 1 June 2008 and 2026.
#guard navigationRequired .bovine false 900 ⟨2005, 5, 1⟩ ⟨2008, 6, 1⟩ == false
#guard navigationRequired .bovine false 900 ⟨2005, 5, 1⟩ ⟨2026, 6, 1⟩ == true
#guard navigationRequired .bovine false 900 ⟨2007, 5, 1⟩ ⟨2008, 6, 1⟩ == true

-- Art. 6(6): attendant.
#guard attendantRequired false true == false
#guard attendantRequired false false == true

-- Annex I, Chapter I, point 2(c): a cow with 283 days of expected gestation.
def departure : Date := ⟨2026, 12, 11⟩
def cow (elapsed : Nat) : Animal :=
  { species := .bovine, born := ⟨2021, 4, 1⟩, expectedGestation := 283,
    gestationElapsed := elapsed }
#guard fitForTransport (cow 254) departure 300000 == true
#guard fitForTransport (cow 255) departure 300000 == false
-- Point 2(c): a ewe that lambed five days ago.
def ewe : Animal := { species := .ovine, born := ⟨2023, 2, 1⟩, daysSinceBirthGiven := some 5 }
#guard fitForTransport ewe departure 50000 == false
#guard fitForTransport { ewe with daysSinceBirthGiven := some 8 } departure 50000 == true

-- Point 2(e): a calf of 8 days, 150 km away; 80 km away it may travel.
def calf : Animal := { species := .bovine, born := ⟨2026, 12, 3⟩ }
#guard fitForTransport calf departure 150000 == false
#guard fitForTransport calf departure 80000 == true
-- Point 2(e): a piglet of 25 days may travel 300 km.
def piglet : Animal := { species := .porcine, born := ⟨2026, 11, 16⟩ }
#guard fitForTransport piglet departure 300000 == true

-- Point 2(f): a puppy of six weeks, alone and with its mother.
def puppy : Animal := { species := .dog, born := ⟨2026, 10, 30⟩ }
#guard fitForTransport puppy departure 20000 == false
#guard fitForTransport { puppy with withMother := true } departure 20000 == true

-- Point 2(a) and 3(c): a lame horse, unfit unless under veterinary supervision.
def lameHorse : Animal := { species := .equine, born := ⟨2018, 5, 1⟩, unableToMove := true }
#guard fitForTransport lameHorse departure 30000 == false
#guard fitForTransport { lameHorse with veterinarySupervision := true } departure 30000 == true

-- Point 7: a registered mare in late pregnancy going to a stud with a dedicated attendant.
def mare : Animal :=
  { species := .equine, registeredEquid := true, born := ⟨2015, 4, 1⟩,
    expectedGestation := 340, gestationElapsed := 320, dedicatedAttendant := true,
    birthPurpose := true }
#guard fitForTransport mare departure 200000 == true
#guard fitForTransport { mare with registeredEquid := false } departure 200000 == false

-- Point 2(g): a red deer stag in velvet.
def stag : Animal := { species := .cervine, born := ⟨2022, 6, 1⟩, inVelvet := true }
#guard fitForTransport stag departure 40000 == false

-- Annex I, Chapter V, point 1.1: categories.
#guard categoryOf .bovine false false == some .ruminants
#guard categoryOf .bovine false true == some .unweaned
#guard categoryOf .porcine false false == some .pigs
#guard categoryOf .equine false false == some .equidae
#guard categoryOf .equine true false == none
#guard categoryOf .poultry false false == none

-- Annex I, Chapter V, point 1.4(d): Ireland to Spain, cattle: 14 h, 1 h rest, 14 h.
def cattleStage : Stage :=
  { category := .ruminants, improvedVehicle := true, firstLeg := 840, midRest := 60,
    secondLeg := 840 }
#guard cattleStage.compliant == true
#guard cattleStage.travel == 1680
-- Rest of 45 minutes is too short.
#guard ({ cattleStage with midRest := 45 }).compliant == false
-- 4.5 h, 45-minute driver break, 4.5 h: no one-hour rest is due yet.
#guard ({ cattleStage with firstLeg := 270, midRest := 45, secondLeg := 270 }).compliant == true
-- First leg of 15 hours fails, the extension only helps the last leg.
#guard ({ cattleStage with firstLeg := 900, extension := 120 }).compliant == false
#guard ({ cattleStage with secondLeg := 900, extension := 60 }).compliant == true
-- An extension of three hours exceeds point 1.8.
#guard ({ cattleStage with secondLeg := 1000, extension := 180 }).compliant == false

-- Point 1.4(a): unweaned calves, 9 h, 1 h, 9 h; 10 h first leg fails.
def calfStage : Stage :=
  { category := .unweaned, improvedVehicle := true, firstLeg := 540, midRest := 60,
    secondLeg := 540 }
#guard calfStage.compliant == true
#guard ({ calfStage with firstLeg := 600 }).compliant == false

-- Point 1.4(c): horses 24 hours with liquid every 8 hours; 25 hours fail.
def horseStage : Stage := { category := .equidae, improvedVehicle := true, firstLeg := 1440 }
#guard horseStage.compliant == true
#guard ({ horseStage with firstLeg := 1500 }).compliant == false
#guard ({ horseStage with firstLeg := 1500, extension := 60 }).compliant == true

-- Point 1.2: a standard truck, 7 hours with 30 minutes stop is fine, 8.5 hours is not.
def basicStage : Stage :=
  { category := .ruminants, improvedVehicle := false, firstLeg := 420, midRest := 30 }
#guard basicStage.compliant == true
#guard ({ basicStage with firstLeg := 510 }).compliant == false

-- Points 1.4 and 1.5, C-424/13: two stages with a 24-hour rest at a control post, the second
-- in a third country.
def exportStage : Stage := { cattleStage with inUnion := false }
#guard journeyCompliant [cattleStage, exportStage] [1440] == true
#guard journeyCompliant [cattleStage, exportStage] [720] == false
#guard journeyCompliant [cattleStage, { exportStage with midRest := 0 }] [1440] == false

-- Annex I, Chapter VI, point 1.9: minimum criteria for long journeys.
#guard longJourneyAllowed calf departure == false
#guard longJourneyAllowed { calf with born := ⟨2026, 11, 20⟩ } departure == true
def foal (born : Date) : Animal := { species := .equine, born := born }
#guard longJourneyAllowed (foal ⟨2026, 9, 1⟩) departure == false
#guard longJourneyAllowed (foal ⟨2026, 8, 1⟩) departure == true
def weaner (grams : Nat) : Animal := { species := .porcine, born := ⟨2026, 11, 1⟩, weightGrams := grams }
#guard longJourneyAllowed (weaner 8000) departure == false
#guard longJourneyAllowed (weaner 12000) departure == true
def unbrokenHorse : Animal := { species := .equine, born := ⟨2020, 5, 1⟩, unbroken := true }
#guard longJourneyAllowed unbrokenHorse departure == false

end EuLaw.Agriculture.AnimalTransport.Tests
