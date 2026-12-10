import EuLawLean.Food.GeneralFoodLaw
import EuLawLean.Time.Calendar

/-!
# Food Information to Consumers, Regulation (EU) No 1169/2011

Source: consolidated version 02011R1169-20250401 (1 April 2025), retrieved from CELLAR on
10 December 2026 (<http://publications.europa.eu/resource/celex/02011R1169-20250401>). Amending
acts: Delegated Regulations 1155/2013 (Annex V point 19 wording), 78/2014 (Annex II: spelt and
khorasan wheat, soybean and cereal exceptions), Regulation 2015/2283 (novel foods; deleted
Art. 18(5) and the nanomaterial definition), and Delegated Regulation 2024/2512 of 17 April 2024
(OJ L, 25.9.2024, applicable from 1 April 2025: Annex II point 10, mustard, now excepts behenic
acid of at least 85 % purity, obtained after two distillation steps and used to make the
emulsifiers E 470a, E 471 and E 477). Corrigenda C1 to C3. A CELLAR SPARQL query on
`resource_legal_amends_resource_legal` returns no later amending act (10 December 2026).

Status of reforms, as of 10 December 2026 (not modelled):
* Front-of-pack nutrition labelling: the harmonised mandatory scheme announced in the Farm to
  Fork Strategy (2020, planned for Q4 2022) was never proposed by the Commission, and the
  European Parliament's legislative train lists it as not tabled. Front-of-pack schemes stay
  voluntary: Art. 30(3) repetition (modelled below) and Art. 35 additional forms such as
  Nutri-Score, which Member States may recommend (Art. 35(2)). The Conseil d'Etat (decision
  of 16 June 2026, no. 508230, Lactalis) referred questions on Arts. 30 and 35 and the French
  Nutri-Score order of 14 March 2025 to the Court of Justice (reported as C-687/26), pending.
* The 2020 plans on date marking (Annex X), origin labelling and alcoholic beverage labelling
  (Art. 16(4)) have not produced a proposal amending this Regulation.
* The food and feed safety simplification omnibus COM(2025) 1030 (16 December 2025) does not
  amend Regulation 1169/2011.

Modelled (checked against the text):
* Art. 9(1): the twelve mandatory particulars (a) to (l); Art. 16: omissions for reusable glass
  bottles (Art. 16(1)), packs whose largest surface is less than 10 cm2 (Art. 16(2): only (a),
  (c), (e), (f)), Annex V foods (Art. 16(3)) and beverages of more than 1,2 % vol. (Art. 16(4):
  no list of ingredients, no nutrition declaration). Art. 9(1)(k): the alcoholic strength for
  beverages of more than 1,2 % vol.
* Art. 13(2), (3): x-height at least 1,2 mm, or 0,9 mm where the largest surface is less than
  80 cm2.
* Art. 21 and Annex II: the 14 allergens; emphasis in the list of ingredients; "contains"
  without a list; the exception where the name of the food clearly refers to the allergen,
  which, per the Commission Notice of 13 July 2017 on allergen information (OJ C 428,
  13.12.2017, points 23 to 25), applies only where there is no list of ingredients. Art. 44:
  for non-prepacked food, allergen information is mandatory in any form.
* Art. 22 and Annex VIII: QUID triggers, exemptions and the percentage, including Annex VIII
  point 4(a) (moisture loss: grams per 100 g of finished product when above 100 %).
* Art. 23 and Annex IX: units of the net quantity, the 5 g / 5 ml exemption (not for herbs and
  spices), the drained net weight.
* Art. 24 and Annex X: 'use by' for microbiologically highly perishable food, after which the
  food is deemed unsafe under Art. 14(2) to (5) of Regulation 178/2002; 'best before' and
  'best before end'; the date format by durability (up to 3 months: day and month; more than 3
  and up to 18 months: month and year; more than 18 months: year).
* Art. 30(1), (3) and Annex V: the content of the nutrition declaration, the 19 exempted
  categories, the permitted front-of-pack repetition; Annex XIV energy conversion factors;
  Annex I point 11: salt = sodium x 2,5; Annex XIII Part B reference intakes.

Case law: C-195/14 Teekanne (4 June 2015): a correct list of ingredients does not cure a
labelling that misleads as to the ingredients (Art. 7); C-485/18 Groupe Lactalis
(1 October 2020) and C-363/18 Psagot (12 November 2019) on origin (Arts. 9(1)(i), 26, 39);
C-438/23 Protéines France (4 October 2024): absent a legal name (Art. 17(1)), a Member State
cannot ban customary or descriptive names such as meat terms for plant-based products.

