import EuLawLean.Time.Calendar

/-!
# Protection of chickens kept for meat production: Council Directive 2007/43/EC

Source: Council Directive 2007/43/EC of 28 June 2007 laying down minimum rules for the
protection of chickens kept for meat production, OJ L 182, 12.7.2007, p. 19, ELI
<http://data.europa.eu/eli/dir/2007/43/oj>, consolidated version of 14 December 2019
(`02007L0043-20191214`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: applies to chickens kept for meat production, except holdings with fewer than
  500 chickens, breeding stock, hatcheries, extensive indoor and free range, and organic.
* Art. 2: the daily mortality rate is the number of dead chickens divided by those present,
  multiplied by 100.
* Art. 3: 33 kg/m² at most; a derogation up to 39 kg/m² where Annex II is complied with;
  a further 3 kg/m² where the Annex V criteria are fulfilled.
* Art. 4(4): experience acquired before 30 June 2010 may be recognised as equivalent to
  the training.

Assumptions: densities in kg/m², mortality thresholds in per mille. Not modelled: Annexes I
to V in full, the inspections and the penalties, which keep the act partial.
-/

namespace EuLaw.Agriculture.BroilerWelfare

open EuLaw.Time

/-!
## Scope (Art. 1)
-/

/-- Holdings with fewer than 500 chickens are outside the Directive.
    -/
def covered (chickens : Nat) : Bool :=
  chickens ≥ 500

/-- At 500, covered. -/
theorem at_500 : covered 500 = true := by decide

/-- At 499, not. -/
theorem at_499 : covered 499 = false := by decide

/-- A larger holding stays covered. -/
theorem covered_mono {a b : Nat} (h : a ≤ b) (ha : covered a = true) : covered b = true := by
  unfold covered at *
  simp only [ge_iff_le, decide_eq_true_eq] at ha ⊢
  omega

/-!
## Stocking density (Art. 3)
-/

/-- The base maximum, 33 kg/m². -/
def baseMaxKgM2 : Nat := 33

/-- The derogation maximum, 39. -/
def derogationMaxKgM2 : Nat := 39

/-- The further increase, 3. -/
def extraKgM2 : Nat := 3

/-- The absolute maximum with the Annex V criteria, 42. -/
theorem absolute_max : derogationMaxKgM2 + extraKgM2 = 42 := by decide

/-- The derogation allows more than the base. -/
theorem derogation_higher : baseMaxKgM2 < derogationMaxKgM2 := by decide

/-- Whether a density is within a limit.
    -/
def withinLimit (densityKgM2 limitKgM2 : Nat) : Bool :=
  densityKgM2 ≤ limitKgM2

/-- 33 is within the base limit. -/
theorem at_33 : withinLimit 33 baseMaxKgM2 = true := by decide

/-- 34 is not. -/
theorem at_34 : withinLimit 34 baseMaxKgM2 = false := by decide

/-- 39 is within the derogation. -/
theorem at_39 : withinLimit 39 derogationMaxKgM2 = true := by decide

/-- 40 is not. -/
theorem at_40 : withinLimit 40 derogationMaxKgM2 = false := by decide

/-- A density allowed under the base is allowed under the derogation.
    -/
theorem base_implies_derogation {d : Nat} (h : withinLimit d baseMaxKgM2 = true) :
    withinLimit d derogationMaxKgM2 = true := by
  unfold withinLimit at *
  unfold baseMaxKgM2 derogationMaxKgM2 at *
  simp only [decide_eq_true_eq] at h ⊢
  omega

/-!
## Mortality (Art. 2)
-/

/-- Whether the mortality proportion of a house exceeds a threshold, compared without
    division: dead over present against the threshold in per mille.
    -/
def mortalityAbove (dead present thresholdPermille : Nat) : Bool :=
  decide (dead * 1000 > thresholdPermille * present)

/-- 100 dead of 1 000 is exactly 10 %, not above it. -/
theorem at_ten_percent : mortalityAbove 100 1000 100 = false := by decide

/-- One more is above. -/
theorem above_ten_percent : mortalityAbove 101 1000 100 = true := by decide

/-- With no dead chickens, never above. -/
theorem none_above (present threshold : Nat) : mortalityAbove 0 present threshold = false := by
  unfold mortalityAbove
  rw [Nat.zero_mul]
  exact decide_eq_false (Nat.not_lt_zero _)

/-!
## Training (Art. 4)
-/

/-- The date before which experience may be recognised, 30 June 2010. -/
def experienceCutoff : Date := ⟨2010, 6, 30⟩

/-- Experience acquired before that date may be recognised.
    -/
def mayRecognise (acquired : Date) : Bool :=
  decide (acquired.toDays < experienceCutoff.toDays)

/-- An experience of 1 January 2010 is recognised. -/
theorem recognise_2010 : mayRecognise ⟨2010, 1, 1⟩ = true := by decide

/-- One of 1 July 2010 is not.
    -/
theorem not_2010 : mayRecognise ⟨2010, 7, 1⟩ = false := by decide

end EuLaw.Agriculture.BroilerWelfare
