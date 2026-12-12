import EuLawLean.Food.AromatisedWine

/-!
# Tests for Regulation (EU) No 251/2014 (aromatised wine products)

Realistic cases for Arts. 1, 3, 5 to 8, 33 to 37, Annexes I and II, with the amendments of
Regulations 2021/2117 (Art. 6a from 8 December 2023) and 2026/471 (de-alcoholised products,
Glühwein). Strengths in hundredths of % vol, sugar in tenths of g/l, shares in basis points.
-/

namespace EuLaw.Food.AromatisedWineTests

open EuLaw.Time EuLaw.Food EuLaw.Food.AromatisedWine

-- Art. 37: published 20 March 2014, in force 27 March 2014, applicable 28 March 2015.
#guard inForce == ⟨2014, 3, 27⟩ && application == ⟨2015, 3, 28⟩
#guard applies true ⟨2014, 6, 1⟩ && !applies false ⟨2014, 6, 1⟩ && applies false ⟨2015, 3, 28⟩
-- Art. 35: Regulation 1601/91 governs a product placed on the market on 27 March 2015.
#guard reg1601Applies ⟨2015, 3, 27⟩ && !reg1601Applies ⟨2015, 3, 28⟩
-- Art. 36(1), (2): transitional measures to 28 March 2018; old stock produced in 2014.
#guard transitionalMeasureInForce ⟨2018, 3, 28⟩ && !transitionalMeasureInForce ⟨2018, 3, 29⟩
#guard oldStockMarketable ⟨2014, 11, 3⟩ true && !oldStockMarketable ⟨2015, 4, 1⟩ true
-- Regulation 2026/471 in force on 18 March 2026.
#guard reg2026_471InForce == ⟨2026, 3, 18⟩

-- Art. 1(3): a vermouth made in Argentina sold in Italy is covered; a Spanish sangria made for
-- export is covered; a third-country product exported elsewhere is not.
#guard inScope false .unionMarket && inScope true .forExport && !inScope false .forExport

-- A white-wine vermouth: 80 % wine, alcohol added, 16 % vol actual, 18 % vol total, 150 g/l.
def whiteWine : Base := { kind := .annexVII 1, colour := some .white }
def redWine : Base := { kind := .annexVII 1, colour := some .red }
def roseWine : Base := { kind := .annexVII 1, colour := some .rose }
def vermouthBianco : Product :=
  { bases := [whiteWine], grapevineShare := 8000, alcoholAdded := true, actual := 1600,
    total := 1800, sugar := 1500, sugarTerm := some .sweet, sweetened := true,
    place := .otherMemberState, traits := [.artemisia] }

-- Art. 3(2), Annex II A(1), A(2), A(3): it is an aromatised wine, a wine-based aperitif and a
-- vermouth; Art. 5(2): only one of them on the label.
#guard meets .vermouth vermouthBianco && meets .aromatisedWine vermouthBianco
#guard meets .wineBasedAperitif vermouthBianco && !meets .aromatisedWineBasedDrink vermouthBianco
#guard labelOk vermouthBianco { denominations := [.vermouth], sugarContentShown := true }
#guard !labelOk vermouthBianco { denominations := [.aromatisedWine, .vermouth] }
-- Art. 3(2)(g): at 14 % vol it is no aromatised wine; at 22 % vol neither.
#guard !meets .vermouth { vermouthBianco with actual := 1400 }
#guard !meets .vermouth { vermouthBianco with actual := 2200 }
-- Art. 3(2)(a): a Retsina base is excluded.
#guard !meets .vermouth { vermouthBianco with bases := [{ whiteWine with retsina := true }] }
-- Art. 3(2)(a): new wine still in fermentation (point 2) is excluded for aromatised wines.
#guard !meets .aromatisedWine { vermouthBianco with bases := [{ kind := .annexVII 2 }] }
-- Art. 3(2)(b): 70 % grapevine products is not enough.
#guard !meets .vermouth { vermouthBianco with grapevineShare := 7000 }

