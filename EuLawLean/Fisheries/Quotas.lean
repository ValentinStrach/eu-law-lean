/-!
# Fishing opportunities and quota deductions

## Regulation (EU) No 1380/2013 (CFP), Arts. 16 and 17

Source: consolidated version 02013R1380-20230101, retrieved from CELLAR on 10 December 2026
(see `EuLaw.Fisheries.LandingObligation` for the amendment status).

* Art. 16(1): fishing opportunities allocated to Member States ensure relative stability of the
  fishing activities of each Member State for each stock or fishery. In practice the Council
  divides each TAC by fixed allocation keys (shares); the keys are an input here.
* Art. 16(6): each Member State decides how its fishing opportunities not subject to transferable
  fishing concessions are allocated to vessels flying its flag, and informs the Commission.
* Art. 16(8): Member States may, after notifying the Commission, exchange all or part of the
  fishing opportunities allocated to them.
* Art. 17: Member States use transparent and objective criteria, including environmental,
  social and economic ones (for example the impact of fishing on the environment, history of
  compliance, contribution to the local economy, historic catch levels), and endeavour to give
  incentives to vessels using selective gear or techniques with reduced environmental impact.

## Regulation (EC) No 1224/2009 (Control Regulation), Art. 105

Source: consolidated versions 02009R1224-20260110 and 02009R1224-20280110, retrieved from CELLAR
on 10 December 2026; Art. 105 is identical in both. Regulation (EU) 2023/2842 (point (81) of
Art. 1, applicable from 10 January 2026 under its Art. 7(2)) replaced the introductory part of
para. 2 (implementing acts, after consulting the Member State, deductions "in the following year
or years"), inserted paras. 2a and 3a (stocks shared under international agreements) and
replaced paras. 4 to 6. The table of multiplying factors dates from Regulation (EU) 2015/812 and
was not changed:

| Overfishing relative to permitted landings | Factor |
|---|---|
| up to 10 % | 1.0 |
| over 10 % up to 20 % | 1.2 |
| over 20 % up to 40 % | 1.4 |
| over 40 % up to 50 % | 1.8 |
| greater than 50 % | 2.0 |

There is no 5 % band and no 1.1 factor. Second subparagraph of para. 2: a deduction equal to the
overfishing times 1.00 applies in all cases of overfishing equal to or less than 100 tonnes.
Para. 3: in addition, provided overfishing exceeds 10 %, a factor of 1.5 applies if (a) the
Member State has repeatedly overfished over the previous 2 years and that overfishing was
subject to deductions, (b) STECF advice establishes that the overfishing is a serious threat to
the conservation of the stock, or (c) the stock is subject to a multiannual plan. Para. 3a: for
deductions under para. 2a, where an international agreement also sets a factor, the highest of
the two applies.

Arithmetic: quantities in kilograms. Factors are in tenths (1.2 is 12) and the deduction is
computed exactly in hundredths of a kilogram (overfishing times base factor times additional
factor), so no rounding occurs; `deductionKg` rounds up to the next kilogram.

Assumptions:
* The factor is applied to the whole overfished quantity according to the band it falls in (the
  practice of the Commission's deduction implementing regulations), not band by band.
* The 1.5 factor multiplies the table factor (giving 1.8, 2.1, 2.7 or 3.0).
* The 100-tonne rule of para. 2 ("in all cases") also excludes the para. 3 factor.
* "Permitted landings" are the adapted quota after exchanges, transfers and flexibilities
  (para. 6); they are an input.
-/

namespace EuLaw.Fisheries.Quotas

/-! ## Relative stability, Art. 16(1) -/

/-- Allocation of a TAC by allocation keys: share `k / denom` of `tac`, rounded down. -/
def allocate (tac denom : Nat) (keys : List Nat) : List Nat :=
  keys.map (fun k => tac * k / denom)

theorem div_add_div_le (x y d : Nat) : x / d + y / d ≤ (x + y) / d := by
  rcases Nat.eq_zero_or_pos d with h | h
  · subst h; simp
  · apply (Nat.le_div_iff_mul_le h).mpr
    rw [Nat.add_mul]
    exact Nat.add_le_add (Nat.div_mul_le_self x d) (Nat.div_mul_le_self y d)

theorem sum_allocate_le (tac denom : Nat) (keys : List Nat) :
    (allocate tac denom keys).sum ≤ tac * keys.sum / denom := by
  induction keys with
  | nil => simp [allocate]
  | cons k ks ih =>
    simp only [allocate, List.map_cons, List.sum_cons] at ih ⊢
    rw [Nat.mul_add]
    exact Nat.le_trans (Nat.add_le_add_left ih _) (div_add_div_le _ _ _)

/-- The national quotas never exceed the TAC when the keys add up to the whole. -/
theorem sum_allocate_le_tac (tac denom : Nat) (keys : List Nat) (hd : 0 < denom)
    (h : keys.sum = denom) : (allocate tac denom keys).sum ≤ tac := by
  have := sum_allocate_le tac denom keys
  rw [h] at this
  exact Nat.le_trans this (Nat.le_of_eq (Nat.mul_div_cancel tac hd))

/-- Relative stability: a higher TAC never lowers any Member State's quota. -/
theorem allocate_mono {t t' : Nat} (h : t ≤ t') (denom k : Nat) :
    t * k / denom ≤ t' * k / denom :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-! ## Art. 17: allocation criteria -/

/-- How a Member State allocates its fishing opportunities to its vessels. -/
structure AllocationMethod where
  transparent : Bool
  objective : Bool
  /-- Environmental, social or economic criteria are included. -/
  environmental : Bool
  social : Bool
  economic : Bool
  /-- Art. 16(6): the Commission has been informed of the method. -/
  commissionInformed : Bool
  deriving DecidableEq, Repr

/-- Arts. 16(6) and 17. -/
def AllocationMethod.lawful (m : AllocationMethod) : Bool :=
  m.transparent && m.objective && m.environmental && m.social && m.economic &&
    m.commissionInformed

/-! ## Exchanges, Art. 16(8) -/

/-- A Member State's quotas of two stocks, in kilograms. -/
structure Holding where
  stock1 : Nat
  stock2 : Nat
  deriving DecidableEq, Repr

/-- Art. 16(8): `a` gives `x` of stock 1 to `b`, `b` gives `y` of stock 2 to `a`. -/
def exchange (a b : Holding) (x y : Nat) : Holding × Holding :=
  (⟨a.stock1 - x, a.stock2 + y⟩, ⟨b.stock1 + x, b.stock2 - y⟩)

/-- The exchange is lawful if notified and if each party gives no more than it holds. -/
def exchangeLawful (a b : Holding) (x y : Nat) (notified : Bool) : Bool :=
  notified && decide (x ≤ a.stock1) && decide (y ≤ b.stock2)

/-- A lawful exchange preserves the total of each stock. -/
theorem exchange_preserves (a b : Holding) (x y : Nat) (n : Bool)
    (h : exchangeLawful a b x y n = true) :
    (exchange a b x y).1.stock1 + (exchange a b x y).2.stock1 = a.stock1 + b.stock1 ∧
      (exchange a b x y).1.stock2 + (exchange a b x y).2.stock2 = a.stock2 + b.stock2 := by
  simp only [exchangeLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [exchange]; omega

/-! ## Deductions for overfishing, Control Regulation Art. 105 -/

/-- 100 tonnes, in kilograms. -/
def hundredTonnes : Nat := 100000

/-- Art. 105(2): table factor in tenths, for overfishing `o` relative to permitted landings `p`
    (kilograms). -/
def baseFactor (o p : Nat) : Nat :=
  if o ≤ 100000 then 10
  else if o * 100 ≤ 10 * p then 10
  else if o * 100 ≤ 20 * p then 12
  else if o * 100 ≤ 40 * p then 14
  else if o * 100 ≤ 50 * p then 18
  else 20

/-- Art. 105(3)(a) to (c). -/
structure Aggravation where
  /-- (a) repeated overfishing over the previous 2 years, subject to deductions. -/
  repeated : Bool
  /-- (b) STECF: serious threat to the conservation of the stock. -/
  seriousThreat : Bool
  /-- (c) the stock is subject to a multiannual plan. -/
  multiannualPlan : Bool
  deriving DecidableEq, Repr

def Aggravation.any (g : Aggravation) : Bool := g.repeated || g.seriousThreat || g.multiannualPlan

/-- Art. 105(3): additional factor in tenths (15 for 1.5, 10 for none). -/
def additionalFactor (o p : Nat) (g : Aggravation) : Nat :=
  if 100000 < o ∧ 10 * p < o * 100 ∧ g.any = true then 15 else 10

/-- Overfishing: landings in excess of permitted landings. -/
def overfishing (permitted landed : Nat) : Nat := landed - permitted

/-- Art. 105(2) and (3): the deduction, exactly, in hundredths of a kilogram. -/
def deductionHundredths (o p : Nat) (g : Aggravation) : Nat :=
  o * baseFactor o p * additionalFactor o p g

/-- The deduction rounded up to whole kilograms. -/
def deductionKg (o p : Nat) (g : Aggravation) : Nat :=
  (deductionHundredths o p g + 99) / 100

/-- Art. 105(3a): with an international factor (in hundredths), the higher one applies. The
    Union factor is in hundredths (table factor times additional factor). -/
def combinedFactor (o p : Nat) (g : Aggravation) (international : Option Nat) : Nat :=
  match international with
  | none => baseFactor o p * additionalFactor o p g
  | some f => max (baseFactor o p * additionalFactor o p g) f

theorem baseFactor_ge (o p : Nat) : 10 ≤ baseFactor o p := by
  simp only [baseFactor]; repeat' split
  all_goals omega

theorem baseFactor_le (o p : Nat) : baseFactor o p ≤ 20 := by
  simp only [baseFactor]; repeat' split
  all_goals omega

theorem additionalFactor_ge (o p : Nat) (g : Aggravation) : 10 ≤ additionalFactor o p g := by
  simp only [additionalFactor]; split <;> omega

/-- The deduction is never less than the overfished quantity. -/
theorem overfishing_le_deduction (o p : Nat) (g : Aggravation) :
    o * 100 ≤ deductionHundredths o p g := by
  simp only [deductionHundredths, Nat.mul_assoc]
  apply Nat.mul_le_mul_left
  exact Nat.mul_le_mul (baseFactor_ge o p) (additionalFactor_ge o p g)

theorem overfishing_le_deductionKg (o p : Nat) (g : Aggravation) : o ≤ deductionKg o p g := by
  have := overfishing_le_deduction o p g
  simp only [deductionKg]
  apply (Nat.le_div_iff_mul_le (by decide)).mpr
  omega

/-- The deduction is at most three times the overfishing (2.0 times 1.5). -/
theorem deduction_le_three (o p : Nat) (g : Aggravation) :
    deductionHundredths o p g ≤ o * 300 := by
  simp only [deductionHundredths, Nat.mul_assoc]
  apply Nat.mul_le_mul_left
  have h1 := baseFactor_le o p
  have h2 : additionalFactor o p g ≤ 15 := by simp only [additionalFactor]; split <;> omega
  exact Nat.le_trans (Nat.mul_le_mul h1 h2) (by decide)

theorem baseFactor_mono {o o' : Nat} (p : Nat) (h : o ≤ o') : baseFactor o p ≤ baseFactor o' p := by
  simp only [baseFactor]; repeat' split
  all_goals omega

theorem additionalFactor_mono {o o' : Nat} (p : Nat) (g : Aggravation) (h : o ≤ o') :
    additionalFactor o p g ≤ additionalFactor o' p g := by
  simp only [additionalFactor]
  cases hg : g.any
  · simp
  · simp only [and_true]
    repeat' split
    all_goals omega

/-- The deduction is monotone in the overfished quantity. -/
theorem deduction_mono {o o' : Nat} (p : Nat) (g : Aggravation) (h : o ≤ o') :
    deductionHundredths o p g ≤ deductionHundredths o' p g := by
  simp only [deductionHundredths]
  exact Nat.mul_le_mul (Nat.mul_le_mul h (baseFactor_mono p h)) (additionalFactor_mono p g h)

/-- Overfishing of at most 100 tonnes: deduction equal to the overfishing. -/
theorem small_overfishing (o p : Nat) (g : Aggravation) (h : o ≤ 100000) :
    deductionHundredths o p g = o * 100 := by
  have h1 : baseFactor o p = 10 := by simp [baseFactor, h]
  have h2 : additionalFactor o p g = 10 := by simp only [additionalFactor]; split <;> omega
  simp only [deductionHundredths, h1, h2, Nat.mul_assoc]

/-! ### Table bands -/

theorem band_up_to_10 {o p : Nat} (h : o * 100 ≤ 10 * p) : baseFactor o p = 10 := by
  simp only [baseFactor]; repeat' split
  all_goals omega

theorem band_10_20 {o p : Nat} (ht : 100000 < o) (h1 : 10 * p < o * 100) (h2 : o * 100 ≤ 20 * p) :
    baseFactor o p = 12 := by
  simp only [baseFactor]; repeat' split
  all_goals omega

theorem band_20_40 {o p : Nat} (ht : 100000 < o) (h1 : 20 * p < o * 100) (h2 : o * 100 ≤ 40 * p) :
    baseFactor o p = 14 := by
  simp only [baseFactor]; repeat' split
  all_goals omega

theorem band_40_50 {o p : Nat} (ht : 100000 < o) (h1 : 40 * p < o * 100) (h2 : o * 100 ≤ 50 * p) :
    baseFactor o p = 18 := by
  simp only [baseFactor]; repeat' split
  all_goals omega

theorem band_over_50 {o p : Nat} (ht : 100000 < o) (h1 : 50 * p < o * 100) :
    baseFactor o p = 20 := by
  simp only [baseFactor]; repeat' split
  all_goals omega

/-- Art. 105(3): the 1.5 factor never applies to overfishing of 10 % or less. -/
theorem no_additional_up_to_10 {o p : Nat} (g : Aggravation) (h : o * 100 ≤ 10 * p) :
    additionalFactor o p g = 10 := by
  simp only [additionalFactor]; split <;> omega

/-- Art. 105(3a): the combined factor is at least the Union factor. -/
theorem combinedFactor_ge (o p : Nat) (g : Aggravation) (i : Option Nat) :
    baseFactor o p * additionalFactor o p g ≤ combinedFactor o p g i := by
  cases i
  · exact Nat.le_refl _
  · exact Nat.le_max_left _ _

end EuLaw.Fisheries.Quotas
