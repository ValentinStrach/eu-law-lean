import EuLawLean.Food.SpiritDrinks

/-!
# Tests for Regulation (EU) 2019/787 (spirit drinks)

Realistic cases for Arts. 2, 3, 5 to 7, 10 to 15, 17, 18, 22, 45, 46, 48 to 51 and Annex I,
with the 'non-alcoholic gin' case C-563/24. Strengths in tenths of a percent by volume,
sweetening in mg per litre.
-/

namespace EuLaw.Food.SpiritDrinksTests

open EuLaw.Time EuLaw.Food EuLaw.Food.SpiritDrinks

-- Art. 51: published 17 May 2019, in force 24 May 2019, GI chapter from 8 June 2019, the rest
-- from 25 May 2021.
#guard inForce == ⟨2019, 5, 24⟩
#guard !applies .general ⟨2021, 5, 24⟩ && applies .general ⟨2021, 5, 25⟩
#guard applies .early ⟨2019, 6, 8⟩ && !applies .early ⟨2019, 6, 7⟩
#guard regime .general ⟨2020, 1, 1⟩ == .reg110_2008 && regime .early ⟨2020, 1, 1⟩ == .reg2019_787

-- Art. 50(1): a 2020 bottling under Regulation 110/2008 may be sold out; a 2022 one may not.
#guard mayBePlacedOnMarket false true ⟨2020, 11, 3⟩ && !mayBePlacedOnMarket false true ⟨2022, 2, 1⟩
-- Art. 50(2): GI labels printed in May 2019 under the old rules may be used up.
#guard giLabellingGrandfathered true ⟨2019, 5, 30⟩ && !giLabellingGrandfathered true ⟨2019, 6, 8⟩

-- Art. 46: delegations of 7, 5 and 6 years from 24 May 2019; reports nine months earlier.
#guard Delegation.arts8and19.firstPeriodEnd == ⟨2026, 5, 24⟩ && Delegation.arts8and19.reportDue == ⟨2025, 8, 24⟩
#guard Delegation.arts33and41.firstPeriodEnd == ⟨2024, 5, 24⟩ && Delegation.art50.firstPeriodEnd == ⟨2025, 5, 24⟩
#guard Delegation.arts8and19.tacitlyExtended && !Delegation.art50.tacitlyExtended
-- Art. 46(8): an act notified on 15 March 2026 is objection-free after 15 May, or 15 July if
-- extended.
#guard objectionPeriodEnd ⟨2026, 3, 15⟩ false == ⟨2026, 5, 15⟩ && objectionPeriodEnd ⟨2026, 3, 15⟩ true == ⟨2026, 7, 15⟩

-- Annex I: minimum strengths.
#guard minStrength .whisky == 400 && minStrength .rum == 375 && minStrength .vodka == 375
#guard minStrength .brandy == 360 && minStrength .gin == 375 && minStrength .liqueur == 150
#guard minStrength .eggLiqueur == 140 && minStrength .pastisDeMarseille == 450 && minStrength .potatoSpirit == 380
#guard allCategories.all (fun c => decide (140 ≤ minStrength c))
#guard (allCategories.filter Category.firstGroup).length == 17
#guard (allCategories.filter Category.liqueurGroup).length == 8

-- Fixtures: a Scotch-type whisky, a sweetened whisky, a vodka at the sugar ceiling and above it.
def whisky40 : Beverage := { strength := 400, productionRulesMet := [.whisky] }
def whisky399 : Beverage := { strength := 399, productionRulesMet := [.whisky] }
def sweetWhisky : Beverage := { strength := 430, productionRulesMet := [.whisky], sweetening := 1000 }
def vodka8g : Beverage := { strength := 375, productionRulesMet := [.vodka], sweetening := 8000 }
def vodka81 : Beverage := { strength := 375, productionRulesMet := [.vodka], sweetening := 8100 }
def brandy36 : Beverage := { strength := 360, productionRulesMet := [.brandy], sweetening := 35000 }
#guard meetsCategory whisky40 .whisky && !meetsCategory whisky399 .whisky && !meetsCategory sweetWhisky .whisky
#guard meetsCategory vodka8g .vodka && !meetsCategory vodka81 .vodka && meetsCategory brandy36 .brandy

-- Art. 10(2), (3): a 39.9 % whisky-style product is a 'spirit drink', not 'whisky'.
#guard legalNameAllowed whisky40 (.category .whisky) && !legalNameAllowed whisky40 .spiritDrink
#guard legalNameAllowed whisky399 .spiritDrink && !legalNameAllowed whisky399 (.category .whisky)
#guard isSpiritDrink whisky399

-- Art. 10(4): a London gin also meets distilled gin and gin, and may use any of the names.
def londonGin : Beverage := { strength := 410, productionRulesMet := [.gin, .distilledGin, .londonGin], sweetening := 50 }
#guard [LegalName.category .gin, .category .distilledGin, .category .londonGin].all (legalNameAllowed londonGin)

