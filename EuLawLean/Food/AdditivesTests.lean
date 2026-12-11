import EuLawLean.Food.Additives

/-!
# Tests for Regulation (EC) No 1333/2008 (food additives)

Realistic cases for Arts. 2, 3, 6 to 9, 11, 15, 16, 18, 22 to 24, 31, 32 and 35 and Annexes I,
II (Part A points 5 and 8, Part E sample) and V.
-/

namespace EuLaw.Food.AdditivesTests

open EuLaw.Time EuLaw.Food.Additives

-- Art. 2(2): ascorbic acid added as a nutrient is outside the scope; used as antioxidant, inside.
#guard !inScope (some .nutrient) false
#guard inScope (some .nutrient) true
#guard inScope none false

-- Art. 3(2)(a): sodium benzoate in a soft drink is a food additive.
def benzoate : Substance :=
  { normallyConsumedAsFood := false, characteristicIngredient := false,
    technologicalPurpose := true, becomesComponent := true }
#guard isFoodAdditive benzoate
-- Art. 3(2)(a)(vi): physically modified starch is not a food additive.
def physStarch : Substance := { benzoate with exclusion := some .dextrinOrStarch }
#guard !isFoodAdditive physStarch
-- Art. 3(2)(a)(xi): inulin is not.
#guard !isFoodAdditive { benzoate with exclusion := some .inulin }
-- Art. 3(2)(a)(ix): monosodium glutamate (glutamic acid salt, flavour enhancer) is an additive.
#guard isFoodAdditive { benzoate with exclusion := some (.aminoAcid .glutamicAcid true) }
-- Art. 3(2)(a)(ix): lysine added without a technological function is not.
#guard !isFoodAdditive { benzoate with exclusion := some (.aminoAcid .other false) }
-- Art. 3(2)(a): sugar used as a food is not an additive.
#guard !isFoodAdditive { benzoate with normallyConsumedAsFood := true }

-- Art. 3(2)(b): an anti-foaming agent removed during processing, harmless residues.
def antifoam : ProcessingUse :=
  { notConsumedAsFood := true, usedInProcessing := true, residuesUnavoidable := true,
    residueHealthRisk := false, technologicalEffectInFinal := false }
#guard isProcessingAid antifoam
#guard !isProcessingAid { antifoam with technologicalEffectInFinal := true }
#guard !isProcessingAid { antifoam with residueHealthRisk := true }

-- Art. 3(2)(d): peeled, cut and chilled carrots are unprocessed; cooked carrots are not.
#guard isUnprocessed [.peeling, .cutting, .chilling, .packing]
#guard !isUnprocessed [.peeling, .substantial]
#guard isUnprocessed []

-- Art. 3(2)(e), (f): no added sugars; energy-reduced at 30 %.
#guard noAddedSugars false false
#guard !noAddedSugars false true
#guard energyReduced 42 29
#guard !energyReduced 42 30
#guard energyReduced 100 70

-- Annex I and Art. 9(1): E 330 citric acid, principal class acid, also acidity regulator.
def citricAcid : ListedAdditive :=
  { eNumber := "E 330", name := "Citric acid", principal := .acid,
    functions := [.acidityRegulator, .sequestrant] }
#guard citricAcid.mayExert .acid
#guard citricAcid.mayExert .sequestrant
#guard !citricAcid.mayExert .sweetener
#guard annexI.length == 27

-- Arts. 6 to 8 and 10(1).
#guard eligible sampleSweetener .annexII
#guard !eligible { sampleSweetener with sweetenerPurposes := [] } .annexII
#guard !eligible { sampleSweetener with safetyConcern := true } .annexII
#guard !eligible { sampleSweetener with misleads := true } .annexII
#guard !eligible { sampleSweetener with technologicalNeed := false } .annexII
-- Art. 6(2)(c): improving appearance in a way that misleads about the quality is no purpose.
#guard !eligible { sampleSweetener with purposes := [.keepingQuality true] } .annexII
-- Art. 8: a colour making confectionery more appealing.
def candyColour : Candidate :=
  { cls := .colour, safetyConcern := false, technologicalNeed := true, misleads := false,
    purposes := [.keepingQuality false], colourPurposes := [.visualAppeal] }
#guard eligible candyColour .annexII
#guard !eligible { candyColour with colourPurposes := [] } .annexII
-- Art. 6(3): reduces nutritional quality: only in Annex II and only under (a) or (b).
def reducing : Candidate := { candyColour with reducesNutritionalQuality := true }
#guard !eligible reducing .annexII
#guard eligible { reducing with notSignificantComponent := true } .annexII
#guard !eligible { reducing with notSignificantComponent := true } .annexIII
-- Art. 13(1): GM-derived additive without a 1829/2003 authorisation.
#guard !eligible { candyColour with geneticallyModified := true } .annexII
#guard eligible { candyColour with geneticallyModified := true, gmAuthorised := true } .annexII

