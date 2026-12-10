import EuLawLean.Time.Calendar

/-!
# Common Market Organisation: definitions and sales descriptions (Art. 78, Annex VII)

Regulation (EU) No 1308/2013, consolidated version 02013R1308-20260818,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02013R1308-20260818>, retrieved from
CELLAR on 10 December 2026, and the amending Regulations (EU) 2026/471 (wine package, OJ L,
26.2.2026) and (EU) 2026/1739 (position of farmers in the food supply chain, OJ L, 29.7.2026).

Art. 78(1)-(2): the definitions, designations and sales descriptions of Annex VII apply to the
listed sectors (as amended by 2026/1739: all sectors producing edible parts of animals; wine;
milk and milk products; eggs; spreadable fats; olive oil and table olives) and may be used in
the Union only for a product which conforms to the corresponding requirements of that Annex.

## Spreadable fats (Annex VII, Part VII and Appendix II)

* Part VII, I: the sales descriptions of Appendix II are reserved to products with a fat content
  of at least 10 % but less than 90 % by weight; the fat content excluding salt is at least
  two-thirds of the dry matter; the products remain solid at 20 °C and are suitable as spreads.
* Appendix II, three fat groups: A. milk fats (derived exclusively from milk and/or certain milk
  products); B. fats (vegetable and/or animal fats, milk-fat content not more than 3 % of the fat
  content); C. fats composed of plant and/or animal products (milk-fat content between 10 % and
  80 % of the fat content).
* Four bands in each group: full (not less than 80 % but less than 90 %: butter, margarine,
  blend); three-quarter (not less than 60 % but not more than 62 %); half (not less than 39 % but
  not more than 41 %); "X %" spreads (less than 39 %, more than 41 % but less than 60 %, more
  than 62 % but less than 80 %). Butter also has at most 16 % water and at most 2 % dry non-fat
  milk material.
* Part VII, II: "traditional" may accompany "butter" if obtained directly from milk or cream;
  "reduced-fat" or "light" may be used for products with a fat content of not more than 62 %;
  "vegetable" may accompany Part B descriptions if the fat is only of vegetable origin, with a
  tolerance of 2 % of the fat content for animal fats.

## Milk products (Annex VII, Part III)

Point 2: names reserved exclusively for milk products (whey, cream, butter, buttermilk,
butteroil, caseins, anhydrous milk fat (AMF), cheese, yogurt, kephir, koumiss, viili/fil,
smetana, fil, rjaženka, rūgušpiens). Point 5: those designations may not be used for other
products, except where the exact nature of the product is clear from traditional usage and/or
the designation clearly describes a characteristic quality.

## Wine (Annex VII, Part II; Art. 119)

* Point (1) wine: actual alcoholic strength not less than 8.5 % vol in wine-growing zones A and
  B, 9 % vol in other zones, 4.5 % vol with a PDO or PGI; total alcoholic strength not more than
  15 % vol, up to 20 % vol for listed areas without enrichment, and above 15 % vol for PDO wines
  whose product specification allows it.
* Point (3) liqueur wine: actual alcoholic strength not less than 15 % and not more than 22 %
  vol; total alcoholic strength not less than 17.5 % vol; initial natural alcoholic strength not
  less than 12 % vol (derogations for listed PDO/PGI liqueur wines and wines of prolonged ageing).
* Art. 119(1)(a) as in force (from Regulation (EU) 2021/2117): for categories (1) and (4) to (9)
  after de-alcoholisation, the category is accompanied by "de-alcoholised" (actual strength not
  more than 0.5 % vol) or "partially de-alcoholised" (above 0.5 % vol and below the minimum
  actual strength of the category before de-alcoholisation).
* Art. 119(1)(a) as replaced by Regulation (EU) 2026/471, Art. 1, point (10), applicable from
  19 September 2027 (Art. 6): "alcohol-free" (not more than 0.5 % vol), accompanied by "0,0 %" if
  not more than 0.05 % vol; "reduced alcohol" (above 0.5 % vol and at least 30 % below the
  minimum actual strength of the category before de-alcoholisation); new point (k): the term
  "produced by de-alcoholisation". Art. 5 of 2026/471: products labelled under the old terms
  before 19 September 2027 may be sold until stocks are exhausted.