Units and rounding:
* lengths in hundredths of a millimetre (1,2 mm = 120), areas in mm2 (80 cm2 = 8000);
* alcoholic strength in tenths of a percent by volume (1,2 % = 12);
* nutrient amounts in tenths of a gram per 100 g or 100 ml; energy rounded to the nearest kJ
  and kcal (half up), as in the Commission guidance document on tolerances (December 2012);
* QUID percentages rounded down to the whole percent.

Assumptions:
* Facts that need judgment are inputs: whether an ingredient is excepted in Annex II, whether
  the name clearly refers to an allergen, whether storage conditions, instructions or origin
  (Art. 26) are needed, the Art. 19 exemptions from a list of ingredients, the Annex X 1(d)
  exemptions, the Annex V category, microbiological perishability.
* Art. 34(3): the repeated front-of-pack information is read literally as needing the
  Art. 13(2) x-height of 1,2 mm, whatever the size of the pack.
-/

namespace EuLaw.Food.FoodInformation

open EuLaw.Time

/-! ## Annex II: substances or products causing allergies or intolerances -/

/-- Annex II, points 1 to 14. -/
inductive Allergen where
  /-- 1. Cereals containing gluten: wheat (spelt, khorasan), rye, barley, oats. -/
  | glutenCereals
  /-- 2. Crustaceans. -/
  | crustaceans
  /-- 3. Eggs. -/
  | eggs
  /-- 4. Fish. -/
  | fish
  /-- 5. Peanuts. -/
  | peanuts
  /-- 6. Soybeans. -/
  | soybeans
  /-- 7. Milk (including lactose). -/
  | milk
  /-- 8. Nuts: almonds, hazelnuts, walnuts, cashews, pecans, Brazil nuts, pistachios,
      macadamia. -/
  | nuts
  /-- 9. Celery. -/
  | celery
  /-- 10. Mustard (behenic acid exception added by 2024/2512). -/
  | mustard
  /-- 11. Sesame seeds. -/
  | sesame
  /-- 12. Sulphur dioxide and sulphites at more than 10 mg/kg or 10 mg/litre as total SO2. -/
  | sulphites
  /-- 13. Lupin. -/
  | lupin
  /-- 14. Molluscs. -/
  | molluscs
  deriving DecidableEq, Repr

/-- Annex II in order. -/
def annexII : List Allergen :=
  [.glutenCereals, .crustaceans, .eggs, .fish, .peanuts, .soybeans, .milk, .nuts, .celery,
   .mustard, .sesame, .sulphites, .lupin, .molluscs]

/-- Annex II lists 14 substances or products. -/
theorem annexII_length : annexII.length = 14 := rfl

/-- Annex II has no duplicates and covers every allergen of the model. -/
theorem annexII_complete (a : Allergen) : a ∈ annexII := by cases a <;> decide

theorem annexII_nodup : annexII.Nodup := by decide

/-- Annex II point 12: sulphites count above 10 mg/kg (or mg/litre) of total SO2. -/
def sulphiteThreshold : Nat := 10

/-! ## The food and its label -/

/-- An ingredient as used in the manufacture of the food. -/
structure Ingredient where
  name : String
  /-- The Annex II substance or product it is, or is derived from. -/
  allergen : Option Allergen := none
  /-- Covered by an Annex II exception (for example wheat-based glucose syrup, fully refined
      soybean oil, whey for distillates, lactitol). -/
  annexIIExcepted : Bool := false
  /-- Art. 22(1)(a): appears in the name of the food or is usually associated with it. -/
  inName : Bool := false
  /-- Art. 22(1)(b): emphasised on the labelling in words, pictures or graphics. -/
  emphasisedOnLabel : Bool := false
  /-- Art. 22(1)(c): essential to characterise the food. -/
  characterising : Bool := false
  /-- Annex VIII points 1 and 2: QUID not required (drained weight given, flavouring in small
      quantities, does not govern the choice of the consumer, sweetener statement, vitamins in
      the nutrition declaration...). -/
  quidExempt : Bool := false
  deriving DecidableEq, Repr

/-- Annex V: foods exempted from the mandatory nutrition declaration (point 18, packs under
    25 cm2, is computed from the surface). -/
