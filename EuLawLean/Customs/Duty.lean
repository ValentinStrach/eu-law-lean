/-!
# Customs duties of the Common Customs Tariff: ad valorem, specific, mixed

Source: Annex I to Council Regulation (EEC) No 2658/87, Part One, Section I.B (general rules
concerning duties) and Section II.D (standard rate of duty), as set out in Commission
Implementing Regulation (EU) 2026/2163 (CN 2027), text retrieved from CELLAR on
10 December 2026; Art. 56 of Regulation (EU) No 952/2013 (Union Customs Code).

* Section I.B.1: goods originating in GATT contracting parties or in countries with MFN clauses
  pay the conventional duties of column 3 of the schedule; unless the context requires otherwise
  they also apply to goods from any other third country. "When autonomous rates of duty are
  lower than the conventional rates of duty, the autonomous duties, shown by means of a
  footnote, are applicable."
* Section I.B.2: paragraph 1 does not apply where special autonomous duties are provided for
  goods originating in certain countries (for example the 50 % duties on certain goods from the
  Russian Federation and Belarus shown in footnotes) or where preferential duties apply under
  agreements. UCC Art. 56(3): preferential measures apply upon application by the declarant.
* Section I.B.4: duties expressed as percentages are ad valorem duties.
* Section I.B.7: in Chapter 22, "€/% vol/hl" is a specific duty for each percentage of alcohol
  per hectolitre (40 % vol at € 1/% vol/hl gives € 40/hl); a minimum "MIN" is compared with the
  duty so calculated and the higher is applied.
* Section I.B.8: a maximum "MAX" means that the duty calculated shall not exceed it.
* Section II.D: flat rate of 2,5 % ad valorem for goods in consignments sent by one private
  individual to another or in travellers' personal luggage, not of a commercial nature, of an
  intrinsic value not exceeding € 700 per consignment or per traveller; not for goods whose rate
  is "free", nor for Chapter 24 goods exceeding the limits of Art. 27 or 41 of Regulation (EC)
  No 1186/2009.

## Model and arithmetic

A duty is an ad valorem rate plus specific components, with an optional minimum and maximum
(each a specific amount), which covers expressions such as "10", "32 €/hl",
"0,9 €/% vol/hl + 6,4 €/hl", "1,3 €/% vol/hl MIN 7,2 €/hl" and
"11,2 MIN 22 € MAX 56 €/100 kg/net". Agricultural components (EA) and additional duties on
sugar or flour (AD S/Z, AD F/M) are not modelled.

Amounts are in euro cents; ad valorem rates in hundredths of a percent (3,8 % is 380); volumes in
centilitres; alcoholic strength in tenths of % vol; net mass in grams. Every component is first
expressed exactly as a multiple of 1/100 000 of a cent (`num`), MIN and MAX are applied to these
exact values, and the result is divided once, rounded down to the cent (`amount`). Rounding to
the cent is an assumption: the CN does not lay down a rounding rule.
-/

namespace EuLaw.Customs.Duty

/-- Units of specific duties. -/
inductive Unit where
  /-- € per hectolitre. -/
  | hl
  /-- € per % vol per hectolitre (Section I.B.7). -/
  | percentVolHl
  /-- € per 100 kg net. -/
  | kg100Net
  /-- € per item (the temporary EUR 3 duty of Regulation 2026/382). -/
  | item
  deriving DecidableEq, Repr

/-- A specific amount: euro cents per unit. -/
structure Specific where
  cents : Nat
  unit : Unit
  deriving DecidableEq, Repr

/-- A duty expression of the schedule. -/
structure Duty where
  /-- Ad valorem part, in hundredths of a percent. -/
  adValorem : Nat := 0
  /-- Specific parts, added to the ad valorem part. -/
  specific : List Specific := []
  /-- MIN (Section I.B.7). -/
  minimum : Option Specific := none
  /-- MAX (Section I.B.8). -/
  maximum : Option Specific := none
  deriving DecidableEq, Repr

/-- "Free". -/
def free : Duty := {}

/-- An ad valorem duty in hundredths of a percent. -/
def adv (bp : Nat) : Duty := { adValorem := bp }

