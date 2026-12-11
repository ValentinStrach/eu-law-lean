import EuLawLean.Food.SpecificGroups

/-!
# Tests for Regulation (EU) No 609/2013 (food for specific groups)

Realistic cases for Arts. 2 to 4, 9, 10, 11 (with Delegated Regulation 2016/127), 15, 16, 18,
20, 21 and 22.
-/

namespace EuLaw.Food.SpecificGroupsTests

open EuLaw.Time EuLaw.Food EuLaw.Food.SpecificGroups

-- Art. 2(2)(a), (b): ages in completed months.
#guard isInfant 11 && !isInfant 12
#guard isYoungChild 12 && isYoungChild 35 && !isYoungChild 36 && !isYoungChild 6

-- Art. 2(2)(c) to (h): product fixtures.
def firstMilk : ProductFacts := { firstMonths := true, soleNutrition := true }
def followOnMilk : ProductFacts := { fromComplementaryFeeding := true, principalLiquid := true }
def riceCereal : ProductFacts := { weaning := true, cerealType := some .simpleCereal }
def vegetablePuree : ProductFacts := { weaning := true }
def growingUpMilk : ProductFacts := { weaning := true, milkDrinkYoungChildren := true }
def pkuFormula : ProductFacts :=
  { forPatients := true, limitedCapacity := true, normalDietInsufficient := true }
-- C-418/21: a product only alleviating symptoms (general benefit) is not FSMP.
def symptomRelief : ProductFacts :=
  { forPatients := true, generalBenefitOnly := true, normalDietInsufficient := true }
def dietShake : ProductFacts := { weightReduction := true, replacesWholeDiet := true }
-- A meal replacement (not the whole daily diet) is not total diet replacement.
def mealBar : ProductFacts := { weightReduction := true }

#guard classify firstMilk = some .infantFormula
#guard classify followOnMilk = some .followOnFormula
#guard classify riceCereal = some .processedCerealBasedFood
#guard classify vegetablePuree = some .babyFood
#guard classify growingUpMilk = none
#guard classify pkuFormula = some .specialMedical
#guard classify symptomRelief = none
#guard classify dietShake = some .totalDietReplacement
#guard classify mealBar = none
#guard (Kind.specialMedical).category = .specialMedical
#guard (Kind.babyFood).category = Category.weaningFood

-- Art. 3: a Commission decision placing a growing-up milk in the scope as baby food prevails.
#guard classifyWith (some (some .babyFood)) growingUpMilk = some .babyFood
#guard !inScope none growingUpMilk
#guard inScope none pkuFormula

-- Art. 4(3): national restrictions.
#guard !nationalRestrictionAllowed true .composition
#guard nationalRestrictionAllowed false .labelling
#guard nationalRestrictionAllowed true .other

-- Arts. 9(5), (6) and 10: communications.
def plainLabel : Communication := { medium := .labelling }
def curesColic : Communication := { medium := .advertising, diseaseProperty := true }
def curesColicForDoctors : Communication := { curesColic with professionalsOnly := true }
def babyPhotoLabel : Communication := { medium := .labelling, idealising := true }
def babyPhotoAdvert : Communication := { medium := .advertising, idealising := true }
#guard art9_5Ok plainLabel
#guard !art9_5Ok curesColic
#guard art9_5Ok curesColicForDoctors
#guard !art10Ok .infantFormula babyPhotoLabel
#guard !art10Ok .followOnFormula babyPhotoLabel
#guard art10Ok .followOnFormula babyPhotoAdvert
#guard !art10Ok .infantFormula babyPhotoAdvert
#guard art10Ok .babyFood babyPhotoLabel
#guard !art10Ok .followOnFormula { medium := .presentation, discouragesBreastfeeding := true }

-- Art. 11(1)(c), Delegated Regulation 2016/127, Arts. 8 and 9: claims and statements.
def tin : FoodInformation.Food :=
  { name := "Infant formula", ingredients := [], largestSurface := 30000, netQuantity := 800 }
