import EuLawLean.Food.NutritionHealthClaims

/-!
# Tests for the Nutrition and Health Claims Regulation (EC) No 1924/2006

Realistic cases for Arts. 1(2), 4(3), 7, 9, 10, 12, 14, 16 to 18, 21, 28 and 29 and the Annex.
-/

namespace EuLaw.Food.NutritionHealthClaimsTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Food.FoodInformation EuLaw.Food.NutritionHealthClaims

-- Fixtures.
def yoghurt : Food := { name := "skimmed yoghurt", ingredients := [], largestSurface := 9000, netQuantity := 500 }
def wine : Food := { name := "Dornfelder", ingredients := [], largestSurface := 20000, netQuantity := 750, liquid := true, alcoholTenths := 120 }
def bread : Food := { name := "loose bread", ingredients := [], largestSurface := 0, netQuantity := 500, prepacked := false }

def yoghurtC : Composition := { energyKcal := 45, fat := 400, saturates := 260, sugars := 4500, protein := 4500, sodium := 50 }
def milkC : Composition := { energyKcal := 46, fat := 1600, saturates := 1100, sugars := 4800, protein := 3400, sodium := 44, semiSkimmedMilk := true }
def table : Composition := { energyKcal := 0, sodium := 1, otherWater := true }
def chips : Composition := { energyKcal := 540, fat := 34000, saturates := 3000, sodium := 600 }
def lightChips : Composition := { energyKcal := 480, fat := 22000, saturates := 2000, sodium := 600 }

-- Annex: low fat 3 g / 1,5 g, 1,8 g for semi-skimmed milk.
#guard lowFat false yoghurtC
#guard fatFree yoghurtC
#guard lowFat true milkC
#guard !lowFat true { milkC with semiSkimmedMilk := false }
#guard !lowFat true { milkC with fat := 1900 }

-- Annex: low energy 40 kcal / 20 kcal; energy-free only for liquids.
#guard !lowEnergy false yoghurtC
#guard lowEnergy true { energyKcal := 20 }
#guard !lowEnergy true { energyKcal := 21 }
#guard energyFree true { energyKcal := 1 }
#guard !energyFree false { energyKcal := 1 }

-- Annex: low sugars 5 g / 2,5 g, sugars-free 0,5 g.
#guard lowSugars false yoghurtC
#guard !lowSugars true milkC
#guard sugarsFree { energyKcal := 1, sugars := 500 }

-- Annex: sodium; a table water with 1 mg/100 ml is low sodium but not very low sodium.
#guard lowSodium table
#guard !veryLowSodium table
#guard sodiumFree table
#guard !veryLowSodium yoghurtC
#guard !lowSodium chips

-- Annex: low saturated fat needs the 10 % energy condition too.
#guard lowSaturatedFat false yoghurtC
#guard !lowSaturatedFat true milkC

-- Annex: fibre and protein; yoghurt (40 %) and milk (30 % of energy from protein) are high in protein, bread (14 %) only a source.
#guard highProtein yoghurtC
#guard sourceOfProtein milkC
#guard highProtein milkC
#guard sourceOfProtein { energyKcal := 250, protein := 9000 } && !highProtein { energyKcal := 250, protein := 9000 }
#guard sourceOfFibre { energyKcal := 200, fibre := 3000 }
#guard !highFibre { energyKcal := 200, fibre := 5000 }
#guard highFibre { energyKcal := 30, fibre := 1000 }

-- Annex: omega-3 needs per 100 g and per 100 kcal; walnut-oil spread vs salmon.
#guard sourceOfOmega3 { energyKcal := 200, ala := 700 }
#guard !sourceOfOmega3 { energyKcal := 900, ala := 2000 }
#guard highOmega3 { energyKcal := 200, epaDha := 1500 }

-- Annex: high monounsaturated fat (olive oil: 73 % of fatty acids, nearly all energy from fat).
#guard highFatType 45 73000 { energyKcal := 884, fattyAcids := 100000, mono := 73000 }
#guard !highFatType 45 40000 { energyKcal := 884, fattyAcids := 100000, mono := 40000 }

-- Annex: vitamins and minerals (the significant amount is an input).
#guard sourceOfMicronutrient { energyKcal := 50, micronutrient := 8, significantAmount := 8 }
#guard !highMicronutrient { energyKcal := 50, micronutrient := 15, significantAmount := 8 }