inductive AnnexV where
  | unprocessedSingleIngredient | maturedSingleIngredient | water | herbOrSpice | salt
  | tableTopSweetener | coffee | teaOrInfusion | vinegar | flavouring | foodAdditive
  | processingAid | foodEnzyme | gelatine | jamSettingCompound | yeast | chewingGum
  /-- 19. Food directly supplied by the manufacturer of small quantities to the final consumer
      or to local retail establishments directly supplying the final consumer. -/
  | smallQuantitiesLocal
  deriving DecidableEq, Repr

/-- A food as placed on the market. -/
structure Food where
  name : String
  /-- Prepacked (Art. 2(2)(e)); otherwise Art. 44 applies. -/
  prepacked : Bool := true
  ingredients : List Ingredient
  /-- Allergens to which the name of the food clearly refers (Art. 21(1), last
      subparagraph). -/
  nameRefersTo : List Allergen := []
  /-- Art. 19(1): no list of ingredients required (fresh fruit, single-ingredient food...). -/
  ingredientListExempt : Bool := false
  /-- Art. 16(1): indelibly marked reusable glass bottle without label, ring or collar. -/
  reusableGlassBottle : Bool := false
  /-- Area of the largest surface of the packaging, in mm2. -/
  largestSurface : Nat
  /-- Actual alcoholic strength, in tenths of a percent by volume. -/
  alcoholTenths : Nat := 0
  /-- Total SO2, in mg/kg or mg/litre, as ready for consumption. -/
  sulphites : Nat := 0
  /-- Annex V category, if any. -/
  annexV : Option AnnexV := none
  /-- Annex X point 1(d): no minimum durability date required (fresh fruit and vegetables,
      wine, beverages of 10 % vol. or more, bakers' wares eaten within 24 hours, vinegar,
      cooking salt, solid sugar, sugar confectionery, chewing gum). -/
  dateExempt : Bool := false
  /-- Art. 24(1): microbiologically highly perishable. -/
  highlyPerishable : Bool := false
  /-- Liquid product (Art. 23(1)(a)). -/
  liquid : Bool := false
  /-- Net quantity in g or ml. -/
  netQuantity : Nat
  /-- Herb or spice (Annex IX 1(b) does not apply). -/
  herbOrSpice : Bool := false
  /-- Annex IX 1(a), (c): sold by number (visibly countable) or weighed before the purchaser. -/
  soldByNumberOrWeighed : Bool := false
  /-- Art. 9(1)(g), (j): special storage conditions or instructions for use are needed. -/
  storageNeeded : Bool := false
  instructionsNeeded : Bool := false
  /-- Art. 9(1)(i) with Art. 26: origin is mandatory (meat of Annex XI, misleading
      omission...). -/
  originRequired : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(1): the mandatory particulars. -/
inductive Particular where
  /-- (a) name of the food. -/
  | name
  /-- (b) list of ingredients. -/
  | ingredients
  /-- (c) allergens. -/
  | allergens
  /-- (d) quantity of certain ingredients (QUID). -/
  | quid
  /-- (e) net quantity. -/
  | netQuantity
  /-- (f) date of minimum durability or 'use by' date. -/
  | date
  /-- (g) special storage conditions and/or conditions of use. -/
  | storage
  /-- (h) name or business name and address of the responsible operator. -/
  | operator
  /-- (i) country of origin or place of provenance (Art. 26). -/
  | origin
  /-- (j) instructions for use. -/
  | instructions
  /-- (k) actual alcoholic strength by volume. -/
  | alcohol
  /-- (l) nutrition declaration. -/
  | nutrition
  deriving DecidableEq, Repr

def allParticulars : List Particular :=
  [.name, .ingredients, .allergens, .quid, .netQuantity, .date, .storage, .operator, .origin,
   .instructions, .alcohol, .nutrition]

/-- Art. 9(1)(k), 16(4): more than 1,2 % by volume of alcohol. -/
def Food.alcoholic (f : Food) : Bool := decide (12 < f.alcoholTenths)

/-- Art. 16(2): the largest surface is less than 10 cm2. -/
def Food.tiny (f : Food) : Bool := decide (f.largestSurface < 1000)

/-- Annex II, with its exceptions and the sulphite threshold: the allergen an ingredient
    brings into the food, if any. -/
def Food.ingredientAllergen (f : Food) (i : Ingredient) : Option Allergen :=
  if i.annexIIExcepted then none
  else match i.allergen with
    | some .sulphites => if sulphiteThreshold < f.sulphites then some .sulphites else none
    | a => a