def proteinClaim : Communication :=
  { medium := .labelling, claims := [.nutrition .sourceOfProtein] }
def lactoseFreeLabel : Communication := { medium := .labelling, statements := [.lactoseFree] }
def dhaLabel : Communication := { medium := .labelling, statements := [.containsDHA] }

-- Non-vacuity: a compliant infant formula, labelled in 2026.
def formula2026 : Product :=
  { kind := .infantFormula, label := tin, communications := [plainLabel],
    placedOrLabelled := ⟨2026, 3, 1⟩ }
#guard mayBePlaced formula2026
-- Art. 8: the same tin with a protein claim may not be placed.
def formulaClaim2026 : Product := { formula2026 with communications := [proteinClaim] }
#guard !mayBePlaced formulaClaim2026
-- Art. 8 covers only infant formula: follow-on formula may carry the claim (subject to 1924/2006).
def followOnClaim2026 : Product := { formulaClaim2026 with kind := .followOnFormula }
#guard mayBePlaced followOnClaim2026
-- Art. 21(1), second subparagraph: a tin labelled in 2019, before 22 February 2020, is not
-- reached by Art. 8; it still needs to comply with Directive 2006/141/EC (an input here).
def formulaClaim2019 : Product := { formulaClaim2026 with placedOrLabelled := ⟨2019, 11, 4⟩ }
#guard mayBePlaced formulaClaim2019
#guard !mayBePlaced { formulaClaim2019 with compliesOldActs := false }
-- From the date of application the old Directive no longer matters.
#guard mayBePlaced { formula2026 with compliesOldActs := false }
-- Art. 14 as amended by 2021/572: a hydrolysate formula labelled in 2021 is not reached by Art. 8.
def hydrolysate2021 : Product :=
  { formulaClaim2026 with hydrolysate := true, placedOrLabelled := ⟨2021, 6, 1⟩ }
#guard mayBePlaced hydrolysate2021
#guard !mayBePlaced { hydrolysate2021 with placedOrLabelled := ⟨2022, 2, 22⟩ }
-- Art. 9(2): "lactose free" at 2,0 mg/100 kJ needs the galactosaemia warning for cow's milk.
def lactoseFree2026 : Product :=
  { formula2026 with communications := [lactoseFreeLabel], formula := { lactose := 200 } }
#guard !mayBePlaced lactoseFree2026
#guard mayBePlaced { lactoseFree2026 with formula := { lactose := 200, galactosaemiaWarning := true } }
#guard mayBePlaced { lactoseFree2026 with formula := { lactose := 200, soyaIsolate := true } }
#guard !mayBePlaced { lactoseFree2026 with formula := { lactose := 300, soyaIsolate := true } }
-- Art. 9(3): the DHA statement only before 22 February 2025.
def dha2024 : Product :=
  { formula2026 with communications := [dhaLabel], placedOrLabelled := ⟨2024, 12, 1⟩ }
#guard mayBePlaced dha2024
#guard !mayBePlaced { dha2024 with placedOrLabelled := ⟨2025, 2, 22⟩ }
-- Art. 4(2): sold loose at retail.
#guard !mayBePlaced { formula2026 with label := { tin with prepacked := false } }
#guard mayBePlaced { formula2026 with label := { tin with prepacked := false }, retail := false }
-- Art. 6(1): unsafe food.
#guard !mayBePlaced { formula2026 with safety := ⟨true, false⟩ }

-- Art. 12 of Delegated Regulation 2016/127: notification.
#guard del127NotificationRequired .infantFormula false false true
#guard del127NotificationRequired .followOnFormula true false false
#guard !del127NotificationRequired .followOnFormula true false true
#guard !del127NotificationRequired .followOnFormula false false false