Finding: from 19 September 2027 a partially de-alcoholised product whose strength is below the
category minimum but less than 30 % below it (for a wine of zone C with a 9 % minimum: above
6.3 % and below 9 % vol) has no supplementary term under Art. 119(1)(a): the old term
"partially de-alcoholised" disappears and "reduced alcohol" does not apply
(`gap_example`, `newTerm_none_iff`).

Units: fat contents and shares in per mille (tenths of a percent) by weight; alcoholic strengths
in hundredths of % vol.

Assumptions:
* Appendix II, Part B: "a milk-fat content of not more than 3 % or the fat content" is read as
  "3 % of the fat content".
* Part C: "between 10 % and 80 %" is read inclusively.
* A product derived exclusively from milk belongs to group A whatever its milk-fat share.
* Wine: the delegated lists (areas allowing 20 % vol, liqueur wine derogations) are inputs; the
  minimum total acidity (3.5 g/l) and the production processes are not modelled.
* The minimum actual alcoholic strength "of the category before de-alcoholisation" is an input
  for categories (4) to (9); for wine, `wineMinActual` gives it.

Not modelled: Part I (beef from bovines under 12 months), Part Ia (meat designations, inserted by
2026/1739 and applicable from 19 August 2029), Parts IV to VI and VIII, the Commission list of
traditional exceptions (Decision 2010/791/EU).
-/

namespace EuLaw.Agriculture.CMO.MarketingStandards

open EuLaw.Time

/-! ## Spreadable fats -/

/-- Fat groups of Appendix II. -/
inductive FatGroup where
  /-- A. Milk fats. -/
  | milk
  /-- B. Fats. -/
  | fats
  /-- C. Fats composed of plant and/or animal products. -/
  | blend
  deriving DecidableEq, Repr

/-- Fat-content bands of Appendix II (points 1 to 4 of each group). -/
inductive Band where
  | full | threeQuarter | half | spreadX
  deriving DecidableEq, Repr

/-- A sales description of Appendix II. -/
structure Denomination where
  group : FatGroup
  band : Band
  deriving DecidableEq, Repr

/-- The sales description. -/
def Denomination.name : Denomination → String
  | ⟨.milk, .full⟩ => "butter"
  | ⟨.milk, .threeQuarter⟩ => "three-quarter fat butter"
  | ⟨.milk, .half⟩ => "half fat butter"
  | ⟨.milk, .spreadX⟩ => "dairy spread X %"
  | ⟨.fats, .full⟩ => "margarine"
  | ⟨.fats, .threeQuarter⟩ => "three-quarter-fat margarine"
  | ⟨.fats, .half⟩ => "half-fat margarine"
  | ⟨.fats, .spreadX⟩ => "fat spread X %"
  | ⟨.blend, .full⟩ => "blend"
  | ⟨.blend, .threeQuarter⟩ => "three-quarter-fat blend"
  | ⟨.blend, .half⟩ => "half-fat blend"
  | ⟨.blend, .spreadX⟩ => "blended spread X %"

/-- A spreadable fat product. Contents in per mille by weight; `milkFatShare` in per mille of the
fat content. -/
structure Spread where
  exclusivelyMilk : Bool
  milkFatShare : Nat
  fat : Nat
  /-- Fat content excluding salt. -/
  fatExclSalt : Nat
  dryMatter : Nat
  solidAt20 : Bool
  water : Nat
  nonFatMilkSolids : Nat
  deriving DecidableEq, Repr

/-- Part VII, I: scope of the reserved sales descriptions. -/
def Spread.inScope (p : Spread) : Prop :=
  100 ≤ p.fat ∧ p.fat < 900 ∧ 2 * p.dryMatter ≤ 3 * p.fatExclSalt ∧ p.solidAt20 = true

/-- Appendix II: the group definitions. -/
def FatGroup.Holds : FatGroup → Spread → Prop
  | .milk, p => p.exclusivelyMilk = true
  | .fats, p => p.exclusivelyMilk = false ∧ p.milkFatShare ≤ 30
  | .blend, p => p.exclusivelyMilk = false ∧ 100 ≤ p.milkFatShare ∧ p.milkFatShare ≤ 800

