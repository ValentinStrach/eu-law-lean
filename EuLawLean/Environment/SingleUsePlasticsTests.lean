import EuLawLean.Environment.SingleUsePlastics

/-! Tests for Directive (EU) 2019/904 (single-use plastics), consolidated 02019L0904-20260812,
with the later amendments of Regulation (EU) 2025/40, Art. 67. -/

namespace EuLaw.Environment.SingleUsePlastics

open EuLaw.Time

-- Fixtures (the Art. 6(4) publication date is hypothetical).
def plasticCutlery : Product := { category := .cutlery }
def bambooCutlery : Product := { category := .cutlery, madeOfPlastic := false }
def reusableCutlery : Product := { category := .cutlery, reusable := true }
def plasticStraw : Product := { category := .straw }
def medicalStraw : Product := { category := .straw, medicalDevice := true }
def balloonStick : Product := { category := .balloonStick }
def proBalloonStick : Product := { category := .balloonStick, professionalOnly := true }
def epsKebabBox : Product :=
  { category := .foodContainer, polystyrene := .expanded, immediateConsumption := true,
    consumedFromReceptacle := true, readyToEat := true, litterProne := true }
def xpsKebabBox : Product := { epsKebabBox with polystyrene := .extruded }
def ppSaladBox : Product :=
  { category := .foodContainer, immediateConsumption := true, consumedFromReceptacle := true,
    readyToEat := true, litterProne := true }
def epsCup : Product := { category := .cup, polystyrene := .expanded }
def oxoBag : Product := { category := .other, reusable := true, oxoDegradable := true }
def packingChips : Product := { category := .protectiveChips }
def petBottle : Product :=
  { category := .beverageBottle, capacityMl := 500, cap := .plastic, pet := true }
def tetheredBottle : Product := { petBottle with capsAttached := true }
def fiveLitreBottle : Product := { petBottle with capacityMl := 5000 }
def glassBottlePlasticCap : Product :=
  { category := .beverageBottle, capacityMl := 750, glassOrMetal := true, cap := .plastic }
def medicalNutritionBottle : Product := { petBottle with specialMedicalFood := true }
def cartonWithCap : Product :=
  { category := .otherBeverageContainer, capacityMl := 1000, cap := .plastic }
def beerBottleCrownCap : Product :=
  { category := .beverageBottle, capacityMl := 330, glassOrMetal := true,
    cap := .metalWithPlasticSeal }
def wetWipes : Product := { category := .wetWipe }
def coffeeCup : Product := { category := .cup }
def cigaretteFilter : Product := { category := .tobaccoFilter }
def partyBalloon : Product := { category := .balloon }
def crispPacket : Product :=
  { category := .packetOrWrapper, immediateConsumption := true, consumedFromReceptacle := true,
    readyToEat := true }
def tampons : Product := { category := .sanitaryItem }
def plasticNet : Product := { category := .fishingGear }
def onlineSeller : Operator :=
  { establishedInMarketState := false, professional := true, placesOnMarket := false,
    distanceSalesToUsers := true, fishingActivities := false }
def trawlerOwner : Operator :=
  { establishedInMarketState := true, professional := true, placesOnMarket := true,
    distanceSalesToUsers := false, fishingActivities := true }

def hypotheticalPresumption : Bool :=
  presumedConforming (some ⟨2024, 1, 1⟩) true ⟨2024, 7, 3⟩

-- Art. 18 and Art. 17(1): dates.
#guard entryIntoForce == ⟨2019, 7, 2⟩
#guard ppwrInForce == ⟨2025, 2, 11⟩
#guard CommissionTask.evaluation.deadline == ⟨2027, 7, 3⟩

