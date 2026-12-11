import EuLawLean.Food.Chocolate

/-!
# Tests for Directive 2000/36/EC (cocoa and chocolate products)

Realistic cases for Arts. 2, 3, 4, 6, 8 and 9 and Annexes I and II. Weights in grams per bar (pralines in tenths of a gram).
-/

namespace EuLaw.Food.ChocolateTests

open EuLaw.Time EuLaw.Food EuLaw.Food.Chocolate

-- Annex I(A)(3)(a): a 70 % dark bar of 100 g (42 g cocoa butter, 28 g non-fat cocoa solids).
def dark70 : Recipe := { cocoaButter := 42, nonFatCocoa := 28, sugars := 29, rest := 1 }
#guard qualifies false .chocolate (.solid dark70)
#guard qualifies false .couvertureChocolate (.solid dark70)
#guard !qualifies false .milkChocolate (.solid dark70)
#guard eligibleNames false (.solid dark70) = [.chocolate, .couvertureChocolate]

-- Annex I(A)(3)(a): 34 % total cocoa solids is not chocolate.
def dark34 : Recipe := { cocoaButter := 20, nonFatCocoa := 14, sugars := 66 }
#guard !qualifies false .chocolate (.solid dark34)

-- Annex I(A)(3)(b): flakes with 32 % cocoa solids.
def flakes : Recipe := { cocoaButter := 18, nonFatCocoa := 14, sugars := 68, granulesOrFlakes := true }
#guard qualifies false .chocolateVermicelli (.solid flakes)
#guard !qualifies false .chocolate (.solid flakes)

-- Annex I(A)(4)(a): a standard milk chocolate (30 % cocoa, 20 % milk solids, 4,5 % milk fat).
def milk30 : Recipe :=
  { cocoaButter := 24, nonFatCocoa := 6, milkFat := 4, milkNonFat := 16, sugars := 49, rest := 1 }
#guard qualifies false .milkChocolate (.solid milk30)
#guard !qualifies false .familyMilkChocolate (.solid milk30)
#guard !qualifies false .creamChocolate (.solid milk30)
#guard eligibleNames false (.solid milk30) = [.milkChocolate]
-- Nuts outside Gianduja go to Section B, not to the nut fields.
#guard !qualifies false .milkChocolate (.solid { milk30 with wholeNuts := 10 })
#guard qualifies false .milkChocolate (.solid { milk30 with sectionB := 10 })

-- Annex I(A)(4)(a): 24 % total fat fails the 25 % total fat minimum.
def milkLean : Recipe :=
  { cocoaButter := 20, nonFatCocoa := 6, milkFat := 4, milkNonFat := 16, sugars := 54 }
#guard !qualifies false .milkChocolate (.solid milkLean)

-- Annex I(A)(4)(c): cream chocolate with 6 % milk fat; skimmed milk chocolate with 1 %.
def cream : Recipe :=
  { cocoaButter := 22, nonFatCocoa := 6, milkFat := 6, milkNonFat := 14, sugars := 52 }
-- With 20 % milk solids and 6 % milk fat it also meets family milk chocolate (the definitions overlap).
#guard eligibleNames false (.solid cream) = [.milkChocolate, .creamChocolate, .familyMilkChocolate]
def skimmed : Recipe :=
  { cocoaButter := 25, nonFatCocoa := 5, milkFat := 1, milkNonFat := 18, sugars := 51 }
#guard qualifies false .skimmedMilkChocolate (.solid skimmed)
#guard eligibleNames false (.solid skimmed) = [.skimmedMilkChocolate]

-- Annex I(A)(5): family milk chocolate (20 % cocoa, 25 % milk solids, 5 % milk fat).
def family : Recipe :=
  { cocoaButter := 20, nonFatCocoa := 3, milkFat := 5, milkNonFat := 20, sugars := 52 }
#guard qualifies false .familyMilkChocolate (.solid family)
#guard eligibleNames false (.solid family) = [.familyMilkChocolate]