-- Annex: reduced fat 30 %, sodium 25 %; light chips have 35 % less fat.
#guard reducedOk .fat lightChips chips
#guard !reducedOk .sodium lightChips chips
#guard reducedOk .sodium { chips with sodium := 450 } chips
#guard !reducedOk .fat { chips with fat := 24000 } chips
-- Annex: reduced sugars, energy must not be higher.
#guard !reducedOk .sugars { energyKcal := 100, sugars := 1000 } { energyKcal := 90, sugars := 5000 }
-- Annex: micronutrients, 10 % of the reference value (NRV 800).
#guard reducedOk .micronutrient { energyKcal := 1, micronutrient := 100, nrv := 800 } { energyKcal := 1, micronutrient := 180 }

-- Art. 9 and Annex: light needs a similar product, the indication and a fair comparison.
def lightUse : ClaimUse := { claim := .light .fat, similar := some chips, characteristicIndicated := true }
#guard annexOk false lightChips lightUse
#guard !annexOk false lightChips { lightUse with characteristicIndicated := false }
#guard !annexOk false lightChips { lightUse with similar := none }
#guard !annexOk false lightChips { lightUse with comparison := { sameCategory := false } }

-- Annex: '99 % fat-free' is banned; no added sugars needs the naturally occurring sugars statement.
#guard !annexOk false yoghurtC { claim := .fatFree, percentFatFreeWording := true }
#guard annexOk false yoghurtC { claim := .fatFree }
#guard !annexOk false yoghurtC { claim := .noAddedSugars }
#guard annexOk false yoghurtC { claim := .noAddedSugars, naturalSugarsIndicated := true }

-- Art. 7: nutrition labelling needed, except for non-prepacked food (Art. 1(2)).
#guard nutritionClaimPermitted yoghurt yoghurtC {} {} { claim := .highProtein }
#guard !nutritionClaimPermitted yoghurt yoghurtC {} { nutritionLabelling := false } { claim := .highProtein }
#guard nutritionClaimPermitted bread { energyKcal := 250, fibre := 7000 } {} { nutritionLabelling := false } { claim := .highFibre }

-- Art. 4(3): a 12 % wine may not bear 'low sugars', but a reduced energy claim is open.
#guard wine.alcoholic
#guard !nutritionClaimPermitted wine { energyKcal := 80, sugars := 200 } {} {} { claim := .lowSugars }
#guard !nutritionClaimPermitted wine { energyKcal := 50 } {} {} { claim := .reduced .energy, similar := some { energyKcal := 80 } }
#guard nutritionClaimPermitted wine { energyKcal := 50 } {} {} { claim := .reduced .energy, similar := some { energyKcal := 80 }, characteristicIndicated := true }
#guard nutritionClaimPermitted wine { energyKcal := 50 } {} {} { claim := .energyReduced, similar := some { energyKcal := 80 }, characteristicIndicated := true }
#guard nutritionClaimPermitted wine { energyKcal := 50 } {} {} { claim := .lowAlcohol, nationalRulesOk := true }
-- Art. 4(3), C-544/10 Deutsches Weintor: 'easily digestible' (a health claim) on wine is banned.
def digestible : HealthClaimUse := { kind := .function, listed := true, balancedDietStatement := true, quantityAndPattern := true }
#guard !healthClaimPermitted wine {} {} digestible
#guard healthClaimPermitted yoghurt {} {} digestible
-- A non-alcoholic beer (0,5 %) is not caught by Art. 4(3).
#guard healthClaimPermitted { wine with alcoholTenths := 5 } {} {} digestible

-- Art. 10(2): the mandatory statements for prepacked food; Art. 1(2) exempts loose bread from (a), (b).
#guard !healthClaimPermitted yoghurt {} {} { digestible with balancedDietStatement := false }
#guard healthClaimPermitted bread {} {} { digestible with balancedDietStatement := false, quantityAndPattern := false }

-- Art. 12: weight loss rate and individual doctors.
#guard !healthClaimPermitted yoghurt {} {} { digestible with kind := .slimming, weightLossRate := true }
#guard !healthClaimPermitted yoghurt {} {} { digestible with individualDoctor := true }

-- Art. 14(2): disease risk reduction needs the multiple risk factors statement.
#guard !healthClaimPermitted yoghurt {} {} { digestible with kind := .diseaseRiskReduction }
#guard healthClaimPermitted yoghurt {} {} { digestible with kind := .diseaseRiskReduction, multipleRiskFactors := true }