-- Art. 6(1)(b): a dry vermouth with 40 g/l and 16.5 % vol total strength meets the 16 % vol
-- minimum; without the particular the 17.5 % vol minimum applies.
def vermouthDry : Product :=
  { vermouthBianco with total := 1650, sugar := 400, sugarTerm := some .dry }
#guard meets .vermouth vermouthDry
#guard !meets .vermouth { vermouthDry with sugarTerm := none }
-- Art. 6(1), third subparagraph: a dry product may not show its sugar content.
#guard !labelOk vermouthDry { denominations := [.vermouth], sugarContentShown := true }
-- Art. 6(1): the boundaries.
#guard SugarTerm.allowed .extraDry 299 && !SugarTerm.allowed .extraDry 300
#guard SugarTerm.allowed .semiDry 500 && !SugarTerm.allowed .dry 500
#guard SugarTerm.allowed .sweet 1300 && !SugarTerm.allowed .semiSweet 1300

-- Annex I, point 1(a)(iv): spirit drinks up to 1 % of the volume in an aromatised wine.
#guard meets .vermouth { vermouthBianco with spiritDrinkShare := 100 }
#guard !meets .vermouth { vermouthBianco with spiritDrinkShare := 150 }

-- Annex II A(4): a quinine-flavoured bitter aromatised wine with added alcohol.
def quinquina : Product :=
  { vermouthBianco with traits := [.bitterTaste], mainBitter := some .quinine }
#guard meets .bitterAromatisedWine quinquina && bitterTerm quinquina == some "Quinquina wine"
#guard bitterTerm { quinquina with mainBitter := some .gentian } == none
def bitterVino : Product := { quinquina with mainBitter := some .gentian, coloured := true }
#guard bitterTerm bitterVino == some "Bitter vino"

-- Annex II A(5): egg-based aromatised wine with 85 % Marsala, 210 g/l, 65 g/l of egg yolk.
def zabaione : Product :=
  { vermouthBianco with sugar := 2100, eggYolk := 65, marsalaShare := 8500, traits := [.eggYolkAdded], sugarTerm := none }
#guard meets .eggBased zabaione && cremovo zabaione && cremovoZabaione zabaione
#guard cremovo { zabaione with eggYolk := 30 } && !cremovoZabaione { zabaione with eggYolk := 30 }
#guard !meets .eggBased { zabaione with sugar := 2000 }

-- Annex II B(3): a Spanish sangria at 7 % vol.
def sangriaES : Product :=
  { bases := [redWine], grapevineShare := 6000, actual := 700, sugar := 800, sweetened := true,
    place := .es, traits := [.citrusExtracts] }
#guard meets .sangria sangriaES && labelOk sangriaES { denominations := [.sangria] }
#guard !meets .sangria { sangriaES with actual := 1250 }
#guard !meets .sangria { sangriaES with coloured := true }
-- Annex II B(3) with Art. 5(2) and Art. 7: the same drink made in Germany.
def sangriaDE : Product := { sangriaES with place := .otherMemberState }
#guard !labelOk sangriaDE { denominations := [.sangria] }
def sangriaDELabel : Label := { denominations := [.aromatisedWineBasedDrink, .sangria], provenance := some .otherMemberState }
#guard labelOk sangriaDE sangriaDELabel
#guard !labelOk sangriaDE { denominations := [.aromatisedWineBasedDrink, .sangria] }
-- Art. 7: the provenance must be the place of production.
#guard !labelOk sangriaES { denominations := [.sangria], provenance := some .pt }
-- Annex II B(4): Clarea needs white wine.
#guard !meets .clarea sangriaES && meets .clarea { sangriaES with bases := [whiteWine] }
-- Art. 3(3)(c): alcohol may not be added to a plain wine-based drink...
#guard !meets .aromatisedWineBasedDrink { sangriaES with alcoholAdded := true }
-- ...but Annex II B(5) Zurra (brandy on sangria) at 10 % vol may.
def zurra : Product :=
  { sangriaES with alcoholAdded := true, actual := 1000, traits := [.citrusExtracts, .brandyOnSangriaOrClarea] }
