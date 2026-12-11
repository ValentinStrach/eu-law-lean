import EuLawLean.Food.AddedNutrients

/-!
# Tests for Regulation (EC) No 1925/2006

Realistic cases for Arts. 1(2), 3, 4, 6, 7, 8, 9, 10, 12, 15, 17 and 18 and Annexes I to III.
-/

namespace EuLaw.Food.AddedNutrientsTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Food.AddedNutrients
open EuLaw.Food.FoodInformation (Food mandatoryItems)

-- Fixtures.
def juiceFood : Food := { name := "orange juice with added vitamin D", ingredients := [], largestSurface := 40000, netQuantity := 1000, liquid := true }
def tonicFood : Food := { name := "tonic wine", ingredients := [], largestSurface := 15000, netQuantity := 750, liquid := true, alcoholTenths := 150 }
def beerFood : Food := { name := "shandy", ingredients := [], largestSurface := 10000, netQuantity := 330, liquid := true, alcoholTenths := 12 }
def appleFood : Food := { name := "fresh apple", ingredients := [], largestSurface := 0, netQuantity := 150 }
def fullLabel : Label := { nutritionItems := mandatoryItems, declared := [.vitamin .d, .mineral .calcium] }

-- Vitamin D 0.4 μg per 100 ml (NRV 5 μg: 8 %), calcium carbonate 64 mg per 100 ml (NRV 800 mg: 8 %).
def vitD : Addition := { nutrient := .vitamin .d, form := "cholecalciferol", amount := 40 }
def calcium : Addition := { nutrient := .mineral .calcium, form := "calcium carbonate", amount := 6400 }
def juice : Product := { food := juiceFood, beverage := true, additions := [vitD, calcium], label := fullLabel }
def tonicD : TonicWine := { art44Product := true, marketedBeforeAdoption := true, notified := true }
def tonic : Product := { food := tonicFood, beverage := true, tonicWine := tonicD, additions := [vitD], label := { fullLabel with declared := [.vitamin .d] } }
def shandy : Product := { food := beerFood, beverage := true, additions := [vitD], label := { fullLabel with declared := [.vitamin .d] } }
def apple : Product := { food := appleFood, unprocessed := true, additions := [{ vitD with amount := 200 }], label := { fullLabel with declared := [.vitamin .d] } }

-- Annex I: silicon may be added to food supplements but not to foods; boron is listed.
#guard !inAnnexI (.mineral .silicon)
#guard inAnnexI (.mineral .boron)
#guard inAnnexI (.vitamin .k)
-- Annex II: listed and unlisted forms.
#guard inAnnexII (.vitamin .folicAcid) "calcium-L-methylfolate"
#guard inAnnexII (.vitamin .niacin) "nicotinamide riboside chloride"
#guard !inAnnexII (.vitamin .c) "ascorbic acid powder"
#guard inAnnexII (.mineral .iron) "iron milk caseinate"
#guard !inAnnexII (.mineral .iron) "ferrous oxide"

-- Art. 6(6): the fortified juice complies (7.5 % suffices for a beverage).
#guard compliant noMeasures juice
-- The same amounts in a cereal bar would be too low (15 % per 100 g needed).
#guard !compliant noMeasures { juice with beverage := false }
-- Unless the bar is a single-portion pack giving 15 % per portion.
#guard compliant noMeasures { juice with beverage := false, singlePortion := true, additions := [{ vitD with perPortion := 75 }, { calcium with perPortion := 12000 }] }
-- Half the vitamin D (4 %): below 7.5 % of the NRV per 100 ml.
#guard !compliant noMeasures { juice with additions := [{ vitD with amount := 20 }, calcium] }
-- A derogating minimum amount set by measure replaces the significant amount.
#guard compliant { minDerogation := fun _ => some 15 } { juice with additions := [{ vitD with amount := 20 }, { calcium with amount := 30 }] }
-- Sodium has no NRV, so no significant amount floor applies.
#guard compliant noMeasures { juice with additions := [{ nutrient := .mineral .sodium, form := "sodium citrate", amount := 1 }], label := { fullLabel with declared := [.mineral .sodium] } }
-- Art. 6(1): an illustrative maximum of 2 μg of vitamin D per 100 ml.
#guard !compliant { max := fun n => if n == .vitamin .d then some 200 else none } { juice with additions := [{ vitD with amount := 250 }, calcium] }
-- Art. 3(1): silicon dioxide added to a soft drink.
#guard !compliant noMeasures { juice with additions := [{ nutrient := .mineral .silicon, form := "silicon dioxide", amount := 1000 }] }
-- Art. 3(2): a form that is not bio-available.
#guard !compliant noMeasures { juice with additions := [{ vitD with bioavailable := false }, calcium] }
-- Art. 5: purity criteria not met.
#guard !compliant noMeasures { juice with additions := [{ vitD with purityOk := false }, calcium] }

-- Art. 4(a): vitamin D sprayed on fresh apples.
#guard !compliant noMeasures apple
#guard !art4Ok apple
-- Art. 4(b): a shandy at 1.2 % vol. may be fortified.
#guard art4Ok shandy
-- At 1.3 % vol. it may not.
#guard !art4Ok { shandy with food := { beerFood with alcoholTenths := 13 } }
-- Art. 4(b)(i) to (iii): the notified tonic wine keeps its vitamins.
#guard art4Ok tonic
#guard compliant noMeasures tonic
-- ... unless it bears a nutrition or health claim.
#guard !art4Ok { tonic with label := { tonic.label with mentions := [.nutritionOrHealthClaim] } }
-- ... or was never notified under Art. 11.
#guard !art4Ok { tonic with tonicWine := { tonicD with notified := false } }
-- Art. 4, second subparagraph: category excluded by measure.
#guard !art4Ok { juice with excludedByMeasure := true }