-- Art. 2(c): a 14,5 % egg liqueur is a spirit drink; a 14,5 % bitter is not.
def advocaat : Beverage := { strength := 145, productionRulesMet := [.eggLiqueur], sweetening := 200000 }
def weakBitter : Beverage := { strength := 145, productionRulesMet := [.bitter] }
#guard isSpiritDrink advocaat && !isSpiritDrink weakBitter
-- Art. 2(e): a 16 % fortified wine (CN 2204) is not a spirit drink.
#guard !isSpiritDrink { strength := 160, cnHeading := 2204 }

-- Annex I, category 33: a cherry liqueur at 75 g/l is a liqueur; a herbal one at 75 g/l is not.
def cherryLiqueur : Beverage := { strength := 200, productionRulesMet := [.liqueur], sweetening := 75000, liqueurKind := .cherry }
def herbLiqueur : Beverage := { strength := 200, productionRulesMet := [.liqueur], sweetening := 75000 }
#guard meetsCategory cherryLiqueur .liqueur && !meetsCategory herbLiqueur .liqueur
-- Annex I, category 41: mistrà between 40 % and 47 %, unsweetened.
#guard meetsCategory { strength := 450, productionRulesMet := [.mistra] } .mistra
#guard !meetsCategory { strength := 480, productionRulesMet := [.mistra] } .mistra
-- Annex I, categories 26 and 34(g).
#guard sweeteningOk .pastis .other 99999 && !sweeteningOk .pastis .other 100000
#guard cremeDeCassisOk true 400001 && !cremeDeCassisOk true 400000

-- Art. 10(6)(f): 'dry' for a gin with 0,05 g/l, not for whisky, yes for a liqueur.
#guard supplementAllowed londonGin {} .dry && !supplementAllowed whisky40 {} .dry
#guard supplementAllowed cherryLiqueur {} .dry && !supplementAllowed brandy36 {} .dry
-- Art. 10(6)(d), (e): 'blended' only if blended.
#guard supplementAllowed whisky40 { blended := true } .blendTerm && !supplementAllowed whisky40 {} .blendTerm

-- Art. 10(7) and C-563/24: 'non-alcoholic gin' is prohibited by any route; 'gin' on a real gin
-- is allowed; a 20 % gin-based drink may use 'gin' only through a compound term or allusion.
def virginGin : Beverage := { strength := 0, productionRulesMet := [] }
def ginDrink : Beverage := { strength := 200, productionRulesMet := [] }
#guard nameUseProhibited virginGin .gin .ordinary && nameUseProhibited virginGin .gin .allusion
#guard !nameUseProhibited londonGin .gin .ordinary
#guard nameUseProhibited ginDrink .gin .ordinary && !nameUseProhibited ginDrink .gin .compoundTerm
-- Art. 10(7), second subparagraph: 'rum flavour' for a flavouring; never a GI.
#guard flavouringReferenceOk false true && !flavouringReferenceOk true true

-- Art. 1(2), (3): Union export production is covered; transit goods only for GIs.
#guard inScope false true false false && !inScope false false true false
-- Art. 10(5)(a): a GI name with a term allowed by the specification.
#guard giNameOk true false && !giNameOk true true

-- Art. 10(5)(b): 'coffee cream' replaces the legal name only on a liqueur.
#guard compoundReplacementOk cherryLiqueur true && !compoundReplacementOk whisky40 true

-- Art. 11: 'whisky cream' on a cream liqueur; 'whisky drink' is banned.
def whiskyCream : CompoundTerm := { words := ["cream"], alcoholOnlyFromNamedSpirit := true, fontSize := 8, nameFontSize := 10, beverageIsSpiritDrink := true, legalNameInSameField := true }
#guard whiskyCream.ok && !{ whiskyCream with words := ["drink"] }.ok
#guard !{ whiskyCream with fontSize := 12 }.ok && !{ whiskyCream with alcoholOnlyFromNamedSpirit := false }.ok

-- Art. 12(1): rum truffles made with rum only.
def rumTruffles : Allusion := { context := .foodstuff, alcoholOnlyFromReferredSpirits := true, fontSize := 20, nameFontSize := 10, legalNameFontSize := 10 }
#guard rumTruffles.ok && !{ rumTruffles with alcoholOnlyFromReferredSpirits := false }.ok
-- Art. 12(3a)(b): a whisky finished in rum casks; the cask allusion may be 4 mm under a 6 mm
-- legal name, which route (a) (half size) would not allow.
def rumCask : Allusion := { context := .otherSpirit, alcoholOnlyFromReferredSpirits := false, caskFinish := true, caskEmptiedWhereRequired := true, inCaskDescription := true, lessProminent := true, fontSize := 4, nameFontSize := 6, legalNameFontSize := 6 }
#guard rumCask.ok && !rumCask.soleBaseRoute && !rumCask.halfSize
#guard !{ rumCask with sameLineAsName := true }.ok && !{ rumCask with fontSize := 7 }.ok
-- Art. 12(3): a cream liqueur alluding to whisky fails because of 'cream'.
def creamAllusion : Allusion := { context := .liqueurGroupSpirit, alcoholOnlyFromReferredSpirits := true, proportionsShown := true, creamInLegalName := true, fontSize := 3, nameFontSize := 10, legalNameFontSize := 10 }
#guard !creamAllusion.ok && { creamAllusion with creamInLegalName := false }.ok

