import EuLawLean.Food.FeedMarketing

/-!
# Tests for Regulation (EC) No 767/2009 (placing on the market and use of feed)

Realistic cases for Arts. 2 to 6, 8 to 10, 13, 15 to 21, 23 to 26, 32 and 33 and Annexes I to
VIII. Additive maxima and analytical values are illustrative, not figures read from the
authorising acts.
-/

namespace EuLaw.Food.FeedMarketingTests

open EuLaw.Time EuLaw.Food.FeedMarketing

-- Art. 33: published 1 September 2009, in force on the twentieth day, applicable from
-- 1 September 2010; Arts. 31 and 32 apply from entry into force.
#guard entryIntoForce == ⟨2009, 9, 21⟩
#guard articleApplies 32 ⟨2009, 10, 1⟩ && !articleApplies 15 ⟨2009, 10, 1⟩
#guard articleApplies 15 ⟨2010, 9, 1⟩ && !articleApplies 15 ⟨2010, 8, 31⟩
-- Art. 24(2): the first Catalogue was due six months after entry into force.
#guard catalogueDeadline == entryIntoForce.addMonths 6

-- Art. 2(3): drinking water is outside, a water-soluble vitamin supplement inside.
#guard !inScope .water && inScope .feedForWater

-- Art. 3(2)(g) to (k): wheat bran with an enzyme is a feed material; a pig grower ration is
-- complete feed; a cattle lick with 45 % ash is mineral feed, one with 39.99 % is not.
def wheatBran : Composition := ⟨1, false, 600⟩
def pigGrower : Composition := ⟨9, true, 550⟩
def cattleLick : Composition := ⟨4, false, 4500⟩
def cattleBlock : Composition := ⟨4, false, 3999⟩
#guard classify wheatBran == .feedMaterial && classify pigGrower == .completeFeed
#guard classify cattleLick == .complementaryFeed && isMineralFeed cattleLick && !isMineralFeed cattleBlock

-- Art. 4 and Art. 6: a safe feed containing tanned leather offcuts is barred; so is a feed
-- with a direct adverse effect on welfare.
def okFeed : FeedFacts := ⟨true, false, true, true, true, []⟩
def leatherFeed : FeedFacts := { okFeed with prohibited := [.tannedHide] }
#guard mayBePlaced okFeed && !mayBePlaced leatherFeed
#guard !mayBeUsed { okFeed with directAdverseEffect := true }
-- Art. 4(2): an adulterated feed may still be "used" under Art. 4(1) but not placed.
#guard mayBeUsed { okFeed with soundGenuine := false } && !mayBePlaced { okFeed with soundGenuine := false }

-- Annex I: botanical purity 94.9 % fails, 95 % passes; 0.6 % rapeseed residue fails.
#guard !botanicalPurityOk 9490 none [] && botanicalPurityOk 9500 none [30] && !botanicalPurityOk 9600 none [60]
-- Annex I, point 3: 32 mg/kg iron at 5 % moisture is only 29.6 mg/kg at 12 %; 33 mg/kg passes.
#guard !ironOk 60 32 500 && ironOk 60 33 500 && ironOk 120 10 500
-- Annex I, point 5: 2.5 % HCl-insoluble ash in a fish feed passes only if declared.
#guard hclAshOk 250 (some .fishFeed) true && !hclAshOk 250 (some .fishFeed) false && !hclAshOk 250 none true
-- Annex I, point 6: a 14.5 % moisture pellet must state moisture, a 13 % one need not.
#guard moistureMustBeStated .other 1450 && !moistureMustBeStated .other 1300
#guard moistureMustBeStated .mineralInorganic 600 && !moistureMustBeStated .mineralOrganic 600

-- Art. 3(2)(p) with Directive 2002/32/EC: aflatoxin B1 at 25 µg/kg against a 20 µg/kg limit, on
-- the 12 % basis at 12 % moisture, makes the material contaminated.
#guard isContaminated .moisture12 25 1200 20 && !isContaminated .moisture12 18 1200 20

-- Art. 8(1): a piglet supplement with an additive whose complete-feed maximum is 150 mg/kg may
-- carry 15 000 mg/kg but not 16 000, unless it is a listed dietetic feed (Art. 8(2)).
#guard art8Compliant .complementaryFeed .other (some 150) 15000 false
#guard !art8Compliant .complementaryFeed .other (some 150) 16000 false
#guard art8Compliant .complementaryFeed .other (some 150) 16000 true
-- Art. 8(1), (2): a coccidiostat with a 125 mg/kg maximum: 625 is the ceiling, and the
-- dietetic derogation does not help.
#guard art8Compliant .feedMaterial .coccidiostat (some 125) 625 false
#guard !art8Compliant .feedMaterial .coccidiostat (some 125) 700 true
-- Art. 8(1): complete feed is outside the rule.
#guard art8Compliant .completeFeed .coccidiostat (some 125) 700 false
-- Annex II, point 4: the supplement above the complete-feed maximum needs dosage instructions.
#guard needsMaxQuantityInstructions .complementaryFeed 150 15000 && !needsMaxQuantityInstructions .completeFeed 150 140

