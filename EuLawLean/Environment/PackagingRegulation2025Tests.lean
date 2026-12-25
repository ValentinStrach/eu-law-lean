import EuLawLean.Environment.PackagingRegulation2025

/-! Tests for Regulation (EU) 2025/40 on packaging and packaging waste (original OJ text,
32025R0040), stated as it applies on 25 December 2026. -/

namespace EuLaw.Environment.PackagingRegulation2025Tests

open EuLaw.Time
open EuLaw.Environment.PackagingRegulation2025

-- Art. 71: dates.
#guard entryIntoForce == ⟨2025, 2, 11⟩
#guard decide (applicationDate ≤ modelDate)
#guard decide (modelDate < art67_5From)

-- Commission acts: none assumed; a hypothetical set adopted in 2028.
/-- No Commission act in force (the assumption for 25 December 2026). -/
def noActs : CommissionActs := {}
/-- Hypothetical Commission acts entering into force in 2026, 2028 and 2030. -/
def acts2028 : CommissionActs :=
  { art6_4 := some ⟨2028, 3, 1⟩, art6_5 := some ⟨2030, 6, 1⟩,
    art7_8 := some ⟨2028, 6, 1⟩, art12_6 := some ⟨2026, 9, 1⟩,
    art24_2 := some ⟨2028, 1, 15⟩ }

-- Arts. 6(3), 7(1), 24(1): "whichever is the latest" with a late act moves the start.
#guard gradesABCFrom acts2028 == some ⟨2030, 3, 1⟩
#guard recycledContent2030From acts2028 == some ⟨2031, 6, 1⟩
#guard emptySpaceFrom acts2028 == some ⟨2031, 1, 15⟩
#guard recycledAtScaleFrom acts2028 == some ⟨2035, 6, 1⟩
#guard feeModulationFrom acts2028 == some ⟨2031, 12, 1⟩
-- Without the acts, these obligations have not started.
#guard gradesABCFrom noActs == none
-- With an act in force early, the fixed date governs.
#guard gradesABCFrom { art6_4 := some ⟨2027, 6, 1⟩ } == some ⟨2030, 1, 1⟩

-- Art. 3(1), points (56) to (59): a 12 micron fruit bag, a 30 micron shopping bag, a 60 micron
-- bag, a 120 micron reusable bag.
#guard isVeryLightweightBag 12 && isLightweightBag 12
#guard isLightweightBag 30 && !isVeryLightweightBag 30
#guard isThickBag 60
#guard isVeryThickBag 120 && !isThickBag 120

-- Art. 3(1), point (39): 52 % of PET trays recycled is not at scale; 31 % of wooden crates is.
#guard !recycledAtScale .other 52 100
#guard recycledAtScale .wood 31 100

-- Art. 3(1), point (13): a micro-enterprise bakery ordering branded boxes from a local supplier.
#guard manufacturer ⟨true, true, true⟩ == .supplier
#guard manufacturer ⟨true, false, true⟩ == .brandOwner
#guard manufacturer ⟨false, false, false⟩ == .maker

-- Art. 15(3): retention of documentation for packaging placed on 1 September 2026.
#guard retentionUntil .singleUse ⟨2026, 9, 1⟩ == ⟨2031, 9, 1⟩
#guard retentionUntil .reusable ⟨2026, 9, 1⟩ == ⟨2036, 9, 1⟩

-- Art. 5(4) and (5): a paper burger wrapper with 30 ppb PFOA, placed in December 2026.
/-- Art. 5: a paper burger wrapper with 30 ppb of one PFAS. -/
def wrapper : SubstanceFacts :=
  { heavyMetalsMgKg := 20, foodContact := true, maxTargetedPfasPpb := 30,
    sumTargetedPfasPpb := 60, totalPfasPpb := 2000, totalFluorineMgKg := 10 }
