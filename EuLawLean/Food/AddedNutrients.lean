import EuLawLean.Food.FoodSupplements
import EuLawLean.Food.FoodInformation
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Addition of vitamins, minerals and certain other substances to foods, Regulation (EC) No 1925/2006

Regulation (EC) No 1925/2006 of the European Parliament and of the Council of 20 December 2006
on the addition of vitamins and minerals and of certain other substances to foods (OJ L 404,
30.12.2006, p. 26), ELI <http://data.europa.eu/eli/reg/2006/1925/oj>.

Source: consolidated version 02006R1925-20251126 (26 November 2025), retrieved from CELLAR. It
includes all fifteen amending acts recorded by CELLAR: Regulation 108/2008 (regulatory procedure
with scrutiny), Commission Regulations 1170/2009, 1161/2011, 119/2014, 2017/1203, 2023/1065,
2024/1821 and 2025/2224 (Annexes I and II), Regulation 1169/2011 (Art. 7(3) now refers to
Art. 30(1) of that Regulation) and Commission Regulations 2015/403, 2019/649, 2019/650,
2021/468, 2022/860 and 2022/2340 (Annex III). Regulation 2025/2224 (OJ L, 6.11.2025) is the last
one and is included, so the version used is the text in force.

Reused types: `FoodSupplements.Vitamin`, `Mineral`, `Nutrient` and `nrv` (the nutrient reference
values of Annex XIII Part A point 1 of Regulation 1169/2011, in hundredths of the unit);
`FoodInformation.Food` (alcoholic strength in tenths of a percent) and `FoodInformation.Item`
(the seven Art. 30(1) items of Regulation 1169/2011).

Checked figures and rules:
* Art. 1(2): the vitamin and mineral provisions do not apply to food supplements covered by
  Directive 2002/46/EC (Chapter III, other substances, still applies).
* Art. 1(3): without prejudice to the rules on particular nutritional uses, novel foods, GM food,
  additives and flavourings, oenological practices (listed, not modelled further).
* Art. 2(2): 'other substance' is a substance other than a vitamin or mineral with a nutritional
  or physiological effect.
* Art. 3(1) and Annex I: 13 vitamins and 16 minerals (Boron added by Regulation 1170/2009;
  silicon, listed for food supplements, is not in Annex I here). Annex II: the vitamin
  formulations per vitamin and the list of mineral substances, transcribed in full.
* Art. 3(2): vitamins and minerals in a bio-available form, with the three purposes (a) to (c).
* Art. 4(a): no addition to unprocessed foodstuffs (fruit, vegetables, meat, poultry, fish).
  Art. 4(b): no addition to beverages containing more than 1,2 % by volume of alcohol, except
  products (i) referred to in Art. 44(6) and (13) of Regulation 1493/1999, (ii) marketed before
  the adoption of this Regulation (20 December 2006) and (iii) notified under Art. 11, provided
  that no nutrition or health claim is made. Art. 4, second subparagraph: further categories by
  measure (a Boolean input).
* Art. 5: purity criteria (Union, else international, national stricter ones maintained), as
  a Boolean input.
* Art. 6(1): the total amount present in the food as sold (as prepared for concentrated and
  dehydrated products) does not exceed the maximum amount once set (a parameter).
* Art. 6(6): at least the significant amount of the Annex to Directive 90/496/EEC, now Annex XIII
  Part A point 2 of Regulation 1169/2011 (Art. 53(2) of that Regulation): 15 % of the NRV per
  100 g or 100 ml for products other than beverages, 7,5 % per 100 ml for beverages, or 15 % per
  portion if the package contains a single portion; lower minimum amounts by measure.
* Art. 7(1): no mention that a balanced and varied diet cannot provide appropriate quantities of
  nutrients; Art. 7(2): not misleading as to nutritional merit; Art. 7(3): nutrition labelling
  compulsory, with the Art. 30(1) items of Regulation 1169/2011 and the total amounts of the
  added vitamins and minerals; Art. 7(4): a statement of addition under Regulation 1924/2006.
* Art. 8(2), (5) and Annex III: Part A prohibited (aloe-emodin, danthron, emodin, Ephedra,
  Aloe leaf preparations with hydroxyanthracene derivatives, Yohimbe); Part B restricted (green
  tea extracts: less than 800 mg EGCG per daily portion; monacolins from red yeast rice: less
  than 3 mg per individual portion for daily consumption; trans fat other than naturally
  occurring in animal fat: at most 2 g per 100 g of fat in food for the final consumer or for
  retail), with the label requirements as a Boolean input; Part C under scrutiny (green tea
  extracts, monacolins, Rhamnus, Cassia senna and Rheum preparations), decision within four years
  of listing.
* Art. 9(2): the eight items of the Community Register.
* Art. 10: no restriction of trade in compliant foods by non-harmonised national rules on the
  addition of vitamins and minerals.