#guard meets .zurra zurra && meets .aromatisedWineBasedDrink zurra
#guard !meets .zurra { zurra with actual := 1400 }
-- Art. 3(3)(c): brandy on sangria at 5 % vol is no Zurra, so not a wine-based drink either.
#guard !meets .aromatisedWineBasedDrink { zurra with actual := 500 }

-- Annex II B(2): aromatised fortified wine-based drink from white wine with cardamom, 8 % vol.
def fortifiedWhite : Product :=
  { bases := [whiteWine], grapevineShare := 7000, alcoholAdded := true, actual := 800,
    sweetened := true, traits := [.driedGrapeDistillate, .cardamomOnly] }
#guard meets .fortifiedWineBasedDrink fortifiedWhite
#guard !meets .fortifiedWineBasedDrink { fortifiedWhite with actual := 650 }
#guard !meets .aromatisedWineBasedDrink { fortifiedWhite with actual := 650 }
#guard !meets .fortifiedWineBasedDrink { fortifiedWhite with bases := [redWine] }

-- Annex II B(8): Glühwein at 9 % vol.
def gluhweinRed : Product :=
  { bases := [redWine], grapevineShare := 9000, actual := 900, sugar := 1000, sweetened := true,
    traits := [.mainlyCinnamonCloves] }
#guard meets .gluhwein gluhweinRed && gluhweinTerm gluhweinRed == .none
#guard gluhweinTerm { gluhweinRed with bases := [whiteWine] } == .white
#guard gluhweinTerm { gluhweinRed with bases := [roseWine] } == .rose
#guard gluhweinTerm { gluhweinRed with bases := [redWine, whiteWine] } == .madeFrom [.red, .white]
#guard meets .gluhwein { gluhweinRed with bases := [redWine, whiteWine] }
#guard !meets .gluhwein { gluhweinRed with waterAdded := true }
#guard !meets .gluhwein { gluhweinRed with actual := 650 }
-- Annex II B(8), last subparagraph: a blueberry Glühwein from fruit wine at 6 % vol.
#guard fruitGluhweinAllowed true true false 600 true && !fruitGluhweinAllowed true true false 450 true
-- Annex II B(9): Viiniglögi from white wine is 'white'.
#guard viiniglogiTerm { gluhweinRed with bases := [whiteWine] } == .white
-- Annex II B(12): Pelin at 9 % vol, 40 g/l of sugar, 4 g/l of acidity, red and white wine.
def pelin : Product :=
  { bases := [redWine, whiteWine], grapevineShare := 8000, actual := 900, sugar := 400,
    acidity := 40, traits := [.herbMixture] }
#guard meets .pelin pelin && pelinTerm pelin == .madeFrom [.red, .white]
#guard !meets .pelin { pelin with sugar := 510 } && !meets .pelin { pelin with actual := 800 }

-- Art. 3(5) and Art. 5(1a): a de-alcoholised Glühwein at 0.3 % vol keeps its denomination
-- and is 'de-alcoholised' in 2026, 'alcohol-free' from 19 September 2027.
def gluhweinDealc : Product := { gluhweinRed with actual := 30, dealcoholised := true }
#guard meets .gluhwein gluhweinDealc
#guard dealcTerm ⟨2026, 12, 1⟩ .gluhwein gluhweinDealc == some .dealcoholised
#guard dealcTerm ⟨2027, 9, 19⟩ .gluhwein gluhweinDealc == some (.alcoholFree false)
#guard !producedByDealcStatement ⟨2027, 9, 18⟩ gluhweinDealc
#guard producedByDealcStatement ⟨2027, 9, 19⟩ gluhweinDealc
#guard dealcTerm ⟨2027, 9, 19⟩ .gluhwein gluhweinRed == none