/-- Art. 9(1)(c): the Annex II substances present, without duplicates. -/
def Food.allergens (f : Food) : List Allergen :=
  annexII.filter fun a => f.ingredients.any fun i => f.ingredientAllergen i == some a

/-- Art. 22 with Annex VIII points 1 and 2: whether an ingredient needs a QUID. -/
def Ingredient.quidRequired (i : Ingredient) : Bool :=
  (i.inName || i.emphasisedOnLabel || i.characterising) && !i.quidExempt

/-- Annex IX point 1: whether a net quantity is required. -/
def Food.netQuantityRequired (f : Food) : Bool :=
  !f.soldByNumberOrWeighed && (5 ≤ f.netQuantity || f.herbOrSpice)

/-- Art. 16(3), Annex V (including point 18: largest surface under 25 cm2) and Art. 16(4):
    whether the nutrition declaration is mandatory. -/
def Food.nutritionRequired (f : Food) : Bool :=
  f.annexV.isNone && !f.alcoholic && decide (2500 ≤ f.largestSurface)

/-- Art. 19(1), 16(1), (2), (4): whether the list of ingredients must be on the package. -/
def Food.listOnPack (f : Food) : Bool :=
  !f.ingredientListExempt && !f.alcoholic && !f.reusableGlassBottle && !f.tiny

/-- Arts. 9, 16 and the Annexes: whether a particular is mandatory on the package of a
    prepacked food. -/
def Food.requires (f : Food) (p : Particular) : Bool :=
  -- Art. 16(1) keeps (a), (c), (e), (f), (l); Art. 16(2) keeps (a), (c), (e), (f).
  let full := !f.reusableGlassBottle && !f.tiny
  match p with
  | .name => true
  | .ingredients => f.listOnPack
  | .allergens => !f.allergens.isEmpty
  | .quid => full && f.ingredients.any Ingredient.quidRequired
  | .netQuantity => f.netQuantityRequired
  | .date => !f.dateExempt || f.highlyPerishable
  | .storage => full && f.storageNeeded
  | .operator => full
  | .origin => full && f.originRequired
  | .instructions => full && f.instructionsNeeded
  | .alcohol => full && f.alcoholic
  | .nutrition => !f.tiny && f.nutritionRequired

/-- The mandatory particulars, in the order of Art. 9(1). -/
def Food.required (f : Food) : List Particular := allParticulars.filter f.requires

/-! ## Art. 13(2), (3): minimum font size -/

/-- Art. 13(2), (3): minimum x-height, in hundredths of a mm, for a given largest surface in
    mm2. -/
def minXHeight (largestSurface : Nat) : Nat := if largestSurface < 8000 then 90 else 120

/-- Art. 13(2), (3): the x-height used is legible. -/
def legible (largestSurface xHeight : Nat) : Bool := decide (minXHeight largestSurface ≤ xHeight)

/-- The minimum never decreases with the size of the pack. -/
theorem minXHeight_mono {a b : Nat} (h : a ≤ b) : minXHeight a ≤ minXHeight b := by
  unfold minXHeight; split <;> split <;> omega

/-- A label legible on a pack stays legible on any smaller pack. -/
theorem legible_smaller_pack {a b x : Nat} (h : a ≤ b) (hl : legible b x = true) :
    legible a x = true := by
  simp only [legible, decide_eq_true_eq] at *
  exact Nat.le_trans (minXHeight_mono h) hl

/-- A larger x-height never breaks legibility. -/
theorem legible_mono_xHeight {a x y : Nat} (h : x ≤ y) (hl : legible a x = true) :
    legible a y = true := by
  simp only [legible, decide_eq_true_eq] at *
  omega

/-- 1,2 mm is always enough, and 0,9 mm is always required. -/
theorem minXHeight_bounds (a : Nat) : 90 ≤ minXHeight a ∧ minXHeight a ≤ 120 := by
  unfold minXHeight; split <;> omega

/-- Art. 13(3): the threshold is strict: a pack of exactly 80 cm2 needs 1,2 mm. -/
theorem threshold_80cm2 : minXHeight 7999 = 90 ∧ minXHeight 8000 = 120 := by decide

/-! ## The label -/

/-- A label as printed. -/
structure Label where
  /-- The particulars shown. -/
  shown : List Particular
  /-- x-height of the mandatory particulars, in hundredths of a mm. -/
  xHeight : Nat
  /-- Allergens emphasised in the list of ingredients (Art. 21(1)(b)). -/
  emphasised : List Allergen := []
  /-- Allergens indicated by 'contains ...' (Art. 21(1), second subparagraph). -/
  contains : List Allergen := []
  deriving DecidableEq, Repr