* Art. 11(1): existing national provisions notified by 19 July 2007; Art. 11(2) and
  Art. 12(3): new national measures only six months after notification and if the Commission's
  opinion is not negative.
* Art. 13(3): a safeguard suspension may be maintained until the decision is notified.
* Art. 15: Member States may require notification of the label of foods with added vitamins or
  minerals or with Annex III Part B or C substances.
* Art. 17(1): non-listed vitamins and minerals allowed nationally until 19 January 2014 if
  marketed on 19 January 2007 and no unfavourable EFSA opinion on a dossier submitted by
  19 January 2010.
* Art. 18: entry into force on the twentieth day after publication (19 January 2007),
  application from 1 July 2007; non-compliant foods placed on the market or labelled before
  then marketable until their expiry date, but not later than 31 December 2009.

Not modelled: Arts. 3(3), 5(1), 6(2) to (5), 7(6), 8(1), (3), (4), (6) (comitology and the
criteria for future measures), Art. 14 (committee procedure), Art. 16 (2013 report).

Assumptions:
* Annex II Part 2 is a single list of mineral substances, not split by mineral: a mineral form
  is accepted if it is in that list; whether the salt actually supplies the mineral declared
  is not checked.
* The purposes of Art. 3(2) are listed "in particular", so they are not a condition; only the
  bio-availability is.
* No maximum amounts and no derogating minimum amounts have been adopted under Art. 6 (the
  Commission draft announced for 2009 was never adopted), so `Measures` is a parameter,
  `noMeasures` the default. Maximum amounts are expressed on the same basis as the amount in
  the food (per 100 g or 100 ml).
* The significant amount is "as a rule" in Annex XIII; it is applied as a strict floor. For
  nutrients with no NRV (sodium, boron) no significant amount is defined, so Art. 6(6) imposes
  no floor ("where this is defined").
* Art. 4(b) speaks of a derogation "from Article 3(2)"; it is read as lifting the Art. 4(b) ban
  for the products concerned.
* The date of listing in Annex III Part C is the entry into force of the amending Regulation.
  Read on CELLAR: Art. 2 of Regulation 2021/468 (OJ L 96, 19.3.2021), Art. 2 of Regulation
  2022/860 (OJ L 151, 2.6.2022) and Art. 3 of Regulation 2022/2340 (OJ L 310, 1.12.2022) each
  provide for entry into force on the twentieth day following publication, so the listings date
  from 8 April 2021, 22 June 2022 and 21 December 2022. The four years are counted with
  `Period.lastDay` of Regulation 1182/71 without the working-day shift.
* Art. 8(5) sets a window for the decision but attaches no consequence to its expiry: the
  substance stays in Part C until an amending act moves it. `partCWindowEnded` is therefore
  informative only and does not enter `otherOk` or `compliant`.
* "Until 19 January 2014" (Art. 17(1)) includes that day.
-/

namespace EuLaw.Food.AddedNutrients

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Food.FoodSupplements (Vitamin Mineral Nutrient nrv)
open EuLaw.Food.FoodInformation (Food Item mandatoryItems)

/-! ## Annex I and Annex II -/

/-- Art. 3(1) and Annex I point 2: the minerals that may be added to foods (all minerals of the
    food supplements list except silicon). -/
def mineralInAnnexI : Mineral → Bool
  | .silicon => false
  | _ => true

/-- Art. 3(1) and Annex I: whether a vitamin or mineral may be added to foods. -/
def inAnnexI : Nutrient → Bool
  | .vitamin _ => true
  | .mineral m => mineralInAnnexI m

/-- Annex I: 13 vitamins and 16 minerals. -/
theorem annexI_count :
    FoodSupplements.allVitamins.length = 13 ∧
    (FoodSupplements.allMinerals.filter mineralInAnnexI).length = 16 := by decide

/-- Annex II point 1: the vitamin formulations which may be added to foods, per vitamin. -/
def annexIIVitamin : Vitamin → List String
  | .a => ["retinol", "retinyl acetate", "retinyl palmitate", "beta-carotene"]
  | .d => ["cholecalciferol", "ergocalciferol"]
  | .e => ["D-alpha-tocopherol", "DL-alpha-tocopherol", "D-alpha-tocopheryl acetate",
           "DL-alpha-tocopheryl acetate", "D-alpha-tocopheryl acid succinate"]
  | .k => ["phylloquinone (phytomenadione)", "menaquinone"]
  | .b1 => ["thiamin hydrochloride", "thiamin mononitrate"]
  | .b2 => ["riboflavin", "riboflavin 5′-phosphate, sodium"]
  | .niacin => ["nicotinic acid", "nicotinamide", "nicotinamide riboside chloride"]
  | .pantothenicAcid => ["D-pantothenate, calcium", "D-pantothenate, sodium", "dexpanthenol"]
  | .b6 => ["pyridoxine hydrochloride", "pyridoxine 5′-phosphate", "pyridoxine dipalmitate"]
  | .folicAcid => ["pteroylmonoglutamic acid", "calcium-L-methylfolate",
                   "monosodium salt of L-5-methyltetrahydrofolic acid"]
  | .b12 => ["cyanocobalamin", "hydroxocobalamin"]
  | .biotin => ["D-biotin"]
  | .c => ["L-ascorbic acid", "sodium-L-ascorbate", "calcium-L-ascorbate",
           "potassium-L-ascorbate", "L-ascorbyl 6-palmitate"]