-- Art. 3(9) to (12): blends and mixtures.
def twoMalts : List Component := [.spirit (some .whisky) true, .spirit (some .whisky) false]
def whiskyAndVodka : List Component := [.spirit (some .whisky) false, .spirit (some .vodka) false]
def rumAndAlcohol : List Component := [.spirit (some .rum) false, .ethylAlcohol]
#guard isBlend twoMalts true && !isMixture twoMalts
#guard isMixture whiskyAndVodka && !isBlend whiskyAndVodka true && isMixture rumAndAlcohol

-- Art. 13(3): a mixture listing 'whisky 60 %, vodka 40 %' at half the legal name's size.
def mixList : AlcoholicList := { namesShown := true, fontSize := 5, legalNameFontSize := 10 }
#guard mixtureLabelOk false mixList && !mixtureLabelOk false { mixList with accompanyingTerm := false }
#guard mixtureLabelOk true { mixList with accompanyingTerm := false } && !mixtureLabelOk false { mixList with fontSize := 6 }
#guard blendLabelOk false { mixList with fontSize := 9 } && !blendLabelOk true { mixList with fontSize := 9 }

-- Art. 13(6): a '12 years' blend of 12-, 15- and 18-year whiskies; adding a 10-year component
-- makes the statement unlawful; no statement without revenue supervision.
def age12 : AgeClaim := { statedMonths := 144, componentMonths := [180, 144, 216], revenueSupervised := true }
#guard age12.ok && !{ age12 with componentMonths := 120 :: age12.componentMonths }.ok
#guard !{ age12 with revenueSupervised := false }.ok && !{ age12 with statedMonths := 180 }.ok
#guard youngest [180, 144, 216] == some 144 && youngest [] == none
-- Art. 13(7).
#guard eadOk true true true && !eadOk true true false && eadOk true false false

-- Arts. 9, 14(2) with Regulation 1169/2011: a 70 cl whisky bottle.
def whiskyFood : FoodInformation.Food := { name := "whisky", ingredients := [], largestSurface := 30000, alcoholTenths := 400, netQuantity := 700, liquid := true, dateExempt := true, originRequired := true }
#guard particularRequired whiskyFood false .alcohol && particularRequired whiskyFood false .netQuantity
#guard !particularRequired whiskyFood false .ingredients && !particularRequired whiskyFood true .origin
#guard particularRequired whiskyFood false .origin

-- Art. 14(1), 15, 17.
#guard provenanceOk (some "Islay") "Islay" && !provenanceOk (some "Islay") "Glasgow" && provenanceOk none "Islay"
#guard translationAllowed true true true && !translationAllowed true false true
#guard closureOk false && !closureOk true

-- Art. 5 and Annex I, categories 15 and 22.
def neutral : EthylAlcohol := { agriculturalOrigin := true, noForeignTaste := true, strength := 964, ethylAcetate := 10, acetaldehyde := 3, higherAlcohols := 4, methanol := 80, furfural := 0 }
#guard neutral.ok && neutral.vodkaOk && !neutral.londonGinOk
#guard !{ neutral with strength := 955 }.ok && !{ neutral with methanol := 310 }.ok

-- Arts. 6 and 7.
#guard AlcoholSource.dilutionOk (.spiritOfCategory .rum) && !AlcoholSource.dilutionOk (.spiritOfCategory .vodka)
#guard !AlcoholSource.agricultural .synthetic
#guard generalRulesOk .gin { flavoured := true } && !generalRulesOk .brandy { flavoured := true }

-- Art. 18.
#guard methodAllowed true false .unionReference && !methodAllowed true false .iso
#guard methodAllowed false true .oiv && !methodAllowed false true .memberStateApproved && methodAllowed false false .otherSuitable

-- Arts. 22 and 23.
def spec : ProductSpecification := { name := true, category := true, description := true, area := true, method := true, link := true, authorities := true, labellingRules := true }
#guard spec.ok && !{ spec with link := false }.ok && !{ spec with packagingRequirement := true }.ok
#guard deemedSpecification ⟨2019, 1, 10⟩ && !deemedSpecification ⟨2019, 6, 8⟩
#guard singleDocumentOk true true && protectedUnderArt37 true

-- Arts. 45 and 48.
#guard stricterRuleApplicable true true && !stricterRuleApplicable false true
def shochu : ShochuPack := { singleDistilled := true, potStill := true, bottledInJapan := true, nominalMl := 720 }
#guard shochu.quantityOk false && !{ shochu with nominalMl := 900 }.quantityOk false
#guard !{ shochu with bottledInJapan := false }.quantityOk false

end EuLaw.Food.SpiritDrinksTests