/-- The facts of a consignment used to compute duties. -/
structure Quantity where
  /-- Customs value, in cents. -/
  value : Nat
  /-- Volume, in centilitres. -/
  cl : Nat := 0
  /-- Actual alcoholic strength by volume, in tenths of % vol. -/
  alcohol : Nat := 0
  /-- Net mass, in grams. -/
  grams : Nat := 0
  /-- Number of items. -/
  items : Nat := 0
  deriving Repr

/-- The common denominator: amounts are computed in 1/100 000 of a cent. -/
def denom : Nat := 100000

/-- A specific amount, exactly, in 1/100 000 of a cent: per hl is per 10 000 cl; per % vol per hl
    is per (10 tenths × 10 000 cl); per 100 kg is per 100 000 g. -/
def Specific.num (s : Specific) (q : Quantity) : Nat :=
  match s.unit with
  | .hl => s.cents * q.cl * 10
  | .percentVolHl => s.cents * q.alcohol * q.cl
  | .kg100Net => s.cents * q.grams
  | .item => s.cents * q.items * denom

/-- The ad valorem part, exactly: `value × bp / 10 000` cents. -/
def advNum (bp : Nat) (q : Quantity) : Nat := q.value * bp * 10

/-- The duty before MIN and MAX. -/
def Duty.baseNum (d : Duty) (q : Quantity) : Nat :=
  advNum d.adValorem q + (d.specific.map (·.num q)).foldr (· + ·) 0

/-- The duty after MIN (the higher of the two) and MAX (not exceeding it), exactly. -/
def Duty.num (d : Duty) (q : Quantity) : Nat :=
  let b := d.baseNum q
  let b := match d.minimum with | some m => max b (m.num q) | none => b
  match d.maximum with | some m => min b (m.num q) | none => b

/-- The duty in cents, rounded down. -/
def Duty.amount (d : Duty) (q : Quantity) : Nat := d.num q / denom

/-! ## Conventional, autonomous, preferential (Section I.B) -/

/-- A line of the schedule: conventional duty (column 3) and autonomous duty in a footnote. -/
structure Rates where
  conventional : Duty
  autonomous : Option Duty := none
  deriving Repr

/-- Section I.B.1: the conventional duty, or the autonomous duty where it is lower. -/
def Rates.ergaOmnesNum (r : Rates) (q : Quantity) : Nat :=
  match r.autonomous with
  | some a => min (a.num q) (r.conventional.num q)
  | none => r.conventional.num q

/-- Tariff treatment claimed or applicable for the origin of the goods. -/
inductive Treatment where
  /-- Section I.B.1: third-country (MFN) duty. -/
  | ergaOmnes
  /-- Section I.B.2, UCC Art. 56(3): preferential duty claimed by the declarant. -/
  | preferential (d : Duty)
  /-- Section I.B.2: special autonomous duty for goods of certain origins. -/
  | specialAutonomous (d : Duty)

/-- The duty, in cents, under a treatment. -/
def Rates.amount (r : Rates) (t : Treatment) (q : Quantity) : Nat :=
  match t with
  | .ergaOmnes => r.ergaOmnesNum q / denom
  | .preferential d => d.amount q
  | .specialAutonomous d => d.amount q

/-! ## Standard rate (Section II.D) -/

/-- Section II.D.1: the flat 2,5 % rate applies to a non-commercial consignment between private
    individuals or to travellers' luggage, of intrinsic value at most € 700, if the schedule rate
    of the goods is not "free" and no Chapter 24 limit is exceeded. -/
def standardRateApplies (nonCommercial : Bool) (intrinsicValue : Nat) (scheduleFree : Bool)
    (tobaccoOverLimit : Bool) : Bool :=
  nonCommercial && intrinsicValue ≤ 70000 && !scheduleFree && !tobaccoOverLimit

/-- Section II.D.1: 2,5 % ad valorem. -/
def standardRate : Duty := adv 250

/-! ## Theorems -/

/-- A purely ad valorem duty is the value times the rate, rounded down to the cent. -/
theorem amount_adv (bp : Nat) (q : Quantity) : (adv bp).amount q = q.value * bp / 10000 := by
  show (q.value * bp * 10 + 0) / 100000 = q.value * bp / 10000
  rw [Nat.add_zero, show (100000 : Nat) = 10000 * 10 by rfl]
  exact Nat.mul_div_mul_right (m := 10) _ _ (by decide)