/-- Annex II point 2: the mineral substances which may be added to foods. -/
def annexIIMinerals : List String :=
  ["calcium carbonate", "calcium chloride", "calcium citrate malate",
   "calcium salts of citric acid", "calcium gluconate", "calcium glycerophosphate",
   "calcium lactate", "calcium salts of orthophosphoric acid", "calcium hydroxide",
   "calcium malate", "calcium oxide", "calcium sulphate", "calcium phosphoryl oligosaccharides",
   "magnesium acetate", "magnesium carbonate", "magnesium chloride",
   "magnesium salts of citric acid", "magnesium gluconate", "magnesium glycerophosphate",
   "magnesium salts of orthophosphoric acid", "magnesium lactate", "magnesium hydroxide",
   "magnesium oxide", "magnesium potassium citrate", "magnesium sulphate",
   "ferrous bisglycinate", "ferrous carbonate", "ferrous citrate", "ferric ammonium citrate",
   "ferrous gluconate", "ferrous fumarate", "ferric sodium diphosphate", "ferrous lactate",
   "ferrous sulphate", "ferrous ammonium phosphate", "ferric sodium EDTA",
   "ferric diphosphate (ferric pyrophosphate)", "ferric saccharate",
   "elemental iron (carbonyl + electrolytic + hydrogen reduced)", "iron milk caseinate",
   "cupric carbonate", "cupric citrate", "cupric gluconate", "cupric sulphate",
   "copper lysine complex", "sodium iodide", "sodium iodate", "potassium iodide",
   "potassium iodate", "zinc acetate", "zinc bisglycinate", "zinc chloride", "zinc citrate",
   "zinc gluconate", "zinc lactate", "zinc oxide", "zinc carbonate", "zinc sulphate",
   "manganese carbonate", "manganese chloride", "manganese citrate", "manganese gluconate",
   "manganese glycerophosphate", "manganese sulphate", "sodium bicarbonate", "sodium carbonate",
   "sodium citrate", "sodium gluconate", "sodium lactate", "sodium hydroxide",
   "sodium salts of orthophosphoric acid", "selenium enriched yeast", "sodium selenate",
   "sodium hydrogen selenite", "sodium selenite", "sodium fluoride", "potassium fluoride",
   "potassium bicarbonate", "potassium carbonate", "potassium chloride", "potassium citrate",
   "potassium gluconate", "potassium glycerophosphate", "potassium lactate",
   "potassium hydroxide", "potassium salts of orthophosphoric acid",
   "chromium (III) chloride and its hexahydrate", "chromium (III) sulphate and its hexahydrate",
   "chromium picolinate", "chromium(III) lactate tri-hydrate",
   "ammonium molybdate (molybdenum (VI))", "sodium molybdate (molybdenum (VI))", "boric acid",
   "sodium borate"]

/-- Annex II point 2: 94 mineral substances in the version used. -/
theorem annexIIMinerals_length : annexIIMinerals.length = 94 := rfl

/-- Art. 3(1) and Annex II: whether the form is listed for the nutrient (see the Assumptions for
    minerals). -/
def inAnnexII : Nutrient → String → Bool
  | .vitamin v, f => (annexIIVitamin v).contains f
  | .mineral _, f => annexIIMinerals.contains f

/-! ## Art. 3(2): purposes -/

/-- Art. 3(2)(a) to (c): purposes of an addition (listed "in particular", not a condition). -/
inductive Purpose where
  /-- (a) a demonstrated or indicated deficiency in the population or groups. -/
  | deficiency
  /-- (b) improving nutritional status or correcting deficiencies due to changed habits. -/
  | improveStatus
  /-- (c) evolving scientific knowledge on the role of vitamins and minerals. -/
  | scientificKnowledge
  deriving DecidableEq, Repr

/-! ## Art. 6: amounts -/

/-- Art. 6(1) and (6): measures adopted under Art. 6, a parameter (none adopted so far).
    Amounts in hundredths of the Annex I unit per 100 g or 100 ml. -/
structure Measures where
  /-- Art. 6(1): maximum amount, if set. -/
  max : Nutrient → Option Nat := fun _ => none
  /-- Art. 6(6), second sentence: minimum amount set by derogation, if any. -/
  minDerogation : Nutrient → Option Nat := fun _ => none

