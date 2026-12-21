import EuLawLean.Institutions.OfficialJournal

/-!
# Processed cereal-based foods and baby foods for infants and young children

Commission Directive 2006/125/EC of 5 December 2006 on processed cereal-based foods and baby
foods for infants and young children (codified version) (OJ L 339, 6.12.2006, p. 16), version
32006L0125, never consolidated.
ELI: https://eur-lex.europa.eu/eli/dir/2006/125/oj

Checked figures and rules:
* Art. 1: a specific Directive under Art. 4(1) of Directive 89/398/EEC; four categories of
  processed cereal-based foods (simple cereals, cereals with an added high protein food,
  pastas, rusks and biscuits) plus baby foods, and no application to milks for young children.
* Art. 2: an infant is under 12 months, a young child is one to three years, proved not to be
  an infant.
* Art. 3: marketing only for conforming products. Art. 4: ingredients of established
  suitability.
* Art. 7(2): residues of individual pesticides at most 0,01 mg/kg unless a specific level is
  set in Annex VI; Art. 7(3): for the pesticides of Annex VII the control level is
  0,003 mg/kg. Modelled in micrograms per kg so that 0,01 mg/kg is 10 and 0,003 mg/kg is 3,
  with the control level proved below the default maximum. Art. 7(4): the levels apply to the
  product ready for consumption or reconstituted.
* Art. 8(1)(a): the labelled age is at least four months; Art. 8(1)(b): the gluten information
  is required when that age is below six months; Art. 8(1)(c) to (e): energy and nutrients per
  100 g or 100 ml; Art. 8(2)(b): vitamins and minerals may be given as a percentage of the
  reference values only from 15 %.
* Art. 10: entry into force on the twentieth day following the OJ publication of 6 December
  2006, that is 26 December 2006.

Assumptions:
* The age of a young child is read as one to three years inclusive (12 to 36 months).
* The 0,003 mg/kg control level applies as a maximum, the text saying the pesticide is
  "considered not to have been used" when residues do not exceed it.

Not modelled: the compositional criteria of Annexes I and II (Arts. 5 and 6), the repealed
Directive 96/5/EC and its correlation table (Art. 9), and the addressees (Art. 11).
-/

namespace EuLaw.Food.InfantFoods2006

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: products covered -/

/-- The four categories of processed cereal-based foods (Art. 1(2)(a)). -/
inductive CerealCategory where
  | simpleCereals
  | cerealsWithHighProteinFood
  | pastas
  | rusksAndBiscuits
  deriving DecidableEq, Repr

/-- Art. 1(2)(a): four cereal categories. -/
def cerealCategories : List CerealCategory :=
  [.simpleCereals, .cerealsWithHighProteinFood, .pastas, .rusksAndBiscuits]

/-- Art. 1(2)(a): four of them. -/
theorem four_cereal_categories : cerealCategories.length = 4 := rfl

/-- The kinds of food the Directive may cover. -/
inductive ProductKind where
  | processedCerealBased
  | babyFood
  | milks
  deriving DecidableEq, Repr

/-- Art. 1(3): the Directive does not apply to milks intended for young children. -/
def appliesTo : ProductKind → Bool
  | .milks => false
  | _ => true

/-- Art. 1: milks are excluded. -/
theorem milks_excluded : appliesTo .milks = false := rfl

/-- Art. 1: processed cereal-based foods are covered. -/
theorem cereals_covered : appliesTo .processedCerealBased = true := rfl

/-! ## Art. 2: ages -/

/-- Art. 2(a): an infant is under 12 months. -/
def isInfant (ageMonths : Nat) : Bool :=
  decide (ageMonths < 12)

/-- Art. 2(b): a young child is one to three years, read as 12 to 36 months. -/
def isYoungChild (ageMonths : Nat) : Bool :=
  decide (12 ≤ ageMonths) && decide (ageMonths ≤ 36)