-- Art. 11(2), (3): quantum satis and reconstitution.
#guard MaxLevel.quantumSatis.allows 100000 1 true
#guard !MaxLevel.quantumSatis.allows 1 1 false
#guard (MaxLevel.numeric 150).allows 150 1 true
#guard !(MaxLevel.numeric 150).allows 151 1 true
-- A drink concentrate diluted 1 + 4 (factor 5): 600 mg/l in the concentrate is fine.
#guard (MaxLevel.numeric 150).allows 600 5 true

-- Art. 12: nano form of an existing additive.
#guard needsNewEntry false false true
#guard !needsNewEntry false false false

-- Arts. 15 and 16.
#guard mayUse {} true false
#guard !mayUse { unprocessed := true } true false
#guard mayUse { unprocessed := true } true true
#guard !mayUse { infant := true } true false
#guard !mayUse {} false true

-- Art. 18(1)(a): fruit yoghurt; Table 1: butter with salted ingredient; Table 2: bread colour.
def fruitYoghurt : CarryFood := { food := { compound := true } }
#guard carryOverPermits fruitYoghurt .preservative (.viaIngredient true)
#guard !carryOverPermits fruitYoghurt .preservative (.viaIngredient false)
def butterFood : CarryFood := { food := { compound := true }, table1 := some .butter }
#guard !carryOverPermits butterFood .antioxidant (.viaIngredient true)
def breadFood : CarryFood := { food := { compound := true }, table2 := some .bread }
#guard !carryOverPermits breadFood .colour (.viaIngredient true)
#guard carryOverPermits breadFood .preservative (.viaIngredient true)
-- Art. 18(1)(b): an antioxidant in a flavouring, carried over, no function in the final food.
#guard carryOverPermits fruitYoghurt .antioxidant (.viaPreparation true true false)
-- Art. 18(3): it has a function in the final food: no carry-over.
#guard !carryOverPermits fruitYoghurt .antioxidant (.viaPreparation true true true)
-- Art. 18(1)(c): a glaze for a cake, used solely in the compound food.
def cakeGlaze : CarryFood := { food := { solelyForCompound := true } }
#guard carryOverPermits cakeGlaze .colour (.forCompound true)
#guard !carryOverPermits cakeGlaze .colour (.forCompound false)
-- Art. 18(2): baby food with a vegetable ingredient containing a preservative.
def babyFood : CarryFood := { food := { compound := true, infant := true }, table1 := some .infantFoods }
#guard !carryOverPermits babyFood .preservative (.viaIngredient true)
#guard !carryOverPermits babyFood .antioxidant (.viaPreparation true true false)
#guard carryOverPermits { babyFood with specificallyProvided := true } .antioxidant (.viaPreparation true true false)
-- Art. 18(4): a sweetener in an energy-reduced compound dessert via an ingredient.
#guard carryOverPermits energyReducedCompound .sweetener (.sweetenerViaIngredient true)
#guard !carryOverPermits energyReducedCompound .colour (.sweetenerViaIngredient true)
#guard !carryOverPermits fruitYoghurt .sweetener (.sweetenerViaIngredient true)
-- Art. 18: direct Annex II permission is unaffected.
#guard presencePermitted butterFood .antioxidant true (.viaIngredient true)
#guard !presencePermitted butterFood .antioxidant false (.viaIngredient true)

-- Art. 22: a mixed preparation of additives sold to a food manufacturer.
def mixSale : B2BSale := { mixed := true, quantitativeLimit := true, notForRetailMark := true }
def fullPack : B2BLabel := { onPackaging := b2bItems }
#guard b2bCompliant mixSale fullPack
-- Art. 22(4): (e) to (g) and the ingredient list on the documents only.
def docsLabel : B2BLabel :=
  { onPackaging := [.name, .forFood, .batch, .netQuantity, .date],
    onDocuments := [.operator, .maxQuantity, .ingredientList] }
#guard b2bCompliant mixSale docsLabel
-- Without the 'not for retail sale' mark this is not enough.
#guard !b2bCompliant { mixSale with notForRetailMark := false } docsLabel
-- The date may never go to the documents only (except tankers).
#guard !b2bCompliant mixSale { docsLabel with onPackaging := [.name, .forFood, .batch, .netQuantity] }
-- Art. 22(5): tanker delivery of a glucose-syrup carrier solution.
#guard b2bCompliant { tanker := true } { onPackaging := [], onDocuments := b2bItems }