-- Art. 10(3): 'good for you' only with a specific listed claim.
#guard !healthClaimPermitted yoghurt {} {} { digestible with kind := .generalWellBeing }
#guard healthClaimPermitted yoghurt {} {} { digestible with kind := .generalWellBeing, accompaniedBySpecific := true }

-- Arts. 13 and 14: procedures.
#guard HealthClaimKind.procedure .children = .art15to17
#guard HealthClaimKind.procedure .newScience = .art18
#guard HealthClaimKind.procedure .psychological = .art13List

-- Art. 3: a misleading claim fails even if the Annex is met.
#guard !nutritionClaimPermitted yoghurt yoghurtC { misleading := true } {} { claim := .highProtein }

-- Art. 15(2)(a)(i): valid application received Monday 2 March 2026: acknowledgement by Monday 16 March.
#guard Date.ofDays (acknowledgementDeadline [] ⟨2026, 3, 2⟩) = ⟨2026, 3, 16⟩
-- Art. 16(1): opinion due 2 August 2026 is a Sunday, so Monday 3 August 2026.
#guard Date.ofDays (opinionDeadline [] ⟨2026, 3, 2⟩ none) = ⟨2026, 8, 3⟩
-- Art. 16(1): information received 15 July 2026: two months later, Tuesday 15 September 2026.
#guard Date.ofDays (opinionDeadline [] ⟨2026, 3, 2⟩ (some ⟨2026, 7, 15⟩)) = ⟨2026, 9, 15⟩
-- Information received early: the five months still apply.
#guard opinionDeadline [] ⟨2026, 3, 2⟩ (some ⟨2026, 4, 1⟩) = opinionDeadline [] ⟨2026, 3, 2⟩ none
-- Art. 17(1): opinion received 15 September 2026: draft by Monday 16 November 2026 (15th is a Sunday).
#guard Date.ofDays (commissionDeadline [] ⟨2026, 9, 15⟩) = ⟨2026, 11, 16⟩
-- Art. 16(6): opinion published 1 October 2026: comments until Monday 2 November 2026 (31 October is a Saturday).
#guard Date.ofDays (commentsDeadline [] ⟨2026, 10, 1⟩) = ⟨2026, 11, 2⟩
-- Art. 18(3): five months, or six with an extension; 15 days for the applicant.
#guard art18OpinionDeadline [] ⟨2026, 3, 2⟩ false < art18OpinionDeadline [] ⟨2026, 3, 2⟩ true
#guard Date.ofDays (applicantDeadline [] ⟨2026, 4, 1⟩) = ⟨2026, 4, 16⟩
#guard acknowledgementDeadline [] ⟨2026, 3, 2⟩ < opinionDeadline [] ⟨2026, 3, 2⟩ none

-- Art. 21: data protected until 5 years after authorisation.
#guard dataProtected ⟨2021, 6, 10⟩ ⟨2026, 6, 10⟩
#guard !dataProtected ⟨2021, 6, 10⟩ ⟨2026, 6, 11⟩

-- Art. 23(3): six months after notification.
#guard !nationalMeasureAllowed ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ false
#guard nationalMeasureAllowed ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ false
#guard !nationalMeasureAllowed ⟨2026, 1, 15⟩ ⟨2026, 9, 1⟩ true

-- Art. 28(2): old trade marks until 19 January 2022.
#guard art28_2Allowed ⟨2003, 5, 1⟩ ⟨2022, 1, 19⟩
#guard !art28_2Allowed ⟨2003, 5, 1⟩ ⟨2022, 1, 20⟩
#guard !art28_2Allowed ⟨2005, 1, 1⟩ ⟨2010, 1, 1⟩

-- Art. 29.
#guard inForce < applies

-- Composition from a 1169/2011 declaration (tenths of a gram): 0,3 g salt is 0,12 g sodium.
#guard (Composition.ofNutrients { fat := 5, saturates := 1, carbohydrate := 100, sugars := 30, protein := 80, salt := 3 }).sodium = 120
#guard lowSodium (Composition.ofNutrients { fat := 5, saturates := 1, carbohydrate := 100, sugars := 30, protein := 80, salt := 3 })

end EuLaw.Food.NutritionHealthClaimsTests