-- Annex I(A)(6): white chocolate (25 % cocoa butter, 20 % milk solids, 4 % milk fat).
def white : Recipe := { cocoaButter := 25, milkFat := 4, milkNonFat := 16, sugars := 55 }
#guard eligibleNames false (.solid white) = [.whiteChocolate]
-- 3 % milk fat is not enough.
#guard !qualifies false .whiteChocolate (.solid { white with milkFat := 3, milkNonFat := 17 })

-- Annex I(A)(3)(b): Gianduja, 30 % ground hazelnuts, chocolate part 60 g of which 33 % cocoa.
def gianduja : Recipe :=
  { cocoaButter := 13, nonFatCocoa := 7, sugars := 40, groundHazelnuts := 30, wholeNuts := 10 }
#guard qualifies false .giandujaChocolate (.solid gianduja)
-- 45 % ground hazelnuts is too much.
#guard !qualifies false .giandujaChocolate (.solid { gianduja with groundHazelnuts := 45, wholeNuts := 0, sugars := 35 })

-- Annex I(A)(8), (9): chocolate a la taza with 6 % starch; 12 % starch only for familiar.
def taza : Recipe := { cocoaButter := 22, nonFatCocoa := 16, sugars := 56, flourStarch := 6 }
#guard qualifies false .chocolateALaTaza (.solid taza)
#guard qualifies false .chocolateFamiliarALaTaza (.solid taza)
#guard !qualifies false .chocolate (.solid taza)
def familiar : Recipe := { cocoaButter := 19, nonFatCocoa := 13, sugars := 56, flourStarch := 12 }
#guard !qualifies false .chocolateALaTaza (.solid familiar)
#guard qualifies false .chocolateFamiliarALaTaza (.solid familiar)

-- Annex I(B)(1): almonds (Section B) at a third of the bar are within 40 %; 44 % is not.
def almond : Recipe := { dark70 with sectionB := 50 }
#guard qualifies false .chocolate (.solid almond)
#guard !qualifies false .chocolate (.solid { dark70 with sectionB := 80 })
-- Annex I(B)(1): no animal fat other than milk fat; (B)(2) no chocolate-mimicking flavouring.
#guard !qualifies false .chocolate (.solid { dark70 with animalFatNotMilk := true })
#guard !qualifies false .chocolate (.solid { dark70 with mimickingFlavouring := true })

-- Art. 2(1), Annex II: 5 % shea fat is allowed; 6 % is not; a non-listed fat never.
def withShea : Recipe := { dark70 with vegetableFat := 5, fats := [.shea], sugars := 24 }
#guard qualifies false .chocolate (.solid withShea)
#guard !qualifies false .chocolate (.solid { withShea with vegetableFat := 6, sugars := 23 })
#guard !qualifies false .chocolate (.solid { withShea with fats := [.other] })
#guard !qualifies false .chocolate (.solid { withShea with fatsMeetCriteria := false })
-- Annex II: coconut oil only for ice-cream chocolate and where allowed.
def coating : Recipe := { withShea with fats := [.coconut], forIceCream := true }
#guard qualifies true .chocolate (.solid coating)
#guard !qualifies false .chocolate (.solid coating)

-- Annex I(A)(1): cocoa butter analysis.
#guard qualifies false .cocoaButter (.butter ⟨150, 40, false⟩)
#guard !qualifies false .cocoaButter (.butter ⟨150, 40, true⟩)
#guard !qualifies false .cocoaButter (.butter ⟨180, 30, false⟩)

-- Annex I(A)(2): cocoa powder with 22 % cocoa butter on 95 g dry matter; fat-reduced at 11 %.
def powder22 : CocoaPowder := { cocoaButter := 21, dryMatter := 95, water := 5, total := 100 }
def powder11 : CocoaPowder := { cocoaButter := 11, dryMatter := 96, water := 4, total := 100 }
#guard eligibleNames false (.powder powder22) = [.cocoaPowder]
#guard eligibleNames false (.powder powder11) = [.fatReducedCocoa]
#guard !qualifies false .cocoaPowder (.powder { powder22 with water := 10, dryMatter := 90 })