-- Art. 9: a renal support diet for dogs is dietetic only if listed and compliant.
#guard mayBeMarketedAsDietetic true true && !mayBeMarketedAsDietetic false true
-- Art. 10(2): an applicant outside the Union cannot apply.
#guard validApplication .personInUnion true true && !validApplication .personOutside true true

-- Art. 10(4), (5) with Regulation 1182/71: a valid application received on Friday
-- 15 January 2027: EFSA to be consulted by 15 April 2027, decision by 15 July 2027.
#guard efsaRequestDeadline [] ⟨2027, 1, 15⟩ == (⟨2027, 4, 15⟩ : Date).toDays
#guard decisionDeadline [] ⟨2027, 1, 15⟩ none == (⟨2027, 7, 15⟩ : Date).toDays
-- Received on Sunday 17 January 2027: three months end on Saturday 17 April, so Monday 19 April.
#guard efsaRequestDeadline [] ⟨2027, 1, 17⟩ == (⟨2027, 4, 19⟩ : Date).toDays
-- EFSA opinion received on 1 October 2027: the decision is due by 3 April 2028 (1 April is a
-- Saturday).
#guard decisionDeadline [] ⟨2027, 1, 15⟩ (some ⟨2027, 10, 1⟩) == (⟨2028, 4, 3⟩ : Date).toDays

-- Art. 10(4): EFSA request received 1 February 2027: opinion due 1 August 2027, a Sunday, so
-- Monday 2 August; with 30 days of suspension, 3 September 2027.
#guard efsaOpinionDeadline [] ⟨2027, 2, 1⟩ 0 == (⟨2027, 8, 2⟩ : Date).toDays
#guard efsaOpinionDeadline [] ⟨2027, 2, 1⟩ 30 == (⟨2027, 9, 3⟩ : Date).toDays

-- Art. 12(2): a retailer's own brand makes the retailer responsible.
#guard responsibleForLabelling 7 (some 42) == 42 && responsibleForLabelling 7 none == 7

-- Art. 13: "supports joint health" (substantiated) is allowed; "prevents arthritis" is not;
-- "treats coccidiosis" for an authorised coccidiostat is allowed; an unsubstantiated "rich in
-- omega-3" is misleading.
def jointSupport : Claim := ⟨.optimisation, true, true⟩
def arthritisCure : Claim := ⟨.disease false false, true, true⟩
def coccidiosis : Claim := ⟨.disease true false, true, true⟩
def omega3 : Claim := ⟨.general, true, false⟩
#guard claimPermitted jointSupport && !claimPermitted arthritisCure && claimPermitted coccidiosis
#guard !claimPermitted omega3 && claimMisleading omega3
-- Art. 13(3)(b): a "renal support" claim without meeting the listed use is prohibited.
#guard !claimPermitted ⟨.particularPurpose false, true, true⟩

-- Arts. 15 and 17: a sow complete feed with listed additives, made by a contract mill.
def sowFeed : LabelCase :=
  { kind := .completeFeed, listedAdditives := true, producerIsLabeller := false }
def sowLabel : List Particular :=
  [.type_, .operatorName, .approvalNumber, .batchRef, .netQuantity, .additivesList, .species,
    .useInstructions, .producerId, .storageLife, .composition, .analyticalConstituents]
#guard labelComplete sowFeed sowLabel
#guard !labelComplete sowFeed (sowLabel.erase .producerId)
-- Art. 15(c): "if available": without an approval number the particular is not required.
#guard labelComplete { sowFeed with approvalNumberAvailable := false } (sowLabel.erase .approvalNumber)

-- Art. 16 and Art. 21(1): soya bean meal with a written waiver by the purchaser needs no batch,
-- quantity or compulsory declaration.
def soyaMeal : LabelCase := { kind := .feedMaterial, approvalNumberAvailable := false, purchaserWaiver := true }
#guard required soyaMeal == [.type_, .operatorName, .materialName]
#guard required { soyaMeal with purchaserWaiver := false } ==
  [.type_, .operatorName, .batchRef, .netQuantity, .materialName, .compulsoryDeclaration]
-- Art. 21(3): grass silage delivered by a farmer to a neighbour's holding.
#guard required { soyaMeal with purchaserWaiver := false, primaryProductionDelivery := true } ==
  [.type_, .operatorName, .materialName]