#guard !substancesCompliant modelDate wrapper
-- The same wrapper placed before 12 August 2026 was not caught by Art. 5(5).
#guard pfasCompliant ⟨2026, 8, 11⟩ wrapper
-- A cardboard shipping box with the same PFAS: not food contact.
#guard substancesCompliant modelDate { wrapper with foodContact := false }
-- A food tray with 60 ppm total PFAS (polymeric fluoropolymer coating).
/-- Art. 5(5)(c): a food tray with 60 ppm total PFAS and 60 mg/kg fluorine. -/
def coatedTray : SubstanceFacts :=
  { heavyMetalsMgKg := 0, foodContact := true, totalPfasPpb := 60000, totalFluorineMgKg := 60 }
#guard !pfasCompliant modelDate coatedTray
#guard fluorineProofOnRequest { heavyMetalsMgKg := 0, totalFluorineMgKg := 60 }
-- A glass bottle with 150 mg/kg heavy metals: non-compliant, unless Decision 2001/171/EC applies.
#guard !heavyMetalsCompliant { heavyMetalsMgKg := 150 }
#guard heavyMetalsCompliant { heavyMetalsMgKg := 150, decisionDerogation := true }
#guard heavyMetalsCompliant { heavyMetalsMgKg := 100 }

-- Annex II, Table 3: grades.
#guard grade 9600 == some .a
#guard grade 8500 == some .b
#guard grade 7000 == some .c
#guard grade 6999 == none
-- Art. 6(3): a multilayer pouch at 60 % in 2031 (acts of 2028) is barred; in 2026 it is not.
#guard !gradeCompliant acts2028 ⟨2031, 1, 1⟩ { dfrBp := 6000 }
#guard gradeCompliant acts2028 modelDate { dfrBp := 6000 }
-- Art. 6(11)(f): packaging for dangerous goods is outside Art. 6.
#guard gradeCompliant acts2028 ⟨2039, 1, 1⟩ { dfrBp := 6000, exception := some .dangerousGoods }
-- Art. 6(10): innovative packaging placed in 2031 may be made available until end 2036.
#guard innovativeUntil 2031 == ⟨2036, 12, 31⟩
#guard gradeCompliant acts2028 ⟨2036, 12, 31⟩ { dfrBp := 5000, innovativeYear := some 2031 }
#guard !gradeCompliant acts2028 ⟨2037, 1, 1⟩ { dfrBp := 5000, innovativeYear := some 2031 }

-- Art. 7: a PET salad tray (contact-sensitive), 20 g plastic with 7 g recycled PET.
/-- Art. 7(1)(a): a contact-sensitive PET tray, 7 g recycled out of 20 g. -/
def tray : PlasticPartFacts :=
  { type := .contactPET, recycledMass := 7, plasticMass := 20, unitMass := 20 }
-- 35 % is enough for 30 % from mid-2031, not for 50 % from 2040.
#guard recycledContentCompliant acts2028 ⟨2031, 7, 1⟩ tray
#guard !recycledContentCompliant acts2028 ⟨2040, 1, 1⟩ tray
-- No target on the model date.
#guard recycledContentTargetBp acts2028 modelDate .otherPlastic == 0
#guard recycledContentTargetBp acts2028 ⟨2032, 1, 1⟩ .otherPlastic == 3500
#guard recycledContentTargetBp acts2028 ⟨2040, 1, 1⟩ .beverageBottle == 6500
-- Art. 7(5)(b): a 2 g plastic cap on a 100 g glass jar is below 5 %.
#guard smallPart { type := .contactOther, recycledMass := 0, plasticMass := 2, unitMass := 100 }

-- Art. 24: an e-commerce box of 10 litres containing a 4 litre product box (60 % empty).
/-- Art. 24: a 10 litre e-commerce box holding a 4 litre sales box. -/
def parcel : EmptySpaceFacts := { format := .eCommerce, totalVolume := 10000, salesVolume := 4000 }
#guard emptySpaceCompliant acts2028 modelDate parcel
#guard !emptySpaceCompliant acts2028 ⟨2031, 2, 1⟩ parcel
-- Exactly 50 % empty space is allowed.
#guard emptySpaceCompliant acts2028 ⟨2031, 2, 1⟩ { parcel with salesVolume := 5000 }
-- Art. 24(5): the product's own sales box shipped as e-commerce packaging.
#guard emptySpaceCompliant acts2028 ⟨2031, 2, 1⟩ { parcel with exempt := true }