-- Art. 5 and Part B: the ban applies from 3 July 2021.
#guard placingProhibited ⟨2021, 7, 3⟩ plasticCutlery
#guard !placingProhibited ⟨2021, 7, 2⟩ plasticCutlery
-- Art. 3(6): cutlery first made available on 2 July 2021 may still be supplied afterwards.
#guard mayPlaceOnMarket ⟨2021, 7, 2⟩ plasticCutlery false
-- Not plastic, or re-usable: not caught.
#guard !placingProhibited ⟨2022, 1, 1⟩ bambooCutlery
#guard !placingProhibited ⟨2022, 1, 1⟩ reusableCutlery
-- Part B (4) and (6) exceptions.
#guard placingProhibited ⟨2022, 1, 1⟩ plasticStraw
#guard !placingProhibited ⟨2022, 1, 1⟩ medicalStraw
#guard placingProhibited ⟨2022, 1, 1⟩ balloonStick
#guard !placingProhibited ⟨2022, 1, 1⟩ proBalloonStick
-- Part B (7) and (9): EPS food containers and cups; a polypropylene salad box is only in Part A.
#guard placingProhibited ⟨2022, 1, 1⟩ epsKebabBox
#guard placingProhibited ⟨2022, 1, 1⟩ epsCup
#guard !placingProhibited ⟨2022, 1, 1⟩ ppSaladBox
#guard partA ppSaladBox
-- Oxo-degradable: banned even when re-usable.
#guard placingProhibited ⟨2022, 1, 1⟩ oxoBag
-- Regulation 2025/40, Art. 67(5): XPS and packing chips from 12 February 2029.
#guard !placingProhibited ⟨2029, 2, 11⟩ xpsKebabBox
#guard placingProhibited ⟨2029, 2, 12⟩ xpsKebabBox
#guard !placingProhibited ⟨2029, 2, 11⟩ packingChips
#guard placingProhibited ⟨2029, 2, 12⟩ packingChips

-- Art. 6(1) to (4): tethered caps from 3 July 2024.
#guard !tetheringRequired ⟨2024, 7, 2⟩ petBottle
#guard tetheringRequired ⟨2024, 7, 3⟩ petBottle
#guard !mayPlaceOnMarket ⟨2024, 7, 3⟩ petBottle false
#guard mayPlaceOnMarket ⟨2024, 7, 3⟩ tetheredBottle false
-- Art. 6(4), with a hypothetical publication date of the references.
#guard mayPlaceOnMarket ⟨2024, 7, 3⟩ petBottle hypotheticalPresumption
#guard !presumedConforming none true ⟨2024, 7, 3⟩
-- Part C exclusions and Art. 6(2).
#guard !tetheringRequired ⟨2025, 1, 1⟩ fiveLitreBottle
#guard !tetheringRequired ⟨2025, 1, 1⟩ glassBottlePlasticCap
#guard !tetheringRequired ⟨2025, 1, 1⟩ medicalNutritionBottle
#guard !tetheringRequired ⟨2025, 1, 1⟩ beerBottleCrownCap
#guard tetheringRequired ⟨2025, 1, 1⟩ cartonWithCap

-- Annex Parts C to G.
#guard partF petBottle
#guard partC cartonWithCap
#guard !partF cartonWithCap
-- Part E I (3) has no exception for food for special medical purposes; Parts C and F do.
#guard partE medicalNutritionBottle == some .I
#guard !partF medicalNutritionBottle
#guard partE glassBottlePlasticCap == none
#guard partE crispPacket == some .I
#guard partE wetWipes == some .II
#guard partE partyBalloon == some .II
#guard partE cigaretteFilter == some .III
#guard partD coffeeCup == some .cups
#guard partD tampons == some .hygiene
#guard partD plasticCutlery == none
#guard partG tampons
#guard !partG plasticCutlery

-- Art. 2(1): scope.
#guard inScope ⟨2022, 1, 1⟩ plasticNet
#guard inScope ⟨2022, 1, 1⟩ oxoBag
#guard !inScope ⟨2022, 1, 1⟩ bambooCutlery

-- Art. 3(11): producers.
#guard isProducer onlineSeller
#guard !isProducer trawlerOwner

-- Art. 4(1) and Art. 2(3).
#guard consumptionReduced 1000 900
#guard !consumptionReduced 1000 1000
#guard art4Governing ⟨2026, 8, 12⟩ true true == .packagingRegulation
#guard art4Governing ⟨2026, 8, 11⟩ true true == .directive
#guard art4Governing ⟨2027, 1, 1⟩ true false == .directive