/-- Art. 6: no measure adopted. -/
def noMeasures : Measures := {}

/-- Art. 6(6) with Annex XIII Part A point 2 of Regulation 1169/2011: the amount (hundredths of
    the unit per 100 g or 100 ml, or per portion) is at least the significant amount: 15 % of the
    NRV per 100 g or 100 ml, 7,5 % per 100 ml for beverages, or 15 % per portion for a
    single-portion package. No floor without an NRV. -/
def meetsSignificant (beverage singlePortion : Bool) (n : Nutrient) (amount perPortion : Nat) :
    Bool :=
  match nrv n with
  | none => true
  | some r =>
    (if beverage then decide (75 * r ≤ 1000 * amount) else decide (15 * r ≤ 100 * amount)) ||
    (singlePortion && decide (15 * r ≤ 100 * perPortion))

/-- Art. 6(6): more of the nutrient never loses the significant amount. -/
theorem meetsSignificant_mono (bev sp : Bool) (n : Nutrient) {a b : Nat} (pp : Nat)
    (h : a ≤ b) (hs : meetsSignificant bev sp n a pp = true) :
    meetsSignificant bev sp n b pp = true := by
  unfold meetsSignificant at *
  cases hr : nrv n with
  | none => rfl
  | some r =>
    rw [hr] at hs
    cases bev <;> cases sp <;> simp at hs ⊢ <;> omega

/-- Art. 6(6): a beverage needs half the concentration of a solid food. -/
theorem beverage_half (n : Nutrient) (r a : Nat) (hr : nrv n = some r)
    (h : meetsSignificant false false n a 0 = true) : meetsSignificant true false n a 0 = true := by
  unfold meetsSignificant at *
  rw [hr] at h ⊢
  simp at h ⊢
  omega

/-! ## Arts. 3, 4 and 7: the product -/

/-- Art. 3(1), (2), Art. 5 and Art. 6: one vitamin or mineral added to a food. -/
structure Addition where
  nutrient : Nutrient
  /-- Annex II form used. -/
  form : String
  /-- Art. 3(2): bio-available form. -/
  bioavailable : Bool := true
  /-- Art. 5: purity criteria met. -/
  purityOk : Bool := true
  /-- Art. 6(1), (6): total amount present in the food as sold (as prepared, for concentrated
      and dehydrated products), in hundredths of the Annex I unit per 100 g or 100 ml. -/
  amount : Nat
  /-- Annex XIII Part A point 2 of Regulation 1169/2011: amount per portion (single-portion
      packages). -/
  perPortion : Nat := 0
  /-- Art. 3(2): stated purpose, if any (informative). -/
  purpose : Option Purpose := none
  deriving DecidableEq, Repr

/-- Art. 4(b)(i) to (iii): the tonic wine derogation. -/
structure TonicWine where
  /-- (i) a product referred to in Art. 44(6) and (13) of Regulation 1493/1999. -/
  art44Product : Bool := false
  /-- (ii) marketed before the adoption of this Regulation. -/
  marketedBeforeAdoption : Bool := false
  /-- (iii) notified to the Commission by a Member State under Art. 11. -/
  notified : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(b)(i) to (iii): the three cumulative conditions. -/
def TonicWine.holds (t : TonicWine) : Bool :=
  t.art44Product && t.marketedBeforeAdoption && t.notified

/-- Art. 7(1), (2), (4) and Art. 4(b): mentions in labelling, presentation or advertising. -/
inductive Mention where
  /-- Art. 7(1): a balanced and varied diet cannot provide appropriate quantities of nutrients. -/
  | dietCannotProvide
  /-- Art. 7(2): misleading as to the nutritional merit resulting from the addition. -/
  | misleadingNutritionalMerit
  /-- Art. 7(4): a statement indicating the addition (Regulation 1924/2006). -/
  | additionStatement
  /-- Art. 4(b): a nutrition or health claim. -/
  | nutritionOrHealthClaim
  deriving DecidableEq, Repr

/-- Art. 7: the label of a food with added vitamins or minerals. -/
structure Label where
  mentions : List Mention := []
  /-- Art. 7(3): items of Art. 30(1) of Regulation 1169/2011 declared. -/
  nutritionItems : List Item := []
  /-- Art. 7(3): vitamins and minerals whose total amount is declared. -/
  declared : List Nutrient := []
  deriving DecidableEq, Repr