-- Art. 21(4), (5): whole grain mix; three-ingredient mix named in its description.
#guard !(required { kind := .complementaryFeed, wholeGrainMix := true }).contains .analyticalConstituents
#guard !(required { kind := .complementaryFeed, fewMaterialsDescribed := true }).contains .species

-- Arts. 18 and 19: a dietetic dog food needs "dietetic", the list particulars, the expert
-- advice and a contact number.
def renalDiet : LabelCase := { kind := .completeFeed, dietetic := true, petFood := true }
#guard [Particular.dietetic, .intendedUseParticulars, .expertAdvice, .petFoodContact].all (required renalDiet).contains
#guard !(required { renalDiet with dietetic := false }).contains .dietetic
-- Art. 20 and Annex VIII: contaminated maize for detoxification.
#guard (required { kind := .feedMaterial, nonCompliant := true }).contains .nonComplianceStatement
#guard annexVIIIStatement "aflatoxin B1" .detoxification ==
  "feed with excessive level(s) of aflatoxin B1, only to be used as feed after detoxification in approved establishments"

-- Art. 15(a): "compound feed" for rabbit food, not for dog food; a feed material is only
-- "feed material".
#guard designationAllowed .completeFeed false false true .compoundFeed
#guard !designationAllowed .completeFeed false false false .compoundFeed
#guard designationAllowed .complementaryFeed true false false .mineralFeed
#guard !designationAllowed .feedMaterial false false true .compoundFeed

-- Art. 11(3): online pet shop: batch number and best-before date at delivery, the rest before
-- the contract.
#guard distanceTiming .batchRef == .atDelivery && distanceTiming .storageLife == .atDelivery
#guard distanceTiming .composition == .beforeContract && distanceTiming .type_ == .beforeContract
-- Art. 21(2), (6), (7): outside the label; bulk sale of 15 kg; multipack of 12 cans of 400 g.
#guard mayBeOutsideLabel .batchRef && !mayBeOutsideLabel .type_
#guard pointOfSaleNotice 15000 true && !pointOfSaleNotice 25000 true
#guard petMultipackOuterOnly 4800 .composition && !petMultipackOuterOnly 12000 .composition
#guard !petMultipackOuterOnly 4800 .storageLife
#guard invoiceParticulars .feedMaterial == [.type_, .materialName, .compulsoryDeclaration]

-- Art. 17(1)(d): liquid whey "use before" a day; dry pellets "best before" a month.
#guard storageLife true ⟨2027, 3, 5⟩ == .useBefore ⟨2027, 3, 5⟩
#guard storageLife false ⟨2027, 3, 5⟩ == .bestBefore 2027 3
-- Annex II, point 2: DD/MM/YY.
#guard fmtDate ⟨2027, 3, 5⟩ == "05/03/27"
-- Art. 17(1)(e), (2)(a), (b), (c).
#guard descending [4500, 2000, 2000, 900] && !descending [2000, 4500]
#guard emphasisOk true true && !emphasisOk true false && emphasisOk false false
#guard withinFormulationRange 2000 2300 && !withinFormulationRange 2000 2301 && withinFormulationRange 2000 1700
#guard quantitativeInfoOwed .foodProducing false && !quantitativeInfoOwed .pet false
#guard categoryNamesAllowed .pet && !categoryNamesAllowed .furAnimal

-- Annex V: wheat bran (15.5 % protein, 4 % fat, 23 % starch) and fish meal (65 % protein, 9 %
-- fat, 8 % moisture).
#guard annexV .cerealProducts { crudeProtein := 1550, crudeFat := 400, starch := 2300 } ==
  [.starch, .crudeProtein, .crudeFibre]
#guard annexV .fish { crudeProtein := 6500, crudeFat := 900, moisture := 800 } == [.crudeProtein, .crudeFat]
#guard annexV .cerealGrains {} == [] && annexV .minerals {} == [.calcium, .sodium, .phosphorus, .otherMinerals]

-- Annexes VI and VII, Chapter II: pig complete feed; dairy complementary feed with 0.9 % Ca,
-- 0.5 % P, 0.3 % Mg; complete cat food; mineral feed for horses.
#guard (constituentsFoodProducing .complete .pig 0 0 0).length == 9
#guard constituentsFoodProducing .otherComplementary .ruminant 90 50 30 ==
  [.crudeProtein, .crudeFibre, .crudeFat, .crudeAsh, .sodium]
#guard constituentsFoodProducing .otherComplementary .ruminant 600 250 60 ==
  [.crudeProtein, .crudeFibre, .crudeFat, .crudeAsh, .calcium, .sodium, .phosphorus, .magnesium]