/-- Appendix II: the band definitions, on the fat content. -/
def Band.Holds : Band → Nat → Prop
  | .full, f => 800 ≤ f ∧ f < 900
  | .threeQuarter, f => 600 ≤ f ∧ f ≤ 620
  | .half, f => 390 ≤ f ∧ f ≤ 410
  | .spreadX, f => f < 390 ∨ (410 < f ∧ f < 600) ∨ (620 < f ∧ f < 800)

/-- Extra requirements of the description (butter: water and dry non-fat milk material). -/
def Denomination.Extra : Denomination → Spread → Prop
  | ⟨.milk, .full⟩, p => p.water ≤ 160 ∧ p.nonFatMilkSolids ≤ 20
  | _, _ => True

/-- Art. 78(2) with Annex VII: the product conforms to the requirements of the description. -/
def Meets (p : Spread) (d : Denomination) : Prop :=
  p.inScope ∧ d.group.Holds p ∧ d.band.Holds p.fat ∧ d.Extra p

/-- The group of a product, if any. -/
def groupOf (p : Spread) : Option FatGroup :=
  if p.exclusivelyMilk then some .milk
  else if p.milkFatShare ≤ 30 then some .fats
  else if 100 ≤ p.milkFatShare ∧ p.milkFatShare ≤ 800 then some .blend
  else none

/-- The band of a fat content (assuming the scope condition `100 ≤ f < 900`). -/
def bandOf (f : Nat) : Option Band :=
  if 800 ≤ f ∧ f < 900 then some .full
  else if 600 ≤ f ∧ f ≤ 620 then some .threeQuarter
  else if 390 ≤ f ∧ f ≤ 410 then some .half
  else if f < 900 then some .spreadX
  else none

instance (p : Spread) : Decidable p.inScope := inferInstanceAs (Decidable (_ ∧ _))

/-- The sales description the product is entitled to, if any. -/
def classify (p : Spread) : Option Denomination :=
  if p.inScope then
    match groupOf p, bandOf p.fat with
    | some g, some b =>
        if g = .milk ∧ b = .full ∧ ¬ (p.water ≤ 160 ∧ p.nonFatMilkSolids ≤ 20) then none
        else some ⟨g, b⟩
    | _, _ => none
  else none

/-- Part VII, II.3: "reduced-fat" or "light" for products of not more than 62 % fat. -/
def mayUseLight (p : Spread) : Bool := (classify p).isSome && p.fat ≤ 620

/-- Part VII, II.1: "traditional" with "butter", if obtained directly from milk or cream. -/
def mayUseTraditional (p : Spread) (fromMilkOrCream : Bool) : Bool :=
  classify p == some ⟨.milk, .full⟩ && fromMilkOrCream

/-- Part VII, II.5: "vegetable" with a Part B description; `animalFatShare` in per mille of the
fat content (tolerance 2 %). -/
def mayUseVegetable (p : Spread) (animalFatShare : Nat) : Bool :=
  match classify p with
  | some ⟨.fats, _⟩ => animalFatShare ≤ 20
  | _ => false

/-! ### Theorems: disjointness and correctness of `classify` -/

/-- The groups are disjoint. -/
theorem group_unique {g₁ g₂ : FatGroup} {p : Spread} (h₁ : g₁.Holds p) (h₂ : g₂.Holds p) :
    g₁ = g₂ := by
  cases g₁ <;> cases g₂ <;> simp_all [FatGroup.Holds] <;> omega

/-- The bands are disjoint. -/
theorem band_unique {b₁ b₂ : Band} {f : Nat} (h₁ : b₁.Holds f) (h₂ : b₂.Holds f) : b₁ = b₂ := by
  cases b₁ <;> cases b₂ <;> simp_all [Band.Holds] <;> omega

/-- A product meets at most one sales description of Appendix II. -/
theorem meets_unique {p : Spread} {d₁ d₂ : Denomination} (h₁ : Meets p d₁) (h₂ : Meets p d₂) :
    d₁ = d₂ := by
  have hg := group_unique h₁.2.1 h₂.2.1
  have hb := band_unique h₁.2.2.1 h₂.2.2.1
  cases d₁; cases d₂; simp_all