/-- Art. 21(1) (prepacked) and Art. 44(1)(a) (non-prepacked). With a list of ingredients, every
    allergen is emphasised in it, even if the name refers to it (Notice of 13 July 2017,
    point 25). Without a list, 'contains' is used, except for allergens to which the name of the
    food clearly refers. Non-prepacked food: the information is given in any form. -/
def allergenOk (f : Food) (l : Label) : Bool :=
  if !f.prepacked then f.allergens.all fun a => l.emphasised.contains a || l.contains.contains a
  else if f.listOnPack then f.allergens.all l.emphasised.contains
  else (f.allergens.filter fun a => !f.nameRefersTo.contains a).all l.contains.contains

/-- Arts. 9, 13, 16 and 21: a label for a prepacked food is compliant if it shows the mandatory
    particulars, in a legible x-height, with the allergens properly indicated. -/
def compliant (f : Food) (l : Label) : Bool :=
  f.required.all l.shown.contains && legible f.largestSurface l.xHeight && allergenOk f l

/-- An ingredient that is (or derives from) an Annex II allergen, outside the exceptions and
    (for sulphites) above the threshold, brings the allergen into the food. -/
theorem allergen_of_ingredient (f : Food) (i : Ingredient) (a : Allergen)
    (hi : i ∈ f.ingredients) (ha : f.ingredientAllergen i = some a) : a ∈ f.allergens := by
  simp only [Food.allergens, List.mem_filter, List.any_eq_true]
  exact ⟨annexII_complete a, i, hi, by simp [ha]⟩

/-- Art. 21(1)(b): whenever an Annex II allergen is an ingredient of a prepacked food with a
    list of ingredients, a compliant label emphasises it in the list, whatever the name of
    the food says. -/
theorem allergen_emphasis_required (f : Food) (l : Label) (i : Ingredient) (a : Allergen)
    (hp : f.prepacked = true) (hlist : f.listOnPack = true) (hi : i ∈ f.ingredients)
    (ha : f.ingredientAllergen i = some a) (hc : compliant f l = true) : a ∈ l.emphasised := by
  have hm := allergen_of_ingredient f i a hi ha
  simp only [compliant, allergenOk, hp, hlist, Bool.and_eq_true, Bool.not_true,
    Bool.false_eq_true, ite_false, ite_true, List.all_eq_true] at hc
  exact List.mem_of_elem_eq_true (hc.2 a hm)

/-- Art. 21(1), second subparagraph: without a list of ingredients, the allergen appears after
    'contains', unless the name of the food clearly refers to it. -/
theorem allergen_contains_required (f : Food) (l : Label) (i : Ingredient) (a : Allergen)
    (hp : f.prepacked = true) (hlist : f.listOnPack = false) (hn : a ∉ f.nameRefersTo)
    (hi : i ∈ f.ingredients) (ha : f.ingredientAllergen i = some a)
    (hc : compliant f l = true) : a ∈ l.contains := by
  have hm := allergen_of_ingredient f i a hi ha
  simp only [compliant, allergenOk, hp, hlist, Bool.and_eq_true, Bool.not_true,
    Bool.false_eq_true, ite_false, List.all_eq_true] at hc
  exact List.mem_of_elem_eq_true (hc.2 a (List.mem_filter.mpr ⟨hm, by simpa using hn⟩))

/-- Art. 9(1)(c), 16(1), (2): the allergen particular can never be omitted, not even on the
    smallest pack or a reusable glass bottle. -/
theorem allergens_always_required (f : Food) (h : f.allergens ≠ []) :
    f.requires .allergens = true := by
  cases hf : f.allergens with
  | nil => exact absurd hf h
  | cons _ _ => simp [Food.requires, hf]

/-- Art. 16(2): on a pack under 10 cm2 only the name, allergens, net quantity and date can be
    mandatory. -/
theorem tiny_pack_particulars (f : Food) (h : f.largestSurface < 1000) (p : Particular)
    (hp : f.requires p = true) : p = .name ∨ p = .allergens ∨ p = .netQuantity ∨ p = .date := by
  have ht : f.tiny = true := by simp [Food.tiny, h]
  cases p <;> simp_all [Food.requires, Food.listOnPack]