#guard constituentsFoodProducing .mineral .ruminant 0 0 0 == [.calcium, .sodium, .phosphorus, .magnesium]
#guard constituentsNonFood .complete .cat == [.crudeProtein, .crudeFibre, .crudeFat, .crudeAsh]
#guard constituentsNonFood .complete .otherSpecies == [] && constituentsNonFood .mineral .otherSpecies == [.calcium, .sodium, .phosphorus]

-- Art. 23: a 50 kg scoop from a sealed bag may be sold loose, 50.001 kg may not.
#guard mayBeUnsealed (.fromSealed 50000) && !mayBeUnsealed (.fromSealed 50001)
#guard mayBeUnsealed .blocksOrLicks && !mayBeUnsealed .otherCompound

-- Arts. 24 to 26.
#guard catalogueNameOk true true true && !catalogueNameOk true true false && catalogueNameOk false true false
#guard mustNotifyRegister false true && !mustNotifyRegister true true
#guard codeIndicationOk false false && !codeIndicationOk true false
#guard procedureFor .catalogueMoisture == .scrutiny && procedureFor .catalogueOther == .advisory
#guard publicationSeries .code == .C && publicationSeries .catalogueOther == .L
#guard measureAdoptable true true true true true && !measureAdoptable true false true true true

-- Annex IV, Part A: compound feed with 18 % crude protein: 2.25 points either way.
#guard withinTolerance .crudeProtein .foodProducing 1800 1575 && !withinTolerance .crudeProtein .foodProducing 1800 1574
#guard withinTolerance .crudeProtein .foodProducing 1800 2025 && !withinTolerance .crudeProtein .foodProducing 1800 2026
-- Dog food with 10 % protein: 2 points (non-food row), against 1.25 points for food-producing.
#guard withinTolerance .crudeProtein .nonFood 1000 800 && !withinTolerance .crudeProtein .foodProducing 1000 800
-- Moisture: no lower limit; 1 point above at 12 %, 8 % above at 14 %.
#guard withinTolerance .moisture .foodProducing 1200 500
#guard withinTolerance .moisture .foodProducing 1200 1300 && !withinTolerance .moisture .foodProducing 1200 1301
#guard withinTolerance .moisture .foodProducing 1400 1512 && !withinTolerance .moisture .foodProducing 1400 1513
-- Calcium at 0.8 %: 0.3 below, 0.6 above.
#guard withinTolerance .calcium .foodProducing 80 50 && !withinTolerance .calcium .foodProducing 80 49
#guard withinTolerance .calcium .foodProducing 80 140 && !withinTolerance .calcium .foodProducing 80 141
-- Energy value 13.00 MJ/kg: 5 % below.
#guard (valueTolerance .energy .below).allows 1300 65 && !(valueTolerance .energy .below).allows 1300 66

-- Annex IV, Part B: vitamin A declared at 10 000 IU/kg (10 units): 20 % below, 60 % above.
#guard additiveCompliant ⟨10000, 8000, none, none, false⟩ && !additiveCompliant ⟨10000, 7999, none, none, false⟩
#guard additiveCompliant ⟨10000, 16000, none, none, false⟩ && !additiveCompliant ⟨10000, 16001, none, none, false⟩
-- ...but never above an authorised maximum of 13.5 units.
#guard !additiveCompliant ⟨10000, 14000, none, some 13500, false⟩
-- 600 units: 100 units; 0.7 units: 0.2 units; 0.3 units: 40 %.
#guard additiveCompliant ⟨600000, 500000, none, none, false⟩ && !additiveCompliant ⟨600000, 499999, none, none, false⟩
#guard additiveCompliant ⟨700, 500, none, none, false⟩ && !additiveCompliant ⟨700, 499, none, none, false⟩
#guard additiveCompliant ⟨300, 180, none, none, false⟩ && !additiveCompliant ⟨300, 179, none, none, false⟩
-- A probiotic at 1 unit (10^9 CFU) with a maximum of 2 units: the maximum is the upper value.
#guard additiveCompliant ⟨1000, 2000, none, some 2000, true⟩ && !additiveCompliant ⟨1000, 2000, none, some 2000, false⟩
-- Point 2: within tolerance but below the authorised minimum.
#guard !additiveCompliant ⟨1100, 950, some 1000, none, false⟩ && additiveCompliant ⟨1100, 950, none, none, false⟩

-- Art. 32.
#guard oldStockMayStay true ⟨2010, 8, 31⟩ && !oldStockMayStay true ⟨2010, 9, 1⟩
#guard pendingDieteticMayStay ⟨2009, 5, 1⟩ ⟨2010, 6, 1⟩ false && !pendingDieteticMayStay ⟨2009, 5, 1⟩ ⟨2010, 9, 2⟩ false
#guard impurityDerogation ⟨2012, 8, 31⟩ false true && !impurityDerogation ⟨2012, 9, 1⟩ false true

end EuLaw.Food.FeedMarketingTests