theorem groupOf_spec (p : Spread) (g : FatGroup) : groupOf p = some g ↔ g.Holds p := by
  unfold groupOf
  cases g <;> cases h : p.exclusivelyMilk <;> simp [FatGroup.Holds, h] <;>
    (try split) <;> (try split) <;> simp_all <;> omega

theorem bandOf_spec (f : Nat) (hf : f < 900) (b : Band) : bandOf f = some b ↔ b.Holds f := by
  unfold bandOf
  cases b <;> simp only [Band.Holds] <;>
    repeat (first | split | simp_all | omega)

/-- `classify` returns exactly the description the product meets. -/
theorem classify_spec (p : Spread) (d : Denomination) : classify p = some d ↔ Meets p d := by
  unfold classify Meets
  by_cases hs : p.inScope
  · have hf : p.fat < 900 := hs.2.1
    simp only [hs, ite_true, true_and]
    rcases d with ⟨g, b⟩
    simp only
    rw [← groupOf_spec, ← bandOf_spec _ hf]
    cases groupOf p <;> cases bandOf p.fat <;> simp
    rename_i g' b'
    cases g' <;> cases b' <;> cases g <;> cases b <;> simp [Denomination.Extra] <;> omega
  · simp [hs]

/-- A product with a fat content of 90 % or more has no description (Part VII, I (b)). -/
theorem concentrated_none (p : Spread) (h : 900 ≤ p.fat) : classify p = none := by
  have : ¬ p.inScope := fun hs => by have := hs.2.1; omega
  simp [classify, this]

/-! ## Milk products (Part III) -/

/-- Annex VII, Part III, point 2(a): names reserved exclusively for milk products. -/
def reservedMilkNames : List String :=
  ["whey", "cream", "butter", "buttermilk", "butteroil", "caseins",
   "anhydrous milk fat (AMF)", "cheese", "yogurt", "kephir", "koumiss", "viili/fil",
   "smetana", "fil", "rjaženka", "rūgušpiens"]

/-- Part III, points 2 and 5: a reserved name may be used only for a milk product, unless the
exact nature of the product is clear from traditional usage or the name describes a
characteristic quality. -/
def milkNameLawful (name : String) (isMilkProduct traditionalException : Bool) : Bool :=
  !(reservedMilkNames.contains name) || isMilkProduct || traditionalException

/-! ## Wine (Part II, points 1 and 3) -/

/-- Wine-growing zones of Appendix I to Annex VII (zones C are grouped as `other`). -/
inductive Zone where
  | a | b | other
  deriving DecidableEq, Repr

/-- Derogations from the 15 % vol maximum total alcoholic strength of wine. -/
inductive TotalDerogation where
  | none
  /-- Areas determined by delegated act, wine without enrichment: up to 20 % vol. -/
  | listedArea
  /-- PDO wine whose product specification allows more than 15 % vol. -/
  | pdoSpecification
  deriving DecidableEq, Repr

/-- Minimum actual alcoholic strength of wine, hundredths of % vol. -/
def wineMinActual (z : Zone) (pdoPgi : Bool) : Nat :=
  if pdoPgi then 450 else match z with
    | .a | .b => 850
    | .other => 900

/-- Point (1)(a) to (c): alcohol limits of wine. Strengths in hundredths of % vol. -/
def isWine (z : Zone) (pdoPgi : Bool) (der : TotalDerogation) (actual total : Nat) : Bool :=
  wineMinActual z pdoPgi ≤ actual &&
    match der with
    | .none => total ≤ 1500
    | .listedArea => total ≤ 2000
    | .pdoSpecification => true

/-- Point (3)(a), (b) and (d): alcohol limits of liqueur wine (no listed derogation). -/
def isLiqueurWine (actual total initialNatural : Nat) : Bool :=
  1500 ≤ actual && actual ≤ 2200 && 1750 ≤ total && 1200 ≤ initialNatural