/-- Art. 16(4): no list of ingredients and no nutrition declaration are required for beverages
    of more than 1,2 % vol., but the alcoholic strength is (on packs of 10 cm2 or more). -/
theorem alcoholic_omissions (f : Food) (h : 12 < f.alcoholTenths) :
    f.requires .ingredients = false ∧ f.requires .nutrition = false := by
  have ha : f.alcoholic = true := by simp [Food.alcoholic, h]
  simp [Food.requires, Food.listOnPack, Food.nutritionRequired, ha]

/-- Annex V point 18: no nutrition declaration on packs under 25 cm2. -/
theorem small_pack_no_nutrition (f : Food) (h : f.largestSurface < 2500) :
    f.requires .nutrition = false := by
  have : decide (2500 ≤ f.largestSurface) = false := by simp; omega
  simp [Food.requires, Food.nutritionRequired, this]

/-- The mandatory particulars never shrink when the pack gets bigger (the size-based omissions
    of Art. 16(2) and Annex V point 18 only remove particulars). -/
theorem requires_mono_surface (f : Food) {a b : Nat} (h : a ≤ b) (p : Particular)
    (hp : ({ f with largestSurface := a } : Food).requires p = true) :
    ({ f with largestSurface := b } : Food).requires p = true := by
  have hal : ∀ x, ({ f with largestSurface := x } : Food).allergens = f.allergens := fun _ => rfl
  have hnq : ∀ x, ({ f with largestSurface := x } : Food).netQuantityRequired =
      f.netQuantityRequired := fun _ => rfl
  revert hp
  by_cases h1 : a < 1000 <;> by_cases h2 : b < 1000 <;> by_cases h3 : 2500 ≤ a <;>
    by_cases h4 : 2500 ≤ b <;> (try omega) <;>
    cases p <;> simp [Food.requires, Food.listOnPack, Food.tiny, Food.nutritionRequired, h1, h2,
      h3, h4, hal, hnq, Food.alcoholic]

/-! ## Art. 22 and Annex VIII: quantitative ingredient declaration -/

/-- Annex VIII point 3(a): the percentage of an ingredient at the time of use, rounded down. -/
def quidPercent (used total : Nat) : Nat := used * 100 / total

/-- The form of a QUID. -/
inductive QuidStatement where
  /-- Percentage of the finished product. -/
  | percent (p : Nat)
  /-- Annex VIII point 4(a): grams of the ingredient used to prepare 100 g of finished
      product. -/
  | gramsPer100g (g : Nat)
  deriving DecidableEq, Repr

/-- Annex VIII point 4(a): for foods that lost moisture, the quantity is related to the finished
    product; if it, or the total of all ingredients indicated, exceeds 100 %, it is given as the
    weight used for 100 g of finished product. `used` is the quantity of the ingredient,
    `indicatedTotal` the total of all indicated ingredients, `finished` the finished weight, all
    in grams. -/
def quidAfterMoistureLoss (used indicatedTotal finished : Nat) : QuidStatement :=
  if used ≤ finished ∧ indicatedTotal ≤ finished then .percent (quidPercent used finished)
  else .gramsPer100g (used * 100 / finished)

/-- A percentage of an ingredient used in a recipe without moisture loss never exceeds 100. -/
theorem quidPercent_le_100 (used total : Nat) (h : used ≤ total) : quidPercent used total ≤ 100 :=
  by
  unfold quidPercent
  apply Nat.div_le_of_le_mul
  exact Nat.mul_le_mul_right 100 h

/-- Annex VIII point 4(a): a percentage form after moisture loss is at most 100 %. -/
theorem moistureLoss_percent_le_100 (u t f p : Nat)
    (h : quidAfterMoistureLoss u t f = .percent p) : p ≤ 100 := by
  unfold quidAfterMoistureLoss at h
  split at h
  · cases h; exact quidPercent_le_100 u f (by omega)
  · cases h

/-! ## Art. 23 and Annex IX: net quantity -/

/-- Art. 23(1): the units allowed. -/
inductive QuantityUnit where
  | l | cl | ml | kg | g
  deriving DecidableEq, Repr

def QuantityUnit.isVolume : QuantityUnit → Bool
  | .l | .cl | .ml => true
  | _ => false

/-- Art. 23(1): volume for liquids, mass for other products. -/
def unitOk (f : Food) (u : QuantityUnit) : Bool := f.liquid == u.isVolume

/-- Annex IX 1(b): below 5 g or 5 ml no net quantity is required, except for herbs and
    spices. -/