-- Annex V and Art. 25.
-- Shrink wrap on a six-pack of cans sold as a convenience multipack.
#guard annexVPoint (.groupedAtSale true true false) == some 1
-- A 1 kg plastic net of oranges; a 2 kg bag of potatoes is not caught.
#guard annexVPoint (.freshProduce true 1000 false) == some 2
#guard annexVPoint (.freshProduce true 2000 false) == none
-- Ketchup sachets with a take-away meal stay allowed; in a hospital also.
#guard annexVPoint (.horecaPortions true true false) == none
#guard annexVPoint (.horecaPortions true false true) == none
#guard annexVPoint (.horecaPortions true false false) == some 4
-- Hotel mini shampoo bottles.
#guard art25Prohibits ⟨2030, 1, 1⟩ (.accommodation true true)
#guard !art25Prohibits modelDate (.accommodation true true)
-- Plastic cups for drinks consumed in a cafe; micro-enterprise derogation by a Member State.
#guard art25Prohibits ⟨2030, 6, 1⟩ (.horecaOnPremises true false)
#guard !art25Prohibits ⟨2030, 6, 1⟩ (.horecaOnPremises true false) true
-- A 10 micron bag for loose apples (food waste prevention).
#guard !art25Prohibits ⟨2030, 6, 1⟩ (.carrierBag 10 true)
#guard art25Prohibits ⟨2030, 6, 1⟩ (.carrierBag 10 false)
-- Art. 70(4) and Art. 25(2): national measures.
#guard nationalRestrictionMaintainable modelDate 3
#guard !nationalRestrictionMaintainable ⟨2030, 1, 1⟩ 2
#guard otherMaterialRestrictionMaintainable ⟨2022, 1, 1⟩

-- Art. 29: a brewer delivering in its own Member State to retailers on 9 000 pallets, 5 000
-- reusable: the domestic flow requires 100 %.
/-- Art. 29(3): pallets for domestic deliveries, 5 000 reusable out of 9 000. -/
def brewer : ReuseFacts :=
  { target := .transport, flow := .sameMemberState, reusable := 5000, total := 9000 }
#guard !reuseCompliant 2030 brewer
#guard reuseCompliant 2030 { target := .transport, reusable := 4000, total := 9000 }
#guard reuseCompliant 2029 { brewer with reusable := 0 }
-- Cardboard boxes are excluded (Art. 29(4)(d)).
#guard reuseCompliant 2030 { brewer with art29_4Exclusion := true, reusable := 0 }
-- Beverages: a supermarket with 8 % reusable; a kiosk of 80 m2; spirits.
#guard !reuseCompliant 2030 { target := .beverages, reusable := 8, total := 100 }
#guard reuseCompliant 2030 { target := .beverages, salesAreaM2 := 80, reusable := 0, total := 100 }
/-- Art. 29(7)(e): spirit drinks, outside the beverage re-use target. -/
def spirits : ReuseFacts :=
  { target := .beverages, excludedBeverage := true, reusable := 0, total := 100 }
#guard reuseCompliant 2030 spirits
-- A micro-enterprise with 900 kg of packaging.
/-- Art. 29(13): a micro-enterprise with 900 kg of packaging in the year. -/
def microShop : ReuseFacts :=
  { target := .groupedBoxes, micro := true, packagingKg := 900, reusable := 0, total := 50 }
#guard reuseCompliant 2031 microShop
#guard requiredReuseBp 2045 .transport == 4000

-- Arts. 28(5), 32, 33.
#guard !refillAimApplies ⟨2030, 1, 1⟩ 400
#guard refillAimApplies ⟨2030, 1, 1⟩ 401
#guard !byoContainerApplies modelDate
#guard byoContainerApplies ⟨2027, 2, 12⟩
#guard !reuseOfferApplies ⟨2028, 3, 1⟩ true
#guard reuseOfferApplies ⟨2028, 3, 1⟩ false

-- Art. 34: 6 million inhabitants and 250 million lightweight bags in 2026 (about 42 each).
#guard !bagTargetMet 2026 250000000 6000000
#guard bagTargetMet 2026 230000000 6000000