/-- Art. 2: nobody is both an infant and a young child. -/
theorem infant_not_young_child (age : Nat) (h : isInfant age = true) : isYoungChild age = false := by
  simp only [isInfant, decide_eq_true_eq] at h
  have h1 : decide (12 ≤ age) = false := decide_eq_false_iff_not.mpr (Nat.not_le.mpr h)
  simp [isYoungChild, h1]

/-- Art. 2: 11 months is an infant, 12 is a young child. -/
theorem eleven_twelve :
    isInfant 11 = true ∧ isYoungChild 11 = false ∧ isInfant 12 = false ∧
      isYoungChild 12 = true := by decide

/-! ## Arts. 3 and 4: marketing and ingredients -/

/-- Art. 3: marketing only for conforming products. -/
def mayMarket (conforms : Bool) : Bool :=
  conforms

/-- Art. 3: a non-conforming product may not be marketed. -/
theorem non_conforming_not_marketed : mayMarket false = false := rfl

/-- Art. 4: the ingredients' suitability for the nutritional use must be established. -/
def ingredientsSuitable (suitabilityEstablished : Bool) : Bool :=
  suitabilityEstablished

/-- Art. 4: without established suitability the product breaches the Article. -/
theorem unsuitable_breaches : ingredientsSuitable false = false := rfl

/-! ## Art. 7: pesticide residues -/

/-- Art. 7(2): the default maximum in micrograms per kg (0,01 mg/kg). -/
def defaultMaxMicrograms : Nat := 10

/-- Art. 7(3): the control level for the pesticides of Annex VII (0,003 mg/kg). -/
def controlLevelMicrograms : Nat := 3

/-- Art. 7(3): the control level is below the default maximum. -/
theorem control_below_default : controlLevelMicrograms < defaultMaxMicrograms := by decide

/-- Art. 7(2): the applicable maximum, the Annex VI specific level when one is set.
    -/
def maxResidue (specific : Option Nat) : Nat :=
  specific.getD defaultMaxMicrograms

/-- Art. 7(2): without a specific level the default applies. -/
theorem max_without_specific : maxResidue none = 10 := rfl

/-- Art. 7(2): with a specific level of 1 it is the stricter one. -/
theorem max_with_specific : maxResidue (some 1) = 1 := rfl

/-! ## Art. 8: labelling -/

/-- Art. 8(1)(a): the stated age is at least four months. -/
def ageAllowed (labelledAgeMonths : Nat) : Bool :=
  decide (4 ≤ labelledAgeMonths)

/-- Art. 8(1)(a): three months is not allowed. -/
theorem three_months_not_allowed : ageAllowed 3 = false := by decide

/-- Art. 8(1)(a): four months is. -/
theorem four_months_allowed : ageAllowed 4 = true := by decide

/-- Art. 8(1)(b): the gluten information is required when the age is below six months. -/
def glutenInfoRequired (labelledAgeMonths : Nat) : Bool :=
  decide (labelledAgeMonths < 6)

/-- Art. 8(1)(b): at five months it is required, at six not. -/
theorem gluten_five_six :
    glutenInfoRequired 5 = true ∧ glutenInfoRequired 6 = false := by decide

/-- Art. 8(2)(b): vitamins and minerals as a percentage of the reference values only from
    15 %. -/
def mayDeclarePercentage (percentOfReference : Nat) : Bool :=
  decide (15 ≤ percentOfReference)

/-- Art. 8(2)(b): 14 % is below the threshold, 15 % reaches it. -/
theorem percentage_boundary :
    mayDeclarePercentage 14 = false ∧ mayDeclarePercentage 15 = true := by decide

/-! ## Art. 10: entry into force -/

/-- Art. 10: publication on 6 December 2006 (OJ L 339). -/
def published : Date := ⟨2006, 12, 6⟩

/-- Art. 10: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 10: 26 December 2006. -/
theorem entry_eq : entryDate = ⟨2006, 12, 26⟩ := by decide

/-- Art. 10: exactly twenty days after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  entryIntoForce_offset published .twentiethDay 20 rfl

end EuLaw.Food.InfantFoods2006