-- Annex I(A)(2)(c), (d): 35 % cocoa powder mix and 28 % drinking chocolate.
def mix35 : CocoaMix := { powder := powder22, powderWeight := 35, total := 100 }
def drink28 : CocoaMix := { powder := powder11, powderWeight := 28, total := 100 }
#guard eligibleNames false (.mix mix35) = [.powderedChocolate, .drinkingChocolate]
#guard eligibleNames false (.mix drink28) = [.drinkingChocolate]

-- Annex I(A)(7): 100 g of milk chocolate around 60 g of caramel (62,5 % chocolate); a biscuit
-- inside is excluded.
def caramelBar : Composite := { chocolate := milk30, chocolateName := .milkChocolate, other := 60 }
#guard qualifies false .filledChocolate (.composite caramelBar)
#guard !qualifies false .filledChocolate (.composite { caramelBar with otherKind := .biscuit })
-- Annex I(A)(7): less than 25 % chocolate.
#guard !qualifies false .filledChocolate (.composite { caramelBar with other := 400 })

-- Annex I(A)(10): a 25 g praline, 10 g milk chocolate on 15 g biscuit (40 % chocolate); it is a
-- praline, not filled chocolate.
def praline : Composite := { caramelBar with mouthful := true, otherKind := .biscuit, other := 150 }
#guard qualifies false .praline (.composite praline)
#guard !qualifies false .filledChocolate (.composite praline)

-- Art. 2(2): label for the shea bar, ingredients x-height 1,2 mm.
def sheaStatement : VegFatStatement := ⟨true, true, true, true, true, 120⟩
def sheaLabel : ChocolateLabel :=
  { name := .chocolate, vegFat := some sheaStatement, cocoaSolids := some 7000 }
#guard labelOk false .otherMemberState false (.solid withShea) sheaLabel 120
-- Smaller lettering, or no bold, fails.
#guard !labelOk false .otherMemberState false (.solid withShea) { sheaLabel with vegFat := some { sheaStatement with xHeight := 90 } } 120
#guard !labelOk false .otherMemberState false (.solid withShea) { sheaLabel with vegFat := some { sheaStatement with bold := false } } 120
#guard !labelOk false .otherMemberState false (.solid withShea) { sheaLabel with vegFat := none } 120

-- Art. 3(3): the dark bar must state its cocoa solids; 70 % declared is right, 75 % overstates.
def darkLabel : ChocolateLabel := { name := .chocolate, cocoaSolids := some 7000 }
#guard labelOk false .otherMemberState false (.solid dark70) darkLabel 120
#guard !labelOk false .otherMemberState false (.solid dark70) { darkLabel with cocoaSolids := some 7500 } 120
#guard !labelOk false .otherMemberState false (.solid dark70) { darkLabel with cocoaSolids := none } 120
-- Art. 3(3): white chocolate needs no statement.
#guard labelOk false .otherMemberState false (.solid white) { name := .whiteChocolate } 120

-- Art. 3(5): quality descriptor on the 70 % bar (43 % total, 26 % cocoa butter met).
#guard labelOk false .otherMemberState false (.solid dark70) { darkLabel with qualityDescriptor := true } 120
-- Art. 3(5): a 36 % chocolate may not carry it.
def dark36 : Recipe := { cocoaButter := 20, nonFatCocoa := 16, sugars := 64 }
#guard !labelOk false .otherMemberState false (.solid dark36) { name := .chocolate, cocoaSolids := some 3600, qualityDescriptor := true } 120

