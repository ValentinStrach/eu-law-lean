import EuLawLean.Time.Calendar

/-!
# Regulation (EC) No 1272/2008 (CLP): mixture classification, label elements and label format

Sources (checked on 10 December 2026):

* Consolidated version 02008R1272-20270201 (CELLAR, generated 10 December 2026), which includes
  Commission Delegated Regulation (EU) 2023/707 (new hazard classes), Regulation (EU) 2024/2865
  (M37), Regulation (EU) 2025/2439 (amending 2024/2865, M38), Delegated Regulation (EU)
  2025/1222 (ATP) and Regulation (EU) 2026/2382 (defence readiness omnibus, M41).
* Regulation (EU) 2024/2865 of 23 October 2024 (OJ L, 20.11.2024), in force 10 December 2024.
* Regulation (EU) 2025/2439 of 26 November 2025 (OJ L, 3.12.2025), the "stop-the-clock" act:
  it deferred the label formatting rules of 2024/2865 (Annex I points (2) and (3): Table 1.3
  with minimum font sizes and section 1.2.1.5), the fixed relabelling deadlines of Art. 30
  (point (14)), the advertising rules (point (26)) and the filling station rules from
  1 January 2027 to **1 January 2028** (new Art. 2(3a) of 2024/2865); voluntary early
  application is allowed until 31 December 2027 (new Art. 2(6)).
* Chemicals simplification omnibus ("Omnibus VI"), proposal COM(2025) 531 of 8 July 2025,
  procedure 2025/0531(COD): provisional agreement 16 June 2026 (Council document ST 10621/26
  of 23 June 2026), Parliament first-reading vote 22 October 2026, Council approval
  19 November 2026. **Not yet published in the Official Journal on 10 December 2026**, so it is
  not in force. It is modelled as a separate regime (`LabelRegime.omnibusVI`) whose date of
  application is a parameter (18 months after its entry into force, Art. 5(3) of the agreed
  text). Its CLP label changes: Table 1.3 loses the font size column and returns to four
  capacity bands; new section 1.2.1.5: general legibility criteria for all labels, and, only for
  substances and mixtures placed on the market for the general public, an x-height of at least
  1,2 mm (at least 0,9 mm where the package does not exceed 125 ml), not applying to label
  elements required by other Union acts (Art. 25(9)); Art. 30(1): relabelling within
  15 months (2024/2865: 6 months); a "digital contact" of the supplier on the label (36 months
  after entry into force). Some secondary sources report "1 January 2030" as the new date: the
  agreed text does not say so (it uses "18 months after entry into force"); corrected here.

## Corrections to the brief

* The 2024/2865 formatting rules (minimum font sizes by package capacity) do not apply from
  2026-2027 any more: Regulation 2025/2439 moved them to 1 January 2028. The general
  2024/2865 provisions (fold-out labels, Art. 31(1) and (1a), digital labelling Arts. 34a and
  34b) apply from 1 July 2026; Art. 18(3) and the Annex VIII points apply from
  1 January 2027.