-- Art. 43: 2018 baseline of 180 kg per capita; 170 kg in 2030 meets 5 %, not 10 % in 2035.
#guard preventionTargetMet 2030 180 170
#guard !preventionTargetMet 2035 180 170
#guard preventionReductionBp 2040 == 1500

-- Art. 50: deposit and return systems.
#guard depositRequired ⟨.metal, 330, false⟩
#guard !depositRequired ⟨.otherMaterial, 750, false⟩
#guard depositRequired ⟨.metal, 50, false⟩
#guard !depositRequired ⟨.metal, 50, false⟩ true
#guard !collectionTargetMet 2029 85 100
#guard collectionTargetMet 2028 85 100
#guard horecaDepositExempt true true true && !horecaDepositExempt true false true
-- Art. 50(5): 82 % in 2026 and notification in December 2027; too late in February 2028.
#guard memberStateDrsExemption 8200 (some ⟨2027, 12, 15⟩)
#guard !memberStateDrsExemption 8200 (some ⟨2028, 2, 1⟩)
#guard !memberStateDrsExemption 7900 (some ⟨2027, 12, 15⟩)
-- Art. 50(7): rates 2029 to 2032 of 91, 88, 87, 89 %: three consecutive years below 90 %.
#guard threeConsecutiveBelow [9100, 8800, 8700, 8900]
#guard !threeConsecutiveBelow [8800, 9100, 8700, 8900]
#guard drsDueAfterLoss 2033 == ⟨2035, 1, 1⟩
-- Art. 50(11): a system set up in 2027; an older system reaching 90 %; one missing it.
#guard annexXFrom ⟨2027, 1, 1⟩ false == some ⟨2029, 1, 1⟩
#guard annexXFrom ⟨2016, 1, 1⟩ true == none
#guard annexXFrom ⟨2016, 1, 1⟩ false == some ⟨2035, 1, 1⟩

-- Art. 52.
#guard overallTargetBp false == 6500 && overallTargetBp true == 7000
#guard materialTargetBp true .paper == 8500
-- Postponement of the 2030 plastic and wood targets by 10 and 5 points, notified in 2028.
#guard postponementValid ⟨true, [(.plastic, 1000), (.wood, 0)], ⟨2028, 10, 1⟩⟩
-- Wood at 30 % cannot be lowered at all; three targets are too many; notified too late.
#guard !postponementValid ⟨true, [(.wood, 100)], ⟨2028, 10, 1⟩⟩
#guard !postponementValid ⟨true, [(.plastic, 500), (.ferrous, 500), (.aluminium, 500)],
  ⟨2028, 10, 1⟩⟩
#guard !postponementValid ⟨true, [(.plastic, 1000)], ⟨2029, 1, 1⟩⟩

-- Art. 68.
#guard decide (modelDate < penaltiesDeadline)
#guard finesRequired 25 && !finesRequired 34

-- Art. 70: the transition from Directive 94/62/EC.
#guard oldApplies noActs ⟨2026, 8, 11⟩ .other
#guard !oldApplies noActs modelDate .other
#guard oldApplies noActs ⟨2029, 12, 31⟩ .art9Minimisation
#guard !oldApplies noActs ⟨2030, 1, 1⟩ .art9Minimisation
#guard !oldApplies noActs ⟨2029, 1, 1⟩ .reporting
#guard oldApplies noActs ⟨2029, 1, 1⟩ .dataTransmission
-- Art. 70(1)(a): marking rules end 30 months after an Art. 12(6) act of 1 September 2026.
#guard oldApplies acts2028 ⟨2029, 2, 28⟩ .art8_2
#guard !oldApplies acts2028 ⟨2029, 3, 1⟩ .art8_2
#guard oldApplies noActs ⟨2035, 1, 1⟩ .art8_2

-- Obligations applying on the model date.
#guard Obligation.appliesOn acts2028 modelDate .pfas
#guard !Obligation.appliesOn acts2028 modelDate .annexV
#guard Obligation.appliesOn acts2028 ⟨2029, 1, 1⟩ .depositReturn
#guard Obligation.appliesOn acts2028 ⟨2029, 1, 1⟩ .materialLabel

end EuLaw.Environment.PackagingRegulation2025Tests