-- Art. 6(5): recycled content (masses in tonnes).
#guard petTargetBp 2024 == 0 && petTargetBp 2025 == 2500
#guard allBottlesTargetBp 2029 == 0 && allBottlesTargetBp 2030 == 3000
#guard recycledContentMet none 2025 26 100 0 120
#guard !recycledContentMet none 2025 24 100 0 120
-- 2030 without the Regulation 2025/40 implementing act: 35 of 120 t is 29.2 %, 36 t is 30 %.
#guard !recycledContentMet none 2030 30 100 35 120
#guard recycledContentMet none 2030 30 100 36 120
-- Regulation 2025/40, Art. 67(2): deletion date and its effect.
#guard deletionDate ⟨2026, 6, 1⟩ == ⟨2030, 1, 1⟩
#guard deletionDate ⟨2028, 3, 1⟩ == ⟨2031, 3, 1⟩
#guard recycledContentMet (some ⟨2026, 6, 1⟩) 2030 0 100 0 120
#guard !recycledContentMet (some ⟨2026, 6, 1⟩) 2029 0 100 0 120

-- Art. 9(1): separate collection.
#guard collectionTargetBp 2024 == 0
#guard collectionTargetBp 2025 == 7700
#guard collectionTargetBp 2028 == 7700
#guard collectionTargetBp 2029 == 9000
#guard collectionMet 2025 77 100
#guard !collectionMet 2025 76 100
#guard !collectionMet 2029 89 100
#guard collectionMet 2030 900 1000

-- Art. 7: marking.
#guard markingRequired ⟨2021, 7, 3⟩ wetWipes
#guard !markingRequired ⟨2021, 7, 2⟩ wetWipes
#guard !markingRequired ⟨2022, 1, 1⟩ plasticCutlery
#guard markingPlacement .wetWipes 999 == .notRequired
#guard markingPlacement .wetWipes 1000 == .salesAndGroupedPackaging
#guard markingPlacement .cups 10 == .product
#guard (Marking.mk true true true true true).compliant
#guard !(Marking.mk true false true true true).compliant

-- Art. 8 and Art. 17(1): extended producer responsibility.
#guard eprRequired wetWipes
#guard eprRequired plasticNet
#guard !eprRequired plasticCutlery
#guard eprDeadline none false == ⟨2024, 12, 31⟩
#guard eprDeadline (some ⟨2010, 1, 1⟩) false == ⟨2023, 1, 5⟩
#guard eprDeadline (some ⟨2018, 7, 4⟩) false == ⟨2024, 12, 31⟩
#guard eprDeadline none true == ⟨2023, 1, 5⟩
#guard coverableCost .cleanup 500 400 false == 0
#guard coverableCost .cleanup 500 400 true == 400
#guard coverableCost .awareness 300 400 false == 300
#guard representativeRequired "FR" "DE" true
#guard !representativeRequired "FR" "FR" true
#guard mustSetGearCollectionRate true

-- Art. 10: awareness topics.
#guard awarenessTopics plasticNet == [.alternatives, .litterImpact]
#guard (awarenessTopics wetWipes).length == 3
#guard awarenessTopics plasticCutlery == []

-- Art. 13: reporting. 30 June 2024 is a Sunday, so the 2022 report is due on 1 July 2024.
#guard reportingDeadline [] 2022 == ⟨2024, 7, 1⟩
#guard reportingDeadline [] 2023 == ⟨2025, 6, 30⟩
#guard reportDue none .e 2023 && !reportDue none .e 2022
#guard reportDue none .a 2022
#guard !reportDue (some ⟨2026, 6, 1⟩) .e 2030
#guard reportDue (some ⟨2026, 6, 1⟩) .c 2030

-- Art. 17(3): agreements.
#guard agreementAllowed .art8_1 true false
#guard !agreementAllowed .art8_1 true true
#guard !agreementAllowed .art4_1 false false
#guard (Agreement.mk true true true true true true).valid

end EuLaw.Environment.SingleUsePlastics