/-- Annex III: substances listed. -/
inductive Substance where
  /-- Part A. -/
  | aloeEmodin | danthron | emodin | ephedra | aloeLeafHydroxyanthracene | yohimbe
  /-- Parts B and C: green tea extracts containing (-)-epigallocatechin-3-gallate. -/
  | greenTeaEGCG
  /-- Parts B and C: monacolins from red yeast rice. -/
  | monacolins
  /-- Part B: trans fat other than trans fat naturally occurring in fat of animal origin. -/
  | industrialTransFat
  /-- Part C: preparations of Rhamnus frangula or purshiana bark, Cassia senna leaf or fruit,
      Rheum root or rhizome, containing hydroxyanthracene derivatives. -/
  | rhamnus | cassiaSenna | rheum
  /-- Any other substance (Art. 2(2)), not listed. -/
  | other (name : String)
  deriving DecidableEq, Repr

/-- Art. 8(2)(a)(i) and Annex III Part A: prohibited substances. -/
def Substance.partA : Substance → Bool
  | .aloeEmodin | .danthron | .emodin | .ephedra | .aloeLeafHydroxyanthracene | .yohimbe => true
  | _ => false

/-- Art. 8(2)(a)(ii) and Annex III Part B: restricted substances. -/
def Substance.partB : Substance → Bool
  | .greenTeaEGCG | .monacolins | .industrialTransFat => true
  | _ => false

/-- Art. 8(2)(b) and Annex III Part C: substances under Community scrutiny. -/
def Substance.partC : Substance → Bool
  | .greenTeaEGCG | .monacolins | .rhamnus | .cassiaSenna | .rheum => true
  | _ => false

/-- Annex III: no substance is both prohibited and restricted or under scrutiny. -/
theorem partA_exclusive (s : Substance) (h : s.partA = true) :
    s.partB = false ∧ s.partC = false := by
  cases s <;> simp_all [Substance.partA, Substance.partB, Substance.partC]

/-- Art. 8: an other substance added to the food or used in its manufacture. -/
structure OtherUse where
  substance : Substance
  /-- Annex III Part B, condition of use: EGCG in micrograms per daily portion; monacolins in
      micrograms per individual portion for daily consumption; trans fat in milligrams per
      100 g of fat. -/
  amount : Nat := 0
  /-- Annex III Parts B and C, footnote: aqueous green tea extract comparable to a traditional
      infusion (excluded from the entries). -/
  aqueousTraditional : Bool := false
  /-- Annex III Part B, trans fat: food for the final consumer or for supply to retail. -/
  forConsumerOrRetail : Bool := true
  /-- Annex III Part B: additional label requirements met. -/
  labelRequirementsMet : Bool := true
  deriving DecidableEq, Repr

/-- Annex III Part B: the conditions of use and additional requirements. -/
def partBOk (u : OtherUse) : Bool :=
  match u.substance with
  | .greenTeaEGCG => u.aqueousTraditional || (decide (u.amount < 800000) && u.labelRequirementsMet)
  | .monacolins => decide (u.amount < 3000) && u.labelRequirementsMet
  | .industrialTransFat => !u.forConsumerOrRetail || decide (u.amount ≤ 2000)
  | _ => true

/-- Art. 8(2) and Annex III Parts A and B: the use is lawful. -/
def otherOk (u : OtherUse) : Bool := !u.substance.partA && partBOk u

/-- Arts. 3, 4 and 8: a food to which vitamins, minerals or other substances are added. -/
structure Product where
  food : Food
  /-- Art. 4(a): unprocessed foodstuff (fruit, vegetables, meat, poultry, fish...). -/
  unprocessed : Bool := false
  /-- Art. 4, second subparagraph: excluded by a measure. -/
  excludedByMeasure : Bool := false
  /-- Art. 6(6) and Annex XIII of Regulation 1169/2011: a beverage. -/
  beverage : Bool := false
  /-- Annex XIII of Regulation 1169/2011: the package contains a single portion. -/
  singlePortion : Bool := false
  /-- Art. 1(2): a food supplement covered by Directive 2002/46/EC. -/
  foodSupplement : Bool := false
  /-- Art. 4(b): tonic wine derogation. -/
  tonicWine : TonicWine := {}
  additions : List Addition := []
  label : Label := {}
  otherUses : List OtherUse := []

/-- Art. 4(b): a nutrition or health claim is made. -/
def Product.claim (p : Product) : Bool := p.label.mentions.contains .nutritionOrHealthClaim

/-- Art. 4: the food may receive added vitamins and minerals. -/
def art4Ok (p : Product) : Bool :=
  !p.unprocessed && !p.excludedByMeasure &&
  (!p.food.alcoholic || (p.tonicWine.holds && !p.claim))

/-- Art. 6(1): the maximum amount, if set, is respected. -/
def maximumOk (m : Measures) (a : Addition) : Bool :=
  match m.max a.nutrient with
  | some mx => decide (a.amount ≤ mx)
  | none => true

/-- Art. 6(6): the minimum amount (derogating measure, else the significant amount). -/
def minimumOk (m : Measures) (p : Product) (a : Addition) : Bool :=
  match m.minDerogation a.nutrient with
  | some mn => decide (mn ≤ a.amount)
  | none => meetsSignificant p.beverage p.singlePortion a.nutrient a.amount a.perPortion