/-- Ad valorem duty is monotone in the customs value. -/
theorem amount_adv_mono (bp : Nat) {q q' : Quantity} (h : q.value ≤ q'.value) :
    (adv bp).amount q ≤ (adv bp).amount q' := by
  rw [amount_adv, amount_adv]
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

theorem foldr_sum_congr (l : List Specific) (q q' : Quantity) (hcl : q.cl = q'.cl)
    (ha : q.alcohol = q'.alcohol) (hg : q.grams = q'.grams) (hi : q.items = q'.items) :
    (l.map (·.num q)).foldr (· + ·) 0 = (l.map (·.num q')).foldr (· + ·) 0 := by
  induction l with
  | nil => rfl
  | cons s t ih =>
    simp only [List.map_cons, List.foldr_cons, ih]
    congr 1
    simp only [Specific.num, hcl, ha, hg, hi]

/-- Any duty (ad valorem, specific, mixed, with MIN and MAX) is monotone in the customs value,
    the physical quantities being the same. -/
theorem amount_mono_value (d : Duty) {q q' : Quantity} (h : q.value ≤ q'.value)
    (hcl : q.cl = q'.cl) (ha : q.alcohol = q'.alcohol) (hg : q.grams = q'.grams)
    (hi : q.items = q'.items) : d.amount q ≤ d.amount q' := by
  have hs : ∀ s : Specific, s.num q = s.num q' := by
    intro s; simp only [Specific.num, hcl, ha, hg, hi]
  have hb : d.baseNum q ≤ d.baseNum q' := by
    unfold Duty.baseNum advNum
    rw [foldr_sum_congr d.specific q q' hcl ha hg hi]
    have := Nat.mul_le_mul_right 10 (Nat.mul_le_mul_right d.adValorem h)
    omega
  apply Nat.div_le_div_right
  unfold Duty.num
  cases hmin : d.minimum <;> cases hmax : d.maximum <;> simp only [hs] <;> omega

/-- Mixed duty bounds (Section I.B.7, I.B.8): if MIN does not exceed MAX, the duty lies between
    them. -/
theorem num_bounds (d : Duty) (q : Quantity) (lo hi : Specific) (hlo : d.minimum = some lo)
    (hhi : d.maximum = some hi) (hle : lo.num q ≤ hi.num q) :
    lo.num q ≤ d.num q ∧ d.num q ≤ hi.num q := by
  unfold Duty.num; simp only [hlo, hhi]; omega

/-- The same bounds on the amount in cents. -/
theorem amount_bounds (d : Duty) (q : Quantity) (lo hi : Specific) (hlo : d.minimum = some lo)
    (hhi : d.maximum = some hi) (hle : lo.num q ≤ hi.num q) :
    lo.num q / denom ≤ d.amount q ∧ d.amount q ≤ hi.num q / denom := by
  have := num_bounds d q lo hi hlo hhi hle
  exact ⟨Nat.div_le_div_right this.1, Nat.div_le_div_right this.2⟩

/-- MIN alone: the duty is never below the minimum. -/
theorem num_ge_min (d : Duty) (q : Quantity) (lo : Specific) (hlo : d.minimum = some lo)
    (hhi : d.maximum = none) : lo.num q ≤ d.num q := by
  unfold Duty.num; simp only [hlo, hhi]; omega

/-- Section I.B.1: the duty applied erga omnes never exceeds the conventional (WTO bound) duty,
    and equals the autonomous duty when that is lower. -/
theorem ergaOmnes_le_conventional (r : Rates) (q : Quantity) :
    r.ergaOmnesNum q ≤ r.conventional.num q := by
  unfold Rates.ergaOmnesNum; cases r.autonomous <;> simp only <;> omega

theorem ergaOmnes_autonomous (r : Rates) (q : Quantity) (a : Duty) (ha : r.autonomous = some a)
    (hlt : a.num q ≤ r.conventional.num q) : r.ergaOmnesNum q = a.num q := by
  unfold Rates.ergaOmnesNum; simp only [ha]; omega

/-- Section II.D: never above € 700 of intrinsic value. -/
theorem standardRate_value {nc : Bool} {v : Nat} {fr t : Bool}
    (h : standardRateApplies nc v fr t = true) : v ≤ 70000 := by
  unfold standardRateApplies at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.2

end EuLaw.Customs.Duty
