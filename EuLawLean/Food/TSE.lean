import EuLawLean.Food.GeneralFoodLaw
import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# TSE Regulation (EC) No 999/2001

Regulation (EC) No 999/2001 of the European Parliament and of the Council of 22 May 2001 laying
down rules for the prevention, control and eradication of certain transmissible spongiform
encephalopathies (OJ L 147, 31.5.2001, p. 1), ELI <http://data.europa.eu/eli/reg/2001/999/oj>.

Source: consolidated version 02001R0999-20250312 (12 March 2025), retrieved from CELLAR. The
last amending act it lists is Commission Implementing Regulation (EU) 2025/328 (Annex VIII);
CELLAR records no later amending act, so the version used is the text in force. Amendments
that shape the provisions modelled here: Regulation 1923/2006 (Arts. 5, 6(1a), (1b), 7(3) to
(4a), 8, 16), Regulation 220/2009 (regulatory procedure with scrutiny, Art. 23a), Regulation
357/2008 (vertebral column at 30 months, Annex V point 1(a)(ii)), Regulation 2015/1162 (tonsils,
last four metres of the small intestine, caecum and mesentery at all ages, Annex V point
1(a)(iii)), Regulation 2015/728 and 2016/1396 (Annex V points 2 and 3), Regulation 2021/1176
(ovine and caprine SRM, Annex V point 1(b)), Regulation 2017/893 and 2021/1372 (insect, porcine
and poultry processed animal protein, Annex IV Chapter II(c), (f), (g)) and Regulation 2024/887
(Annex IV Chapter V). Pending proposals were not checked against their text; none is modelled.

Checked figures and rules:
* Art. 1(1), (2): scope (live animals and products of animal origin) and the four exclusions,
  with the research proviso of point (c).
* Art. 3(1)(g), (h), (l), (n): specified risk material is the tissue, not products derived from
  it; suspect animal (including a positive BSE rapid test in a bovine animal); rapid tests give
  results within 24 hours; mechanically separated meat.
* Art. 5(1) and Annex II, Chapter C: three categories (negligible, controlled, undetermined
  BSE risk); negligible needs Type B surveillance, criteria (c) to (e) of Chapter A for at
  least seven years, no ruminant meat-and-bone meal fed to ruminants for at least eight years
  and, if there were indigenous cases, every one born more than 11 years ago. Art. 5(2): a
  decision within six months of complete information. Art. 5(4): no application means the
  undetermined-risk import requirements. Art. 5(6): three months to answer a request.
* Art. 6(1a) and Annex III, Chapter A, Part I, points 2 and 3: bovine animals above 24 months
  (emergency slaughter, ante mortem observations, fallen stock) and above 30 months (healthy
  slaughter); the remote-area derogation covers at most 10 % of the bovine population.
  Art. 6(1b): six years of testing and of the total feed ban. Art. 6(4): annual report by
  31 March of the following year, Commission summary within three months.
* Art. 7(1), (2), (3) and Annex IV, Chapters I and II: the feed ban and its derogations (a) to
  (g); Annex IV, Chapter V, Section G, Table 1 (which animals may get insect, porcine and
  poultry processed animal protein) is reproduced and proved consistent. Art. 7(4): undetermined
  risk countries may not export or store mammalian protein feed for farmed animals.
* Art. 8(1), (2), (3) and Annex V, points 1, 2, 4.4, 5, 6 and 10: SRM by species, age and BSE
  status (bovine skull, brain, eyes, spinal cord over 12 months; vertebral column and dorsal
  root ganglia over 30 months; tonsils, last four metres of the small intestine, caecum and
  mesentery at all ages; ovine and caprine skull, brain, eyes and spinal cord over 12 months or
  with a permanent incisor erupted); alternative tests (Annex X, Chapter C, point 5: "(To be
  defined)"); the laceration ban in all Member States; the MSM ban for bovine, ovine and caprine
  bones (with Art. 9(2)); dispatch and export of carcasses containing SRM.
* Art. 12(1) to (3): movement restriction of the suspect and of the other animals of the
  holding; killing when infection cannot be ruled out; body retained until a negative diagnosis.
* Art. 13(1), (4) with Annex I, point 2(b) and Annex VII, Chapter B, points 1(a) and 2.1:
  cohort (born in the same herd within 12 months, or reared together in the first year),
  progeny born within two years before or after clinical onset, the options to spare or defer
  cohort animals; compensation.
* Art. 15(2) and Annex VIII, Chapter B: the last-born progeny of an infected female.
* Art. 16(1) to (4) and Annex VIII, Chapters C and D: products free from restriction; imports
  from controlled or undetermined risk countries; bovine food from undetermined risk countries
  (born eight years after the effective feed ban, herd free for seven years); the highest
  category of countries where an animal stayed over 24 hours; exports follow the intra-Union
  rules.
* Art. 26: in force on the day following publication (1 June 2001), applicable from 1 July 2001.

Case law (operative parts read on CELLAR):
* C-562/08 Müller Fleisch (25 February 2010): Art. 6(1) and Annex III, Chapter A, Part I do not
  preclude national rules requiring all bovine animals over 24 months to be screened. Here:
  `MeetsMinimum` and `muellerFleisch_compatible`.
* C-504/04 Agrarproduktion Staebelow (12 January 2006): examination revealed nothing affecting,
  in the light of proportionality, the validity of Art. 13(1)(c) read with Annex VII on the
  killing of the cohort. Here: `cullDecision`.

Assumptions:
* Annex II, Chapter C, II(4): the "and/or" points (ii) and (iii) are read as describing why a
  country is not negligible, not as extra conditions: every country meeting points (1) and (3)
  and point (4)(a)(i) or (4)(b)(i) and (iv) that is not negligible is controlled.
* Annex IV, Chapter II(e) (plant feed with insignificant bone spicules of unauthorised species)
  is modelled as an ingredient `boneSpicules` usable for every farmed animal, ruminants
  included, after the Member State's risk assessment; for non-ruminant farmed animals the
  spicules count as processed animal protein under Chapter I(b).
* The specific conditions of Annex IV, Chapters III and IV, are one Boolean input.
* Art. 7(4): the exception for feed for dogs, cats and fur animals covers both limbs.
* Annex V point 1(b) does not exclude the mandible for ovine and caprine animals, unlike point
  1(a)(i), so it is treated as part of the skull. Annex V point 2 covers Member States only:
  tissues from a negligible-risk third country are not SRM under Annex V (the import rules of
  Annex IX are not modelled).
* Art. 16(3)(a) "born eight years after the date": born on or after the eighth anniversary of
  effective enforcement. Annex VIII, Chapter B "preceding two-year period": the two years
  before the first clinical signs.