-- Annex II B(7): Kalte Ente from wine and 30 % sparkling wine at 8 % vol.
def kalteEnte : Product :=
  { bases := [whiteWine, { kind := .annexVII 4, colour := some .white }], grapevineShare := 9000,
    actual := 800, sparklingShareOfProduct := 3000, traits := [.lemon] }
#guard meets .kalteEnte kalteEnte
#guard !meets .kalteEnte { kalteEnte with sparklingShareOfProduct := 2000 }
#guard !meets .kalteEnte { kalteEnte with bases := [whiteWine] }

-- Annex II B(6): bitter soda with 60 % bitter vino at 9 % vol; not at 10.5 % vol.
def bitterSoda : Product :=
  { bases := [redWine], grapevineShare := 6000, actual := 900, bitterVinoShare := 6000,
    traits := [.carbonated] }
#guard meets .bitterSoda bitterSoda && !meets .bitterSoda { bitterSoda with actual := 1050 }

-- Annex II B(13): Aromatizovaný dezert, Czech, 10 % vol, 110 g/l, 3 g/l acidity.
def dezert : Product :=
  { bases := [redWine], grapevineShare := 7000, actual := 1000, sugar := 1100, acidity := 30,
    sweetened := true, place := .cz, traits := [.dessertSpices] }
#guard meets .aromatizovanyDezert dezert && nameUse .aromatizovanyDezert .cz == .asDenomination
#guard nameUse .aromatizovanyDezert .otherMemberState == .supplementWithProducedIn
#guard !meets .aromatizovanyDezert { dezert with sugar := 1400 }

-- Annex II B(14): Wino ziołowe needs 85 % grapevine products.
def wino : Product :=
  { bases := [whiteWine], grapevineShare := 8600, actual := 1000, traits := [.herbsSpicesOnly] }
#guard meets .winoZiolowe wino && !meets .winoZiolowe { wino with grapevineShare := 8000 }

-- Annex II C(2): wine-based cocktail at 6 % vol with 70 g/l; not at 7 % vol.
def spritz : Product :=
  { bases := [whiteWine], grapevineShare := 6000, actual := 600, sugar := 700,
    concentratedMustShare := 500 }
#guard meets .wineBasedCocktail spritz && !meets .wineBasedCocktail { spritz with actual := 700 }
-- C-216/23: adding beer to a cocktail excludes it, whatever the strength.
#guard !meets .aromatisedWineProductCocktail { spritz with otherAlcoholicDrinkAdded := true }
-- Annex II C(3): from grape must only, 3.5 % vol, CO2 from fermentation.
def grapeFizz : Product :=
  { bases := [{ kind := .annexVII 10 }], grapevineShare := 9000, actual := 350,
    traits := [.co2FromFermentation] }
#guard meets .semiSparklingGrapeCocktail grapeFizz
#guard !meets .semiSparklingGrapeCocktail { grapeFizz with actual := 450 }
-- Art. 6(2) and Annex II C(4): a sparkling wine cocktail with 96 % sparkling wine.
def sparklingCocktail : Product :=
  { bases := [{ kind := .annexVII 4, colour := some .white }], grapevineShare := 6000,
    actual := 700, sparklingShareOfWine := 9600, traits := [.mixedWithSparklingWine] }
#guard labelOk sparklingCocktail { denominations := [.sparklingWineCocktail] }
def weakSparkling : Product := { sparklingCocktail with sparklingShareOfWine := 9000 }
#guard !labelOk weakSparkling { denominations := [.sparklingWineCocktail] }