-- Art. 23(1)(a): name and E number for consumers.
#guard (Identification.mk true true).consumerOk
#guard !(Identification.mk false true).consumerOk
#guard (Identification.mk false true).b2bOk
-- Art. 23(2), (3): table-top sweeteners.
#guard tableTopDescription "Sucralose" == "Sucralose-based table-top sweetener"
#guard tableTopWarnings [.aspartame, .other] == [aspartameWarning]
#guard tableTopWarnings [.polyol, .aspartameAcesulfameSalt] == [polyolWarning, aspartameWarning]
#guard tableTopWarnings [.other] == []
-- Annex II Part A point 5: erythrosine may not be sold to consumers; curcumin may.
#guard !directSaleAllowed "E 127"
#guard directSaleAllowed "E 100"

-- Art. 24 and Annex V: orange soft drink coloured with E 110 and E 124.
def orangeDrink : FoodInformation.Food :=
  { name := "Orange drink", ingredients := [], largestSurface := 20000, netQuantity := 500,
    liquid := true }
def orangeUses : List ColourUse := [⟨.sunsetYellow, false⟩, ⟨.ponceau4R, false⟩]
def orangeWarning : String := "E 110, E 124: may have an adverse effect on activity and attention in children."
#guard warning orangeDrink orangeUses == some orangeWarning
-- Exception (b): an alcopop at 4 % vol.
#guard warning { orangeDrink with alcoholTenths := 40 } [⟨.sunsetYellow, false⟩] == none
-- At 1,2 % vol. exactly the warning is still required.
#guard (warning { orangeDrink with alcoholTenths := 12 } [⟨.sunsetYellow, false⟩]).isSome
-- Exception (a): eggshell stamping only.
#guard warning orangeDrink [⟨.tartrazine, true⟩] == none
#guard warning orangeDrink [] == none

-- Art. 31: labelled June 2010, best before December 2010, sold in October 2010.
#guard art24TransitionOk ⟨2010, 6, 1⟩ ⟨2010, 12, 31⟩ ⟨2010, 10, 1⟩
#guard !art24TransitionOk ⟨2010, 6, 1⟩ ⟨2010, 12, 31⟩ ⟨2011, 1, 2⟩
#guard !art24TransitionOk ⟨2010, 7, 20⟩ ⟨2010, 12, 31⟩ ⟨2010, 10, 1⟩

-- Art. 32: aspartame (permitted since the 1990s) is re-evaluated; a 2015 additive is not.
#guard subjectToReevaluation ⟨1994, 6, 30⟩
#guard !subjectToReevaluation ⟨2015, 1, 1⟩
#guard !subjectToReevaluation ⟨2009, 1, 20⟩

-- Art. 35.
#guard Institutions.OfficialJournal.entryIntoForce published none == inForce

-- Annex II Part E, 14.1.4: a cola light and a sugared lemonade.
def colaLight : FlavouredDrink := { energyReducedOrNoAddedSugar := true }
def lemonade : FlavouredDrink := {}
#guard flavouredDrinkMax colaLight .aspartame == some 600
#guard flavouredDrinkMax colaLight .acesulfameK == some 350
#guard flavouredDrinkMax colaLight .sucralose == some 300
#guard flavouredDrinkMax lemonade .aspartame == none
#guard flavouredDrinkMax lemonade .benzoates == some 150
#guard flavouredDrinkMax lemonade .sorbates == some 300
#guard flavouredDrinkMax { lemonade with benzoatesAlsoUsed := true } .sorbates == some 250
#guard flavouredDrinkMax { lemonade with dairyBased := true } .benzoates == none
#guard flavouredDrinkMax { lemonade with chocolateMilkOrMalt := true } .sunsetYellow == none
#guard flavouredDrinkMax lemonade .sunsetYellow == some 20
-- Footnote (61): 10 + 20 + 10 + 60 = 100 is fine, 101 is not.
#guard colourMixOk lemonade 10 20 10 60
#guard !colourMixOk lemonade 10 20 10 61
#guard !colourMixOk lemonade 11 0 0 0
-- Category 01.1: UHT goat milk with citrates; UHT cow milk with phosphates.
#guard plainMilkMax { uht := true, goat := true } .sodiumCitrates == some 4000
#guard plainMilkMax { uht := true } .sodiumCitrates == none
#guard plainMilkMax { uht := true } .phosphates == some 1000
#guard plainMilkMax {} .phosphates == none

end EuLaw.Food.AdditivesTests