theorem below_5g_exempt (f : Food) (h : f.netQuantity < 5) (hs : f.herbOrSpice = false) :
    f.requires .netQuantity = false := by
  have : decide (5 ≤ f.netQuantity) = false := by simp; omega
  simp [Food.requires, Food.netQuantityRequired, hs]
  omega

/-! ## Art. 24 and Annex X: date marking -/

/-- The kind of date. -/
inductive DateKind where
  | useBy
  | bestBefore
  deriving DecidableEq, Repr

/-- Art. 24(1): highly perishable food bears a 'use by' date instead of a date of minimum
    durability. -/
def Food.dateKind (f : Food) : DateKind := if f.highlyPerishable then .useBy else .bestBefore

/-- The parts of the date given. -/
inductive DateFormat where
  | dayMonthYear | dayMonth | monthYear | year
  deriving DecidableEq, Repr

/-- Annex X point 1(c): format sufficient for a date of minimum durability, for a food that
    keeps for `months` months. Annex X point 2(c): a 'use by' date gives at least day and month. -/
def formatSufficient (k : DateKind) (months : Nat) : DateFormat → Bool
  | .dayMonthYear => true
  | .dayMonth => k == .useBy || decide (months ≤ 3)
  | .monthYear => k == .bestBefore && decide (3 < months)
  | .year => k == .bestBefore && decide (18 < months)

/-- Annex X point 1(a): 'Best before ...' when the date includes the day, 'Best before end ...'
    otherwise; point 2(a): 'use by ...'. -/
def wording : DateKind → DateFormat → String
  | .useBy, _ => "use by"
  | .bestBefore, .dayMonthYear | .bestBefore, .dayMonth => "Best before"
  | .bestBefore, _ => "Best before end"

/-- Art. 24(1): after the 'use by' date, a food is deemed unsafe under Art. 14(2) to (5) of
    Regulation 178/2002. Passing a 'best before' date has no such effect. -/
def deemedUnsafeByDate (k : DateKind) (date today : Date) : Bool :=
  k == .useBy && decide (date < today)

/-- The safety assessment of Regulation 178/2002 Art. 14 for a dated food, given the assessment
    on its merits. -/
def withDate (a : EuLaw.Food.GeneralFoodLaw.SafetyAssessment) (k : DateKind) (date today : Date) :
    EuLaw.Food.GeneralFoodLaw.SafetyAssessment :=
  { a with injurious := a.injurious || deemedUnsafeByDate k date today }

/-- Art. 24(1) with Art. 14(1) of Regulation 178/2002: food past its 'use by' date may not be
    placed on the market, whatever its actual condition. -/
theorem past_useBy_not_placeable (a : EuLaw.Food.GeneralFoodLaw.SafetyAssessment)
    (date today : Date) (h : date < today) :
    EuLaw.Food.GeneralFoodLaw.mayBePlacedOnMarket (withDate a .useBy date today) = false := by
  have : decide (date < today) = true := decide_eq_true h
  simp [EuLaw.Food.GeneralFoodLaw.mayBePlacedOnMarket,
    EuLaw.Food.GeneralFoodLaw.SafetyAssessment.unsafe, withDate, deemedUnsafeByDate, this]

/-- A food past its 'best before' date is not unsafe for that reason alone: it may still be
    placed on the market if it is safe on the merits. -/
theorem past_bestBefore_placeable (date today : Date) :
    EuLaw.Food.GeneralFoodLaw.mayBePlacedOnMarket
      (withDate ⟨false, false⟩ .bestBefore date today) = true := by
  simp [EuLaw.Food.GeneralFoodLaw.mayBePlacedOnMarket,
    EuLaw.Food.GeneralFoodLaw.SafetyAssessment.unsafe, withDate, deemedUnsafeByDate]

/-- Annex X point 1(c): a format sufficient for a food is sufficient for any longer-keeping food,
    except day and month alone (a coarser format becomes enough over time, never the
    reverse). -/
theorem format_mono (m n : Nat) (h : m ≤ n) (fmt : DateFormat) (hf : fmt ≠ .dayMonth)
    (hs : formatSufficient .bestBefore m fmt = true) : formatSufficient .bestBefore n fmt = true :=
  by cases fmt <;> simp_all [formatSufficient] <;> omega

/-- Annex X point 2(c): a 'use by' date always includes the day. -/
theorem useBy_needs_day (months : Nat) :
    formatSufficient .useBy months .monthYear = false ∧
    formatSufficient .useBy months .year = false := by
  simp [formatSufficient]