/-- Arts. 3, 5 and 6: one addition complies. -/
def additionOk (m : Measures) (p : Product) (a : Addition) : Bool :=
  inAnnexI a.nutrient && inAnnexII a.nutrient a.form && a.bioavailable && a.purityOk &&
  maximumOk m a && minimumOk m p a

/-- Art. 7(1) to (3): the labelling complies. -/
def art7Ok (p : Product) : Bool :=
  !p.label.mentions.contains .dietCannotProvide &&
  !p.label.mentions.contains .misleadingNutritionalMerit &&
  mandatoryItems.all p.label.nutritionItems.contains &&
  p.additions.all (fun a => p.label.declared.contains a.nutrient)

/-- Art. 1(2) and Chapter II: the vitamin and mineral rules are met (or do not apply). -/
def vmOk (m : Measures) (p : Product) : Bool :=
  p.foodSupplement || p.additions.isEmpty ||
  (art4Ok p && p.additions.all (additionOk m p) && art7Ok p)

/-- Arts. 3 to 8 (Chapters II and III): the product complies with the Regulation. -/
def compliant (m : Measures) (p : Product) : Bool :=
  vmOk m p && p.otherUses.all otherOk

/-! ## Theorems -/

/-- Art. 4(b): no vitamin or mineral may be added to a beverage above 1,2 % vol. outside the
    tonic wine derogation. -/
theorem alcohol_no_addition (p : Product) (h : 12 < p.food.alcoholTenths)
    (hd : p.tonicWine.holds = false) : art4Ok p = false := by
  simp [art4Ok, FoodInformation.Food.alcoholic, h, hd]

/-- Art. 4(b), last words: even a tonic wine loses the derogation with a nutrition or health
    claim. -/
theorem alcohol_claim_no_addition (p : Product) (h : 12 < p.food.alcoholTenths)
    (hc : p.claim = true) : art4Ok p = false := by
  simp [art4Ok, FoodInformation.Food.alcoholic, h, hc]

/-- Helper for Arts. 4 and 6: a product with an addition is not exempted by `vmOk`. -/
theorem isEmpty_false {p : Product} {a : Addition} (ha : a ∈ p.additions) :
    p.additions.isEmpty = false := by
  cases hp : p.additions with
  | nil => rw [hp] at ha; simp at ha
  | cons _ _ => rfl

/-- Art. 4(b): a fortified beverage above 1,2 % vol. (not a food supplement, no derogation)
    does not comply. -/
theorem alcohol_not_compliant (m : Measures) (p : Product) (a : Addition)
    (ha : a ∈ p.additions) (hs : p.foodSupplement = false) (h : 12 < p.food.alcoholTenths)
    (hd : p.tonicWine.holds = false) : compliant m p = false := by
  simp [compliant, vmOk, hs, isEmpty_false ha, alcohol_no_addition p h hd]

/-- Art. 6(6): with no derogating measure, an amount below the significant amount of a solid
    food (15 % of the NRV per 100 g) fails. -/
theorem below_significant (m : Measures) (p : Product) (a : Addition) (r : Nat)
    (hm : m.minDerogation a.nutrient = none) (hr : nrv a.nutrient = some r)
    (hb : p.beverage = false) (hsp : p.singlePortion = false) (hlt : 100 * a.amount < 15 * r) :
    additionOk m p a = false := by
  have hmin : minimumOk m p a = false := by
    unfold minimumOk meetsSignificant
    rw [hm, hr, hb, hsp]
    simp
    omega
  simp [additionOk, hmin]

/-- Art. 6(6): a product with such an addition does not comply. -/
theorem below_significant_not_compliant (m : Measures) (p : Product) (a : Addition) (r : Nat)
    (ha : a ∈ p.additions) (hs : p.foodSupplement = false)
    (hm : m.minDerogation a.nutrient = none) (hr : nrv a.nutrient = some r)
    (hb : p.beverage = false) (hsp : p.singlePortion = false) (hlt : 100 * a.amount < 15 * r) :
    compliant m p = false := by
  have hall : p.additions.all (additionOk m p) = false := by
    cases hc : p.additions.all (additionOk m p) with
    | false => rfl
    | true =>
      rw [List.all_eq_true] at hc
      have := hc a ha
      rw [below_significant m p a r hm hr hb hsp hlt] at this
      contradiction
  simp [compliant, vmOk, hs, isEmpty_false ha, hall]

/-- Art. 8(2)(a)(i) and Annex III Part A: a prohibited substance is never lawful. -/
theorem partA_prohibited (u : OtherUse) (h : u.substance.partA = true) : otherOk u = false := by
  simp [otherOk, h]