* In Table 1.3 of 2024/2865, the label and pictogram dimensions for "not exceeding 0,5 l" and
  "0,5 l to 3 l" are the same ("if possible at least 52 x 74", pictogram "not smaller than
  10 x 10, if possible at least 16 x 16"); only the font size differs (1,2 and 1,4 mm). The
  font sizes are 1,2 / 1,4 / 1,8 / 2,0 / 2,0 mm (x-height), and the line spacing must be at
  least 120 % of the font size.
* The aquatic summation is in Annex I section 4.1.3.5.5 (Tables 4.1.1 and 4.1.2); the EU has a
  single short-term category (Acute 1).

## What is modelled

* Acute toxicity of mixtures by the additivity formula (Annex I 3.1.3.6.1 and 3.1.3.6.2.3),
  with relevant ingredients (>= 1 %, 3.1.3.3(a)), Table 3.1.1 cut-offs and Table 3.1.2
  converted point estimates, all five routes.
* Skin corrosion/irritation by summation (Table 3.2.3, with the sub-category note) and the
  non-additive rule of Table 3.2.4 (3.2.3.3.4.3).
* Aquatic hazards by summation with M-factors (4.1.3.5.5, Tables 4.1.1 to 4.1.3), with the
  relevance thresholds of 4.1.3.1 (0,1/M % for Acute 1 and Chronic 1, 1 % for others).
* Generic concentration limits (no additivity) for CMR (Tables 3.5.2, 3.6.2, 3.7.2) and for
  the classes added by Delegated Regulation 2023/707: endocrine disruption for human health
  (3.11) and for the environment (4.2), PBT/vPvB (4.3), PMT/vPvM (4.4); their dates of
  application (substances 1 May 2025, stock until 1 November 2026; mixtures 1 May 2026, stock
  until 1 May 2028).
* Label elements: pictograms with the precedence rules of Art. 26(1)(a) to (e), signal word
  with Art. 20(3) ("Danger" excludes "Warning").
* Label format by regime (before 2028, 2024/2865 as deferred by 2025/2439, Omnibus VI):
  Table 1.3, section 1.2.1.3 (pictogram at least 1/15 of the label area and 1 cm2), section
  1.2.1.5 (x-height, line spacing), fold-out front page (1.2.1.6.1), digital labels
  (Arts. 34a and 34b), Art. 30 relabelling deadlines and Art. 61(8) transition.

## Units and rounding

* Concentrations are natural numbers of thousandths of a percent ("pcm"): 100 % = 100000,
  1 % = 1000, 0,1 % = 100. All thresholds of the Annex are exact in this unit.
* ATE values are in thousandths of the route unit (mg/kg bw, ppmV, mg/l): 0,005 mg/l = 5,
  2000 mg/kg = 2000000.
* The additivity formula is evaluated exactly, without division: the sum
  `sum C_i / ATE_i` is kept as a fraction `n / d` (`toxicSum`), and "ATE_mix <= limit" is
  `(100 - unknown) * d <= limit * n` (cross-multiplication).
* Label dimensions in millimetres, x-height and line spacing in tenths of a millimetre, package
  capacity in millilitres.

## Assumptions

* Classifications of the ingredients (categories, M-factors, ATEs, specific concentration
  limits) are inputs, as in the Annex; test data on the mixture as a whole and bridging
  principles (which take precedence, 3.1.3.4 and 3.1.3.5) are out of scope.
* Ingredients "presumed not acutely toxic" (water, sugar) and limit-dose negatives are `notToxic`
  and ignored (3.1.3.6.1(b), (c)).
* Physical hazards (explosives, flammability, oxidising, gases under pressure) are test-based and
  given as inputs; the explosive classes are collapsed into one hazard with GHS01 and "Danger".
* Art. 26(1)(a): GHS02 and GHS03 become optional where GHS01 applies, "except in cases where
  more than one of these hazard pictograms are compulsory": read as the classifications whose
  own Annex I label elements prescribe GHS01 together with GHS02 (self-reactive substances and
  organic peroxides Type B), for which GHS02 stays mandatory.
* Section 1.2.1.3 (pictogram at least 1/15 of "the minimum surface area of the label"): the
  reference area is the Table 1.3 minimum (the "if possible" one for packages up to 3 l), or the
  actual label area if smaller. Under this reading, a label built exactly to the "if
  possible" 52 x 74 mm with the "if possible" 16 x 16 mm pictogram fails the 1/15 rule by
  half a square millimetre (256 < 3848 / 15); see the tests.
* The 10 ml derogation of 1.2.1.5 (2024/2865) and the Art. 25(9) exclusion (Omnibus VI) are
  not modelled in the size check.
-/

namespace EuLaw.Chemicals.CLP

open EuLaw.Time

/-! ## Severity helper -/

/-- Rank of the first condition met among four tiers (4 = most severe, 0 = none). -/
def sev4 (a b c e : Bool) : Nat :=
  if a then 4 else if b then 3 else if c then 2 else if e then 1 else 0

/-- `sev4` is monotone: if each tier condition can only become true, the rank can only rise. -/
theorem sev4_mono (a b c e a' b' c' e' : Bool)
    (ha : a = true → a' = true) (hb : b = true → b' = true)
    (hc : c = true → c' = true) (he : e = true → e' = true) :
    sev4 a b c e ≤ sev4 a' b' c' e' := by
  revert ha hb hc he
  cases a <;> cases b <;> cases c <;> cases e <;> cases a' <;> cases b' <;> cases c' <;>
    cases e' <;> decide

/-! ## Acute toxicity: additivity formula (Annex I 3.1.3.6) -/

/-- Exposure routes and physical forms of Table 3.1.1. -/
inductive Route where
  | oral | dermal | gas | vapour | dustMist
  deriving DecidableEq, Repr

/-- Acute toxicity hazard categories. -/
inductive AcuteCat where
  | cat1 | cat2 | cat3 | cat4
  deriving DecidableEq, Repr

/-- Table 3.1.1: upper limit of each category (thousandths of the route unit). -/
def catLimit : Route → AcuteCat → Nat
  | .oral, .cat1 => 5000 | .oral, .cat2 => 50000
  | .oral, .cat3 => 300000 | .oral, .cat4 => 2000000
  | .dermal, .cat1 => 50000 | .dermal, .cat2 => 200000
  | .dermal, .cat3 => 1000000 | .dermal, .cat4 => 2000000
  | .gas, .cat1 => 100000 | .gas, .cat2 => 500000
  | .gas, .cat3 => 2500000 | .gas, .cat4 => 20000000
  | .vapour, .cat1 => 500 | .vapour, .cat2 => 2000
  | .vapour, .cat3 => 10000 | .vapour, .cat4 => 20000
  | .dustMist, .cat1 => 50 | .dustMist, .cat2 => 500
  | .dustMist, .cat3 => 1000 | .dustMist, .cat4 => 5000

/-- Table 3.1.2: converted acute toxicity point estimates for an ingredient known only by its
    category (thousandths of the route unit). -/
def convertedAte : Route → AcuteCat → Nat
  | .oral, .cat1 => 500 | .oral, .cat2 => 5000
  | .oral, .cat3 => 100000 | .oral, .cat4 => 500000
  | .dermal, .cat1 => 5000 | .dermal, .cat2 => 50000
  | .dermal, .cat3 => 300000 | .dermal, .cat4 => 1100000
  | .gas, .cat1 => 10000 | .gas, .cat2 => 100000
  | .gas, .cat3 => 700000 | .gas, .cat4 => 4500000
  | .vapour, .cat1 => 50 | .vapour, .cat2 => 500
  | .vapour, .cat3 => 3000 | .vapour, .cat4 => 11000
  | .dustMist, .cat1 => 5 | .dustMist, .cat2 => 50
  | .dustMist, .cat3 => 500 | .dustMist, .cat4 => 1500

/-- Table 3.1.1 applied to a single ATE value (substances, or a computed ATE). -/
def categoryOfAte (r : Route) (ate : Nat) : Option AcuteCat :=
  if ate ≤ catLimit r .cat1 then some .cat1
  else if ate ≤ catLimit r .cat2 then some .cat2
  else if ate ≤ catLimit r .cat3 then some .cat3
  else if ate ≤ catLimit r .cat4 then some .cat4
  else none

/-- An ingredient with a known ATE for the route considered: concentration (pcm) and ATE
    (thousandths of the route unit, positive). -/
structure Known where
  conc : Nat
  ate : Nat
  deriving DecidableEq, Repr

/-- `sum C_i / ATE_i` as an exact fraction `(numerator, denominator)`. -/
def toxicSum : List Known → Nat × Nat
  | [] => (0, 1)
  | i :: rest =>
    let p := toxicSum rest
    (p.1 * i.ate + i.conc * p.2, p.2 * i.ate)

/-- 3.1.3.6.2.3: the numerator of the formula is 100 %, or `100 % - sum C_unknown` when the
    relevant ingredients of unknown acute toxicity exceed 10 %. -/
def unknownNumerator (unknown : Nat) : Nat :=
  if unknown > 10000 then 100000 - unknown else 100000

/-- ATE_mix <= `lim`, evaluated exactly: `numerator / ATE_mix = n / d`, so
    `ATE_mix = numerator * d / n <= lim` iff `numerator * d <= lim * n` (with `n > 0`; if no
    ingredient has a known ATE, the formula gives no classification). -/
def meets (lim unknown : Nat) (l : List Known) : Bool :=
  0 < (toxicSum l).1 && unknownNumerator unknown * (toxicSum l).2 ≤ lim * (toxicSum l).1

/-- The mixture ATE (floor), for information. -/
def ateMix (unknown : Nat) (l : List Known) : Option Nat :=
  if (toxicSum l).1 = 0 then none
  else some (unknownNumerator unknown * (toxicSum l).2 / (toxicSum l).1)

/-- The rank (4 = Category 1, ..., 1 = Category 4, 0 = not classified) from the formula. -/
def acuteRank (r : Route) (unknown : Nat) (l : List Known) : Nat :=
  sev4 (meets (catLimit r .cat1) unknown l) (meets (catLimit r .cat2) unknown l)
    (meets (catLimit r .cat3) unknown l) (meets (catLimit r .cat4) unknown l)

/-- Category from rank. -/
def acuteOfRank : Nat → Option AcuteCat
  | 4 => some .cat1 | 3 => some .cat2 | 2 => some .cat3 | 1 => some .cat4 | _ => none

/-- Acute toxicity data on an ingredient for one route. -/
inductive Tox where
  /-- Known ATE (LD50/LC50 or a Table 3.1.2 conversion). -/
  | known (ate : Nat)
  /-- Presumed not acutely toxic, or limit-dose test negative: ignored. -/
  | notToxic
  /-- No usable information (3.1.3.6.2.2). -/
  | unknown
  deriving DecidableEq, Repr

/-- An ingredient for the acute toxicity calculation of one route. -/
structure AcuteIngredient where
  conc : Nat
  tox : Tox
  /-- Relevant although below 1 % (3.1.3.3(a), "reason to suspect"). -/
  suspected : Bool := false
  deriving DecidableEq, Repr

/-- 3.1.3.3(a): relevant ingredients are present at 1 % or more (or suspected relevant). -/
def AcuteIngredient.relevant (i : AcuteIngredient) : Bool := 1000 ≤ i.conc || i.suspected

/-- The relevant ingredients with a known ATE. -/
def knownList : List AcuteIngredient → List Known
  | [] => []
  | i :: rest =>
    match i.tox with
    | .known a => if i.relevant then ⟨i.conc, a⟩ :: knownList rest else knownList rest
    | _ => knownList rest

/-- Total concentration of relevant ingredients of unknown acute toxicity. -/
def unknownConc : List AcuteIngredient → Nat
  | [] => 0
  | i :: rest => (if i.tox = .unknown && i.relevant then i.conc else 0) + unknownConc rest

/-- Acute toxicity category of a mixture for a route (additivity formula). -/
def classifyAcute (r : Route) (l : List AcuteIngredient) : Option AcuteCat :=
  acuteOfRank (acuteRank r (unknownConc l) (knownList l))

/-- Classification rank of a mixture for a route. -/
def acuteRankMix (r : Route) (l : List AcuteIngredient) : Nat :=
  acuteRank r (unknownConc l) (knownList l)

/-- 3.1.3.6.2.2: the label statement "x per cent of the mixture consists of component(s) of
    unknown acute toxicity" is needed when an ingredient without usable information is present
    at 1 % or more. -/
def unknownStatementNeeded (l : List AcuteIngredient) : Bool :=
  l.any (fun i => i.tox = .unknown && 1000 ≤ i.conc)

/-! ### Theorems on the additivity formula -/

/-- Adding a toxic ingredient (positive ATE) keeps every threshold that the mixture already
    met: the formula never rewards adding toxic material. -/
theorem meets_cons {lim u : Nat} {l : List Known} (i : Known) (hate : 0 < i.ate)
    (h : meets lim u l = true) : meets lim u (i :: l) = true := by
  simp only [meets, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨hn, hle⟩ := h
  show 0 < (toxicSum l).1 * i.ate + i.conc * (toxicSum l).2 ∧
    unknownNumerator u * ((toxicSum l).2 * i.ate) ≤
      lim * ((toxicSum l).1 * i.ate + i.conc * (toxicSum l).2)
  refine ⟨Nat.lt_of_lt_of_le (Nat.mul_pos hn hate) (Nat.le_add_right _ _), ?_⟩
  calc unknownNumerator u * ((toxicSum l).2 * i.ate)
      = unknownNumerator u * (toxicSum l).2 * i.ate := by rw [Nat.mul_assoc]
    _ ≤ lim * (toxicSum l).1 * i.ate := Nat.mul_le_mul_right _ hle
    _ = lim * ((toxicSum l).1 * i.ate) := by rw [Nat.mul_assoc]
    _ ≤ lim * ((toxicSum l).1 * i.ate + i.conc * (toxicSum l).2) :=
        Nat.mul_le_mul_left _ (Nat.le_add_right _ _)

/-- Pointwise "at most as concentrated, same ATEs". -/
def LeConc : List Known → List Known → Prop
  | [], [] => True
  | a :: l, b :: m => a.ate = b.ate ∧ a.conc ≤ b.conc ∧ LeConc l m
  | _, _ => False

/-- Raising concentrations of ingredients (same ATEs) keeps the denominator and raises the
    numerator of `sum C_i / ATE_i`. -/
theorem toxicSum_le {l m : List Known} (h : LeConc l m) :
    (toxicSum l).2 = (toxicSum m).2 ∧ (toxicSum l).1 ≤ (toxicSum m).1 := by
  induction l generalizing m with
  | nil => cases m with
    | nil => exact ⟨rfl, Nat.le_refl _⟩
    | cons b m => exact absurd h id
  | cons a l ih => cases m with
    | nil => exact absurd h id
    | cons b m =>
      obtain ⟨hate, hc, hr⟩ := h
      obtain ⟨hd, hn⟩ := ih hr
      simp only [toxicSum]
      refine ⟨by rw [hd, hate], ?_⟩
      rw [hd, hate]
      have h1 : (toxicSum l).1 * b.ate ≤ (toxicSum m).1 * b.ate := Nat.mul_le_mul_right _ hn
      have h2 : a.conc * (toxicSum m).2 ≤ b.conc * (toxicSum m).2 := Nat.mul_le_mul_right _ hc
      omega

/-- Raising the concentration of toxic ingredients keeps every threshold met. -/
theorem meets_mono_conc {lim u : Nat} {l m : List Known} (h : LeConc l m)
    (hl : meets lim u l = true) : meets lim u m = true := by
  obtain ⟨hd, hn⟩ := toxicSum_le h
  simp only [meets, Bool.and_eq_true, decide_eq_true_eq] at hl ⊢
  obtain ⟨h1, h2⟩ := hl
  have : lim * (toxicSum l).1 ≤ lim * (toxicSum m).1 := Nat.mul_le_mul_left _ hn
  rw [← hd]
  exact ⟨by omega, by omega⟩

/-- The numerator of the formula never grows with more unknown ingredients. -/
theorem unknownNumerator_anti {u v : Nat} (h : u ≤ v) :
    unknownNumerator v ≤ unknownNumerator u := by
  unfold unknownNumerator; split <;> split <;> omega

/-- 3.1.3.6.2.3: a larger share of ingredients of unknown toxicity never lowers the
    classification (the correction scales the known toxicity up to the whole mixture). -/
theorem meets_mono_unknown {lim u v : Nat} {l : List Known} (huv : u ≤ v)
    (h : meets lim u l = true) : meets lim v l = true := by
  simp only [meets, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨h1, h2⟩ := h
  have : unknownNumerator v * (toxicSum l).2 ≤ unknownNumerator u * (toxicSum l).2 :=
    Nat.mul_le_mul_right _ (unknownNumerator_anti huv)
  exact ⟨h1, by omega⟩

/-- **ATE monotonicity**: adding a toxic ingredient never reduces the acute toxicity
    classification of the mixture. -/
theorem acuteRank_cons (r : Route) (u : Nat) (l : List Known) (i : Known) (hate : 0 < i.ate) :
    acuteRank r u l ≤ acuteRank r u (i :: l) := by
  unfold acuteRank
  exact sev4_mono _ _ _ _ _ _ _ _ (meets_cons i hate) (meets_cons i hate) (meets_cons i hate)
    (meets_cons i hate)

/-- **ATE monotonicity**: increasing the concentrations of toxic ingredients never reduces the
    classification. -/
theorem acuteRank_mono_conc (r : Route) (u : Nat) {l m : List Known} (h : LeConc l m) :
    acuteRank r u l ≤ acuteRank r u m := by
  unfold acuteRank
  exact sev4_mono _ _ _ _ _ _ _ _ (meets_mono_conc h) (meets_mono_conc h)
    (meets_mono_conc h) (meets_mono_conc h)

/-- More unknown ingredients never reduce the classification. -/
theorem acuteRank_mono_unknown (r : Route) {u v : Nat} (l : List Known) (h : u ≤ v) :
    acuteRank r u l ≤ acuteRank r v l := by
  unfold acuteRank
  exact sev4_mono _ _ _ _ _ _ _ _ (meets_mono_unknown h) (meets_mono_unknown h)
    (meets_mono_unknown h) (meets_mono_unknown h)

/-- For a whole mixture: adding a relevant ingredient with a known positive ATE never reduces
    the classification. -/
theorem acuteRankMix_cons (r : Route) (l : List AcuteIngredient) (c a : Nat) (s : Bool)
    (ha : 0 < a) (hrel : (AcuteIngredient.relevant ⟨c, .known a, s⟩) = true) :
    acuteRankMix r l ≤ acuteRankMix r (⟨c, .known a, s⟩ :: l) := by
  have hu : unknownConc (⟨c, .known a, s⟩ :: l) = unknownConc l := by
    simp [unknownConc]
  have hk : knownList (⟨c, .known a, s⟩ :: l) = ⟨c, a⟩ :: knownList l := by
    simp only [knownList, hrel, ↓reduceIte]
  unfold acuteRankMix
  rw [hu, hk]
  exact acuteRank_cons r _ _ ⟨c, a⟩ ha

/-- A pure substance (100 %, no unknowns) is classified by its own ATE: the formula is
    consistent with Table 3.1.1. -/
theorem meets_pure (lim a : Nat) :
    meets lim 0 [⟨100000, a⟩] = true ↔ a ≤ lim := by
  have e : toxicSum [⟨100000, a⟩] = (100000, a) := by simp [toxicSum]
  simp only [meets, e, unknownNumerator, Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · intro ⟨_, h⟩
    rw [Nat.mul_comm lim] at h
    exact Nat.le_of_mul_le_mul_left h (by decide)
  · intro h
    refine ⟨by decide, ?_⟩
    rw [Nat.mul_comm lim]
    exact Nat.mul_le_mul_left _ h

/-! ## Skin corrosion/irritation: summation (Table 3.2.3) -/

/-- Skin classifications of an ingredient. -/
inductive SkinCat where
  | corr1A | corr1B | corr1C | corr1 | irrit2
  deriving DecidableEq, Repr

/-- Skin classification of a mixture. -/
inductive SkinResult where
  | corr1A | corr1B | corr1C | corr1 | irrit2
  deriving DecidableEq, Repr

/-- An ingredient for the skin summation. -/
structure SkinIngredient where
  conc : Nat
  cat : SkinCat
  /-- Relevant below 1 % (3.2.3.3.1, e.g. corrosive ingredients). -/
  suspected : Bool := false
  deriving DecidableEq, Repr

/-- Sum of the relevant ingredients of the given categories. -/
def skinSum (cats : List SkinCat) (l : List SkinIngredient) : Nat :=
  ((l.filter (fun i => (1000 ≤ i.conc || i.suspected) && cats.contains i.cat)).map
    (·.conc)).sum

/-- Table 3.2.3 with its note on sub-categories. -/
def classifySkin (l : List SkinIngredient) : Option SkinResult :=
  let a := skinSum [.corr1A] l
  let ab := skinSum [.corr1A, .corr1B] l
  let abc := skinSum [.corr1A, .corr1B, .corr1C] l
  let corr := skinSum [.corr1A, .corr1B, .corr1C, .corr1] l
  let irr := skinSum [.irrit2] l
  if 5000 ≤ a then some .corr1A
  else if 5000 ≤ ab then some .corr1B
  else if 5000 ≤ abc then some .corr1C
  else if 5000 ≤ corr then some .corr1
  else if 1000 ≤ corr || 10000 ≤ irr || 10000 ≤ 10 * corr + irr then some .irrit2
  else none

/-- Rank of the skin result (2 corrosive, 1 irritant, 0 none). -/
def skinRank : Option SkinResult → Nat
  | some .irrit2 => 1 | some _ => 2 | none => 0

/-- The skin summation in its two aggregate sums: rank 2 (corrosion), 1 (irritation), 0. -/
def skinRankOfSums (corr irr : Nat) : Nat :=
  if 5000 ≤ corr then 2 else if 1000 ≤ corr || 10000 ≤ irr || 10000 ≤ 10 * corr + irr then 1
  else 0

/-- The summation is monotone: more corrosive or irritant ingredients never lower the
    classification. -/
theorem skinRankOfSums_mono {c c' i i' : Nat} (hc : c ≤ c') (hi : i ≤ i') :
    skinRankOfSums c i ≤ skinRankOfSums c' i' := by
  unfold skinRankOfSums
  split <;> split <;> (try split) <;> (try split) <;> simp_all <;> omega

/-- The weighting factor 10 makes a corrosive ingredient between 1 % and 5 % an irritant: the
    first two criteria of the Category 2 row are subsumed by the third. -/
theorem skin_irrit_row_subsumed (corr irr : Nat) (h : 1000 ≤ corr || 10000 ≤ irr) :
    10000 ≤ 10 * corr + irr := by
  simp only [Bool.or_eq_true, decide_eq_true_eq] at h
  omega

/-- Table 3.2.4 (3.2.3.3.4.3), where additivity does not apply (strong acids and bases,
    inorganic salts...): corrosive ingredient at 1 % or more gives Category 1; irritant at 3 % or
    more gives Category 2. -/
def classifySkinNonAdditive (l : List SkinIngredient) : Option SkinResult :=
  if l.any (fun i => i.cat != .irrit2 && 1000 ≤ i.conc) then some .corr1
  else if l.any (fun i => i.cat == .irrit2 && 3000 ≤ i.conc) then some .irrit2
  else none

/-! ## Aquatic hazards: summation with M-factors (4.1.3.5.5) -/

/-- Long-term aquatic categories. -/
inductive ChronicCat where
  | c1 | c2 | c3 | c4
  deriving DecidableEq, Repr

/-- A component for the aquatic summation. -/
structure AquaticComponent where
  conc : Nat
  /-- Classified Acute 1, with its M-factor `acuteM`. -/
  acute1 : Bool := false
  acuteM : Nat := 1
  chronic : Option ChronicCat := none
  /-- M-factor for Chronic 1. -/
  chronicM : Nat := 1
  deriving DecidableEq, Repr

/-- 4.1.3.1: a Category 1 component counts from (0,1/M) %, i.e. `conc * M >= 100`; its weighted
    contribution is `conc * M`. -/
def weighted (conc m : Nat) : Nat := if 100 ≤ conc * m then conc * m else 0

/-- Weighted Acute 1 contribution. -/
def acuteContrib (c : AquaticComponent) : Nat := if c.acute1 then weighted c.conc c.acuteM else 0

/-- Weighted Chronic 1 contribution (`M x Chronic 1`). -/
def chronic1W (c : AquaticComponent) : Nat :=
  if c.chronic = some .c1 then weighted c.conc c.chronicM else 0

/-- Plain concentration of a relevant Chronic 1 component (for the Chronic 4 row). -/
def chronic1Plain (c : AquaticComponent) : Nat :=
  if c.chronic = some .c1 ∧ 100 ≤ c.conc * c.chronicM then c.conc else 0

/-- Plain concentration of a relevant Chronic 2, 3 or 4 component (relevant from 1 %). -/
def chronicPlain (k : ChronicCat) (c : AquaticComponent) : Nat :=
  if c.chronic = some k ∧ 1000 ≤ c.conc then c.conc else 0

/-- The sums of Tables 4.1.1 and 4.1.2. -/
structure AquaticSums where
  acute : Nat
  s1 : Nat
  p1 : Nat
  s2 : Nat
  s3 : Nat
  s4 : Nat
  deriving DecidableEq, Repr

/-- Compute the sums. -/
def aquaticSums (l : List AquaticComponent) : AquaticSums :=
  { acute := (l.map acuteContrib).sum, s1 := (l.map chronic1W).sum
    p1 := (l.map chronic1Plain).sum, s2 := (l.map (chronicPlain .c2)).sum
    s3 := (l.map (chronicPlain .c3)).sum, s4 := (l.map (chronicPlain .c4)).sum }

/-- Table 4.1.1: Acute 1 if `sum (Acute 1 x M) >= 25 %`. -/
def aquaticAcute1 (l : List AquaticComponent) : Bool := 25000 ≤ (aquaticSums l).acute

/-- Table 4.1.2 as a rank (4 = Chronic 1, ..., 1 = Chronic 4, 0 = none). -/
def chronicRankOfSums (s : AquaticSums) : Nat :=
  sev4 (25000 ≤ s.s1) (25000 ≤ 10 * s.s1 + s.s2) (25000 ≤ 100 * s.s1 + 10 * s.s2 + s.s3)
    (25000 ≤ s.p1 + s.s2 + s.s3 + s.s4)

/-- Long-term category of a mixture. -/
def classifyChronic (l : List AquaticComponent) : Option ChronicCat :=
  match chronicRankOfSums (aquaticSums l) with
  | 4 => some .c1 | 3 => some .c2 | 2 => some .c3 | 1 => some .c4 | _ => none

/-- Table 4.1.3: M-factor of a highly toxic component. `top` is the upper end of the M = 1
    band and `x` the toxicity value (same unit): M = 1 for `top/10 < x <= top`, then a factor
    10 for each further decade (with a fuel bound of 12 decades). Bands: acute L(E)C50 top
    1 mg/l; chronic NOEC top 0,1 mg/l (non-rapidly degradable) or 0,01 mg/l (rapidly
    degradable). -/
def mFactorAux : Nat → Nat → Nat → Nat
  | 0, _, _ => 1
  | f + 1, top, x => if 10 * x > top then 1 else 10 * mFactorAux f top (10 * x)

/-- M-factor from an acute L(E)C50 in ng/l (Acute 1 requires L(E)C50 <= 1 mg/l). -/
def mAcute (lc50ng : Nat) : Nat := mFactorAux 12 1000000 lc50ng

/-- M-factor from a chronic NOEC in ng/l; `rd` = rapidly degradable. -/
def mChronic (rd : Bool) (noecNg : Nat) : Nat :=
  mFactorAux 12 (if rd then 10000 else 100000) noecNg

/-- Pointwise "same components, M-factors at most as high". -/
def LeM : List AquaticComponent → List AquaticComponent → Prop
  | [], [] => True
  | a :: l, b :: m => a.conc = b.conc ∧ a.acute1 = b.acute1 ∧ a.chronic = b.chronic ∧
      a.acuteM ≤ b.acuteM ∧ a.chronicM ≤ b.chronicM ∧ LeM l m
  | _, _ => False

theorem weighted_mono (c : Nat) {m m' : Nat} (h : m ≤ m') : weighted c m ≤ weighted c m' := by
  have : c * m ≤ c * m' := Nat.mul_le_mul_left _ h
  unfold weighted; split <;> split <;> omega

/-- Raising M-factors raises the weighted sums and the plain Chronic 1 sum, and leaves the
    other sums unchanged. -/
theorem aquaticSums_mono {l m : List AquaticComponent} (h : LeM l m) :
    (aquaticSums l).acute ≤ (aquaticSums m).acute ∧ (aquaticSums l).s1 ≤ (aquaticSums m).s1 ∧
    (aquaticSums l).p1 ≤ (aquaticSums m).p1 ∧ (aquaticSums l).s2 = (aquaticSums m).s2 ∧
    (aquaticSums l).s3 = (aquaticSums m).s3 ∧ (aquaticSums l).s4 = (aquaticSums m).s4 := by
  induction l generalizing m with
  | nil => cases m with
    | nil => simp [aquaticSums]
    | cons b m => exact absurd h id
  | cons a l ih => cases m with
    | nil => exact absurd h id
    | cons b m =>
      obtain ⟨hc, ha, hch, hm1, hm2, hr⟩ := h
      have ⟨i1, i2, i3, i4, i5, i6⟩ := ih hr
      simp only [aquaticSums, List.map_cons, List.sum_cons] at i1 i2 i3 i4 i5 i6 ⊢
      have e1 : acuteContrib a ≤ acuteContrib b := by
        unfold acuteContrib; rw [ha, hc]; split
        · exact weighted_mono _ hm1
        · exact Nat.le_refl _
      have e2 : chronic1W a ≤ chronic1W b := by
        unfold chronic1W; rw [hch, hc]; split
        · exact weighted_mono _ hm2
        · exact Nat.le_refl _
      have e3 : chronic1Plain a ≤ chronic1Plain b := by
        have : b.conc * a.chronicM ≤ b.conc * b.chronicM := Nat.mul_le_mul_left _ hm2
        unfold chronic1Plain; rw [hch, hc]; split <;> split <;> simp_all <;> omega
      have e4 : ∀ k, chronicPlain k a = chronicPlain k b := by
        intro k; unfold chronicPlain; rw [hch, hc]
      refine ⟨by omega, by omega, by omega, ?_, ?_, ?_⟩ <;> rw [e4] <;> omega

/-- **Summation monotone in M-factors**: raising the M-factor of any component never lowers the
    long-term aquatic classification of the mixture. -/
theorem chronicRank_mono_M {l m : List AquaticComponent} (h : LeM l m) :
    chronicRankOfSums (aquaticSums l) ≤ chronicRankOfSums (aquaticSums m) := by
  obtain ⟨_, h1, h2, h3, h4, h5⟩ := aquaticSums_mono h
  unfold chronicRankOfSums
  apply sev4_mono <;> simp only [decide_eq_true_eq] <;> intro <;> omega

/-- **Summation monotone in M-factors** for the short-term category. -/
theorem acute1_mono_M {l m : List AquaticComponent} (h : LeM l m)
    (ha : aquaticAcute1 l = true) : aquaticAcute1 m = true := by
  obtain ⟨h0, _⟩ := aquaticSums_mono h
  simp only [aquaticAcute1, decide_eq_true_eq] at ha ⊢
  omega

/-- The Chronic 4 row uses plain concentrations, but it cannot make the result fall when M
    rises: the rank is monotone in the weighted Chronic 1 sum alone. -/
theorem chronicRank_mono_s1 (s : AquaticSums) (x : Nat) (hx : s.s1 ≤ x) :
    chronicRankOfSums s ≤ chronicRankOfSums { s with s1 := x } := by
  unfold chronicRankOfSums
  apply sev4_mono <;> simp only [decide_eq_true_eq] <;> intro <;> omega

/-! ## Generic concentration limits: CMR and the 2023/707 classes -/

/-- CMR categories. -/
inductive CmrCat where
  | c1A | c1B | c2
  deriving DecidableEq, Repr

/-- CMR hazard classes. -/
inductive CmrKind where
  | carc | muta | repr
  deriving DecidableEq, Repr

/-- Classifications triggering mixture classification by a generic concentration limit, without
    additivity. -/
inductive GclClass where
  | cmr (k : CmrKind) (c : CmrCat)
  /-- Additional category for effects on or via lactation. -/
  | lactation
  /-- Endocrine disruption for human health, Category 1 (`true`) or 2 (3.11). -/
  | edHH (cat1 : Bool)
  /-- Endocrine disruption for the environment, Category 1 (`true`) or 2 (4.2). -/
  | edEnv (cat1 : Bool)
  | pbt | vpvb | pmt | vpvm
  deriving DecidableEq, Repr

/-- Generic concentration limits (pcm): Tables 3.5.2, 3.6.2 (0,1 % for 1A/1B, 1 % for 2),
    3.7.2 (0,3 % for 1A/1B and lactation, 3 % for 2), 3.11.2 and 4.2.2 (0,1 % and 1 %),
    4.3.3.1 and 4.4.3.1 (0,1 %). -/
def gcl : GclClass → Nat
  | .cmr .repr .c1A | .cmr .repr .c1B => 300
  | .cmr .repr .c2 => 3000
  | .cmr _ .c2 => 1000
  | .cmr _ _ => 100
  | .lactation => 300
  | .edHH true | .edEnv true => 100
  | .edHH false | .edEnv false => 1000
  | .pbt | .vpvb | .pmt | .vpvm => 100

/-- A component carrying one such classification, with an optional specific concentration
    limit (Art. 10, Annex VI) that replaces the generic one. -/
structure GclComponent where
  conc : Nat
  cls : GclClass
  scl : Option Nat := none
  deriving DecidableEq, Repr

/-- The limit that applies. -/
def GclComponent.limit (c : GclComponent) : Nat := c.scl.getD (gcl c.cls)

/-- The mixture is classified in `g` when one component in `g` is at or above its limit. -/
def triggers (g : GclClass) (l : List GclComponent) : Bool :=
  l.any (fun c => c.cls == g && c.limit ≤ c.conc)

/-- CMR category of the mixture for a class: the most severe one triggered (Art. 26(2)). -/
def cmrMixture (k : CmrKind) (l : List GclComponent) : Option CmrCat :=
  if triggers (.cmr k .c1A) l then some .c1A
  else if triggers (.cmr k .c1B) l then some .c1B
  else if triggers (.cmr k .c2) l then some .c2
  else none

/-- No additivity for CMR: two Category 1B carcinogens at 0,06 % each do not make the mixture
    a carcinogen, although together they exceed 0,1 % (contrast with the summation methods). -/
theorem cmr_not_additive :
    cmrMixture .carc [⟨60, .cmr .carc .c1B, none⟩, ⟨60, .cmr .carc .c1B, none⟩] = none := by
  decide

/-- Concentration limits are monotone: raising the concentration of a component never removes a
    classification. -/
theorem triggers_mono (g : GclClass) (l : List GclComponent) (c : GclComponent) (x : Nat)
    (hx : c.conc ≤ x) (h : triggers g (c :: l) = true) :
    triggers g ({ c with conc := x } :: l) = true := by
  simp only [triggers, List.any_cons, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq]
    at h ⊢
  rcases h with ⟨h1, h2⟩ | h
  · exact Or.inl ⟨h1, Nat.le_trans h2 hx⟩
  · exact Or.inr h

/-- Carcinogen 1A or 1B: 0,1 %. -/
theorem carc1B_gcl : gcl (.cmr .carc .c1B) = 100 := rfl

/-! ## Dates of application of the 2023/707 hazard classes -/

/-- Annex I 3.11, 4.2, 4.3, 4.4 "application in time": substances must be classified and
    labelled from 1 May 2025, mixtures from 1 May 2026; those already placed on the market
    before those dates have until 1 November 2026 (substances) and 1 May 2028 (mixtures). -/
def newClassesRequired (isMixture : Bool) (firstPlaced today : Date) : Bool :=
  let start : Date := if isMixture then ⟨2026, 5, 1⟩ else ⟨2025, 5, 1⟩
  let stockEnd : Date := if isMixture then ⟨2028, 5, 1⟩ else ⟨2026, 11, 1⟩
  if firstPlaced < start then decide (stockEnd ≤ today) else decide (start ≤ today)

/-! ## Label elements: pictograms (Art. 26) and signal words (Art. 20) -/

/-- Hazard pictograms of Annex V. -/
inductive Pictogram where
  | ghs01 | ghs02 | ghs03 | ghs04 | ghs05 | ghs06 | ghs07 | ghs08 | ghs09
  deriving DecidableEq, Repr

/-- All pictograms, in canonical order. -/
def allPictograms : List Pictogram :=
  [.ghs01, .ghs02, .ghs03, .ghs04, .ghs05, .ghs06, .ghs07, .ghs08, .ghs09]

/-- Signal words (Art. 20). -/
inductive SignalWord where
  | danger | warning
  deriving DecidableEq, Repr

/-- Classifications of a substance or mixture (one entry per hazard class, at its most severe
    category, Art. 26(2)). -/
inductive Hazard where
  | explosive
  /-- Self-reactive substances and organic peroxides Type B (GHS01 and GHS02). -/
  | selfReactiveB
  | flammable (cat : Nat)
  | oxidising (cat : Nat)
  | gasUnderPressure
  | acuteTox (r : Route) (c : AcuteCat)
  | skinCorr
  | skinIrrit
  | eyeDamage
  | eyeIrrit
  | respSens
  | skinSens
  | cmr (k : CmrKind) (c : CmrCat)
  | lactation
  /-- STOT single exposure, categories 1, 2, 3. -/
  | stotSE (cat : Nat)
  /-- STOT repeated exposure, categories 1, 2. -/
  | stotRE (cat : Nat)
  | aspiration
  | aquaticAcute1
  | aquaticChronic (c : ChronicCat)
  | ozone
  | edHH (cat1 : Bool)
  | edEnv (cat1 : Bool)
  | pbt | vpvb | pmt | vpvm
  deriving DecidableEq, Repr

/-- Pictograms prescribed by the label element tables of Annex I for each classification. -/
def pictogramsOf : Hazard → List Pictogram
  | .explosive => [.ghs01]
  | .selfReactiveB => [.ghs01, .ghs02]
  | .flammable _ => [.ghs02]
  | .oxidising _ => [.ghs03]
  | .gasUnderPressure => [.ghs04]
  | .acuteTox _ .cat4 => [.ghs07]
  | .acuteTox _ _ => [.ghs06]
  | .skinCorr | .eyeDamage => [.ghs05]
  | .skinIrrit | .eyeIrrit | .skinSens | .ozone => [.ghs07]
  | .respSens | .cmr _ _ | .aspiration | .stotRE _ => [.ghs08]
  | .stotSE 3 => [.ghs07]
  | .stotSE _ => [.ghs08]
  | .aquaticAcute1 | .aquaticChronic .c1 | .aquaticChronic .c2 => [.ghs09]
  | .aquaticChronic _ => []
  | .lactation | .edHH _ | .edEnv _ | .pbt | .vpvb | .pmt | .vpvm => []

/-- Signal word prescribed for each classification. -/
def signalOf : Hazard → Option SignalWord
  | .explosive | .selfReactiveB => some .danger
  | .flammable c | .oxidising c => if c ≤ 2 then some .danger else some .warning
  | .gasUnderPressure => some .warning
  | .acuteTox _ .cat4 => some .warning
  | .acuteTox _ _ => some .danger
  | .skinCorr | .eyeDamage | .respSens | .aspiration => some .danger
  | .skinIrrit | .eyeIrrit | .skinSens | .ozone => some .warning
  | .cmr _ .c2 => some .warning
  | .cmr _ _ => some .danger
  | .lactation => none
  | .stotSE 1 | .stotRE 1 => some .danger
  | .stotSE _ | .stotRE _ => some .warning
  | .aquaticAcute1 | .aquaticChronic .c1 => some .warning
  | .aquaticChronic _ => none
  | .edHH c | .edEnv c => if c then some .danger else some .warning
  | .pbt | .vpvb | .pmt | .vpvm => some .danger

/-- Skin or eye irritation (Art. 26(1)(c), (d)). -/
def isIrritation : Hazard → Bool
  | .skinIrrit | .eyeIrrit => true
  | _ => false

/-- All (pictogram, reason) pairs before precedence. -/
def rawPictograms (hs : List Hazard) : List (Pictogram × Hazard) :=
  hs.flatMap (fun h => (pictogramsOf h).map (fun p => (p, h)))

/-- The pictogram applies (before precedence). -/
def pictApplies (hs : List Hazard) (p : Pictogram) : Bool :=
  (rawPictograms hs).any (fun x => x.1 == p)

/-- Art. 26(1): does this (pictogram, reason) pair remain compulsory? -/
def keepPair (hs : List Hazard) (x : Pictogram × Hazard) : Bool :=
  match x.1 with
  | .ghs07 =>
    -- (b) GHS06 excludes GHS07; (c) GHS05 excludes GHS07 for skin or eye irritation;
    -- (d) GHS08 for respiratory sensitisation excludes GHS07 for skin sensitisation or
    -- skin and eye irritation.
    !pictApplies hs .ghs06 && !(pictApplies hs .ghs05 && isIrritation x.2) &&
      !(hs.contains .respSens && (isIrritation x.2 || x.2 == .skinSens))
  | .ghs02 | .ghs03 =>
    -- (a) GHS01 makes GHS02 and GHS03 optional, unless prescribed together with GHS01.
    !pictApplies hs .ghs01 || (pictogramsOf x.2).contains .ghs01
  | .ghs04 =>
    -- (e) GHS02 or GHS06 makes GHS04 optional.
    !(pictApplies hs .ghs02 || pictApplies hs .ghs06)
  | _ => true

/-- Compulsory pictograms on the label, in canonical order, without duplicates. -/
def mandatoryPictograms (hs : List Hazard) : List Pictogram :=
  allPictograms.filter (fun p => (rawPictograms hs).any (fun x => x.1 == p && keepPair hs x))

/-- Optional pictograms (Art. 26(1)(a) and (e)): GHS02, GHS03, GHS04 that apply but are not
    compulsory. -/
def optionalPictograms (hs : List Hazard) : List Pictogram :=
  [Pictogram.ghs02, .ghs03, .ghs04].filter
    (fun p => pictApplies hs p && !(mandatoryPictograms hs).contains p)

/-- Signal words on the label, Art. 20(3): "Danger" if any classification requires it, and then
    no "Warning"; otherwise "Warning" if any classification requires it. -/
def signalWords (hs : List Hazard) : List SignalWord :=
  if hs.any (fun h => signalOf h == some .danger) then [.danger]
  else if hs.any (fun h => signalOf h == some .warning) then [.warning]
  else []

/-- **Art. 20(3)**: where "Danger" is on the label, "Warning" is not. -/
theorem danger_excludes_warning (hs : List Hazard) (h : SignalWord.danger ∈ signalWords hs) :
    SignalWord.warning ∉ signalWords hs := by
  unfold signalWords at h ⊢
  split
  · simp
  · split at h
    · contradiction
    · split at h <;> simp at h

/-- At most one signal word. -/
theorem signalWords_length_le (hs : List Hazard) : (signalWords hs).length ≤ 1 := by
  unfold signalWords; split
  · simp
  · split <;> simp

/-- No downgrade: if one classification requires "Danger", the label carries "Danger". -/
theorem danger_kept (hs : List Hazard) (h : Hazard) (hm : h ∈ hs)
    (hd : signalOf h = some .danger) : signalWords hs = [.danger] := by
  have : hs.any (fun h => signalOf h == some .danger) = true :=
    List.any_eq_true.mpr ⟨h, hm, by simp [hd]⟩
  simp [signalWords, this]

/-- **Art. 26(1)(b)**: where GHS06 applies, GHS07 is never on the label. -/
theorem ghs06_excludes_ghs07 (hs : List Hazard) (h6 : pictApplies hs .ghs06 = true) :
    Pictogram.ghs07 ∉ mandatoryPictograms hs := by
  intro hm
  simp only [mandatoryPictograms, List.mem_filter, List.any_eq_true, Bool.and_eq_true,
    beq_iff_eq] at hm
  obtain ⟨_, x, _, hx1, hk⟩ := hm
  simp [keepPair, hx1, h6] at hk

/-- **Art. 26(1)(c)**: with GHS05, irritation alone never brings GHS07. -/
theorem ghs05_irritation (hs : List Hazard) (h5 : pictApplies hs .ghs05 = true)
    (hirr : ∀ h ∈ hs, Pictogram.ghs07 ∈ pictogramsOf h → isIrritation h = true) :
    Pictogram.ghs07 ∉ mandatoryPictograms hs := by
  intro hm
  simp only [mandatoryPictograms, List.mem_filter, List.any_eq_true, Bool.and_eq_true,
    beq_iff_eq] at hm
  obtain ⟨_, x, hx, hx1, hk⟩ := hm
  simp only [rawPictograms, List.mem_flatMap, List.mem_map] at hx
  obtain ⟨h, hh, p, hp, rfl⟩ := hx
  simp only at hx1
  subst hx1
  have := hirr h hh hp
  simp [keepPair, h5, this] at hk

/-- Precedence only removes GHS02, GHS03, GHS04 and GHS07: every other pictogram that applies
    is compulsory. -/
theorem other_pictograms_kept (hs : List Hazard) (p : Pictogram) (hp : pictApplies hs p = true)
    (hn : p ≠ .ghs02 ∧ p ≠ .ghs03 ∧ p ≠ .ghs04 ∧ p ≠ .ghs07) :
    p ∈ mandatoryPictograms hs := by
  obtain ⟨h2, h3, h4, h7⟩ := hn
  simp only [pictApplies, List.any_eq_true, beq_iff_eq] at hp
  obtain ⟨x, hx, hx1⟩ := hp
  simp only [mandatoryPictograms, List.mem_filter, List.any_eq_true, Bool.and_eq_true,
    beq_iff_eq]
  refine ⟨by cases p <;> simp [allPictograms], x, hx, hx1, ?_⟩
  unfold keepPair; rw [hx1]
  cases p <;> simp_all

/-- Soundness: every compulsory pictogram applies to some classification. -/
theorem mandatory_sound (hs : List Hazard) (p : Pictogram) (h : p ∈ mandatoryPictograms hs) :
    pictApplies hs p = true := by
  simp only [mandatoryPictograms, List.mem_filter, List.any_eq_true, Bool.and_eq_true,
    beq_iff_eq] at h
  obtain ⟨_, x, hx, hx1, _⟩ := h
  simp only [pictApplies, List.any_eq_true, beq_iff_eq]
  exact ⟨x, hx, hx1⟩

/-! ## Mixture classification (combining the methods above) -/

/-- A component of a mixture with its classifications (inputs). -/
structure Component where
  name : String := ""
  conc : Nat
  suspected : Bool := false
  oral : Tox := .notToxic
  dermal : Tox := .notToxic
  inhalation : Option (Route × Tox) := none
  skin : Option SkinCat := none
  eyeDamage : Bool := false
  eyeIrrit : Bool := false
  acute1 : Bool := false
  acuteM : Nat := 1
  chronic : Option ChronicCat := none
  chronicM : Nat := 1
  gclClasses : List GclClass := []
  deriving Repr

/-- The acute toxicity view of the components for a route. -/
def acuteView (r : Route) (cs : List Component) : List AcuteIngredient :=
  cs.map (fun c =>
    let t : Tox := match r with
      | .oral => c.oral
      | .dermal => c.dermal
      | _ => match c.inhalation with
        | some (r', t) => if r' == r then t else .notToxic
        | none => .notToxic
    { conc := c.conc, tox := t, suspected := c.suspected })

/-- The skin view. -/
def skinView (cs : List Component) : List SkinIngredient :=
  cs.filterMap (fun c => c.skin.map (fun k => ⟨c.conc, k, c.suspected⟩))

/-- The aquatic view. -/
def aquaticView (cs : List Component) : List AquaticComponent :=
  cs.map (fun c => ⟨c.conc, c.acute1, c.acuteM, c.chronic, c.chronicM⟩)

/-- The concentration-limit view. -/
def gclView (cs : List Component) : List GclComponent :=
  cs.flatMap (fun c => c.gclClasses.map (fun g => { conc := c.conc, cls := g }))

/-- Table 3.3.3 (eyes, additivity): Category 1 if `corrosive + eye damage >= 3 %`; Category 2 if
    that sum is `>= 1 %`, or eye irritants `>= 10 %`, or `10 x (corrosive + eye damage) + eye
    irritants >= 10 %`. Relevant ingredients from 1 % (3.3.3.3.1). Rank 2, 1 or 0. -/
def eyeRank (cs : List Component) : Nat :=
  let rel := cs.filter (fun c => 1000 ≤ c.conc || c.suspected)
  let cd : Nat := ((rel.filter (fun c => c.skin.any (· != .irrit2) || c.eyeDamage)).map (·.conc)).sum
  let ei : Nat := ((rel.filter (·.eyeIrrit)).map (·.conc)).sum
  if 3000 ≤ cd then 2 else if 1000 ≤ cd || 10000 ≤ ei || 10000 ≤ 10 * cd + ei then 1 else 0

/-- Health and environmental hazards of a mixture computed from its components by the
    calculation methods above (no test data, no bridging). -/
def mixtureHazards (cs : List Component) : List Hazard :=
  let acute := [Route.oral, .dermal, .gas, .vapour, .dustMist].filterMap (fun r =>
    (classifyAcute r (acuteView r cs)).map (Hazard.acuteTox r))
  let skin := match classifySkin (skinView cs) with
    | some .irrit2 => [Hazard.skinIrrit]
    | some _ => [Hazard.skinCorr]
    | none => []
  let eye := match eyeRank cs with
    | 2 => [Hazard.eyeDamage]
    | 1 => [Hazard.eyeIrrit]
    | _ => []
  let aq := if aquaticAcute1 (aquaticView cs) then [Hazard.aquaticAcute1] else []
  let ch := (classifyChronic (aquaticView cs)).toList.map Hazard.aquaticChronic
  let g := gclView cs
  let cmr := [CmrKind.carc, .muta, .repr].filterMap (fun k =>
    (cmrMixture k g).map (Hazard.cmr k))
  let others :=
    (if triggers .lactation g then [Hazard.lactation] else []) ++
    (if triggers (.edHH true) g then [Hazard.edHH true]
      else if triggers (.edHH false) g then [Hazard.edHH false] else []) ++
    (if triggers (.edEnv true) g then [Hazard.edEnv true]
      else if triggers (.edEnv false) g then [Hazard.edEnv false] else []) ++
    (if triggers .pbt g then [Hazard.pbt] else []) ++
    (if triggers .vpvb g then [Hazard.vpvb] else []) ++
    (if triggers .pmt g then [Hazard.pmt] else []) ++
    (if triggers .vpvm g then [Hazard.vpvm] else [])
  acute ++ skin ++ eye ++ aq ++ ch ++ cmr ++ others

/-! ## Label format: Annex I 1.2.1 by regime -/

/-- The regimes for the format of labels. -/
inductive LabelRegime where
  /-- Section 1.2.1 as applicable on 9 December 2024 (in force until 31 December 2027). -/
  | pre2028
  /-- Regulation 2024/2865, Annex I points (2) and (3), applicable from 1 January 2028
      (Art. 2(3a) of 2024/2865 as inserted by Regulation 2025/2439). -/
  | reg2024_2865
  /-- The Omnibus VI agreed text (not yet published). -/
  | omnibusVI
  deriving DecidableEq, Repr

/-- A row of Table 1.3. -/
structure SizeBand where
  /-- Compulsory minimum label dimensions (mm), if any. -/
  label : Option (Nat × Nat)
  /-- "If possible" label dimensions. -/
  labelIfPossible : Option (Nat × Nat)
  /-- Compulsory minimum pictogram side (mm). -/
  pictogram : Nat
  /-- "If possible" pictogram side. -/
  pictogramIfPossible : Option Nat
  deriving DecidableEq, Repr

/-- Table 1.3, label and pictogram dimensions. These are the same in the three regimes (2024/2865
    splits the first row in two only for the font size). -/
def sizeBand (ml : Nat) : SizeBand :=
  if ml ≤ 3000 then ⟨none, some (52, 74), 10, some 16⟩
  else if ml ≤ 50000 then ⟨some (74, 105), none, 23, none⟩
  else if ml ≤ 500000 then ⟨some (105, 148), none, 32, none⟩
  else ⟨some (148, 210), none, 46, none⟩

/-- Minimum x-height (tenths of mm) under a regime, if any.
    2024/2865 Table 1.3: 1,2 mm (<= 0,5 l), 1,4 (<= 3 l), 1,8 (<= 50 l), 2,0 (<= 500 l),
    2,0 (> 500 l), for every label. Omnibus VI 1.2.1.5.3 and 1.2.1.5.4: only for the general
    public, 1,2 mm, or 0,9 mm up to 125 ml. -/
def minXHeight (r : LabelRegime) (ml : Nat) (generalPublic : Bool) : Option Nat :=
  match r with
  | .pre2028 => none
  | .reg2024_2865 =>
    some (if ml ≤ 500 then 12 else if ml ≤ 3000 then 14 else if ml ≤ 50000 then 18 else 20)
  | .omnibusVI => if generalPublic then some (if ml ≤ 125 then 9 else 12) else none

/-- A physical label. -/
structure PhysicalLabel where
  capacityMl : Nat
  widthMm : Nat
  heightMm : Nat
  pictogramSideMm : Nat
  /-- x-height, tenths of a millimetre. -/
  xHeight : Nat
  /-- Distance between two lines, tenths of a millimetre. -/
  lineSpacing : Nat
  generalPublic : Bool
  deriving DecidableEq, Repr

/-- Defects found by the format check. -/
inductive Defect where
  | labelTooSmall
  | pictogramTooSmall
  /-- 1.2.1.3: less than 1/15 of the label area. -/
  | pictogramUnderFifteenth
  /-- 1.2.1.3: less than 1 cm2. -/
  | pictogramUnder1cm2
  | fontTooSmall
  /-- 2024/2865, 1.2.1.5(b): less than 120 % of the font size. -/
  | lineSpacingTooSmall
  deriving DecidableEq, Repr

/-- Fits the dimensions in either orientation. -/
def fits (w h : Nat) (dims : Nat × Nat) : Bool :=
  (dims.1 ≤ w && dims.2 ≤ h) || (dims.1 ≤ h && dims.2 ≤ w)

/-- Reference area for the 1/15 rule (see Assumptions). -/
def referenceArea (l : PhysicalLabel) : Nat :=
  let b := sizeBand l.capacityMl
  let dims := (b.label.getD (b.labelIfPossible.getD (0, 0)))
  min (dims.1 * dims.2) (l.widthMm * l.heightMm)

/-- Format defects under a regime (compulsory requirements only). -/
def formatDefects (r : LabelRegime) (l : PhysicalLabel) : List Defect :=
  let b := sizeBand l.capacityMl
  let side := l.pictogramSideMm
  (match b.label with
    | some d => if fits l.widthMm l.heightMm d then [] else [Defect.labelTooSmall]
    | none => []) ++
  (if b.pictogram ≤ side then [] else [Defect.pictogramTooSmall]) ++
  (if referenceArea l ≤ 15 * (side * side) then [] else [Defect.pictogramUnderFifteenth]) ++
  (if 100 ≤ side * side then [] else [Defect.pictogramUnder1cm2]) ++
  (match minXHeight r l.capacityMl l.generalPublic with
    | some m => if m ≤ l.xHeight then [] else [Defect.fontTooSmall]
    | none => []) ++
  (if r == .reg2024_2865 && 10 * l.lineSpacing < 12 * l.xHeight then [Defect.lineSpacingTooSmall]
    else [])

/-- The "if possible" dimensions are met. -/
def meetsIfPossible (l : PhysicalLabel) : Bool :=
  let b := sizeBand l.capacityMl
  (match b.labelIfPossible with | some d => fits l.widthMm l.heightMm d | none => true) &&
  (match b.pictogramIfPossible with | some s => s ≤ l.pictogramSideMm | none => true)

/-- 2024/2865: the minimum font size never decreases with the package capacity. -/
theorem minXHeight_mono_2024 (gp : Bool) {a b : Nat} (h : a ≤ b) :
    (minXHeight .reg2024_2865 a gp).getD 0 ≤ (minXHeight .reg2024_2865 b gp).getD 0 := by
  simp only [minXHeight, Option.getD_some]
  split <;> split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- Omnibus VI is never stricter than 2024/2865 on font size. -/
theorem omnibus_not_stricter (ml : Nat) (gp : Bool) :
    (minXHeight .omnibusVI ml gp).getD 0 ≤ (minXHeight .reg2024_2865 ml gp).getD 0 := by
  simp only [minXHeight]
  cases gp <;> simp only [Option.getD_some, Option.getD_none, ↓reduceIte,
    Bool.false_eq_true] <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> omega

/-- Omnibus VI: no minimum font size for products not placed on the market for the general
    public (only the general legibility criteria of 1.2.1.5.1 and 1.2.1.5.2 apply). -/
theorem omnibus_professional_no_minimum (ml : Nat) : minXHeight .omnibusVI ml false = none := rfl

/-- The pictogram minimum never decreases with capacity. -/
theorem pictogram_mono {a b : Nat} (h : a ≤ b) : (sizeBand a).pictogram ≤ (sizeBand b).pictogram := by
  simp only [sizeBand]
  split <;> split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> simp <;>
    omega

/-! ## Dates: which format regime applies -/

/-- The format regime applicable on `d` to substances and mixtures placed on the market that
    day. `omnibusEIF` is the entry into force of Omnibus VI, if published: its Art. 3a replaces
    the 1 January 2028 date of 2024/2865 by 18 months after its entry into force, and the
    formatting rules then apply in their amended (Omnibus VI) form. -/
def regimeAt (omnibusEIF : Option Date) (d : Date) : LabelRegime :=
  match omnibusEIF with
  | some e =>
    if e ≤ d then (if e.addMonths 18 ≤ d then .omnibusVI else .pre2028)
    else if (⟨2028, 1, 1⟩ : Date) ≤ d then .reg2024_2865 else .pre2028
  | none => if (⟨2028, 1, 1⟩ : Date) ≤ d then .reg2024_2865 else .pre2028

/-- The regimes a supplier may follow on `d`: the applicable one and, during the deferral, the
    future one voluntarily (Art. 2(6) of 2024/2865 as amended by 2025/2439: until
    31 December 2027). -/
def allowedRegimes (omnibusEIF : Option Date) (d : Date) : List LabelRegime :=
  match regimeAt omnibusEIF d with
  | .pre2028 =>
    if omnibusEIF.isSome && omnibusEIF.any (· ≤ d) then [.pre2028, .omnibusVI]
    else if d < (⟨2028, 1, 1⟩ : Date) then [.pre2028, .reg2024_2865] else [.pre2028]
  | r => [r]

/-- Art. 61(8) (2024/2865, unchanged by 2025/2439): products labelled under the old section
    1.2.1 and placed on the market before 1 January 2027 need not be relabelled before
    1 January 2029. -/
def oldFormatStockAllowed (placed today : Date) : Bool :=
  decide (placed < (⟨2027, 1, 1⟩ : Date)) && decide (today < (⟨2029, 1, 1⟩ : Date))

/-- Without Omnibus VI, the 2024/2865 font sizes never apply before 1 January 2028. -/
theorem no_font_table_before_2028 (d : Date) (h : d < (⟨2028, 1, 1⟩ : Date)) :
    regimeAt none d = .pre2028 := by
  simp only [regimeAt]
  have : ¬ ((⟨2028, 1, 1⟩ : Date) ≤ d) := fun h' => absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [this]

/-! ## Art. 30: relabelling deadlines -/

/-- Art. 30(1) deadline (months after the new evaluation is obtained) for a change adding a
    hazard class or a more severe classification: before 2028 "without undue delay" (no fixed
    deadline); 2024/2865: 6 months; Omnibus VI: 15 months. Art. 30(2) (other changes):
    18 months in all regimes. -/
def relabelMonths (r : LabelRegime) (moreSevere : Bool) : Option Nat :=
  if moreSevere then
    match r with
    | .pre2028 => none
    | .reg2024_2865 => some 6
    | .omnibusVI => some 15
  else some 18

/-- The relabelling deadline from the date the new evaluation is obtained. -/
def relabelDeadline (r : LabelRegime) (moreSevere : Bool) (obtained : Date) : Option Date :=
  (relabelMonths r moreSevere).map obtained.addMonths

/-! ## Fold-out labels (1.2.1.6) and digital labels (Arts. 34a, 34b) -/

/-- The front page of a fold-out label (1.2.1.6.1). Languages are codes. -/
structure FoldOutFront where
  supplierContact : Bool
  /-- Nominal quantity (needed for the general public unless elsewhere on the package). -/
  nominalQuantity : Bool
  identifierLanguages : List String
  pictograms : Bool
  signalWordLanguages : List String
  /-- UFI, where applicable, unless on the inner packaging. -/
  ufi : Bool
  /-- Reference to the inside pages (in all languages) or an "open me" symbol. -/
  referenceToInside : Bool
  languageAbbreviations : List String
  deriving DecidableEq, Repr

/-- 1.2.1.6.1: front page complete for the languages used in the inside pages. -/
def foldOutFrontOk (insideLanguages : List String) (generalPublic hasSignalWord needsUfi : Bool)
    (f : FoldOutFront) : Bool :=
  f.supplierContact && (!generalPublic || f.nominalQuantity) &&
  insideLanguages.all (f.identifierLanguages.contains ·) && f.pictograms &&
  (!hasSignalWord || insideLanguages.all (f.signalWordLanguages.contains ·)) &&
  (!needsUfi || f.ufi) && f.referenceToInside &&
  insideLanguages.all (f.languageAbbreviations.contains ·)

/-- Label elements (Art. 17(1)) for the digital-only rule. -/
inductive LabelElement where
  | supplier | nominalQuantity | productIdentifier | pictograms | signalWord
  | hazardStatements | precautionaryStatements | supplementalArt25_3 | ufi
  deriving DecidableEq, Repr

/-- Art. 34a(2) and Annex I 1.6: only the supplemental information of Art. 25(3) may be on a
    digital label only. -/
def mayBeDigitalOnly : LabelElement → Bool
  | .supplementalArt25_3 => true
  | _ => false

/-- A digital label and its data carrier (Arts. 31(1b), 34b). -/
structure DigitalLabel where
  searchable : Bool
  /-- Years the information remains accessible. -/
  retentionYears : Nat
  freeNoRegistration : Bool
  addressesVulnerable : Bool
  clicks : Nat
  widelyUsedTech : Bool
  languageGeoNeutral : Bool
  tracksUsers : Bool
  /-- "More hazard information available online" next to the carrier (needed when elements are
      digital only). -/
  onlineStatement : Bool
  deriving DecidableEq, Repr

/-- Art. 34b(1), (2) and Art. 31(1b): the digital label is compliant for the elements put on it
    only digitally. -/
def digitalLabelOk (digitalOnly : List LabelElement) (d : DigitalLabel) : Bool :=
  digitalOnly.all mayBeDigitalOnly && d.searchable && 10 ≤ d.retentionYears &&
  d.freeNoRegistration && d.addressesVulnerable && d.clicks ≤ 2 && d.widelyUsedTech &&
  d.languageGeoNeutral && !d.tracksUsers && (digitalOnly.isEmpty || d.onlineStatement)

/-- Hazard statements can never be moved to the digital label only. -/
theorem hazardStatements_physical (d : DigitalLabel) (l : List LabelElement)
    (h : LabelElement.hazardStatements ∈ l) : digitalLabelOk l d = false := by
  have : l.all mayBeDigitalOnly = false := by
    rw [List.all_eq_false]; exact ⟨_, h, by decide⟩
  simp [digitalLabelOk, this]

/-- Arts. 31(1b), 34a and 34b apply from 1 July 2026 (Art. 2(2) of 2024/2865, unchanged by
    2025/2439). -/
def digitalLabellingApplies (d : Date) : Bool := decide ((⟨2026, 7, 1⟩ : Date) ≤ d)

end EuLaw.Chemicals.CLP