-- Art. 5(3): a non-complying beverage may not be sold as 'vermouth style'.
#guard !associationLawful false true && associationLawful true true
-- Art. 5(5): a wine PDO may not supplement the denomination.
#guard !labelOk vermouthBianco { denominations := [.vermouth], winePdoPgi := true }
-- Art. 5(6): export denomination allowed by the Member State.
#guard exportDenominationOk true true true true && !exportDenominationOk true true true false
-- Art. 8(1): Glühwein may not be translated; vermouth and Wino ziołowe may.
#guard !translationOk { denominations := [.gluhwein], translated := [.gluhwein] }
#guard translationOk { denominations := [.vermouth], translated := [.vermouth, .winoZiolowe] }
#guard wordsLanguageOk [none, some .de] && !wordsLanguageOk [none]
-- Art. 8(2): a Greek-alphabet indication registered in Greek may also be shown in English.
#guard giLanguageOk [.el] [.el, .en] false && !giLanguageOk [.de] [.de, .fr] true

-- Art. 6a: a vermouth label with sulphites.
def vermouthFood : FoodInformation.Food :=
  { name := "Vermouth", ingredients := [{ name := "wine" },
      { name := "sulphites", allergen := some .sulphites }],
    largestSurface := 30000, alcoholTenths := 160, sulphites := 150, netQuantity := 750,
    liquid := true }
-- Art. 6a(2), (3): energy on the label, full declaration and list via a QR code, 'contains
-- sulphites' on the bottle.
def qrLabel : Labelling :=
  { nutrition := .energyOnly, ingredientsOnPack := false, electronic := true,
    contains := [.sulphites] }
#guard art6aOk vermouthFood qrLabel
#guard !art6aOk vermouthFood { qrLabel with contains := [] }
#guard !art6aOk vermouthFood { qrLabel with userDataTracked := true }
#guard !art6aOk vermouthFood { qrLabel with marketingMixed := true }
#guard art6aOk vermouthFood { nutrition := .full, ingredientsOnPack := true, emphasised := [.sulphites] }
#guard !art6aOk vermouthFood { nutrition := .absent, ingredientsOnPack := true, emphasised := [.sulphites] }
-- Art. 16(4) of Regulation 1169/2011 alone would not require the nutrition declaration.
#guard !vermouthFood.nutritionRequired
-- Regulation 2021/2117, Arts. 5(8), 6: stock produced and labelled in November 2023.
#guard !art6aRequired ⟨2024, 1, 10⟩ ⟨2023, 11, 2⟩ ⟨2023, 11, 20⟩ true
#guard art6aRequired ⟨2024, 1, 10⟩ ⟨2023, 11, 2⟩ ⟨2023, 12, 10⟩ true
#guard !art6aRequired ⟨2023, 12, 7⟩ ⟨2023, 12, 1⟩ ⟨2023, 12, 7⟩ true
-- Art. 6b: one indication per packaging suffices.
#guard particularsOnceOk 1 && !particularsOnceOk 0

-- Annex I: flavourings and added alcohol.
#guard flavouringAuthorised .aromatisedWine .spiritDrink
#guard !flavouringAuthorised .cocktail .spiritDrink && flavouringAuthorised .cocktail .otherSubstance
#guard !flavouringAuthorised .aromatisedWine .otherSubstance
#guard AddedAlcohol.authorised .grapeMarcSpirit && !AddedAlcohol.authorised .other

-- Art. 34(2): methods of analysis need a committee opinion; checks do not.
#guard !mayAdopt .methodsOfAnalysis .noOpinion && mayAdopt .checks .noOpinion
#guard !mayAdopt .information .negative

-- Art. 33: delegation periods.
#guard Power.start .art5_7 == some ⟨2021, 12, 7⟩ && Power.start .art6a_5 == none
#guard periodEnd ⟨2021, 12, 7⟩ 0 == ⟨2026, 12, 7⟩ && periodEnd ⟨2014, 3, 27⟩ 1 == ⟨2024, 3, 27⟩
#guard oppositionDeadline ⟨2021, 12, 7⟩ 0 == ⟨2026, 9, 7⟩
-- Regulation 2021/2117, Art. 5(3): a file received on 1 December 2021 keeps the old rules.
#guard oldGIRulesApply ⟨2021, 12, 1⟩ && !oldGIRulesApply ⟨2021, 12, 7⟩

end EuLaw.Food.AromatisedWineTests