-- Art. 15 and the Annex.
#guard mayAdd unionListSample "cholecalciferol" (.listed .vitamin) .formula true
#guard mayAdd unionListSample "L-carnitine" (.listed .carnitineTaurine) .dietReplacement true
#guard !mayAdd unionListSample "cholecalciferol" (.listed .vitamin) .formula false
#guard !mayAdd unionListSample "cholecalciferol" (.listed .mineral) .formula true
#guard !mayAdd unionListSample "methylcobalamin" (.listed .vitamin) .specialMedical true
#guard mayAdd unionListSample "lutein" .other .formula true
#guard unionListSample.length = 27
#guard vitaminB12Forms.all fun n => unionListSample.any (·.name == n)
-- Art. 16(1): update of the list.
#guard !mayAdd (removeSubstance unionListSample "inositol") "inositol" (.listed .cholineInositol) .weaningFood true
#guard mayAdd (addSubstance [] ⟨"calcium L-methylfolate", .vitamin, [.formula]⟩) "calcium L-methylfolate" (.listed .vitamin) .formula true

-- Art. 18: periods.
#guard delegationPeriodEnd 1 = ⟨2023, 7, 19⟩
#guard oppositionDeadline 2 = ⟨2028, 4, 19⟩
#guard revocationEffective ⟨2026, 3, 31⟩ none = ⟨2026, 4, 1⟩
#guard objectionEnd ⟨2026, 1, 15⟩ false = ⟨2026, 3, 15⟩
#guard objectionEnd ⟨2026, 1, 15⟩ true = ⟨2026, 5, 15⟩
#guard delegatedActEntersIntoForce ⟨2026, 1, 15⟩ ⟨2026, 3, 16⟩ false false false
#guard !delegatedActEntersIntoForce ⟨2026, 1, 15⟩ ⟨2026, 3, 16⟩ true false false
#guard delegatedActEntersIntoForce ⟨2026, 1, 15⟩ ⟨2026, 2, 1⟩ false false true
#guard urgentActApplies false && !urgentActApplies true

-- Arts. 20 and 22: dates.
#guard entryIntoForce = ⟨2013, 7, 19⟩
#guard articleAppliesFrom 18 ⟨2020, 2, 22⟩ = ⟨2013, 7, 19⟩
#guard articleAppliesFrom 10 ⟨2020, 2, 22⟩ = ⟨2016, 7, 20⟩
#guard repealDate (fun _ => ⟨2020, 2, 22⟩) .dir2009_39 = ⟨2016, 7, 20⟩
#guard repealDate (fun _ => ⟨2020, 2, 22⟩) .dir2006_141 = ⟨2020, 2, 22⟩
#guard dir2006_141AppliesUntil true = ⟨2022, 2, 21⟩
#guard !dir96_8Applies true ⟨2017, 1, 1⟩ ⟨2022, 10, 27⟩
#guard dir96_8Applies false ⟨2017, 1, 1⟩ ⟨2022, 10, 27⟩

-- Art. 21: stocks.
def oldDieteticStock : Stock :=
  { inArt1_1 := true, compliesNew := false, compliesOld := true, compliesDelegated := false,
    placedOrLabelled := ⟨2016, 5, 1⟩ }
#guard transitionalMarketing ⟨2020, 2, 22⟩ oldDieteticStock
#guard !transitionalMarketing ⟨2020, 2, 22⟩ { oldDieteticStock with stockLeft := false }
#guard !transitionalMarketing ⟨2020, 2, 22⟩ { oldDieteticStock with placedOrLabelled := ⟨2016, 7, 20⟩ }
def formulaStock2019 : Stock :=
  { inArt1_1 := true, compliesNew := true, compliesOld := true, compliesDelegated := false,
    placedOrLabelled := ⟨2019, 11, 4⟩ }
#guard transitionalMarketing ⟨2020, 2, 22⟩ formulaStock2019
#guard !transitionalMarketing ⟨2020, 2, 22⟩ { formulaStock2019 with placedOrLabelled := ⟨2020, 3, 1⟩ }
-- Art. 21(2): food outside Art. 1(1) (e.g. former dietetic food) labelled before 20 July 2016.
#guard transitionalMarketing ⟨2020, 2, 22⟩ { oldDieteticStock with inArt1_1 := false }

end EuLaw.Food.SpecificGroupsTests