/-! ## Art. 30 and Annexes I, XIII, XIV: nutrition declaration -/

/-- Nutrient amounts per 100 g or 100 ml, in tenths of a gram. `carbohydrate` includes polyols
    (Annex I point 8), `polyols` includes erythritol, `fat` includes salatrims. -/
structure Nutrients where
  fat : Nat
  saturates : Nat
  carbohydrate : Nat
  sugars : Nat
  protein : Nat
  salt : Nat
  polyols : Nat := 0
  erythritol : Nat := 0
  salatrims : Nat := 0
  fibre : Nat := 0
  alcohol : Nat := 0
  organicAcid : Nat := 0
  deriving DecidableEq, Repr

/-- Annex XIV: energy in tenths of a kJ (factors in kJ/g: carbohydrate 17, polyols 10,
    erythritol 0, protein 17, fat 37, salatrims 25, alcohol 29, organic acid 13, fibre 8). -/
def Nutrients.kJTenths (n : Nutrients) : Nat :=
  17 * (n.carbohydrate - n.polyols) + 10 * (n.polyols - n.erythritol) + 17 * n.protein +
  37 * (n.fat - n.salatrims) + 25 * n.salatrims + 29 * n.alcohol + 13 * n.organicAcid +
  8 * n.fibre

/-- Annex XIV: energy in hundredths of a kcal (factors in kcal/g: 4, 2.4, 0, 4, 9, 6, 7, 3, 2). -/
def Nutrients.kcalHundredths (n : Nutrients) : Nat :=
  40 * (n.carbohydrate - n.polyols) + 24 * (n.polyols - n.erythritol) + 40 * n.protein +
  90 * (n.fat - n.salatrims) + 60 * n.salatrims + 70 * n.alcohol + 30 * n.organicAcid +
  20 * n.fibre

/-- Energy in kJ, rounded to the nearest kJ. -/
def Nutrients.kJ (n : Nutrients) : Nat := (n.kJTenths + 5) / 10

/-- Energy in kcal, rounded to the nearest kcal. -/
def Nutrients.kcal (n : Nutrients) : Nat := (n.kcalHundredths + 50) / 100

/-- Annex I point 11: salt = sodium x 2,5 (same unit). -/
def saltFromSodium (sodium : Nat) : Nat := sodium * 5 / 2

/-- Annex XIII Part B: reference intakes of an average adult (energy in kcal, others in tenths
    of a gram): energy 2000 kcal, fat 70 g, saturates 20 g, carbohydrate 260 g, sugars 90 g,
    protein 50 g, salt 6 g. -/
def riEnergyKcal : Nat := 2000

/-- Art. 32(4): energy as a percentage of the reference intake, rounded down. -/
def energyRI (kcal : Nat) : Nat := kcal * 100 / riEnergyKcal

/-- Art. 30(1): the seven mandatory items. -/
inductive Item where
  | energy | fat | saturates | carbohydrate | sugars | protein | salt
  deriving DecidableEq, Repr

def mandatoryItems : List Item := [.energy, .fat, .saturates, .carbohydrate, .sugars, .protein, .salt]

/-- Art. 30(3), 34(3): the only front-of-pack repetitions allowed of the mandatory declaration:
    energy alone, or energy with fat, saturates, sugars and salt (carbohydrate and protein are
    never repeated alone). -/
def fopAllowed (items : List Item) : Bool :=
  items == [.energy] || items == [.energy, .fat, .saturates, .sugars, .salt]

/-- Energy is monotone in each macronutrient: more fat never means less declared energy. -/
theorem kJ_mono_fat (n : Nutrients) (d : Nat) (hs : n.salatrims ≤ n.fat) :
    n.kJ ≤ ({ n with fat := n.fat + d } : Nutrients).kJ := by
  simp only [Nutrients.kJ, Nutrients.kJTenths]
  apply Nat.div_le_div_right
  omega

/-- Erythritol carries no energy (Annex XIV, factor 0): replacing sugar by erythritol in a
    sweet removes its energy contribution. -/
theorem erythritol_zero (e : Nat) :
    ({ fat := 0, saturates := 0, carbohydrate := e, sugars := 0, protein := 0, salt := 0,
       polyols := e, erythritol := e } : Nutrients).kJ = 0 := by
  simp [Nutrients.kJ, Nutrients.kJTenths]

end EuLaw.Food.FoodInformation