-- Art. 7(1): "a normal diet does not give you enough vitamin D".
#guard !compliant noMeasures { juice with label := { fullLabel with mentions := [.dietCannotProvide] } }
-- Art. 7(2): misleading about nutritional merit.
#guard !art7Ok { juice with label := { fullLabel with mentions := [.misleadingNutritionalMerit] } }
-- Art. 7(4): "with added vitamin D" is allowed.
#guard compliant noMeasures { juice with label := { fullLabel with mentions := [.additionStatement] } }
-- Art. 7(3): no nutrition declaration.
#guard !art7Ok { juice with label := { fullLabel with nutritionItems := [] } }
-- Art. 7(3): calcium added but its total amount not declared.
#guard !art7Ok { juice with label := { fullLabel with declared := [.vitamin .d] } }

-- Art. 1(2): a vitamin D supplement is outside Chapter II.
#guard vmOk noMeasures { juice with foodSupplement := true, additions := [{ vitD with amount := 1 }], label := {} }
-- But Annex III Part A applies to supplements: yohimbe capsules.
#guard !compliant noMeasures { juice with foodSupplement := true, otherUses := [{ substance := .yohimbe }] }

-- Annex III Part B: green tea extract with 300 mg EGCG per daily portion and the warnings.
#guard otherOk { substance := .greenTeaEGCG, amount := 300000 }
-- 800 mg or more is not allowed.
#guard !otherOk { substance := .greenTeaEGCG, amount := 800000 }
-- Warnings missing.
#guard !otherOk { substance := .greenTeaEGCG, amount := 300000, labelRequirementsMet := false }
-- Aqueous extract comparable to a traditional infusion: outside the entry.
#guard otherOk { substance := .greenTeaEGCG, amount := 900000, aqueousTraditional := true }
-- Red yeast rice: 2.9 mg of monacolins per portion allowed, 3 mg not.
#guard otherOk { substance := .monacolins, amount := 2900 }
#guard !otherOk { substance := .monacolins, amount := 3000 }
-- Trans fat: 2 g per 100 g of fat is the limit for consumer food; B2B supply is not limited.
#guard otherOk { substance := .industrialTransFat, amount := 2000 }
#guard !otherOk { substance := .industrialTransFat, amount := 2100 }
#guard otherOk { substance := .industrialTransFat, amount := 5000, forConsumerOrRetail := false }
-- Part C alone: senna preparations not yet prohibited.
#guard otherOk { substance := .cassiaSenna }
#guard Substance.partC .cassiaSenna && !Substance.partA .cassiaSenna
-- Aloe leaf preparations with hydroxyanthracene derivatives: Part A.
#guard !otherOk { substance := .aloeLeafHydroxyanthracene }
-- An unlisted substance (caffeine) is not caught by Annex III.
#guard otherOk { substance := .other "caffeine" }

-- Art. 8(5): listings in force 8.4.2021 (2021/468), 22.6.2022 (2022/860), 21.12.2022 (2022/2340).
#guard partCListed .rheum == some ⟨2021, 4, 8⟩
#guard partCListed .monacolins == some ⟨2022, 6, 22⟩
#guard partCListed .greenTeaEGCG == some ⟨2022, 12, 21⟩
#guard Date.ofDays (partCDecisionDeadline ⟨2021, 4, 8⟩) == ⟨2025, 4, 8⟩
-- The window for Rheum ended on 8.4.2025, but the substance is still in Part C and still lawful.
#guard partCWindowEnded .rheum ⟨2026, 12, 11⟩
#guard otherOk { substance := .rheum }
#guard !partCWindowEnded .greenTeaEGCG ⟨2026, 12, 11⟩
#guard !partCWindowEnded .yohimbe ⟨2030, 1, 1⟩

-- Art. 9(2): eight items in the Register.
#guard registerItems.length == 8
-- Art. 10: a ban on fortified juice based on national fortification rules is precluded.
#guard !tradeRestrictionAllowed true true
#guard tradeRestrictionAllowed false true
-- Art. 12(3): measure notified on 15 March 2026, no negative opinion.
#guard !nationalMeasureAllowed ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ false
#guard nationalMeasureAllowed ⟨2026, 3, 15⟩ ⟨2026, 9, 16⟩ false
#guard !nationalMeasureAllowed ⟨2026, 3, 15⟩ ⟨2027, 1, 1⟩ true
-- Art. 13(3).
#guard safeguardMayContinue false
-- Art. 15: the juice and a green tea drink may be subject to label notification.
#guard monitoringNotifiable juice
#guard monitoringNotifiable { food := appleFood, otherUses := [{ substance := .greenTeaEGCG }] }
#guard !monitoringNotifiable { food := appleFood }

-- Art. 17(1): derogation in 2012, spent in 2015.
#guard art17Allowed ⟨2012, 5, 1⟩ true true false
#guard !art17Allowed ⟨2012, 5, 1⟩ true true true
#guard !art17Allowed ⟨2015, 1, 1⟩ true true false
-- Art. 18: stock labelled in May 2007, expiry June 2009.
#guard oldStockMarketable ⟨2007, 5, 1⟩ ⟨2009, 6, 30⟩ ⟨2009, 6, 1⟩
#guard !oldStockMarketable ⟨2007, 5, 1⟩ ⟨2010, 6, 30⟩ ⟨2010, 1, 5⟩
#guard !oldStockMarketable ⟨2007, 8, 1⟩ ⟨2009, 6, 30⟩ ⟨2009, 6, 1⟩

end EuLaw.Food.AddedNutrientsTests
