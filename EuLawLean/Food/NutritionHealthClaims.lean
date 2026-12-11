import EuLawLean.Food.FoodInformation
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Nutrition and Health Claims Regulation (EC) No 1924/2006

Regulation (EC) No 1924/2006 of the European Parliament and of the Council of 20 December 2006
on nutrition and health claims made on foods (OJ L 404, 30.12.2006, p. 9, corrected by OJ L 12,
18.1.2007, p. 3), ELI <http://data.europa.eu/eli/reg/2006/1924/oj>.

Source: consolidated version 02006R1924-20141213 (13 December 2014), retrieved from CELLAR.
Amending acts included there: Regulation 107/2008 (regulatory procedure with scrutiny),
Regulation 109/2008 (Art. 14(1): claims on children's development; Art. 28(6)), Commission Regulation 116/2010 (omega-3 and unsaturated fat claims in the Annex),
Regulation 1169/2011 (Art. 7 now refers to Arts. 30 to 34 of that Regulation) and Commission
Regulation 1047/2012 (the claim 'no added sodium/salt' and the extra conditions for 'reduced
saturated fat' and 'reduced sugars'). CELLAR records no amending act after 1047/2012, so the
version used is the text in force.

Checked figures and rules:
* Art. 1(2): non-prepacked food (and food packed at the point of sale): Art. 7 and
  Art. 10(2)(a), (b) do not apply.
* Art. 2(2): claim, nutrition claim, health claim, reduction of disease risk claim.
* Art. 3: the five general prohibitions (false or misleading, doubt about other foods, excess
  consumption, balanced diet insufficient, fear), as Boolean inputs.
* Art. 4(3): beverages with more than 1,2 % by volume of alcohol bear no health claim, and only
  nutrition claims on low alcohol, reduced alcohol or reduced energy; Art. 4(4): national rules
  for low or reduced alcohol claims.
* Art. 5(1), (2) and Art. 6(1): general conditions and substantiation, as Boolean inputs.
* Art. 7: nutrition labelling is mandatory with a claim, except for generic advertising.
* Art. 8(1) and the Annex: only listed nutrition claims, with the Annex conditions (low energy
  40 kcal/100 g or 20 kcal/100 ml; energy-reduced 30 %; energy-free 4 kcal/100 ml; low fat 3 g
  or 1,5 g, 1,8 g for semi-skimmed milk; fat-free 0,5 g and no 'X % fat-free'; low saturated
  fat 1,5 g or 0,75 g and at most 10 % of energy; saturated fat-free 0,1 g; low sugars 5 g or
  2,5 g; sugars-free 0,5 g; no added sugars; low sodium 0,12 g, 2 mg/100 ml for waters other
  than natural mineral waters; very low sodium 0,04 g, not for waters; sodium-free 0,005 g; no
  added sodium; source of fibre 3 g/100 g or 1,5 g/100 kcal; high fibre 6 g or 3 g/100 kcal;
  source of protein 12 % of energy; high protein 20 %; source of and high vitamins or minerals;
  increased 30 %; reduced 30 %, micronutrients 10 % of the reference value, sodium 25 %;
  reduced saturated fat and reduced sugars extra conditions; light; omega-3; high mono-,
  poly- and unsaturated fat).
* Art. 9: comparative claims (same category, range of foods, difference stated, same quantity).
* Art. 10(1), (2), (3): health claims only if authorised and listed, with the four mandatory
  statements, general well-being only with a listed specific claim.
* Art. 12: no claim that health could be affected by not consuming the food, no rate or amount
  of weight loss, no recommendation of individual doctors.
* Arts. 13 and 14: kinds of health claims and the list or procedure that governs each;
  Art. 14(2): the multiple risk factors statement.
* Art. 15(2)(a)(i): acknowledgement within 14 days; Art. 16(1): EFSA opinion within five
  months of a valid application, extended by up to two months following receipt of requested
  information; Art. 16(6): comments within 30 days of publication; Art. 17(1): Commission draft
  within two months of the opinion; Art. 17(3)(a): restricted authorisations expire after five
  years.
* Art. 18(3): Art. 13(5) applications: five months, extendable by one month, 15 days for the
  applicant; Art. 18(4): decision within two months of the opinion.
* Art. 21: five years of data protection from the date of authorisation.
* Art. 23(3): national measures may be taken six months after notification.
* Art. 28(2): trade marks existing before 1 January 2005 until 19 January 2022.
* Art. 29: entry into force on the twentieth day after publication (19 January 2007),
  application from 1 July 2007.

Case law: C-544/10 Deutsches Weintor (6 September 2012), operative part read on CELLAR: (1)
'health claim' in the first subparagraph of Art. 4(3) covers a description such as 'easily
digestible' accompanied by a reference to the reduced content of substances frequently
perceived by consumers as harmful; (2) the absolute ban on such a claim for wine, even if
correct, is compatible with Art. 6(1) TEU. Here: `alcohol_no_health_claim`.

Units: masses in mg per 100 g or 100 ml, energy in kcal per 100 g or 100 ml, alcohol in tenths
of a percent by volume (as in `FoodInformation.Food`). `FoodInformation.Nutrients` is kept in
tenths of a gram, which cannot hold 0,005 g or 0,04 g of sodium, hence `Composition` with a
converter `Composition.ofNutrients`.

Assumptions:
* Art. 16(1): the extended time limit ends two months after receipt of the requested
  information, but never before the original five months: `max` of the two.
* Art. 18(3): "five months ... extended by up to one month" is read as six months from receipt.
* Arts. 21(1), 17(3)(a) and 23(3): the five years and the six months end on the same-numbered
  day (Reg 1182/71, Art. 3(2)(c)) without the working-day shift of Art. 3(4), since they bound
  a protection or a waiting time rather than a time limit for an act.
* Periods are computed with Regulation 1182/71 (Art. 3(4) and (5): last day moved to a working
  day), on a list of public holidays given as a parameter.
* Art. 4(3): 'light' or 'reduced' energy and 'energy-reduced' are reductions of the energy
  content; low energy and energy-free are not.
* Annex: per-100-kcal, per-100-g and per-100-ml figures are applied to the declared value per
  100 g (solids) or 100 ml (liquids, `Food.liquid`); energy-free is only for liquids
  ("per 100 ml"); sodium-free is applied to the declared value whatever the form.
* Annex, source of fibre, protein: with zero energy, a per-energy condition requires some fibre
  or protein.
* Annex, 'should': the 2 mg/100 ml limit for waters and the 'contains naturally occurring
  sugars' indication are treated as binding.
* Annex, vitamins and minerals: the significant amount (formerly the Annex to Directive
  90/496/EEC) and the reference value are inputs per claim; 'liquid' does not switch to the
  beverage value automatically.
* Art. 1(2): `Food.prepacked = false` covers all the non-prepacked cases of Art. 1(2).
* Art. 3, 5, 6, 9, 10(2)(c), (d) and 12 are qualitative: Boolean inputs.

Not modelled: nutrient profiles (Art. 4(1), (2)), Art. 4(5) restrictions, table-top sweetener
limits, 'contains' and 'naturally' claims, the content of the Union lists of health claims,
trade marks and generic descriptors (Art. 1(3), (4)), committee procedure (Art. 25), the
Register (Art. 20), safeguard (Art. 24) and the other transitional rules of Art. 28.
-/

namespace EuLaw.Food.NutritionHealthClaims

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Food.FoodInformation

/-! ## Composition (Annex) -/

/-- Annex: the composition relevant to nutrition claims, per 100 g or 100 ml, masses in mg,
    energy in kcal. `fattyAcids` is the total of fatty acids; `micronutrient`,
    `significantAmount` and `nrv` refer to the vitamin or mineral claimed, in one unit. -/
structure Composition where
  energyKcal : Nat
  fat : Nat := 0
  saturates : Nat := 0
  trans : Nat := 0
  sugars : Nat := 0
  /-- 'With no added sugars': added mono- or disaccharides or a food used for sweetening. -/
  addedSugars : Bool := false
  sodium : Nat := 0
  /-- 'No added sodium/salt': added sodium or salt, or an ingredient containing it. -/
  addedSodium : Bool := false
  fibre : Nat := 0
  protein : Nat := 0
  /-- Alpha-linolenic acid. -/
  ala : Nat := 0
  /-- Sum of eicosapentaenoic and docosahexaenoic acid. -/
  epaDha : Nat := 0
  fattyAcids : Nat := 0
  mono : Nat := 0
  poly : Nat := 0
  micronutrient : Nat := 0
  significantAmount : Nat := 0
  nrv : Nat := 0
  semiSkimmedMilk : Bool := false
  /-- Water other than a natural mineral water within Directive 80/777/EEC. -/
  otherWater : Bool := false
  naturalMineralWater : Bool := false
  deriving DecidableEq, Repr

/-- Annex, with Art. 7: a composition from a declaration under Regulation 1169/2011 (tenths of
    a gram; sodium = salt / 2,5, Annex I point 11 of that Regulation). -/
def Composition.ofNutrients (n : Nutrients) : Composition :=
  { energyKcal := n.kcal, fat := n.fat * 100, saturates := n.saturates * 100,
    sugars := n.sugars * 100, sodium := n.salt * 40, fibre := n.fibre * 100,
    protein := n.protein * 100 }

/-- Annex, low saturated fat: sum of saturated and trans fatty acids. -/
def satTrans (c : Composition) : Nat := c.saturates + c.trans

/-- Annex, LOW ENERGY: at most 40 kcal/100 g (solids) or 20 kcal/100 ml (liquids). -/
def lowEnergy (liquid : Bool) (c : Composition) : Bool :=
  decide (c.energyKcal ≤ if liquid then 20 else 40)

/-- Annex, ENERGY-FREE: at most 4 kcal/100 ml. -/
def energyFree (liquid : Bool) (c : Composition) : Bool :=
  liquid && decide (c.energyKcal ≤ 4)

/-- Annex, LOW FAT: the limit, 3 g/100 g, 1,5 g/100 ml, 1,8 g/100 ml for semi-skimmed milk. -/
def lowFatLimit (liquid : Bool) (c : Composition) : Nat :=
  if liquid then (if c.semiSkimmedMilk then 1800 else 1500) else 3000

/-- Annex, LOW FAT. -/
def lowFat (liquid : Bool) (c : Composition) : Bool := decide (c.fat ≤ lowFatLimit liquid c)

/-- Annex, FAT-FREE: at most 0,5 g per 100 g or 100 ml. -/
def fatFree (c : Composition) : Bool := decide (c.fat ≤ 500)

/-- Annex, LOW SATURATED FAT: saturated plus trans at most 1,5 g/100 g or 0,75 g/100 ml, and
    at most 10 % of energy (9 kcal per g of fat). -/
def lowSaturatedFat (liquid : Bool) (c : Composition) : Bool :=
  decide (satTrans c ≤ if liquid then 750 else 1500) && decide (9 * satTrans c ≤ 100 * c.energyKcal)

/-- Annex, SATURATED FAT-FREE: saturated plus trans at most 0,1 g per 100 g or 100 ml. -/
def saturatedFatFree (c : Composition) : Bool := decide (satTrans c ≤ 100)

/-- Annex, LOW SUGARS: at most 5 g/100 g or 2,5 g/100 ml. -/
def lowSugars (liquid : Bool) (c : Composition) : Bool :=
  decide (c.sugars ≤ if liquid then 2500 else 5000)

/-- Annex, SUGARS-FREE: at most 0,5 g per 100 g or 100 ml. -/
def sugarsFree (c : Composition) : Bool := decide (c.sugars ≤ 500)

/-- Annex, WITH NO ADDED SUGARS (composition part). -/
def noAddedSugars (c : Composition) : Bool := !c.addedSugars

/-- Annex, LOW SODIUM/SALT: at most 0,12 g, or 2 mg/100 ml for waters other than natural
    mineral waters. -/
def lowSodium (c : Composition) : Bool := decide (c.sodium ≤ if c.otherWater then 2 else 120)

/-- Annex, VERY LOW SODIUM/SALT: at most 0,04 g; not for natural mineral waters and other
    waters. -/
def veryLowSodium (c : Composition) : Bool :=
  !c.otherWater && !c.naturalMineralWater && decide (c.sodium ≤ 40)

/-- Annex, SODIUM-FREE or SALT-FREE: at most 0,005 g per 100 g. -/
def sodiumFree (c : Composition) : Bool := decide (c.sodium ≤ 5)

/-- Annex, NO ADDED SODIUM/SALT (added by Regulation 1047/2012): none added and at most
    0,12 g. -/
def noAddedSodium (c : Composition) : Bool := !c.addedSodium && decide (c.sodium ≤ 120)

/-- Annex, SOURCE OF FIBRE: at least 3 g/100 g or 1,5 g/100 kcal. -/
def sourceOfFibre (c : Composition) : Bool :=
  decide (3000 ≤ c.fibre) || (decide (0 < c.fibre) && decide (1500 * c.energyKcal ≤ 100 * c.fibre))

/-- Annex, HIGH FIBRE: at least 6 g/100 g or 3 g/100 kcal. -/
def highFibre (c : Composition) : Bool :=
  decide (6000 ≤ c.fibre) || (decide (0 < c.fibre) && decide (3000 * c.energyKcal ≤ 100 * c.fibre))

/-- Annex, SOURCE OF PROTEIN: at least 12 % of energy from protein (4 kcal per g), that is
    `protein (mg) * 4 / 1000 ≥ 0,12 * energy`, or `protein ≥ 30 * energy`. -/
def sourceOfProtein (c : Composition) : Bool :=
  decide (0 < c.protein) && decide (30 * c.energyKcal ≤ c.protein)

/-- Annex, HIGH PROTEIN: at least 20 % of energy from protein (`protein ≥ 50 * energy`). -/
def highProtein (c : Composition) : Bool :=
  decide (0 < c.protein) && decide (50 * c.energyKcal ≤ c.protein)

/-- Annex, SOURCE OF [VITAMIN/MINERAL]: at least the significant amount. -/
def sourceOfMicronutrient (c : Composition) : Bool :=
  decide (0 < c.significantAmount) && decide (c.significantAmount ≤ c.micronutrient)

/-- Annex, HIGH [VITAMIN/MINERAL]: at least twice the 'source of' value. -/
def highMicronutrient (c : Composition) : Bool :=
  decide (0 < c.significantAmount) && decide (2 * c.significantAmount ≤ c.micronutrient)

/-- Annex, SOURCE OF OMEGA-3 FATTY ACIDS (Regulation 116/2010): 0,3 g ALA, or 40 mg EPA plus
    DHA, per 100 g and per 100 kcal. -/
def sourceOfOmega3 (c : Composition) : Bool :=
  (decide (300 ≤ c.ala) && decide (300 * c.energyKcal ≤ 100 * c.ala)) ||
  (decide (40 ≤ c.epaDha) && decide (40 * c.energyKcal ≤ 100 * c.epaDha))

/-- Annex, HIGH OMEGA-3 FATTY ACIDS: 0,6 g ALA or 80 mg EPA plus DHA, per 100 g and
    per 100 kcal. -/
def highOmega3 (c : Composition) : Bool :=
  (decide (600 ≤ c.ala) && decide (600 * c.energyKcal ≤ 100 * c.ala)) ||
  (decide (80 ≤ c.epaDha) && decide (80 * c.energyKcal ≤ 100 * c.epaDha))

/-- Annex, HIGH MONO-, POLY- or UNSATURATED FAT: at least `pct` % of the fatty acids from the
    fat `x`, which provides more than 20 % of energy (9 kcal per g). -/
def highFatType (pct x : Nat) (c : Composition) : Bool :=
  decide (pct * c.fattyAcids ≤ 100 * x) && decide (200 * c.energyKcal < 9 * x)

/-! ## Comparative claims (Annex, reduced, increased, light; Art. 9) -/

/-- Annex, REDUCED [NUTRIENT]: what is reduced. -/
inductive Reducible where
  | energy | fat | saturatedFat | sugars | sodium | micronutrient
  deriving DecidableEq, Repr

/-- Annex, REDUCED [NUTRIENT] and ENERGY-REDUCED: the claimed food `c` against a similar
    product `r`: at least 30 % less (for energy, the ENERGY-REDUCED entry, whose indication of
    the characteristics is checked in `annexOk`); micronutrients: a difference of 10 % of the reference
    value; sodium: 25 %; reduced saturated fat also needs no more trans fat; reduced sugars no
    more energy (both added by Regulation 1047/2012). -/
def reducedOk : Reducible → Composition → Composition → Bool
  | .energy, c, r => decide (0 < r.energyKcal) && decide (100 * c.energyKcal ≤ 70 * r.energyKcal)
  | .fat, c, r => decide (0 < r.fat) && decide (100 * c.fat ≤ 70 * r.fat)
  | .saturatedFat, c, r =>
      decide (0 < satTrans r) && decide (100 * satTrans c ≤ 70 * satTrans r) &&
      decide (c.trans ≤ r.trans)
  | .sugars, c, r =>
      decide (0 < r.sugars) && decide (100 * c.sugars ≤ 70 * r.sugars) &&
      decide (c.energyKcal ≤ r.energyKcal)
  | .sodium, c, r => decide (0 < r.sodium) && decide (100 * c.sodium ≤ 75 * r.sodium)
  | .micronutrient, c, r => decide (0 < c.nrv) && decide (c.nrv ≤ 10 * (r.micronutrient - c.micronutrient))

/-- Annex, INCREASED [NUTRIENT]: the nutrients modelled. -/
inductive Increasable where
  | fibre | protein
  deriving DecidableEq, Repr

/-- Annex, INCREASED [NUTRIENT]: the 'source of' conditions and at least 30 % more than a
    similar product. -/
def increasedOk : Increasable → Composition → Composition → Bool
  | .fibre, c, r => sourceOfFibre c && decide (130 * r.fibre ≤ 100 * c.fibre)
  | .protein, c, r => sourceOfProtein c && decide (130 * r.protein ≤ 100 * c.protein)

/-- Art. 9: the comparison made by a comparative claim. -/
structure Comparison where
  /-- Art. 9(1): foods of the same category. -/
  sameCategory : Bool := true
  /-- Art. 9(1), (2): a range of foods of that category, including other brands, which cannot
      bear the claim. -/
  rangeOfFoods : Bool := true
  /-- Art. 9(1): the difference in nutrient or energy is stated. -/
  differenceStated : Bool := true
  /-- Art. 9(1): same quantity of food. -/
  sameQuantity : Bool := true
  deriving DecidableEq, Repr

/-- Art. 9: the comparison is lawful. -/
def art9Ok (k : Comparison) : Bool :=
  k.sameCategory && k.rangeOfFoods && k.differenceStated && k.sameQuantity

/-! ## Nutrition claims (Art. 8 and Annex) -/

/-- Art. 8(1) and the Annex: the nutrition claims modelled; `lowAlcohol` and `reducedAlcohol`
    are the claims of Art. 4(3), (4), which are not in the Annex. -/
inductive NutritionClaim where
  | lowEnergy | energyReduced | energyFree
  | lowFat | fatFree | lowSaturatedFat | saturatedFatFree
  | lowSugars | sugarsFree | noAddedSugars
  | lowSodium | veryLowSodium | sodiumFree | noAddedSodium
  | sourceOfFibre | highFibre | sourceOfProtein | highProtein
  | sourceOfMicronutrient | highMicronutrient
  | increased (n : Increasable) | reduced (n : Reducible) | light (n : Reducible)
  | sourceOfOmega3 | highOmega3 | highMonounsaturated | highPolyunsaturated | highUnsaturated
  | lowAlcohol | reducedAlcohol
  deriving DecidableEq, Repr

/-- Art. 9: claims that compare with other foods. -/
def NutritionClaim.isComparative : NutritionClaim → Bool
  | .energyReduced | .increased _ | .reduced _ | .light _ => true
  | _ => false

/-- Annex: the composition conditions of the claims that do not compare (false for the
    comparative claims and for alcohol claims). -/
def absoluteOk (liquid : Bool) (k : NutritionClaim) (c : Composition) : Bool :=
  match k with
  | .lowEnergy => lowEnergy liquid c
  | .energyFree => energyFree liquid c
  | .lowFat => lowFat liquid c
  | .fatFree => fatFree c
  | .lowSaturatedFat => lowSaturatedFat liquid c
  | .saturatedFatFree => saturatedFatFree c
  | .lowSugars => lowSugars liquid c
  | .sugarsFree => sugarsFree c
  | .noAddedSugars => noAddedSugars c
  | .lowSodium => lowSodium c
  | .veryLowSodium => veryLowSodium c
  | .sodiumFree => sodiumFree c
  | .noAddedSodium => noAddedSodium c
  | .sourceOfFibre => sourceOfFibre c
  | .highFibre => highFibre c
  | .sourceOfProtein => sourceOfProtein c
  | .highProtein => highProtein c
  | .sourceOfMicronutrient => sourceOfMicronutrient c
  | .highMicronutrient => highMicronutrient c
  | .sourceOfOmega3 => sourceOfOmega3 c
  | .highOmega3 => highOmega3 c
  | .highMonounsaturated => highFatType 45 c.mono c
  | .highPolyunsaturated => highFatType 45 c.poly c
  | .highUnsaturated => highFatType 70 (c.mono + c.poly) c
  | _ => false

/-- Art. 8(1), Art. 9 and the Annex: one use of a nutrition claim on a label or in an
    advertisement. -/
structure ClaimUse where
  claim : NutritionClaim
  /-- Annex, reduced, increased, light, energy-reduced: the similar product compared with. -/
  similar : Option Composition := none
  /-- Art. 9. -/
  comparison : Comparison := {}
  /-- Annex, ENERGY-REDUCED and LIGHT: indication of the characteristics that make the food
      reduced or light. -/
  characteristicIndicated : Bool := false
  /-- Annex, WITH NO ADDED SUGARS: 'CONTAINS NATURALLY OCCURRING SUGARS'. -/
  naturalSugarsIndicated : Bool := false
  /-- Annex, FAT-FREE: the claim is worded 'X % fat-free'. -/
  percentFatFreeWording : Bool := false
  /-- Art. 4(4): the claim complies with the applicable national rules on alcohol claims. -/
  nationalRulesOk : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(1) and the Annex: the claim is listed and its conditions are met. -/
def annexOk (liquid : Bool) (c : Composition) (u : ClaimUse) : Bool :=
  match u.claim with
  | .energyReduced =>
      match u.similar with
      | some r => reducedOk .energy c r && u.characteristicIndicated && art9Ok u.comparison
      | none => false
  | .reduced n =>
      match u.similar with
      | some r =>
          reducedOk n c r && (n != .energy || u.characteristicIndicated) && art9Ok u.comparison
      | none => false
  | .light n =>
      match u.similar with
      | some r => reducedOk n c r && u.characteristicIndicated && art9Ok u.comparison
      | none => false
  | .increased n =>
      match u.similar with
      | some r => increasedOk n c r && art9Ok u.comparison
      | none => false
  | .fatFree => fatFree c && !u.percentFatFreeWording
  | .noAddedSugars => noAddedSugars c && (c.sugars == 0 || u.naturalSugarsIndicated)
  | .lowAlcohol | .reducedAlcohol => u.nationalRulesOk
  | k => absoluteOk liquid k c

/-! ## General principles (Arts. 3 to 7) -/

/-- Arts. 3, 5 and 6(1): the qualitative conditions, as Boolean inputs. -/
structure Principles where
  /-- Art. 3(a). -/
  misleading : Bool := false
  /-- Art. 3(b). -/
  doubtsAboutOtherFoods : Bool := false
  /-- Art. 3(c). -/
  encouragesExcess : Bool := false
  /-- Art. 3(d). -/
  dietInsufficient : Bool := false
  /-- Art. 3(e). -/
  exploitsFear : Bool := false
  /-- Art. 5(1)(a). -/
  beneficialEffectShown : Bool := true
  /-- Art. 5(1)(b), (d). -/
  significantQuantity : Bool := true
  /-- Art. 5(1)(c). -/
  bioavailable : Bool := true
  /-- Art. 5(2). -/
  understoodByAverageConsumer : Bool := true
  /-- Art. 5(3): refers to the food ready for consumption. -/
  readyForConsumption : Bool := true
  /-- Art. 6(1). -/
  substantiated : Bool := true
  deriving DecidableEq, Repr

/-- Art. 3: none of the five prohibitions applies. -/
def art3Ok (g : Principles) : Bool :=
  !g.misleading && !g.doubtsAboutOtherFoods && !g.encouragesExcess && !g.dietInsufficient &&
  !g.exploitsFear

/-- Art. 5 and Art. 6(1): the general conditions are fulfilled. -/
def art5Ok (g : Principles) : Bool :=
  g.beneficialEffectShown && g.significantQuantity && g.bioavailable &&
  g.understoodByAverageConsumer && g.readyForConsumption && g.substantiated

/-- Art. 7: the presentation of the claim. -/
structure Presentation where
  /-- Art. 7: nutrition labelling under Art. 30(1) of Regulation 1169/2011 is given. -/
  nutritionLabelling : Bool := true
  /-- Art. 7: generic advertising. -/
  genericAdvertising : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7 with Art. 1(2): nutrition labelling is mandatory, except for generic advertising
    and non-prepacked food. -/
def art7Ok (f : Food) (p : Presentation) : Bool :=
  !f.prepacked || p.genericAdvertising || p.nutritionLabelling

/-- Art. 4(3), second subparagraph: the nutrition claims allowed on beverages with more than
    1,2 % alcohol: low alcohol, reduced alcohol and reduced energy. -/
def alcoholClaimAllowed : NutritionClaim → Bool
  | .lowAlcohol | .reducedAlcohol | .energyReduced | .reduced .energy | .light .energy => true
  | _ => false

/-- Art. 4(3): the alcohol restriction (`Food.alcoholic`: more than 1,2 % by volume). -/
def art4_3Ok (f : Food) (k : NutritionClaim) : Bool := !f.alcoholic || alcoholClaimAllowed k

/-- Arts. 3 to 8: a nutrition claim is permitted. -/
def nutritionClaimPermitted (f : Food) (c : Composition) (g : Principles) (p : Presentation)
    (u : ClaimUse) : Bool :=
  art3Ok g && art5Ok g && art7Ok f p && art4_3Ok f u.claim && annexOk f.liquid c u

/-! ## Health claims (Arts. 10 to 14) -/

/-- Arts. 10(3), 13(1), 13(5) and 14(1): the kinds of health claims. -/
inductive HealthClaimKind where
  /-- Art. 13(1)(a): role of a nutrient in growth, development and body functions. -/
  | function
  /-- Art. 13(1)(b): psychological and behavioural functions. -/
  | psychological
  /-- Art. 13(1)(c): slimming, weight control, satiety. -/
  | slimming
  /-- Art. 13(5): based on newly developed evidence or with proprietary data. -/
  | newScience
  /-- Art. 14(1)(a): reduction of disease risk. -/
  | diseaseRiskReduction
  /-- Art. 14(1)(b): children's development and health. -/
  | children
  /-- Art. 10(3): general, non-specific benefits for overall good health. -/
  | generalWellBeing
  deriving DecidableEq, Repr

/-- Arts. 13 to 18: the procedure leading to the list. -/
inductive Procedure where
  /-- Art. 13(3), (4): Community list after consulting EFSA. -/
  | art13List
  /-- Art. 18: inclusion on application, five months for EFSA. -/
  | art18
  /-- Arts. 15 to 17 and 19: full authorisation. -/
  | art15to17
  /-- Art. 10(3): no authorisation, only an accompanying listed claim. -/
  | accompanyingOnly
  deriving DecidableEq, Repr

/-- Arts. 10(3), 13(1), (5) and 14(1): which procedure governs a kind of health claim (claims
    on children's development go through Arts. 15 to 17 even under Art. 13(5)). -/
def HealthClaimKind.procedure : HealthClaimKind → Procedure
  | .function | .psychological | .slimming => .art13List
  | .newScience => .art18
  | .diseaseRiskReduction | .children => .art15to17
  | .generalWellBeing => .accompanyingOnly

/-- Arts. 10, 12 and 14: one use of a health claim. -/
structure HealthClaimUse where
  kind : HealthClaimKind
  /-- Art. 10(1): authorised and included in the list of Art. 13 or 14, conditions met. -/
  listed : Bool := false
  /-- Art. 10(3): accompanied by a specific listed health claim. -/
  accompaniedBySpecific : Bool := false
  /-- Art. 12(a). -/
  suggestsHarmIfNotConsumed : Bool := false
  /-- Art. 12(b). -/
  weightLossRate : Bool := false
  /-- Art. 12(c). -/
  individualDoctor : Bool := false
  /-- Art. 10(2)(a). -/
  balancedDietStatement : Bool := false
  /-- Art. 10(2)(b). -/
  quantityAndPattern : Bool := false
  /-- Art. 10(2)(c): where appropriate, the statement for persons who should avoid the food. -/
  avoidStatementOk : Bool := true
  /-- Art. 10(2)(d): the warning for products risky in excess, where needed. -/
  excessWarningOk : Bool := true
  /-- Art. 14(2): the multiple risk factors statement. -/
  multipleRiskFactors : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12: none of the banned kinds of health claim. -/
def art12Ok (h : HealthClaimUse) : Bool :=
  !h.suggestsHarmIfNotConsumed && !h.weightLossRate && !h.individualDoctor

/-- Art. 10(2), with Art. 1(2) for (a) and (b). -/
def art10_2Ok (f : Food) (h : HealthClaimUse) : Bool :=
  (!f.prepacked || (h.balancedDietStatement && h.quantityAndPattern)) && h.avoidStatementOk &&
  h.excessWarningOk

/-- Arts. 10(1), (3), 13, 14(1), (2): authorisation and the claim-specific statement. -/
def authorisedOk (h : HealthClaimUse) : Bool :=
  match h.kind with
  | .generalWellBeing => h.accompaniedBySpecific
  | .diseaseRiskReduction => h.listed && h.multipleRiskFactors
  | _ => h.listed

/-- Arts. 3 to 7, 4(3) and 10 to 14: a health claim is permitted. -/
def healthClaimPermitted (f : Food) (g : Principles) (p : Presentation) (h : HealthClaimUse) :
    Bool :=
  !f.alcoholic && art3Ok g && art5Ok g && art7Ok f p && art12Ok h && art10_2Ok f h &&
  authorisedOk h

/-! ## Procedure (Arts. 15 to 23) -/

/-- Art. 15(2)(a)(i) and Art. 18(2): acknowledgement of receipt within 14 days (day number). -/
def acknowledgementDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.days 14)

/-- Art. 16(1): EFSA opinion within five months of a valid application; when supplementary
    information was requested (Art. 16(2)) and received on `info`, extended to two months after
    that receipt, never shortened (see Assumptions). -/
def opinionDeadline (hol : List Date) (valid : Date) (info : Option Date) : Nat :=
  match info with
  | none => periodEnd hol valid (.months 5)
  | some d => max (periodEnd hol valid (.months 5)) (periodEnd hol d (.months 2))

/-- Art. 16(6) and Art. 19(2): comments within 30 days of publication of the opinion. -/
def commentsDeadline (hol : List Date) (published : Date) : Nat :=
  periodEnd hol published (.days 30)

/-- Art. 17(1) and Art. 18(4): Commission draft decision (or decision) within two months of
    receiving the opinion. -/
def commissionDeadline (hol : List Date) (opinionReceived : Date) : Nat :=
  periodEnd hol opinionReceived (.months 2)

/-- Art. 18(3): EFSA opinion on an Art. 13(5) claim within five months, or six months if
    extended. -/
def art18OpinionDeadline (hol : List Date) (receipt : Date) (extended : Bool) : Nat :=
  periodEnd hol receipt (.months (if extended then 6 else 5))

/-- Art. 18(3): the applicant supplies requested information within 15 days. -/
def applicantDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.days 15)

/-- Art. 21(1) and Art. 17(3)(a): the last day of the five years from authorisation (data
    protection, expiry of a restricted authorisation), as `Period.lastDay` of Reg 1182/71
    (Art. 3(2)(c)), without the working-day shift of Art. 3(4). -/
def fiveYearsEnd (authorised : Date) : Nat := Period.lastDay authorised (.years 5)

/-- Art. 21(1): proprietary data of the prior applicant are still protected on `d`. -/
def dataProtected (authorised d : Date) : Bool := decide (d.toDays ≤ fiveYearsEnd authorised)

/-- Art. 23(3): a Member State may take notified measures once the six months after
    notification have expired (`Period.lastDay`, Reg 1182/71), if the Commission's opinion is
    not negative. -/
def nationalMeasureAllowed (notified d : Date) (negativeOpinion : Bool) : Bool :=
  !negativeOpinion && decide (Period.lastDay notified (.months 6) < d.toDays)

/-! ## Dates (Arts. 28 and 29) -/

/-- Art. 29: publication in the Official Journal, OJ L 404, 30.12.2006. -/
def published : Date := ⟨2006, 12, 30⟩

/-- Art. 29: entry into force on the twentieth day following publication. -/
def inForce : Date := ⟨2007, 1, 19⟩

/-- Art. 29: application from 1 July 2007. -/
def applies : Date := ⟨2007, 7, 1⟩

/-- Art. 28(2): products bearing trade marks or brand names existing before 1 January 2005
    may be marketed until 19 January 2022 even if not compliant. -/
def art28_2Allowed (tradeMark d : Date) : Bool :=
  decide (tradeMark < ⟨2005, 1, 1⟩) && decide (d ≤ ⟨2022, 1, 19⟩)

/-! ## Theorems -/

/-- Art. 29: twenty days after 30 December 2006 is 19 January 2007. -/
theorem art29_inForce :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Annex: a fat-free food is low in fat. -/
theorem fatFree_lowFat (liquid : Bool) (c : Composition) (h : fatFree c = true) :
    lowFat liquid c = true := by
  simp only [fatFree, lowFat, decide_eq_true_eq] at *
  unfold lowFatLimit
  split
  · split <;> omega
  · omega

/-- Annex: a sugars-free food is low in sugars. -/
theorem sugarsFree_lowSugars (liquid : Bool) (c : Composition) (h : sugarsFree c = true) :
    lowSugars liquid c = true := by
  simp only [sugarsFree, lowSugars, decide_eq_true_eq] at *
  split <;> omega

/-- Annex: an energy-free food is low in energy. -/
theorem energyFree_lowEnergy (liquid : Bool) (c : Composition) (h : energyFree liquid c = true) :
    lowEnergy liquid c = true := by
  simp only [energyFree, lowEnergy, Bool.and_eq_true, decide_eq_true_eq] at *
  split <;> omega

/-- Annex: a very low sodium food is low in sodium (very low sodium excludes waters). -/
theorem veryLowSodium_lowSodium (c : Composition) (h : veryLowSodium c = true) :
    lowSodium c = true := by
  simp only [veryLowSodium, Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at h
  simp only [lowSodium, h.1.1, decide_eq_true_eq]
  simp only [Bool.false_eq_true, ↓reduceIte]
  omega

/-- Annex: outside waters, a sodium-free food is very low in sodium. -/
theorem sodiumFree_veryLowSodium (c : Composition) (hw : c.otherWater = false)
    (hm : c.naturalMineralWater = false) (h : sodiumFree c = true) : veryLowSodium c = true := by
  simp only [sodiumFree, decide_eq_true_eq] at h
  simp only [veryLowSodium, hw, hm, Bool.not_false, Bool.true_and, decide_eq_true_eq]
  omega

/-- Annex: 'no added sodium' implies 'low sodium' outside waters. -/
theorem noAddedSodium_lowSodium (c : Composition) (hw : c.otherWater = false)
    (h : noAddedSodium c = true) : lowSodium c = true := by
  simp only [noAddedSodium, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [lowSodium, hw, Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq]
  omega

/-- Annex: a high fibre food is a source of fibre. -/
theorem highFibre_sourceOfFibre (c : Composition) (h : highFibre c = true) :
    sourceOfFibre c = true := by
  simp only [highFibre, sourceOfFibre, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Annex: a high protein food is a source of protein. -/
theorem highProtein_sourceOfProtein (c : Composition) (h : highProtein c = true) :
    sourceOfProtein c = true := by
  simp only [highProtein, sourceOfProtein, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Annex: 'high omega-3' implies 'source of omega-3'. -/
theorem highOmega3_sourceOfOmega3 (c : Composition) (h : highOmega3 c = true) :
    sourceOfOmega3 c = true := by
  simp only [highOmega3, sourceOfOmega3, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Annex: 'high [vitamin/mineral]' implies 'source of [vitamin/mineral]'. -/
theorem highMicronutrient_source (c : Composition) (h : highMicronutrient c = true) :
    sourceOfMicronutrient c = true := by
  simp only [highMicronutrient, sourceOfMicronutrient, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Annex: 'high monounsaturated fat' implies 'high unsaturated fat' when monounsaturated fat
    is at least 70 % of the fatty acids. -/
theorem highMono_highUnsaturated (c : Composition) (h70 : 70 * c.fattyAcids ≤ 100 * c.mono)
    (h : highFatType 45 c.mono c = true) : highFatType 70 (c.mono + c.poly) c = true := by
  simp only [highFatType, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Annex: the sodium reduction (25 %) is weaker than the general one (30 %), on the same
    numbers. -/
theorem reduced30_reduced25 (c r : Composition) (h0 : 0 < r.sodium)
    (h : 100 * c.sodium ≤ 70 * r.sodium) : reducedOk .sodium c r = true := by
  simp only [reducedOk, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Annex, LIGHT: a light claim is a reduced claim with an indication of the characteristics. -/
theorem light_iff (liquid : Bool) (c : Composition) (u : ClaimUse) (n : Reducible)
    (hk : u.claim = .light n) :
    annexOk liquid c u =
      (annexOk liquid c { u with claim := .reduced n } && u.characteristicIndicated) := by
  simp only [annexOk, hk]
  cases hs : u.similar with
  | none => rfl
  | some r =>
    simp only
    generalize reducedOk n c r = x
    generalize u.characteristicIndicated = y
    generalize art9Ok u.comparison = z
    generalize (n != Reducible.energy) = w
    cases x <;> cases y <;> cases z <;> cases w <;> rfl

/-- Annex, FAT-FREE: 'X % fat-free' is never allowed. -/
theorem percentFatFree_banned (liquid : Bool) (c : Composition) (u : ClaimUse)
    (hk : u.claim = .fatFree) (hw : u.percentFatFreeWording = true) :
    annexOk liquid c u = false := by
  simp [annexOk, hk, hw]

/-- Art. 9 with the Annex: a comparative claim needs a similar product. -/
theorem comparative_needs_similar (liquid : Bool) (c : Composition) (u : ClaimUse)
    (hk : u.claim.isComparative = true) (hs : u.similar = none) : annexOk liquid c u = false := by
  unfold annexOk
  cases h : u.claim <;> simp_all [NutritionClaim.isComparative]

/-- Art. 4(3), first subparagraph (and C-544/10 Deutsches Weintor): a beverage with more than
    1,2 % alcohol bears no health claim. -/
theorem alcohol_no_health_claim (f : Food) (g : Principles) (p : Presentation)
    (h : HealthClaimUse) (ha : f.alcoholic = true) : healthClaimPermitted f g p h = false := by
  simp [healthClaimPermitted, ha]

/-- Art. 4(3), second subparagraph: on such a beverage, only low alcohol, reduced alcohol or
    reduced energy claims are permitted. -/
theorem alcohol_nutrition_claims (f : Food) (c : Composition) (g : Principles) (p : Presentation)
    (u : ClaimUse) (ha : f.alcoholic = true) (h : nutritionClaimPermitted f c g p u = true) :
    alcoholClaimAllowed u.claim = true := by
  simp only [nutritionClaimPermitted, art4_3Ok, ha, Bool.and_eq_true, Bool.not_true,
    Bool.false_or] at h
  exact h.1.2

/-- Art. 12(b): a claim on the rate or amount of weight loss is never permitted. -/
theorem weightLoss_banned (f : Food) (g : Principles) (p : Presentation) (h : HealthClaimUse)
    (hw : h.weightLossRate = true) : healthClaimPermitted f g p h = false := by
  simp [healthClaimPermitted, art12Ok, hw]

/-- Art. 12(a): a claim that health could be affected by not consuming the food is never
    permitted. -/
theorem harmIfNotConsumed_banned (f : Food) (g : Principles) (p : Presentation)
    (h : HealthClaimUse) (hw : h.suggestsHarmIfNotConsumed = true) :
    healthClaimPermitted f g p h = false := by
  simp [healthClaimPermitted, art12Ok, hw]

/-- Art. 14(2): a disease risk reduction claim without the multiple risk factors statement is
    not permitted, even if listed. -/
theorem diseaseRisk_needs_statement (f : Food) (g : Principles) (p : Presentation)
    (h : HealthClaimUse) (hk : h.kind = .diseaseRiskReduction) (hs : h.multipleRiskFactors = false) :
    healthClaimPermitted f g p h = false := by
  simp [healthClaimPermitted, authorisedOk, hk, hs]

/-- Art. 16(1): the extension never shortens the five-month limit. -/
theorem opinion_base_le (hol : List Date) (valid : Date) (info : Option Date) :
    periodEnd hol valid (.months 5) ≤ opinionDeadline hol valid info := by
  cases info with
  | none => exact Nat.le_refl _
  | some d => exact Nat.le_max_left _ _

/-- Art. 16(1) with Reg 1182/71: the opinion is due no earlier than five calendar months after
    receipt. -/
theorem opinion_after_five_months (hol : List Date) (valid : Date) (info : Option Date) :
    (valid.addMonths 5).toDays ≤ opinionDeadline hol valid info :=
  Nat.le_trans (lastDay_le_periodEnd hol valid (.months 5)) (opinion_base_le hol valid info)

/-- Art. 17(1): the Commission deadline is no earlier than two calendar months after the
    opinion. -/
theorem commission_after_two_months (hol : List Date) (d : Date) :
    (d.addMonths 2).toDays ≤ commissionDeadline hol d :=
  lastDay_le_periodEnd hol d (.months 2)

/-- Counterexample, Annex: 'saturated fat-free' does not imply 'low saturated fat', because the
    10 % energy condition applies only to the latter. -/
theorem saturatedFatFree_not_low :
    ∃ c : Composition, saturatedFatFree c = true ∧ lowSaturatedFat false c = false :=
  ⟨{ energyKcal := 0, saturates := 100 }, by decide, by decide⟩

/-- Counterexample, Annex: a water with 4 mg of sodium per 100 ml may be 'sodium-free' but is
    neither 'low sodium' (2 mg for waters) nor 'very low sodium' (barred for waters). -/
theorem sodiumFree_water_not_low :
    ∃ c : Composition, sodiumFree c = true ∧ lowSodium c = false ∧ veryLowSodium c = false :=
  ⟨{ energyKcal := 0, sodium := 4, otherWater := true }, by decide, by decide, by decide⟩

/-- Non-vacuity, Art. 4(3): a 5 % beer may bear 'energy-reduced' against a similar beer, but
    not 'low fat'. -/
theorem beer_witness :
    let beer : Food := { name := "light beer", ingredients := [], largestSurface := 20000,
                         netQuantity := 330, liquid := true, alcoholTenths := 50 }
    let c : Composition := { energyKcal := 29 }
    let r : Composition := { energyKcal := 43 }
    nutritionClaimPermitted beer c {} {}
        { claim := .energyReduced, similar := some r, characteristicIndicated := true } = true ∧
      nutritionClaimPermitted beer c {} {} { claim := .lowFat } = false := by
  decide

/-- Non-vacuity, Annex: a bran cereal that is high in fibre, a source of protein, low in fat
    and low in sugars. -/
theorem cereal_witness :
    let c : Composition := { energyKcal := 330, fat := 2500, sugars := 4000, fibre := 15000,
                             protein := 12000, sodium := 100 }
    highFibre c = true ∧ sourceOfProtein c = true ∧ lowFat false c = true ∧
      lowSugars false c = true ∧ lowSodium c = true ∧ highProtein c = false := by
  decide

end EuLaw.Food.NutritionHealthClaims