/-- Without a derogation from the 15 % vol maximum, wine and liqueur wine are disjoint. -/
theorem wine_liqueur_disjoint (z : Zone) (pdo : Bool) (a t i : Nat) :
    ¬ (isWine z pdo .none a t = true ∧ isLiqueurWine a t i = true) := by
  simp [isWine, isLiqueurWine]
  intros
  omega

/-- With the 20 % vol derogation, the alcohol limits alone no longer separate the categories:
the distinction rests on the production method (point (3)(e), addition of alcohol). -/
theorem wine_liqueur_overlap_listedArea :
    isWine .other false .listedArea 1550 1800 = true ∧ isLiqueurWine 1550 1800 1300 = true := by
  decide

/-! ## Terms for de-alcoholised products (Art. 119(1)(a)) -/

/-- Supplementary terms after de-alcoholisation. -/
inductive DealcTerm where
  /-- Until 18 September 2027. -/
  | dealcoholised | partiallyDealcoholised
  /-- From 19 September 2027 (Reg. 2026/471); the flag is the "0,0 %" expression. -/
  | alcoholFree (zeroZero : Bool)
  | reducedAlcohol
  deriving DecidableEq, Repr

/-- Art. 119(1)(a) as in force until 18 September 2027. -/
def oldTerm (minActual strength : Nat) : Option DealcTerm :=
  if strength ≤ 50 then some .dealcoholised
  else if strength < minActual then some .partiallyDealcoholised
  else none

/-- Art. 119(1)(a) as replaced by Reg. 2026/471, from 19 September 2027. "At least 30 % below
the minimum" is `strength ≤ 70 % of minActual`. -/
def newTerm (minActual strength : Nat) : Option DealcTerm :=
  if strength ≤ 50 then some (.alcoholFree (strength ≤ 5))
  else if 100 * strength ≤ 70 * minActual then some .reducedAlcohol
  else none

/-- Date from which the 2026/471 terms apply. -/
def newTermsDate : Date := ⟨2027, 9, 19⟩

/-- The term on a label made on date `d`. -/
def term (d : Date) (minActual strength : Nat) : Option DealcTerm :=
  if d.toDays < newTermsDate.toDays then oldTerm minActual strength else newTerm minActual strength

/-- Art. 119(1)(k) (from 19 September 2027): the label states "produced by de-alcoholisation". -/
def producedByDealcRequired (d : Date) : Bool := newTermsDate.toDays ≤ d.toDays

/-- The 0.5 % vol threshold is the same under both versions. -/
theorem alcoholFree_iff_dealcoholised (m s : Nat) :
    (∃ z, newTerm m s = some (.alcoholFree z)) ↔ oldTerm m s = some .dealcoholised := by
  unfold newTerm oldTerm
  by_cases h : s ≤ 50 <;> simp [h] <;> split <;> simp

/-- Every product that may be called "reduced alcohol" could be called "partially
de-alcoholised" under the old rule. -/
theorem reduced_imp_partially (m s : Nat) (h : newTerm m s = some .reducedAlcohol) :
    oldTerm m s = some .partiallyDealcoholised := by
  unfold newTerm at h
  unfold oldTerm
  by_cases h1 : s ≤ 50
  · simp [h1] at h
  · simp only [h1, ite_false] at h ⊢
    by_cases h2 : 100 * s ≤ 70 * m
    · have : s < m := by omega
      simp [this]
    · simp [h2] at h

/-- The gap: under the new rule there is no term exactly when the strength is above 0.5 % vol
and less than 30 % below the minimum (or not below it at all). -/
theorem newTerm_none_iff (m s : Nat) :
    newTerm m s = none ↔ 50 < s ∧ 70 * m < 100 * s := by
  unfold newTerm
  by_cases h1 : s ≤ 50
  · simp [h1]; omega
  · by_cases h2 : 100 * s ≤ 70 * m
    · simp [h1, h2]
    · simp [h1, h2]; omega

/-- Example: a de-alcoholised zone C wine at 7 % vol. -/
theorem gap_example :
    oldTerm (wineMinActual .other false) 700 = some .partiallyDealcoholised ∧
    newTerm (wineMinActual .other false) 700 = none := by
  decide

end EuLaw.Agriculture.CMO.MarketingStandards