* Annex VII, Chapter B, point 1(a), second indent ("within a period of two years prior to, or
  after, the clinical onset") is read as two years on either side; Annex VIII, Chapter B ("during
  the period that followed the appearance of the first clinical signs") has no upper limit.
* Art. 5(6): Art. 5(4) is modelled as applying until the information is submitted; the time
  taken to evaluate it is not modelled.
* Art. 12(1), third subparagraph: `unlikelyExposureHolding` means the competent authority has
  decided, on that evidence, to restrict only the suspect animal.
* Art. 7(4): `art7_4Allowed` covers export and storage by Member States; for third countries the
  second subparagraph bars export to the Union only.
* Art. 16(4): the "highest category" is the highest risk (undetermined above controlled above
  negligible); with adequate guarantees the animal keeps the category of its current country.

Not modelled: Arts. 2, 4, 6a, 9(1), 10, 11, 14, 17, 18, 20, 22 to 25; Annex III, Part II
(small ruminants), Annex VII points 2.2 onwards (small ruminants), Annex IX (imports) and
Annex X.
-/

namespace EuLaw.Food.TSE

open EuLaw.Time

/-! ## Art. 1: scope -/

/-- Art. 1(2)(a) to (d): what the Regulation does not apply to. -/
inductive Exclusion where
  /-- (a) cosmetic or medicinal products or medical devices, and their starting materials. -/
  | cosmeticMedicinalDevice
  /-- (b) products not intended for human food, animal feed or fertilisers. -/
  | notFoodFeedFertiliser
  /-- (c) products for exhibition, teaching, research, special studies or analysis. -/
  | researchProduct
  /-- (d) live animals used in or intended for research. -/
  | researchAnimal
  deriving DecidableEq, Repr

/-- An item for Art. 1. -/
structure Item where
  /-- A live animal. -/
  liveAnimal : Bool
  /-- A product of animal origin (Art. 3(1)(c)). -/
  animalOrigin : Bool
  /-- The Art. 1(2) exclusion claimed, if any. -/
  exclusion : Option Exclusion := none
  /-- Art. 1(2)(c) proviso: the product is eventually consumed or used by humans or by animals
      other than those kept for the research project. -/
  eventuallyConsumed : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(1), (2): the Regulation applies to live animals and products of animal origin,
    unless excluded; the research exclusion (c) is lost if the product is eventually consumed
    or used by humans or other animals. -/
def inScope (i : Item) : Bool :=
  (i.liveAnimal || i.animalOrigin) &&
    match i.exclusion with
    | none => true
    | some .researchProduct => i.eventuallyConsumed
    | some _ => false

/-- Art. 1(2)(c): a research sample that ends up being eaten is back in scope. -/
theorem research_consumed_in_scope :
    inScope ⟨false, true, some .researchProduct, true⟩ = true := rfl

/-! ## Species and BSE status (Art. 5) -/

/-- Art. 1(1), Art. 7 and Annex V: animal species relevant for the Regulation. -/
inductive Species where
  | bovine | ovine | caprine | cervid | porcine | poultry | fish | insect | otherNonRuminant
  deriving DecidableEq, Repr

/-- Art. 7(1): ruminants (bovine, ovine, caprine animals and cervids). -/
def Species.isRuminant : Species → Bool
  | .bovine | .ovine | .caprine | .cervid => true
  | _ => false

/-- Art. 5(1): the three BSE risk categories. -/
inductive BSERisk where
  | negligible | controlled | undetermined
  deriving DecidableEq, Repr

/-- Art. 5(1), Art. 16(4): order of the categories by risk. -/
def BSERisk.rank : BSERisk → Nat
  | .negligible => 0
  | .controlled => 1
  | .undetermined => 2

/-- Art. 16(4): the higher of two categories. -/
def BSERisk.max (a b : BSERisk) : BSERisk := if a.rank ≤ b.rank then b else a

/-- Art. 5(1) and Annex II, Chapters A and C: the facts on which a country or region is
    classified. -/
structure CountryFacts where
  /-- Art. 5(1), (2): an application was made and a decision on it has been taken. -/
  decided : Bool
  /-- Annex II, Chapter C, point (1): a risk analysis under Chapter B. -/
  riskAnalysis : Bool
  /-- Point (3): Type A surveillance, points target met. -/
  surveillanceA : Bool
  /-- Point (3): Type B surveillance, points target met. -/
  surveillanceB : Bool
  /-- Point (4)(b): there has been at least one indigenous BSE case. -/
  indigenousCase : Bool
  /-- Point (4)(a)(i): every imported case was completely destroyed (or none occurred). -/
  importedCasesDestroyed : Bool
  /-- Point (4)(b)(i): years since the birth of the most recently born indigenous case. -/
  youngestCaseBornYearsAgo : Nat
  /-- Chapter A, points (c), (d), (e) are complied with now. -/
  awarenessInPlace : Bool
  /-- Number of years for which points (c), (d), (e) have been complied with. -/
  awarenessYears : Nat
  /-- It can be demonstrated that no ruminant meat-and-bone meal or greaves is fed to
      ruminants. -/
  feedBanInPlace : Bool
  /-- Number of years for which that has been demonstrated. -/
  feedBanYears : Nat
  /-- Point (4)(b)(iv): cases and cohorts identified, movements controlled, destroyed. -/
  casesControlled : Bool
  deriving DecidableEq, Repr

/-- Annex II, Chapter C, point I(4): the case history for negligible risk: no indigenous case
    (imported ones destroyed), or every indigenous case born more than 11 years ago with cases
    and cohorts controlled. -/
def negligibleHistory (f : CountryFacts) : Bool :=
  if f.indigenousCase then decide (11 < f.youngestCaseBornYearsAgo) && f.casesControlled
  else f.importedCasesDestroyed

/-- Annex II, Chapter C, point I: negligible BSE risk. -/
def negligibleConds (f : CountryFacts) : Bool :=
  f.decided && f.riskAnalysis && f.surveillanceB && f.awarenessInPlace &&
    decide (7 ≤ f.awarenessYears) && f.feedBanInPlace && decide (8 ≤ f.feedBanYears) &&
    negligibleHistory f

/-- Annex II, Chapter C, point II(4)(a)(i) or (b)(i) and (iv): the case history for controlled
    risk. -/
def controlledHistory (f : CountryFacts) : Bool :=
  if f.indigenousCase then f.casesControlled else f.importedCasesDestroyed

/-- Annex II, Chapter C, point II: controlled BSE risk (see the Assumptions on "and/or"). -/
def controlledConds (f : CountryFacts) : Bool :=
  f.decided && f.riskAnalysis && (f.surveillanceA || f.surveillanceB) && f.awarenessInPlace &&
    f.feedBanInPlace && controlledHistory f

/-- Art. 5(1), (2), (4) and Annex II, Chapter C: the category; point III is the residual
    category, and a country without a decision is treated as undetermined risk (Art. 5(4)). -/
def classify (f : CountryFacts) : BSERisk :=
  if negligibleConds f then .negligible
  else if controlledConds f then .controlled
  else .undetermined

/-- Art. 5(4): no decision on an application, undetermined risk. -/
theorem undecided_undetermined (f : CountryFacts) (h : f.decided = false) :
    classify f = .undetermined := by
  simp [classify, negligibleConds, controlledConds, h]

/-- Annex II, Chapter C: every negligible-risk country also meets the controlled-risk
    conditions (the categories are nested). -/
theorem negligible_meets_controlled (f : CountryFacts) (h : negligibleConds f = true) :
    controlledConds f = true := by
  simp only [negligibleConds, controlledConds, negligibleHistory, controlledHistory,
    Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  cases hi : f.indigenousCase <;> simp_all

/-- Helper for Art. 5 and Annex II: the same country, observed some years later. -/
def CountryFacts.later (f : CountryFacts) (da db : Nat) : CountryFacts :=
  { f with awarenessYears := f.awarenessYears + da, feedBanYears := f.feedBanYears + db }

/-- Helper for Annex II, Chapter C: longer compliance never loses negligible status. -/
theorem negligibleConds_later (f : CountryFacts) (da db : Nat) (h : negligibleConds f = true) :
    negligibleConds (f.later da db) = true := by
  have hh : negligibleHistory (f.later da db) = negligibleHistory f := rfl
  simp only [negligibleConds, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩ := h
  exact ⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, Nat.le_trans h5 (Nat.le_add_right _ _)⟩, h6⟩,
    Nat.le_trans h7 (Nat.le_add_right _ _)⟩, hh ▸ h8⟩

/-- Art. 5 and Annex II: more years of compliance can only lower (or keep) the risk
    category. -/
theorem classify_later_mono (f : CountryFacts) (da db : Nat) :
    (classify (f.later da db)).rank ≤ (classify f).rank := by
  have h1 := negligibleConds_later f da db
  have h2 : controlledConds (f.later da db) = controlledConds f := rfl
  unfold classify
  rw [h2]
  cases hn : negligibleConds f <;> cases hn' : negligibleConds (f.later da db) <;>
    cases hc : controlledConds f <;> simp_all [BSERisk.rank]

/-- Annex II, Chapter C, point I(4)(b)(i): "more than 11 years ago" is strict. -/
def elevenYearsFacts : CountryFacts :=
  { decided := true, riskAnalysis := true, surveillanceA := false, surveillanceB := true,
    indigenousCase := true, importedCasesDestroyed := true, youngestCaseBornYearsAgo := 11,
    awarenessInPlace := true, awarenessYears := 10, feedBanInPlace := true, feedBanYears := 20,
    casesControlled := true }

/-- Annex II, Chapter C: a youngest case born exactly 11 years ago keeps the country at
    controlled risk; one more year makes it negligible. -/
theorem eleven_years_strict :
    classify elevenYearsFacts = .controlled ∧
    classify { elevenYearsFacts with youngestCaseBornYearsAgo := 12 } = .negligible := by
  decide

/-- Art. 5(2), second subparagraph: the decision is due six months after all information was
    submitted. -/
def decisionDeadline (complete : Date) : Date := complete.addMonths 6

/-- Art. 5(6): if a third country has not supplied the information three months after the
    Commission's request, Art. 5(4) (undetermined-risk requirements) applies. -/
def art5_6Applies (request : Date) (supplied : Option Date) (asOf : Date) : Bool :=
  match supplied with
  | some s => decide (request.addMonths 3 < s) && decide (request.addMonths 3 < asOf) &&
      decide (asOf < s)
  | none => decide (request.addMonths 3 < asOf)

/-! ## Art. 6: monitoring -/

/-- Art. 6(1a) and Annex III, Chapter A, Part I, points 2 and 3: bovine subpopulations. -/
inductive Subpop where
  /-- Emergency slaughter. -/
  | emergencySlaughter
  /-- Observations at ante mortem inspection. -/
  | anteMortemObservations
  /-- Healthy animals slaughtered normally for human consumption. -/
  | healthySlaughter
  /-- Fallen stock (died or killed, not slaughtered for human consumption). -/
  | fallenStock
  /-- Killed for destruction under Regulation 716/96 or in an epidemic (excluded by point
      3.1). -/
  | killedForDestruction
  deriving DecidableEq, Repr

/-- Art. 6(1a) and Annex III, Chapter A, Part I, points 2.1, 2.2, 3.1, 3.2: the default minimum
    testing duty for a bovine animal of `age` months; `remote` is the remote-area derogation for
    fallen stock. A programme revised under Art. 6(1b) and Annex III, point 7, may replace it for
    a Member State; revised programmes are not modelled. -/
def mustTest (s : Subpop) (age : Nat) (remote : Bool) : Bool :=
  match s with
  | .emergencySlaughter | .anteMortemObservations => decide (24 < age)
  | .healthySlaughter => decide (30 < age)
  | .fallenStock => decide (24 < age) && !remote
  | .killedForDestruction => false

/-- Art. 6(1a): the testing duty grows with age. -/
theorem mustTest_age_mono (s : Subpop) (r : Bool) {a b : Nat} (hab : a ≤ b)
    (h : mustTest s a r = true) : mustTest s b r = true := by
  cases s <;> simp only [mustTest, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  all_goals first | omega | exact ⟨by omega, h.2⟩ | exact h

/-- Art. 6(1a): an animal of exactly 30 months slaughtered healthy is not tested; above 30 it
    is ("above" is strict). -/
theorem healthy_thirty_strict : mustTest .healthySlaughter 30 false = false ∧
    mustTest .healthySlaughter 31 false = true := by decide

/-- Art. 6(1a), last subparagraph: the remote-area derogation covers at most 10 % of the bovine
    population. -/
def remoteDerogationLawful (derogated total : Nat) : Bool := decide (derogated * 10 ≤ total)

/-- Art. 6(1a) "as a minimum", as read in C-562/08: a national testing rule is compatible if it
    tests at least every animal the Regulation requires. -/
def MeetsMinimum (national : Subpop → Nat → Bool) : Prop :=
  ∀ s a, mustTest s a false = true → national s a = true

/-- C-562/08 Müller Fleisch: the national rule of the main proceedings (all bovine animals over
    24 months slaughtered for human consumption screened). -/
def muellerFleischRule (s : Subpop) (age : Nat) : Bool :=
  match s with
  | .killedForDestruction => false
  | _ => decide (24 < age)

/-- C-562/08 Müller Fleisch: the stricter national rule is compatible with Art. 6(1). -/
theorem muellerFleisch_compatible : MeetsMinimum muellerFleischRule := by
  intro s a h
  cases s <;> simp [mustTest, muellerFleischRule] at h ⊢ <;> omega

/-- Art. 6(1b), third subparagraph: the conditions for revising the monitoring programme. -/
def revisionEligible (decliningOrLow : Bool) (testingYears feedBanYears : Nat) : Bool :=
  decliningOrLow && decide (6 ≤ testingYears) && decide (6 ≤ feedBanYears)

/-- Art. 6(4): the annual report for `year` is due on 31 March of the following year. -/
def reportDeadline (year : Nat) : Date := ⟨year + 1, 3, 31⟩

/-- Art. 6(4): the Commission summary is due three months after receipt of the reports. -/
def summaryDeadline (received : Date) : Date := received.addMonths 3

/-! ## Art. 7 and Annex IV: the feed ban -/

/-- Annex IV, Chapters I and II: kinds of feed material of animal origin. -/
inductive Kind where
  /-- Milk, milk-based and milk-derived products, colostrum (Chapter II(a)(i)). -/
  | milk
  /-- Eggs and egg products (Chapter II(a)(ii)). -/
  | eggs
  /-- Collagen and gelatine (Chapter II(a)(iii)). -/
  | collagenGelatine
  /-- Hydrolysed proteins derived from hides and skins (Chapter II(a)(iv), (b)(i)). -/
  | hydrolysedFromHides
  /-- Hydrolysed proteins derived from other parts (Chapter II(a)(iv), (b)(i)). -/
  | hydrolysedOther
  /-- Processed animal protein (fishmeal when the source is fish) (Chapter I(b)(i)). -/
  | pap
  /-- Blood products (Chapter I(b)(ii)). -/
  | bloodProducts
  /-- Dicalcium and tricalcium phosphate of animal origin (Chapter I(a), (b)(iv)). -/
  | calciumPhosphate
  /-- Plant feed contaminated with insignificant bone spicules (Chapter II(e)). -/
  | boneSpicules
  /-- Any other protein derived from animals (Art. 7(1)). -/
  | otherProtein
  deriving DecidableEq, Repr

/-- Art. 7(1): protein derived from animals (all kinds except the phosphates). -/
def Kind.isAnimalProtein : Kind → Bool
  | .calciumPhosphate => false
  | _ => true

/-- Art. 7(1) and Annex IV: one feed material, its kind and the species it is derived from. -/
structure Ingredient where
  /-- Kind. -/
  kind : Kind
  /-- Source species. -/
  source : Species
  deriving DecidableEq, Repr

/-- Art. 7 and Annex IV: the animals fed. -/
inductive Target where
  /-- Ruminants (all, farmed or not); `unweaned` for Chapter II(d). -/
  | ruminant (unweaned : Bool)
  /-- Porcine animals. -/
  | porcine
  /-- Poultry. -/
  | poultry
  /-- Aquaculture animals. -/
  | aquaculture
  /-- Fur animals (outside Chapter I(b)). -/
  | fur
  /-- Other non-ruminant farmed animals (for example horses, rabbits). -/
  | otherFarmed
  /-- Non-ruminant animals that are not farmed (pets, zoo animals). -/
  | nonFarmed
  deriving DecidableEq, Repr

/-- Art. 7(3) and Annex IV, Chapters II to IV: the conditions on which the conditional
    derogations depend. -/
structure Conditions where
  /-- Annex IV, Chapters III and IV: general and specific conditions met. -/
  specific : Bool
  /-- Annex IV, Chapter II(e): the Member State's risk assessment confirmed negligible risk. -/
  riskAssessed : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1), (2) and Annex IV, Chapter I: what is prohibited before derogations. Ruminants:
    all animal protein (Art. 7(1)) and the phosphates (Chapter I(a)); non-ruminant farmed
    animals other than fur animals: processed animal protein, blood products, hydrolysed
    protein and the phosphates (Chapter I(b)). -/
def prohibitedBase (t : Target) (k : Kind) : Bool :=
  match t with
  | .ruminant _ => k.isAnimalProtein || k == .calciumPhosphate
  | .fur | .nonFarmed => false
  | _ =>
    match k with
    | .pap | .bloodProducts | .hydrolysedFromHides | .hydrolysedOther | .calciumPhosphate
    | .boneSpicules => true
    | _ => false

/-- Annex IV, Chapter II(b), (c), (f), (g): processed animal protein for non-ruminant farmed
    animals: fishmeal for all (b)(ii); non-ruminant protein for aquaculture (c); porcine and
    insect protein for poultry (f); poultry and insect protein for pigs (g). -/
def papDerogation (t : Target) (s : Species) : Bool :=
  s == .fish ||
    match t with
    | .aquaculture => !s.isRuminant
    | .poultry => s == .porcine || s == .insect
    | .porcine => s == .poultry || s == .insect
    | _ => false

/-- Art. 7(3) and Annex IV, Chapter II: the derogations. `mr` is true for a milk replacer
    (Chapter II(d)). -/
def derogation (t : Target) (mr : Bool) (c : Conditions) (i : Ingredient) : Bool :=
  match t with
  | .ruminant u =>
    match i.kind with
    | .milk => true
    | .eggs => !i.source.isRuminant
    | .collagenGelatine => !i.source.isRuminant
    | .hydrolysedFromHides => true
    | .hydrolysedOther => !i.source.isRuminant
    | .pap => u && mr && i.source == .fish && c.specific
    | .boneSpicules => c.riskAssessed
    | _ => false
  | .fur | .nonFarmed => false
  | t =>
    match i.kind with
    | .hydrolysedFromHides => true
    | .hydrolysedOther => !i.source.isRuminant
    | .pap => papDerogation t i.source && c.specific
    | .calciumPhosphate => c.specific
    | .bloodProducts => !i.source.isRuminant && c.specific
    | .boneSpicules => c.riskAssessed
    | _ => false

/-- Art. 7(1) to (3): an ingredient may be fed if it is not prohibited or a derogation
    applies. -/
def allowed (t : Target) (mr : Bool) (c : Conditions) (i : Ingredient) : Bool :=
  !prohibitedBase t i.kind || derogation t mr c i

/-- Art. 7 and Annex IV, Chapter II: a feed (feed material or compound feed). -/
structure Feed where
  /-- The ingredients of animal origin. -/
  ingredients : List Ingredient
  /-- A milk replacer (Annex IV, Chapter II(d)). -/
  milkReplacer : Bool := false
  deriving DecidableEq, Repr

/-- Annex IV, Chapter II(a)(v), (b) to (g): compound feed is allowed if every ingredient is. -/
def feedAllowed (t : Target) (c : Conditions) (f : Feed) : Bool :=
  f.ingredients.all (allowed t f.milkReplacer c)

/-- Art. 7(1) and Annex IV, Chapter II(a), (d), (e): the only protein of ruminant origin that
    any derogation lets a ruminant eat is milk (and colostrum), hydrolysed protein from hides
    and skins, and bone spicules in plant feed. The claim that the derogations never allow
    ruminant protein to ruminants is therefore false; see the counterexamples below. -/
theorem ruminant_source_to_ruminant (u mr : Bool) (c : Conditions) (i : Ingredient)
    (h : allowed (.ruminant u) mr c i = true) (hs : i.source.isRuminant = true) :
    i.kind = .milk ∨ i.kind = .hydrolysedFromHides ∨ i.kind = .boneSpicules := by
  obtain ⟨k, s⟩ := i
  cases k <;> cases s <;>
    simp_all [allowed, prohibitedBase, derogation, Kind.isAnimalProtein, Species.isRuminant]

/-- Art. 7(1) and Annex IV, Chapter II: no derogation lets a ruminant eat processed animal
    protein, except fishmeal in a milk replacer for unweaned ruminants (Chapter II(d)). -/
theorem pap_to_ruminant (u mr : Bool) (c : Conditions) (s : Species)
    (h : allowed (.ruminant u) mr c ⟨.pap, s⟩ = true) :
    s = .fish ∧ u = true ∧ mr = true := by
  cases s <;> cases u <;> cases mr <;>
    simp_all [allowed, prohibitedBase, derogation, Kind.isAnimalProtein]

/-- Art. 7(1) and Annex IV: ruminant processed animal protein is never allowed for a ruminant
    (the feed-ban property that does hold). -/
theorem no_ruminant_pap_to_ruminant (u mr : Bool) (c : Conditions) (s : Species)
    (hs : s.isRuminant = true) : allowed (.ruminant u) mr c ⟨.pap, s⟩ = false := by
  cases s <;> cases u <;> cases mr <;>
    simp_all [allowed, prohibitedBase, derogation, Kind.isAnimalProtein, Species.isRuminant]

/-- Art. 7(1), (2) and Annex IV: ruminant processed animal protein and ruminant blood products
    may not be fed to any farmed animal other than fur animals. -/
theorem no_ruminant_pap_or_blood_to_farmed (t : Target) (mr : Bool) (c : Conditions)
    (s : Species) (k : Kind) (hk : k = .pap ∨ k = .bloodProducts) (hs : s.isRuminant = true)
    (ht : t ≠ .fur) (hn : t ≠ .nonFarmed) : allowed t mr c ⟨k, s⟩ = false := by
  rcases hk with rfl | rfl <;> cases t <;> cases s <;>
    simp_all [allowed, prohibitedBase, derogation, papDerogation, Kind.isAnimalProtein,
      Species.isRuminant]

/-- Annex IV, Chapters III and IV: without the specific conditions no processed animal
    protein at all may be fed to farmed animals other than fur animals. -/
theorem pap_needs_conditions (t : Target) (mr rA : Bool) (s : Species) (ht : t ≠ .fur)
    (hn : t ≠ .nonFarmed) : allowed t mr ⟨false, rA⟩ ⟨.pap, s⟩ = false := by
  cases t <;> simp_all [allowed, prohibitedBase, derogation, Kind.isAnimalProtein]

/-- Annex IV, Chapter II: no farmed animal may eat processed animal protein from its own
    species group (pigs from pigs, poultry from poultry). -/
theorem no_intraspecies_pap (c : Conditions) :
    allowed .porcine false c ⟨.pap, .porcine⟩ = false ∧
    allowed .poultry false c ⟨.pap, .poultry⟩ = false := by
  simp [allowed, prohibitedBase, derogation, papDerogation]

/-- Annex IV, Chapter II(a)(i): counterexample, cow's milk to calves is allowed. -/
theorem counterexample_milk (mr : Bool) (c : Conditions) :
    allowed (.ruminant false) mr c ⟨.milk, .bovine⟩ = true := rfl

/-- Annex IV, Chapter II(a)(iv): counterexample, hydrolysed protein from bovine hides is
    allowed for ruminants. -/
theorem counterexample_hides (mr : Bool) (c : Conditions) :
    allowed (.ruminant false) mr c ⟨.hydrolysedFromHides, .bovine⟩ = true := rfl

/-- Annex IV, Chapter II(e): counterexample, plant feed with insignificant bovine bone
    spicules, after a risk assessment. -/
theorem counterexample_spicules (mr : Bool) :
    allowed (.ruminant false) mr ⟨false, true⟩ ⟨.boneSpicules, .bovine⟩ = true := rfl

/-- Annex IV, Chapter II(a)(iii) with Art. 16(1)(b): ruminant gelatine is freely marketable
    but may not be fed to ruminants. -/
theorem ruminant_gelatine_banned (u mr : Bool) (c : Conditions) :
    allowed (.ruminant u) mr c ⟨.collagenGelatine, .bovine⟩ = false := by
  cases u <;> rfl

/-- Annex IV, Chapter II: a compound feed with one banned ingredient is banned. -/
theorem feed_banned_of_mem (t : Target) (c : Conditions) (f : Feed) (i : Ingredient)
    (hi : i ∈ f.ingredients) (h : allowed t f.milkReplacer c i = false) :
    feedAllowed t c f = false := by
  unfold feedAllowed
  cases hall : f.ingredients.all (allowed t f.milkReplacer c)
  · rfl
  · rw [List.all_eq_true] at hall
    rw [hall i hi] at h
    cases h

/-- Annex IV, Chapter V, Section G, Table 1: the farmed animals to which processed animal
    protein from insects, pigs or poultry may be fed. -/
def table1 : Species → List Target
  | .insect => [.aquaculture, .fur, .porcine, .poultry]
  | .porcine => [.aquaculture, .fur, .poultry]
  | .poultry => [.aquaculture, .fur, .porcine]
  | _ => []

/-- Annex IV: the farmed animals, for the Table 1 check. -/
def farmedTargets : List Target :=
  [.ruminant false, .ruminant true, .porcine, .poultry, .aquaculture, .fur, .otherFarmed]

/-- Annex IV, Chapter V, Section G, Table 1 agrees with Chapter II(c), (f), (g) as modelled. -/
theorem table1_consistent :
    ([Species.insect, .porcine, .poultry].all fun s => farmedTargets.all fun t =>
      allowed t false ⟨true, false⟩ ⟨.pap, s⟩ == (table1 s).contains t) = true := by
  decide

/-- Art. 7(4): a consignment of feed for the export and storage rule. -/
structure FeedConsignment where
  /-- Intended for farmed animals. -/
  forFarmed : Bool
  /-- Intended for mammals. -/
  forMammals : Bool
  /-- Intended for dogs, cats or fur animals. -/
  forDogsCatsFur : Bool
  /-- Contains protein derived from mammals. -/
  mammalProtein : Bool
  /-- Contains processed protein derived from mammals. -/
  processedMammalProtein : Bool
  deriving DecidableEq, Repr

/-- Art. 7(4): undetermined-risk countries may not export or store feed for farmed animals
    with mammalian protein, or feed for mammals with processed mammalian protein, except feed
    for dogs, cats and fur animals, unless an individual exemption is granted. -/
def art7_4Allowed (status : BSERisk) (exemption : Bool) (f : FeedConsignment) : Bool :=
  status != .undetermined || exemption || f.forDogsCatsFur ||
    !((f.forFarmed && f.mammalProtein) || (f.forMammals && f.processedMammalProtein))

/-! ## Art. 8 and Annex V: specified risk material -/

/-- Annex V, point 1: tissues. -/
inductive Tissue where
  | skull | brain | eyes | mandible | spinalCord
  /-- Vertebral column without the excluded parts. -/
  | vertebralColumn
  | dorsalRootGanglia
  /-- Tail vertebrae, spinous and transverse processes, median sacral crest, wings of the
      sacrum (excluded from point 1(a)(ii)). -/
  | vertebralExcluded
  | tonsils | smallIntestineLast4m | caecum | mesentery | tongue | muscle
  deriving DecidableEq, Repr

/-- Annex V, point 1: the age condition of a tissue. -/
inductive AgeRule where
  /-- Over `n` months. -/
  | over (n : Nat)
  /-- Over `n` months or with a permanent incisor erupted through the gum. -/
  | overOrIncisor (n : Nat)
  /-- All ages. -/
  | allAges
  /-- Never SRM. -/
  | never
  deriving DecidableEq, Repr

/-- Annex V, point 1(a) and (b): the age rule by species and tissue. -/
def srmRule (sp : Species) (t : Tissue) : AgeRule :=
  match sp with
  | .bovine =>
    match t with
    | .skull | .brain | .eyes | .spinalCord => .over 12
    | .vertebralColumn | .dorsalRootGanglia => .over 30
    | .tonsils | .smallIntestineLast4m | .caecum | .mesentery => .allAges
    | _ => .never
  | .ovine | .caprine =>
    match t with
    | .skull | .brain | .eyes | .mandible | .spinalCord => .overOrIncisor 12
    | _ => .never
  | _ => .never

/-- Annex V, point 1: whether the age condition is met. -/
def AgeRule.holds : AgeRule → Nat → Bool → Bool
  | .over n, a, _ => decide (n < a)
  | .overOrIncisor n, a, inc => decide (n < a) || inc
  | .allAges, _, _ => true
  | .never, _, _ => false

/-- Annex V, point 2: tissues still SRM in a Member State with negligible risk (points
    1(a)(i) and 1(b)). -/
def inPoint2 (sp : Species) (t : Tissue) : Bool :=
  match sp with
  | .bovine =>
    match t with
    | .skull | .brain | .eyes | .spinalCord => true
    | _ => false
  | .ovine | .caprine => true
  | _ => false

/-- Annex V, points 1 and 2: the origin of the animal. -/
structure Origin where
  /-- BSE status of the country or region of origin. -/
  status : BSERisk
  /-- The country of origin is a Member State. -/
  memberState : Bool
  deriving DecidableEq, Repr

/-- Annex V, points 1 and 2: the origin is covered for that tissue. -/
def statusCovers (o : Origin) (sp : Species) (t : Tissue) : Bool :=
  o.status != .negligible || (o.memberState && inPoint2 sp t)

/-- Art. 3(1)(g), Art. 8(1) and Annex V, points 1 and 2: whether a tissue is specified risk
    material, by species, origin, age in months and incisor eruption. -/
def isSRM (sp : Species) (o : Origin) (age : Nat) (incisor : Bool) (t : Tissue) : Bool :=
  statusCovers o sp t && (srmRule sp t).holds age incisor

/-- Helper for Annex V, point 1: age rules are monotone. -/
theorem AgeRule.holds_mono (r : AgeRule) (inc : Bool) {a b : Nat} (hab : a ≤ b)
    (h : r.holds a inc = true) : r.holds b inc = true := by
  cases r with
  | over n => simp only [AgeRule.holds, decide_eq_true_eq] at h ⊢; omega
  | overOrIncisor n =>
    simp only [AgeRule.holds, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
    rcases h with h | h
    · exact Or.inl (by omega)
    · exact Or.inr h
  | allAges => rfl
  | never => simp [AgeRule.holds] at h

/-- Annex V, point 1: an older animal has at least the SRM of a younger one. -/
theorem isSRM_age_mono (sp : Species) (o : Origin) (inc : Bool) (t : Tissue) {a b : Nat}
    (hab : a ≤ b) (h : isSRM sp o a inc t = true) : isSRM sp o b inc t = true := by
  simp only [isSRM, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, AgeRule.holds_mono _ _ hab h.2⟩

/-- Annex V, points 1 and 2: a riskier origin has at least the SRM of a safer one. -/
theorem isSRM_status_mono (sp : Species) (o o' : Origin) (a : Nat) (inc : Bool) (t : Tissue)
    (hr : o.status.rank ≤ o'.status.rank) (hm : o.memberState = o'.memberState)
    (h : isSRM sp o a inc t = true) : isSRM sp o' a inc t = true := by
  obtain ⟨s, m⟩ := o
  obtain ⟨s', m'⟩ := o'
  simp only at hm
  subst hm
  cases s <;> cases s' <;> simp_all [isSRM, statusCovers, BSERisk.rank]

/-- Art. 8(1), third sentence: in controlled or undetermined risk origins, brain, spinal cord,
    eyes and tonsils of bovine animals over 12 months are SRM. -/
theorem art8_minimum (o : Origin) (h : o.status ≠ .negligible) (a : Nat) (ha : 12 < a)
    (inc : Bool) (t : Tissue) (ht : t = .brain ∨ t = .spinalCord ∨ t = .eyes ∨ t = .tonsils) :
    isSRM .bovine o a inc t = true := by
  obtain ⟨s, m⟩ := o
  cases s <;> simp at h <;>
    rcases ht with rfl | rfl | rfl | rfl <;>
    simp [isSRM, statusCovers, srmRule, AgeRule.holds, ha]

/-- Annex V, point 2 and Art. 8(1): bovine tonsils from a negligible-risk Member State are not
    SRM. The third sentence of Art. 8(1) lists tonsils as a minimum, but its last sentence lets
    the list follow the risk categories, so this is a point of tension, not a breach. -/
theorem negligible_tonsils_not_srm :
    isSRM .bovine ⟨.negligible, true⟩ 40 false .tonsils = false := rfl

/-- Annex V, point 1(a)(ii): the vertebral column is SRM only over 30 months. -/
theorem vertebral_thirty_strict :
    isSRM .bovine ⟨.controlled, true⟩ 30 false .vertebralColumn = false ∧
    isSRM .bovine ⟨.controlled, true⟩ 31 false .vertebralColumn = true := by decide

/-- Annex V, point 1(b): a lamb with an erupted permanent incisor has SRM before 12 months. -/
theorem incisor_srm : isSRM .ovine ⟨.controlled, true⟩ 10 true .spinalCord = true := rfl

/-- Annex V, point 1: pigs and poultry have no SRM. -/
theorem no_srm_nonruminant (o : Origin) (a : Nat) (inc : Bool) (t : Tissue) :
    isSRM .porcine o a inc t = false ∧ isSRM .poultry o a inc t = false := by
  simp [isSRM, srmRule, AgeRule.holds]

/-- Annex V, points 1 and 2 (see Assumptions): counterexample, tissues from a negligible-risk
    third country are not SRM under Annex V. -/
theorem negligible_third_country_no_srm (sp : Species) (a : Nat) (inc : Bool) (t : Tissue) :
    isSRM sp ⟨.negligible, false⟩ a inc t = false := by
  simp [isSRM, statusCovers]

/-- Annex X, Chapter C, point 5: the alternative tests listed: "(To be defined)". -/
def annexXAlternativeTests : List String := []

/-- Art. 8(2): the use made of a tissue. -/
inductive Use where
  /-- Placed on the market as human food. -/
  | humanFood
  /-- Placed on the market as feed for farmed animals. -/
  | farmedFeed
  /-- Category 1 material fed to zoo animals or necrophagous birds (Annex V, point 4.4). -/
  | zooOrNecrophagous
  /-- Disposal under Regulation (EC) No 1069/2009 (Annex V, point 3). -/
  | disposal
  deriving DecidableEq, Repr

/-- Art. 8(1), (2) and Annex V, points 3 and 4.4: the lawful uses of SRM; Art. 8(1) does not
    apply to an animal with a negative result to an alternative test listed in Annex X. -/
def srmUseAllowed (listed : List String) (test : Option String) (negative : Bool) (u : Use) :
    Bool :=
  (match test with
   | some n => listed.contains n && negative
   | none => false) ||
    match u with
    | .disposal | .zooOrNecrophagous => true
    | _ => false

/-- Art. 8(1) and Annex V, point 3, with Annex X as it stands: SRM is never used as human
    food or as feed for farmed animals. -/
theorem srm_never_food_or_feed (test : Option String) (neg : Bool) (u : Use)
    (hu : u = .humanFood ∨ u = .farmedFeed) :
    srmUseAllowed annexXAlternativeTests test neg u = false := by
  rcases hu with rfl | rfl <;> cases test <;> simp [srmUseAllowed, annexXAlternativeTests]

/-- Art. 8(1), (2) and Annex V: whether a tissue may be put to a use; tissue that is not SRM is
    not restricted by Art. 8. -/
def tissueUseAllowed (sp : Species) (o : Origin) (age : Nat) (inc : Bool) (t : Tissue)
    (listed : List String) (test : Option String) (negative : Bool) (u : Use) : Bool :=
  !isSRM sp o age inc t || srmUseAllowed listed test negative u

/-- Art. 8(1), Art. 3(1)(g) and Annex V, with Annex X as it stands: a tissue that is SRM is
    never used as human food or as feed for farmed animals. -/
theorem srm_tissue_never_food_or_feed (sp : Species) (o : Origin) (age : Nat) (inc : Bool)
    (t : Tissue) (hs : isSRM sp o age inc t = true) (test : Option String) (neg : Bool)
    (u : Use) (hu : u = .humanFood ∨ u = .farmedFeed) :
    tissueUseAllowed sp o age inc t annexXAlternativeTests test neg u = false := by
  simp only [tissueUseAllowed, hs, srm_never_food_or_feed test neg u hu]
  rfl

/-- Art. 8 and Annex V: non-vacuity, the brain of a 12-month bovine and bovine muscle may be
    food, while the brain of a 13-month bovine may not. -/
theorem tissue_witnesses :
    tissueUseAllowed .bovine ⟨.controlled, true⟩ 12 false .brain [] none false .humanFood = true ∧
    tissueUseAllowed .bovine ⟨.controlled, true⟩ 40 false .muscle [] none false .humanFood = true ∧
    tissueUseAllowed .bovine ⟨.controlled, true⟩ 13 false .brain [] none false .humanFood = false :=
  by decide

/-- Annex V, point 4.4: counterexample, SRM may be fed to zoo animals. -/
theorem counterexample_zoo :
    srmUseAllowed annexXAlternativeTests none false .zooOrNecrophagous = true := rfl

/-- Art. 8(2): counterexample, once an alternative test is listed, a negative result lifts
    Art. 8(1). -/
theorem counterexample_alternative_test :
    srmUseAllowed ["hypothetical test"] (some "hypothetical test") true .humanFood = true :=
  rfl

/-- Annex V, point 10: a consignment of carcasses or heads. -/
structure Consignment where
  /-- Contains heads. -/
  heads : Bool
  /-- The SRM tissues it still contains. -/
  srm : List Tissue
  /-- Fresh meat (for point 10.3). -/
  freshMeat : Bool
  /-- The destination Member State agreed (point 10.1). -/
  destinationAgreed : Bool
  deriving DecidableEq, Repr

/-- Annex V, points 10.1 and 10.2: dispatch to another Member State. -/
def dispatchAllowed (c : Consignment) : Bool :=
  c.srm.isEmpty ||
    (!c.heads && c.srm.all (fun t => t == .vertebralColumn || t == .dorsalRootGanglia)) ||
    c.destinationAgreed

/-- Annex V, point 10.3: export outside the Union of heads and fresh meat with SRM is
    prohibited. -/
def exportAllowed (c : Consignment) : Bool :=
  c.srm.isEmpty || !(c.heads || c.freshMeat)

/-- Annex V, point 10.2: counterexample, a carcass containing the vertebral column (SRM) may be
    dispatched without the destination's agreement. -/
theorem counterexample_carcass_dispatch :
    dispatchAllowed ⟨false, [.vertebralColumn, .dorsalRootGanglia], true, false⟩ = true :=
  rfl

/-- Annex V, point 10.3: heads with SRM are never exported. -/
theorem heads_with_srm_not_exported (c : Consignment) (hh : c.heads = true)
    (hs : c.srm ≠ []) : exportAllowed c = false := by
  cases h : c.srm with
  | nil => exact absurd h hs
  | cons _ _ => simp [exportAllowed, h, hh]

/-- Art. 8(3): laceration or gas injection prohibited in controlled or undetermined risk
    Member States. -/
def art8_3Prohibits (status : BSERisk) (sp : Species) (forConsumption : Bool) : Bool :=
  status != .negligible && (sp == .bovine || sp == .ovine || sp == .caprine) && forConsumption

/-- Art. 8(3) with Annex V, point 6: the prohibition applies in every Member State. -/
def lacerationProhibited (_status : BSERisk) (sp : Species) (forConsumption : Bool) : Bool :=
  (sp == .bovine || sp == .ovine || sp == .caprine) && forConsumption

/-- Annex V, point 6: the extension to negligible-risk Member States; Art. 8(3) alone does not
    reach them. -/
theorem laceration_extended :
    art8_3Prohibits .negligible .bovine true = false ∧
    lacerationProhibited .negligible .bovine true = true := by decide

/-- Art. 9(2) with Annex V, point 5: bones of bovine, ovine and caprine animals may not be used
    for mechanically separated meat (Art. 3(1)(n)), in all Member States and whatever the result
    of an alternative test (Art. 9(3) is derogated from). -/
def msmAllowed (sp : Species) (_status : BSERisk) (_altTestNegative : Bool) : Bool :=
  !(sp == .bovine || sp == .ovine || sp == .caprine)

/-- Annex V, point 5: the MSM ban does not depend on status or tests. -/
theorem msm_ban_absolute (st : BSERisk) (tn : Bool) :
    msmAllowed .bovine st tn = false ∧ msmAllowed .ovine st tn = false := by
  simp [msmAllowed]

/-- Art. 3(1)(g) and Regulation 178/2002, Art. 14 (`GeneralFoodLaw`): a food product may be
    placed on the market only if it is safe under the General Food Law and not derived from
    SRM (Annex VIII, Chapter C, Section B(c)(i)). -/
def foodMayBePlaced (a : GeneralFoodLaw.SafetyAssessment) (derivedFromSRM : Bool) : Bool :=
  GeneralFoodLaw.mayBePlacedOnMarket a && !derivedFromSRM

/-- Art. 8 with Regulation 178/2002, Art. 14: food derived from SRM is never placed, even when
    safe under the General Food Law. -/
theorem srm_food_never_placed (a : GeneralFoodLaw.SafetyAssessment) :
    foodMayBePlaced a true = false := by
  simp [foodMayBePlaced]

/-! ## Arts. 3 and 12: suspicion -/

/-- Art. 3(1)(h): an animal is suspected if it shows neurological or behavioural signs without
    an alternative diagnosis, or (bovine) has a positive BSE rapid test. -/
def suspected (signs noAlternative positiveRapidTest : Bool) : Bool :=
  (signs && noAlternative) || positiveRapidTest

/-- Art. 3(1)(l): a rapid test is a method listed in Annex X with results within 24 hours. -/
def isRapidTest (listed : Bool) (hoursToResult : Nat) : Bool :=
  listed && decide (hoursToResult ≤ 24)

/-- Art. 12(1), second subparagraph: whether another animal of the holding is placed under
    movement restriction. -/
def otherAnimalRestricted (suspect other : Species) (unlikelyExposureHolding
    equivalentSafeguards : Bool) : Bool :=
  !unlikelyExposureHolding && !equivalentSafeguards &&
    ((suspect == .bovine && other == .bovine) ||
     ((suspect == .ovine || suspect == .caprine) && (other == .ovine || other == .caprine)))

/-- Art. 12(1), first subparagraph, and (2): measures for the suspect animal. -/
inductive SuspectMeasure where
  | movementRestriction | killedForExamination
  deriving DecidableEq, Repr

/-- Art. 12(1), (2): either measure is lawful, but if infection cannot be ruled out the animal
    must be killed. -/
def suspectMeasureLawful (m : SuspectMeasure) (cannotRuleOut : Bool) : Bool :=
  !cannotRuleOut || m == .killedForExamination

/-- Art. 12(3): the body of a suspect animal is released only after a negative diagnosis. -/
def bodyReleased (negativeDiagnosis : Bool) : Bool := negativeDiagnosis

/-- Art. 12(1): a suspect sheep restricts the goats of the holding but not its cattle. -/
theorem sheep_restricts_goats_not_cattle :
    otherAnimalRestricted .ovine .caprine false false = true ∧
    otherAnimalRestricted .ovine .bovine false false = false := by decide

/-! ## Art. 13 and Annex VII: confirmation -/

/-- A bovine animal, for the inquiry of Art. 13(1)(b). -/
structure Bovine where
  /-- Identifier. -/
  id : Nat
  /-- Date of birth. -/
  birth : Date
  /-- Herd of birth. -/
  herd : Nat
  /-- Identifier of the dam, if known. -/
  dam : Option Nat := none
  /-- Reared with the case during the first year of the lives of both (Annex I, point
      2(b)(ii)). -/
  rearedWithCase : Bool := false
  deriving DecidableEq, Repr

/-- Annex I, point 2(b)(i): `b` falls within 12 months before or after `a`. -/
def within12Months (a b : Date) : Bool := decide (a ≤ b.addMonths 12) && decide (b ≤ a.addMonths 12)

/-- Annex I, point 2(b): the cohort of a BSE case. -/
def inCohort (case b : Bovine) : Bool :=
  b.id != case.id &&
    ((b.herd == case.herd && within12Months case.birth b.birth) || b.rearedWithCase)

/-- Annex VII, Chapter B, point 1(a), second indent: progeny of a female case born within two
    years before or after the clinical onset. -/
def isAtRiskProgeny (case : Bovine) (female : Bool) (onset : Date) (b : Bovine) : Bool :=
  female && b.dam == some case.id && decide (onset ≤ b.birth.addMonths 24) &&
    decide (b.birth ≤ onset.addMonths 24)

/-- Annex VII, Chapter B, point 2.1: the outcome for an animal identified by the inquiry. -/
inductive CullDecision where
  | kill | defer | spare | notAtRisk
  deriving DecidableEq, Repr

/-- Art. 13(1)(c) and Annex VII, Chapter B, point 2.1: progeny and cohort are killed; the
    Member State may spare cohort animals shown not to have had access to the same feed, and
    defer bulls kept at a semen collection centre (C-504/04 upheld the cohort cull). -/
def cullDecision (progeny cohort noSameFeed semenBull spareOption deferOption : Bool) :
    CullDecision :=
  if progeny then .kill
  else if cohort then
    if spareOption && noSameFeed then .spare
    else if deferOption && semenBull then .defer
    else .kill
  else .notAtRisk

/-- Annex VII, Chapter B, point 2.1: the options never save progeny. -/
theorem progeny_always_killed (c n s o d : Bool) : cullDecision true c n s o d = .kill := rfl

/-- Annex VII, Chapter B, point 2.1: without the options every cohort animal is killed. -/
theorem cohort_killed_without_options (n s : Bool) :
    cullDecision false true n s false false = .kill := by
  cases n <;> cases s <;> rfl

/-- Art. 13(4): grounds on which owners are compensated without delay. -/
inductive KillGround where
  /-- Art. 12(2). -/
  | suspectKilled
  /-- Art. 13(1)(a). -/
  | caseDisposed
  /-- Art. 13(1)(c). -/
  | atRiskKilled
  /-- Any other ground. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 13(4): compensation is due for animals killed under Art. 12(2) and for animals and
    products destroyed under Art. 13(1)(a) and (c). -/
def compensationDue : KillGround → Bool
  | .other => false
  | _ => true

/-! ## Arts. 15 and 16: placing on the market and export -/

/-- Art. 15(2) and Annex VIII, Chapter B: the last-born progeny of an infected female, born in
    the two years before the first clinical signs or afterwards, may not be placed on the
    market. -/
def progenyBanned (lastBorn : Bool) (birth onset : Date) : Bool :=
  lastBorn && decide (onset ≤ birth.addMonths 24)

/-- Art. 16(1): products of animal origin. -/
inductive Product where
  | semenEmbryosOva | milkDairy | hidesSkins | gelatineCollagenFromHides
  | freshMeat | mincedMeat | meatPreparation | meatProduct | other
  deriving DecidableEq, Repr

/-- Art. 16(1): products from healthy ruminants that are free from restrictions. -/
def Product.unrestricted : Product → Bool
  | .semenEmbryosOva | .milkDairy | .hidesSkins | .gelatineCollagenFromHides => true
  | _ => false

/-- Art. 16(2): imports from a controlled or undetermined risk third country must come from
    healthy animals not subjected to laceration or gas injection. -/
def art16_2Allowed (status : BSERisk) (healthy noLaceration : Bool) : Bool :=
  status == .negligible || (healthy && noLaceration)

/-- Art. 16(3)(a), (b): bovine food from an undetermined-risk country: born at least eight years
    after effective enforcement of the feed ban, herd free from BSE for at least seven years. -/
def art16_3BovineAllowed (feedBanEnforced birth : Date) (herdFreeYears : Nat) : Bool :=
  decide (feedBanEnforced.addMonths 96 ≤ birth) && decide (7 ≤ herdFreeYears)

/-- Annex VIII, Chapter C, Section B: requirements for exempted meat. -/
structure MeatConditions where
  /-- (a) no ruminant meat-and-bone meal or greaves fed; ante- and post-mortem passed. -/
  noMBMAndInspected : Bool
  /-- (b) no gas injection or laceration. -/
  noLaceration : Bool
  /-- (c)(i) not derived from SRM. -/
  noSRM : Bool
  /-- (c)(ii) no exposed nervous and lymphatic tissue. -/
  noNervousLymph : Bool
  /-- (c)(iii) no MSM from bovine, ovine or caprine bones. -/
  noMSM : Bool
  deriving DecidableEq, Repr

/-- Annex VIII, Chapter C, Section B: all requirements met. -/
def MeatConditions.ok (m : MeatConditions) : Bool :=
  m.noMBMAndInspected && m.noLaceration && m.noSRM && m.noNervousLymph && m.noMSM

/-- Art. 16(3), second to fourth subparagraphs, and Annex VIII, Chapter C, Section A: food of
    ruminant origin from an undetermined-risk country may move only if it is fresh meat, minced
    meat, a meat preparation or a meat product meeting Section B, with a health certificate. -/
def art16_3RuminantFoodAllowed (origin : BSERisk) (p : Product) (m : MeatConditions)
    (certificate : Bool) : Bool :=
  origin != .undetermined ||
    ((p == .freshMeat || p == .mincedMeat || p == .meatPreparation || p == .meatProduct) &&
      m.ok && certificate)

/-- Art. 16(3) and Annex VIII, Chapter C, Section B(c)(i): meat with SRM never moves from an
    undetermined-risk country. -/
theorem undetermined_srm_meat_blocked (p : Product) (m : MeatConditions) (cert : Bool)
    (h : m.noSRM = false) : art16_3RuminantFoodAllowed .undetermined p m cert = false := by
  simp [art16_3RuminantFoodAllowed, MeatConditions.ok, h]

/-- Annex VIII, Chapter D: exports follow the rules for intra-Union trade. -/
def exportFollowsTrade (intraUnionAllowed : Bool) : Bool := intraUnionAllowed

/-- Art. 16(4): the category of a moved animal: the highest of the countries where it stayed
    over 24 hours, unless guarantees on feed are given. `stays` lists the category and hours of
    each stay. -/
def movedCategory (current : BSERisk) (stays : List (BSERisk × Nat)) (guarantees : Bool) :
    BSERisk :=
  if guarantees then current
  else stays.foldl (fun acc s => if 24 < s.2 then acc.max s.1 else acc) current

/-- Helper for Art. 16(4): `max` is at least its left argument. -/
theorem BSERisk.rank_le_max_left (a b : BSERisk) : a.rank ≤ (a.max b).rank := by
  cases a <;> cases b <;> decide

/-- Helper for Art. 16(4): `max` is at least its right argument. -/
theorem BSERisk.rank_le_max_right (a b : BSERisk) : b.rank ≤ (a.max b).rank := by
  cases a <;> cases b <;> decide

/-- Helper for Art. 16(4): folding never lowers the category. -/
theorem fold_rank_ge (stays : List (BSERisk × Nat)) (acc : BSERisk) :
    acc.rank ≤ (stays.foldl (fun acc s => if 24 < s.2 then acc.max s.1 else acc) acc).rank := by
  induction stays generalizing acc with
  | nil => exact Nat.le_refl _
  | cons s rest ih =>
    simp only [List.foldl]
    by_cases h : 24 < s.2
    · simp only [h, ↓reduceIte]
      exact Nat.le_trans (BSERisk.rank_le_max_left acc s.1) (ih _)
    · simp only [h, ↓reduceIte]
      exact ih _

/-- Art. 16(4): without guarantees, the category is at least that of every country where the
    animal stayed over 24 hours. -/
theorem movedCategory_ge (current : BSERisk) (stays : List (BSERisk × Nat))
    (s : BSERisk × Nat) (hs : s ∈ stays) (h24 : 24 < s.2) :
    s.1.rank ≤ (movedCategory current stays false).rank := by
  simp only [movedCategory]
  induction stays generalizing current with
  | nil => cases hs
  | cons t rest ih =>
    simp only [List.foldl, Bool.false_eq_true, ↓reduceIte]
    rcases List.mem_cons.mp hs with rfl | hr
    · simp only [h24, ↓reduceIte]
      exact Nat.le_trans (BSERisk.rank_le_max_right current s.1) (fold_rank_ge rest _)
    · exact ih _ hr

/-! ## Art. 26: entry into force -/

/-- Art. 26: publication in OJ L 147 of 31 May 2001. -/
def published : Date := ⟨2001, 5, 31⟩

/-- Art. 26, second paragraph: application from 1 July 2001. -/
def applicationDate : Date := ⟨2001, 7, 1⟩

/-- Art. 26, first paragraph: in force on the day following publication, 1 June 2001. -/
theorem entry_into_force :
    Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing) = ⟨2001, 6, 1⟩ :=
  by decide

end EuLaw.Food.TSE