/-- Art. 8(2)(a)(i): a product using a Part A substance does not comply, food supplements
    included (Art. 1(2) exempts them only from the vitamin and mineral rules). -/
theorem partA_not_compliant (m : Measures) (p : Product) (u : OtherUse) (hu : u ∈ p.otherUses)
    (h : u.substance.partA = true) : compliant m p = false := by
  have hall : p.otherUses.all otherOk = false := by
    cases hc : p.otherUses.all otherOk with
    | false => rfl
    | true =>
      rw [List.all_eq_true] at hc
      have := hc u hu
      rw [partA_prohibited u h] at this
      contradiction
  simp [compliant, hall]

/-- Art. 1(2): the vitamin and mineral rules do not apply to food supplements. -/
theorem supplement_vm_exempt (m : Measures) (p : Product) (h : p.foodSupplement = true) :
    vmOk m p = true := by
  simp [vmOk, h]

/-- Art. 6(1): a set maximum is respected by every smaller amount. -/
theorem maximum_antitone (m : Measures) (a : Addition) (k : Nat) (hk : k ≤ a.amount)
    (h : maximumOk m a = true) : maximumOk m { a with amount := k } = true := by
  unfold maximumOk at *
  cases hx : m.max a.nutrient with
  | none => simp
  | some mx =>
    rw [hx] at h
    simp at h
    simp
    omega

/-! ## Art. 8(5): Part C decision window -/

/-- Art. 8(5): the last day for the decision on a Part C substance, four years from listing. -/
def partCDecisionDeadline (listed : Date) : Nat := Period.lastDay listed (.years 4)

/-- Art. 8(5): the deadline falls after the listing. -/
theorem listed_le_partCDeadline {listed : Date} (h : listed.Valid) :
    listed.toDays ≤ partCDecisionDeadline listed :=
  Date.toDays_le_addMonths h 48

/-- Art. 8(5): a later listing never gives an earlier deadline. -/
theorem partCDeadline_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    partCDecisionDeadline a ≤ partCDecisionDeadline b :=
  Date.addMonths_mono ha hb h 48

/-- Art. 8(5) and Annex III Part C: OJ publication dates of the amending Regulations that listed
    each Part C substance (2021/468, 2022/860, 2022/2340), read on CELLAR. -/
def partCPublished : Substance → Option Date
  | .rhamnus | .cassiaSenna | .rheum => some ⟨2021, 3, 19⟩
  | .monacolins => some ⟨2022, 6, 2⟩
  | .greenTeaEGCG => some ⟨2022, 12, 1⟩
  | _ => none

/-- Art. 8(5): the listing date, the entry into force of the amending Regulation (the twentieth
    day after publication, as each of the three Regulations provides). -/
def partCListed (s : Substance) : Option Date :=
  (partCPublished s).map (fun d => Institutions.OfficialJournal.entryIntoForce d none)

/-- Art. 8(5): the four-year window for the decision on a Part C substance has ended on day
    `d`. Informative only: the substance's legal status does not change until an amending act
    moves it (see Assumptions). -/
def partCWindowEnded (s : Substance) (d : Date) : Bool :=
  match partCListed s with
  | some l => decide (partCDecisionDeadline l < d.toDays)
  | none => false

/-! ## Arts. 9 to 13 and 15 -/

/-- Art. 9(2)(a) to (h): the contents of the Community Register. -/
inductive RegisterItem where
  | annexIVitaminsMinerals | annexIIForms | maxMinAmounts | nationalMandatoryAddition
  | art4Restrictions | art17Dossiers | annexIIIInfo | partCGenerallyAllowed
  deriving DecidableEq, Repr

/-- Art. 9(2): the eight items. -/
def registerItems : List RegisterItem :=
  [.annexIVitaminsMinerals, .annexIIForms, .maxMinAmounts, .nationalMandatoryAddition,
   .art4Restrictions, .art17Dossiers, .annexIIIInfo, .partCGenerallyAllowed]

/-- Art. 9(2): every item is listed. -/
theorem registerItems_complete (r : RegisterItem) : r ∈ registerItems := by
  cases r <;> decide

/-- Art. 10: a Member State may restrict trade in a food unless the food complies and the
    restriction rests on non-harmonised national rules on the addition of vitamins and minerals. -/
def tradeRestrictionAllowed (complies nonHarmonisedVMGround : Bool) : Bool :=
  !(complies && nonHarmonisedVMGround)

/-- Art. 11(1): deadline for notifying existing national provisions. -/
def art11Deadline : Date := ⟨2007, 7, 19⟩

/-- Art. 11(2) and Art. 12(3): a notified national measure may be taken after six months from
    notification, if the Commission's opinion is not negative. -/
def nationalMeasureAllowed (notified d : Date) (negativeOpinion : Bool) : Bool :=
  !negativeOpinion && decide (Period.lastDay notified (.months 6) < d.toDays)