-- C-47/09: 'pure chocolate' is barred; a neutral statement elsewhere is fine if true.
#guard !labelOk false .otherMemberState false (.solid dark70) { darkLabel with pure := true } 120
#guard labelOk false .otherMemberState false (.solid dark70) { darkLabel with noOtherVegetableFats := true } 120
#guard !labelOk false .otherMemberState false (.solid withShea) { sheaLabel with noOtherVegetableFats := true } 120

-- Art. 3(1), Annex I(A)(4)(d): family milk chocolate sold as 'milk chocolate' in Ireland.
def familyAsMilk : ChocolateLabel := { name := .milkChocolate, cocoaSolids := some 2300, milkSolids := some 2000 }
#guard labelOk false .ireland true (.solid family) familyAsMilk 120
#guard !labelOk false .otherMemberState true (.solid family) familyAsMilk 120
#guard !labelOk false .ireland true (.solid family) { familyAsMilk with milkSolids := none } 120

-- Art. 3(4), Annex I(A)(2)(d): fat-reduced drinking chocolate.
def drinkLabel : ChocolateLabel :=
  { name := .drinkingChocolate, cocoaSolids := some 2600, cocoaButterContent := some 1100, fatReducedTerm := true }
#guard labelOk false .otherMemberState false (.mix drink28) drinkLabel 120
#guard !labelOk false .otherMemberState false (.mix drink28) { drinkLabel with fatReducedTerm := false } 120
#guard !labelOk false .otherMemberState false (.mix drink28) { drinkLabel with cocoaButterContent := none } 120

-- Art. 3, first sentence: combined with Regulation 1169/2011 through FoodInformation.
def barFood : FoodInformation.Food :=
  { name := "Dark chocolate 70 %", ingredients := [{ name := "cocoa mass" }], largestSurface := 12000, netQuantity := 100 }
def barLabel : FoodInformation.Label :=
  { shown := [.name, .ingredients, .netQuantity, .date, .operator, .nutrition], xHeight := 120 }
#guard fullyCompliant false .otherMemberState false (.solid dark70) barFood barLabel darkLabel
#guard !fullyCompliant false .otherMemberState false (.solid dark70) barFood { barLabel with shown := [.name] } darkLabel

-- Art. 3(1), second subparagraph; Art. 3(2).
#guard additionalUseOk true false && !additionalUseOk true true
#guard assortmentNameOk [.chocolate, .milkChocolate, .filledChocolate, .praline]
#guard !assortmentNameOk [.chocolate, .chocolateALaTaza]

-- Art. 4.
#guard nationalMeasureAllowed .malta .milkChocolateForFamily
#guard !nationalMeasureAllowed .otherMemberState .milkChocolateForFamily
#guard nationalMeasureAllowed .otherMemberState .coconutOilForIceCream

-- Arts. 6 to 9.
#guard inForce = published
#guard transposedInTime ⟨2003, 8, 2⟩ && !transposedInTime ⟨2003, 8, 3⟩
#guard marketingLawful ⟨2003, 1, 1⟩ false none false = none
#guard marketingLawful ⟨2004, 1, 1⟩ true none false = some true
#guard delegationActive ⟨2020, 1, 1⟩ none none
#guard !delegationActive ⟨2020, 1, 1⟩ (some 0) none
#guard !delegationActive ⟨2020, 1, 1⟩ none (some (revocationEffective ⟨2019, 5, 2⟩ none))
-- Art. 6(5): notified 15 January 2026; objections until 15 March, or 15 May if extended.
#guard objectionDeadline ⟨2026, 1, 15⟩ false = ⟨2026, 3, 15⟩
#guard objectionDeadline ⟨2026, 1, 15⟩ true = ⟨2026, 5, 15⟩
#guard delegatedActMayEnter ⟨2026, 1, 15⟩ ⟨2026, 3, 16⟩ false false false
#guard !delegatedActMayEnter ⟨2026, 1, 15⟩ ⟨2026, 3, 16⟩ true false false
#guard delegatedActMayEnter ⟨2026, 1, 15⟩ ⟨2026, 2, 1⟩ false false true

end EuLaw.Food.ChocolateTests