/-- Art. 12(3): a measure is never allowed before the six months have run. -/
theorem nationalMeasure_waits (notified d : Date) (neg : Bool)
    (h : d.toDays ≤ Period.lastDay notified (.months 6)) :
    nationalMeasureAllowed notified d neg = false := by
  simp [nationalMeasureAllowed]
  intro _
  omega

/-- Art. 13(3): a safeguard suspension may be maintained until the decision is notified. -/
def safeguardMayContinue (decisionNotified : Bool) : Bool := !decisionNotified

/-- Art. 15: a Member State may require notification of the label. -/
def monitoringNotifiable (p : Product) : Bool :=
  !p.additions.isEmpty || p.otherUses.any (fun u => u.substance.partB || u.substance.partC)

/-! ## Arts. 17 and 18: dates -/

/-- Art. 18: publication, OJ L 404, 30.12.2006. -/
def published : Date := ⟨2006, 12, 30⟩

/-- Art. 4(b)(ii): adoption on 20 December 2006. -/
def adopted : Date := ⟨2006, 12, 20⟩

/-- Art. 18: entry into force on the twentieth day after publication. -/
def inForce : Date := ⟨2007, 1, 19⟩

/-- Art. 18: entry into force by the default rule of the Official Journal module. -/
theorem inForce_eq : Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Art. 18: application from 1 July 2007. -/
def applies : Date := ⟨2007, 7, 1⟩

/-- Art. 18, third paragraph: end of the marketing of non-compliant stock. -/
def stockEnd : Date := ⟨2009, 12, 31⟩

/-- Art. 18, third paragraph: a non-compliant food may still be marketed on `d`. -/
def oldStockMarketable (placedOrLabelled expiry d : Date) : Bool :=
  decide (placedOrLabelled < applies) && decide (d ≤ expiry) && decide (d ≤ stockEnd)

/-- Art. 17(1): end of the national derogation for non-listed vitamins and minerals. -/
def art17End : Date := ⟨2014, 1, 19⟩

/-- Art. 17(1)(b): deadline for the Member State's dossier. -/
def art17DossierDeadline : Date := ⟨2010, 1, 19⟩

/-- Art. 17(1): a Member State may allow a non-listed vitamin or mineral (or form) on `d`. -/
def art17Allowed (d : Date) (marketedOn19Jan2007 dossierInTime unfavourableOpinion : Bool) :
    Bool :=
  decide (d ≤ art17End) && marketedOn19Jan2007 && dossierInTime && !unfavourableOpinion

/-- Art. 17(1): after 19 January 2014 the derogation is spent. -/
theorem art17_spent (d : Date) (h : art17End < d) (a b c : Bool) :
    art17Allowed d a b c = false := by
  have : ¬ d ≤ art17End := fun h' => absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [art17Allowed, this]

/-! ## Witnesses and counterexamples -/

/-- Arts. 3 and 6(6): a breakfast cereal fortified with vitamin C. -/
def cereal : Product where
  food := { name := "fortified cornflakes", ingredients := [], largestSurface := 30000,
            netQuantity := 375 }
  additions := [{ nutrient := .vitamin .c, form := "L-ascorbic acid", amount := 2000 }]
  label := { nutritionItems := mandatoryItems, declared := [.vitamin .c] }

/-- Art. 6(6), non-vacuity: the fortified cereal complies (20 mg of vitamin C per 100 g, 25 % of the NRV). -/
theorem cereal_compliant : compliant noMeasures cereal = true := by decide

/-- Boundary of Art. 4(b): a beverage at exactly 1,2 % vol. may still be
    fortified; Art. 4(b) bites only above it. -/
theorem threshold_exact :
    art4Ok { cereal with food := { cereal.food with alcoholTenths := 12 } } = true ∧
    art4Ok { cereal with food := { cereal.food with alcoholTenths := 13 } } = false := by decide

/-- Art. 6(6), counterexample: the same concentration is enough in a beverage but not in a solid food
    (12 % of the NRV of vitamin C). -/
theorem beverage_not_solid :
    meetsSignificant true false (.vitamin .c) 960 0 = true ∧
    meetsSignificant false false (.vitamin .c) 960 0 = false := by decide

/-- Art. 6(1): an illustrative maximum of 40 mg of vitamin C per 100 g (none is adopted). -/
def capped : Measures := { max := fun _ => some 4000 }

/-- Art. 6(1): the cereal with 50 mg of vitamin C per 100 g. -/
def cerealHigh : Product :=
  { cereal with additions := [{ nutrient := .vitamin .c, form := "L-ascorbic acid", amount := 5000 }] }

/-- Art. 6(1), counterexample: compliance is not monotone in the amount once a maximum is set. -/
theorem more_not_better : compliant capped cereal = true ∧ compliant capped cerealHigh = false := by
  decide

end EuLaw.Food.AddedNutrients
