import EuLawLean.Banking.Prudential

/-!
# Capital buffers and restrictions on distributions: CRD 2013/36 as amended by CRD6

Source: Directive 2013/36/EU (CRD), consolidated version 02013L0036-20260711, retrieved from
CELLAR on 10 December 2026; last amended by Directive (EU) 2024/1619 (CRD6, transposition by
10 January 2026, national measures applying from 11 January 2026; the third-country branch
regime of Arts. 21c and 47 to 48p from 11 January 2027) and Directive (EU) 2024/2994. CRD6 did
not change the buffer rates or the MDA factors; it amended Art. 131(6)(c) (review of the O-SII
buffer when an O-SII becomes bound by the output floor), Art. 131(5a) and (15) and Art. 133
(procedures). CRR provisions are in `EuLaw.Banking.Prudential`.

## Provisions modelled (checked against the consolidated text)

* Art. 128(6): the combined buffer requirement (CBR) is the CET1 required for the capital
  conservation buffer extended by, as applicable, the institution-specific countercyclical
  buffer, the G-SII buffer, the O-SII buffer and the systemic risk buffer.
* Art. 128, last subparagraphs: CET1 maintained for the CBR may not be used for CRR
  Art. 92(1)(a) to (c), for the Pillar 2 requirement (Art. 104a) addressing risks other than
  excessive leverage, or for P2G; nor for another element of the CBR; nor for the risk-based
  TLAC/MREL requirements.
* Art. 129(1): capital conservation buffer 2.5 % of TREA (no longer a Member State option for
  small and medium-sized investment firms in CRD6's version: the text is 2.5 % for all
  institutions).
* Arts. 130, 136, 137, 140: countercyclical buffer rate between 0 % and 2.5 % in steps of
  0.25 points, above 2.5 % where justified (Art. 136(4)); the institution-specific rate is the
  average of the rates of the jurisdictions of its relevant credit exposures weighted by the own
  funds requirements for credit risk (Art. 140(1)); a rate above 2.5 % set by another Member
  State or a third country applies only if recognised by the home authority, otherwise 2.5 %
  applies (Art. 140(2)(b), (3)(a)).
* Art. 131(4), (9): G-SII buffer by sub-category; the lowest sub-category has 1 % and each next
  one at least 0.5 % more, linear except for sub-category five. The rates used in practice,
  following the BCBS framework, are 1 %, 1.5 %, 2 %, 2.5 % and 3.5 % (the brief's "1-3.5 %" is
  correct).
* Art. 131(5), (5a): O-SII buffer up to 3 %; higher only with Commission authorisation.
* Art. 131(14): if subject to both a G-SII and an O-SII buffer, the higher applies.
  Art. 131(15): the systemic risk buffer is cumulative with the G-SII or O-SII buffer; where the
  sum would exceed 5 %, the Art. 131(5a) authorisation procedure applies (not for a decrease or
  no change).
* Art. 133(9) to (12): combined systemic risk buffer rate up to 3 %: notification; above 3 %
  and up to 5 %: opinions of the Commission and the ESRB; above 5 %: Commission authorisation.
  A decrease or no change: notification only (Art. 133(9), last subparagraph).
* Art. 141: an institution meeting the CBR may not distribute below it (para. 1); one failing it
  computes the maximum distributable amount (MDA): distributable profits (para. 5, net of taxes)
  times a factor of 0, 0.2, 0.4 or 0.6 according to the quartile of the CBR in which its CET1
  not used for Art. 92(1)(a) to (c) and P2R lies, as a percentage of TREA (para. 6); quartile
  `n` runs from CBR × (n - 1) / 4 to CBR × n / 4 (the formula is an image in the OJ).
* Art. 141a: an institution fails the CBR when it does not have own funds in an amount and of
  the quality needed to meet at the same time the CBR and each of Art. 92(1)(a), (b), (c) plus
  P2R.
* Art. 104a(4): at least three quarters of the P2R in Tier 1, and at least three quarters of
  that in CET1 (so at least 56.25 % of the P2R in CET1 and 75 % in Tier 1).
* Art. 141b with CRR Art. 92(1a): leverage ratio buffer for G-SIIs and the L-MDA, same factors
  over the quartiles of the leverage ratio buffer; when both buffers fail, the higher (stricter)
  capital conservation requirement applies.

## Stacking

CET1 is used first for the Pillar 1 and P2R CET1 parts, then to fill any shortfall of
Additional Tier 1 against the Tier 1 requirement and of Tier 2 against the total capital
requirement (Art. 141a); only the rest counts for the CBR. This is the "stacking order" of the
EBA and ECB (P1, P2R, CBR; P2G sits on top and does not trigger MDA restrictions).

## Units, rounding and assumptions

Amounts are natural numbers (EUR million in the tests); rates in bp. Requirements are rounded up
to the unit (the P2R parts in sixteenths, exactly: `(16 * 450 + 9 * p2r) * trea / 160000`).
Quartile tests are exact by cross-multiplication. Assumptions:
* boundary: CET1 exactly at an upper quartile bound is in the next (higher) quartile; the text
  does not settle it;
* P2R is met with the minimum shares of Art. 104a(4) (56.25 % CET1, 75 % Tier 1);
* the systemic risk buffer rate is the effective rate on the whole TREA (exposure-weighted for
  sectoral SyRBs) and the CCyB exposure weights are given;
* the distributable profits of Art. 141(5) are an input (already net of distributions and
  taxes).
Not modelled: P2G, the MREL-based M-MDA (BRRD Art. 16a), the 12-month CCyB phase-in of
Art. 136(5), and the identification of G-SIIs and O-SIIs.
-/

namespace EuLaw.Banking.Buffers

open EuLaw.Banking.Prudential

/-! ## Buffer rates -/

/-- Art. 129(1): capital conservation buffer, 2.5 %. -/
def ccob : Nat := 250

/-- Art. 136(4): a countercyclical buffer rate is set in steps of 0.25 percentage points. -/
def ccybStep (rate : Nat) : Bool := rate % 25 = 0

/-- Art. 136(4): above 2.5 % only where justified (a flag). -/
def ccybRateLawful (rate : Nat) (justifiedAbove : Bool) : Bool :=
  ccybStep rate && (decide (rate ≤ 250) || justifiedAbove)

/-- Relevant credit exposures in one jurisdiction (Art. 140). -/
structure CcybExposure where
  /-- The countercyclical buffer rate set for the jurisdiction, bp. -/
  rate : Nat
  /-- Own funds requirements for credit risk on the relevant credit exposures there. -/
  weight : Nat
  /-- The rate is set by the home Member State's designated authority (Art. 140(2)(a)). -/
  domestic : Bool := false
  /-- The home authority recognised a rate above 2.5 % (Art. 137). -/
  recognised : Bool := false
  deriving Repr

/-- Art. 140(2), (3): the rate applied for the jurisdiction. -/
def CcybExposure.applicable (e : CcybExposure) : Nat :=
  if 250 < e.rate && !e.domestic && !e.recognised then 250 else e.rate

/-- A foreign rate above 2.5 % that the home authority has not recognised counts as 2.5 %. -/
theorem applicable_capped (e : CcybExposure) (hd : e.domestic = false)
    (hr : e.recognised = false) : e.applicable ≤ 250 := by
  unfold CcybExposure.applicable
  by_cases h : 250 < e.rate <;> simp [h, hd, hr] <;> omega

/-- Sum of weights. -/
def totalWeight (es : List CcybExposure) : Nat := (es.map (·.weight)).sum

/-- Sum of weighted rates. -/
def weightedSum (es : List CcybExposure) : Nat := (es.map fun e => e.applicable * e.weight).sum

/-- Art. 140(1): the institution-specific countercyclical buffer rate, bp, rounded up. -/
def ccybRate (es : List CcybExposure) : Nat :=
  let w := totalWeight es
  if w = 0 then 0 else (weightedSum es + w - 1) / w

/-- The weighted sum is bounded by the highest rate times the total weight. -/
theorem weightedSum_le (es : List CcybExposure) (m : Nat) (h : ∀ e ∈ es, e.applicable ≤ m) :
    weightedSum es ≤ m * totalWeight es := by
  induction es with
  | nil => simp [weightedSum, totalWeight]
  | cons e es ih =>
    simp only [weightedSum, totalWeight, List.map_cons, List.sum_cons] at *
    have h1 : e.applicable * e.weight ≤ m * e.weight :=
      Nat.mul_le_mul_right _ (h e (List.mem_cons_self ..))
    have h2 := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    rw [Nat.mul_add]; omega

/-- The institution-specific rate never exceeds the highest applicable jurisdiction rate. -/
theorem ccybRate_le (es : List CcybExposure) (m : Nat) (h : ∀ e ∈ es, e.applicable ≤ m) :
    ccybRate es ≤ m := by
  unfold ccybRate
  simp only
  split
  · omega
  · have hs := weightedSum_le es m h
    have hw : 0 < totalWeight es := by omega
    have : (weightedSum es + totalWeight es - 1) / totalWeight es < m + 1 := by
      rw [Nat.div_lt_iff_lt_mul hw, Nat.add_mul]; omega
    omega

/-- Without recognition of foreign rates above 2.5 %, a bank with only foreign exposures has an
    institution-specific rate of at most 2.5 %. -/
theorem ccybRate_le_250_foreign (es : List CcybExposure)
    (h : ∀ e ∈ es, e.domestic = false ∧ e.recognised = false) : ccybRate es ≤ 250 :=
  ccybRate_le es 250 fun e he => applicable_capped e (h e he).1 (h e he).2

/-- G-SII sub-categories, Art. 131(9). -/
inductive GsiiBucket where
  | b1 | b2 | b3 | b4 | b5
  deriving Repr, DecidableEq

/-- G-SII buffer rates, bp. -/
def GsiiBucket.rate : GsiiBucket → Nat
  | .b1 => 100 | .b2 => 150 | .b3 => 200 | .b4 => 250 | .b5 => 350

/-- Art. 131(9): 1 % in the lowest sub-category and gradients of at least 0.5 %. -/
theorem gsii_rates_gradient :
    GsiiBucket.b1.rate = 100 ∧ GsiiBucket.b1.rate + 50 ≤ GsiiBucket.b2.rate ∧
    GsiiBucket.b2.rate + 50 ≤ GsiiBucket.b3.rate ∧ GsiiBucket.b3.rate + 50 ≤ GsiiBucket.b4.rate ∧
    GsiiBucket.b4.rate + 50 ≤ GsiiBucket.b5.rate := by decide

/-- Systemic buffers of an institution. -/
structure Systemic where
  gsii : Option GsiiBucket := none
  /-- O-SII buffer rate, bp. -/
  osii : Nat := 0
  /-- Effective systemic risk buffer rate, bp. -/
  syrb : Nat := 0
  deriving Repr

/-- The G-SII buffer rate (0 for a non-G-SII). -/
def Systemic.gsiiRate (s : Systemic) : Nat := match s.gsii with
  | none => 0
  | some b => b.rate

/-- Art. 131(14) and (15): the higher of the G-SII and O-SII buffers, plus the systemic risk
    buffer. -/
def Systemic.rate (s : Systemic) : Nat := max s.gsiiRate s.osii + s.syrb

/-- The G-SII and O-SII buffers do not add up: the systemic part is below their sum. -/
theorem systemic_le_sum (s : Systemic) : s.rate ≤ s.gsiiRate + s.osii + s.syrb := by
  unfold Systemic.rate; omega

/-- All buffer rates of an institution. -/
structure BufferRates where
  /-- Institution-specific countercyclical buffer rate (for example `ccybRate es`). -/
  ccyb : Nat := 0
  systemic : Systemic := {}
  deriving Repr

/-- Art. 128(6): the combined buffer requirement rate, bp. -/
def BufferRates.cbr (b : BufferRates) : Nat := ccob + b.ccyb + b.systemic.rate

/-- The CBR always includes the 2.5 % capital conservation buffer. -/
theorem cbr_ge_ccob (b : BufferRates) : 250 ≤ b.cbr := by unfold BufferRates.cbr ccob; omega

/-! ## Procedures for setting buffers -/

/-- The procedure an authority follows. -/
inductive Procedure where
  | notification
  | opinions
  | authorisation
  deriving Repr, DecidableEq

/-- Art. 131(5), (5a): O-SII buffer up to 3 % by notification, above with authorisation. -/
def osiiProcedure (rate : Nat) : Procedure :=
  if rate ≤ 300 then .notification else .authorisation

/-- Art. 133(9) to (12): the procedure for a combined systemic risk buffer rate; `increase` is
    false for a decrease or no change. -/
def syrbProcedure (combined : Nat) (increase : Bool := true) : Procedure :=
  if !increase || combined ≤ 300 then .notification
  else if combined ≤ 500 then .opinions else .authorisation

/-- Art. 131(15): authorisation when the systemic risk buffer plus the O-SII or G-SII buffer
    exceeds 5 % (unless a decrease or no change). -/
def cumulativeNeedsAuthorisation (s : Systemic) (increase : Bool := true) : Bool :=
  increase && decide (500 < s.syrb + max s.gsiiRate s.osii)

/-! ## Stacking and the maximum distributable amount, Arts. 104a, 128, 141 and 141a -/

/-- A bank's capital position. -/
structure Bank where
  capital : Capital
  /-- TREA, CRR Art. 92(3). -/
  trea : Nat
  /-- Pillar 2 requirement (risks other than excessive leverage), bp. -/
  p2r : Nat := 0
  buffers : BufferRates := {}
  deriving Repr

/-- CET1 needed for 4.5 % plus 56.25 % of P2R (Art. 104a(4)), rounded up. -/
def Bank.cet1Req (b : Bank) : Nat := ((16 * 450 + 9 * b.p2r) * b.trea + 159999) / 160000
/-- Tier 1 needed for 6 % plus 75 % of P2R, rounded up. -/
def Bank.t1Req (b : Bank) : Nat := ((4 * 600 + 3 * b.p2r) * b.trea + 39999) / 40000
/-- Own funds needed for 8 % plus P2R, rounded up. -/
def Bank.totalReq (b : Bank) : Nat := bpUp (800 + b.p2r) b.trea

/-- CET1 used for Pillar 1 and P2R, including CET1 filling AT1 and Tier 2 shortfalls
    (Art. 141a). -/
def Bank.cet1Used (b : Bank) : Nat :=
  max b.cet1Req (max (b.t1Req - b.capital.at1) (b.totalReq - b.capital.at1 - b.capital.t2))

/-- CET1 not used for Pillar 1 and P2R (Art. 141(6)). -/
def Bank.excess (b : Bank) : Nat := b.capital.cet1 - b.cet1Used

/-- The CBR amount, rounded up. -/
def Bank.cbrAmount (b : Bank) : Nat := bpUp b.buffers.cbr b.trea

/-- Art. 141a: the CBR is met only with CET1 on top of the CET1 used for Pillar 1 and P2R. -/
def Bank.cbrMet (b : Bank) : Bool := decide (b.cet1Used + b.cbrAmount ≤ b.capital.cet1)

/-- The distribution level: 4 if the CBR is met, otherwise the number of the quartile minus one
    (0 to 3), from a scaled excess `x` and scaled CBR `k`: the excess is in quartile `n + 1` when
    `n * k ≤ x`. -/
def levelOf (met : Bool) (x k : Nat) : Nat :=
  if met then 4
  else (if k ≤ x then 1 else 0) + (if 2 * k ≤ x then 1 else 0) + (if 3 * k ≤ x then 1 else 0)

/-- The level is at most 4. -/
theorem levelOf_le (m : Bool) (x k : Nat) : levelOf m x k ≤ 4 := by
  unfold levelOf; (repeat' split) <;> omega

/-- When the CBR is not met, the level is at most 3 (factor at most 0.6). -/
theorem levelOf_lt (x k : Nat) : levelOf false x k < 4 := by
  simp only [levelOf, Bool.false_eq_true, ite_false]; (repeat' split) <;> omega

/-- The level is monotone: more excess, a lower CBR, and meeting the CBR never lower it. -/
theorem levelOf_mono {m₁ m₂ : Bool} {x₁ x₂ k₁ k₂ : Nat} (hx : x₁ ≤ x₂) (hk : k₂ ≤ k₁)
    (hm : m₁ = true → m₂ = true) : levelOf m₁ x₁ k₁ ≤ levelOf m₂ x₂ k₂ := by
  unfold levelOf
  cases m₁ <;> cases m₂ <;> simp at hm ⊢ <;> (repeat' split) <;> omega

/-- The distribution level of a bank under Art. 141(6): `40000 * excess` against `n * CBR * TREA`
    (excess / TREA ≥ CBR × n / 4, with the CBR in bp). -/
def Bank.level (b : Bank) : Nat := levelOf b.cbrMet (40000 * b.excess) (b.buffers.cbr * b.trea)

/-- Art. 141(2): restrictions apply when the CBR is not met. -/
def Bank.restricted (b : Bank) : Bool := !b.cbrMet

/-- Art. 141(6): the factor in percent (0, 20, 40, 60); 100 when not restricted. -/
def Bank.mdaFactor (b : Bank) : Nat := if b.cbrMet then 100 else 20 * b.level

/-- Art. 141(4): the MDA for given distributable profits (Art. 141(5)), rounded down. -/
def Bank.mda (b : Bank) (profits : Nat) : Nat := b.mdaFactor * profits / 100

/-- Art. 141(1): when the CBR is met, distributions may not bring CET1 below the CBR. -/
def Bank.headroom (b : Bank) : Nat := b.capital.cet1 - (b.cet1Used + b.cbrAmount)

/-- When restricted, the factor is at most 0.6: no more than 60 % of profits may go out. -/
theorem mdaFactor_le_60 (b : Bank) (h : b.restricted = true) : b.mdaFactor ≤ 60 := by
  have := levelOf_lt (40000 * b.excess) (b.buffers.cbr * b.trea)
  unfold Bank.restricted at h
  simp at h
  unfold Bank.mdaFactor Bank.level; simp [h] at *; omega

/-- Buffer stacking: meeting the CBR requires CET1 for the CET1 parts of Pillar 1 and P2R and,
    on top of it, the whole CBR. CET1 counted for Pillar 1 or P2R does not count for buffers. -/
theorem cbrMet_stacking (b : Bank) (h : b.cbrMet = true) :
    b.cet1Req + b.cbrAmount ≤ b.capital.cet1 := by
  have := of_decide_eq_true h; unfold Bank.cet1Used at this; omega

/-- A shortfall of Additional Tier 1 is filled with CET1, which then cannot count for buffers. -/
theorem cbrMet_at1_shortfall (b : Bank) (h : b.cbrMet = true) :
    b.t1Req + b.cbrAmount ≤ b.capital.cet1 + b.capital.at1 := by
  have := of_decide_eq_true h; unfold Bank.cet1Used at this; omega

/-- With no CBR met, the level is the quartile computed from the excess. -/
theorem level_restricted (b : Bank) (h : b.cbrMet = false) : b.level < 4 := by
  unfold Bank.level; rw [h]; exact levelOf_lt _ _

/-- Monotonicity in CET1: more CET1 (other things equal) never lowers the MDA factor. -/
theorem level_mono_cet1 (b : Bank) (c : Nat) (h : b.capital.cet1 ≤ c) :
    b.level ≤ ({ b with capital := { b.capital with cet1 := c } } : Bank).level := by
  have hu : ({ b with capital := { b.capital with cet1 := c } } : Bank).cet1Used = b.cet1Used :=
    rfl
  have ha : ({ b with capital := { b.capital with cet1 := c } } : Bank).cbrAmount = b.cbrAmount :=
    rfl
  unfold Bank.level Bank.cbrMet Bank.excess
  rw [hu, ha]
  apply levelOf_mono
  · show 40000 * (b.capital.cet1 - b.cet1Used) ≤ 40000 * (c - b.cet1Used); omega
  · exact Nat.le_refl _
  · intro hm; apply decide_eq_true; have := of_decide_eq_true hm
    show _ ≤ c; omega

/-- The factor in terms of the level. -/
theorem mdaFactor_of_level (b : Bank) : b.mdaFactor = if b.level = 4 then 100 else 20 * b.level := by
  unfold Bank.mdaFactor
  cases hm : b.cbrMet
  · have := level_restricted b hm; simp; omega
  · simp [Bank.level, hm, levelOf]

/-- The MDA factor is monotone in CET1. -/
theorem mdaFactor_mono_cet1 (b : Bank) (c : Nat) (h : b.capital.cet1 ≤ c) :
    b.mdaFactor ≤ ({ b with capital := { b.capital with cet1 := c } } : Bank).mdaFactor := by
  have hl := level_mono_cet1 b c h
  have h4 := levelOf_le b.cbrMet (40000 * b.excess) (b.buffers.cbr * b.trea)
  have h4' := levelOf_le ({ b with capital := { b.capital with cet1 := c } } : Bank).cbrMet
    (40000 * ({ b with capital := { b.capital with cet1 := c } } : Bank).excess)
    (b.buffers.cbr * b.trea)
  rw [mdaFactor_of_level, mdaFactor_of_level]
  unfold Bank.level at *
  split <;> split <;> omega

/-- `bpUp`-style rounding is monotone in the rate. -/
theorem ceilDiv_mono {a₁ a₂ : Nat} (t c d : Nat) (h : a₁ ≤ a₂) :
    (a₁ * t + c) / d ≤ (a₂ * t + c) / d :=
  Nat.div_le_div_right (Nat.add_le_add_right (Nat.mul_le_mul_right _ h) _)

/-- A higher Pillar 2 requirement never raises the MDA level: P2R eats into the CET1 available
    for the buffers. -/
theorem level_antitone_p2r (b : Bank) (p : Nat) (h : b.p2r ≤ p) :
    ({ b with p2r := p } : Bank).level ≤ b.level := by
  have h1 := ceilDiv_mono b.trea 159999 160000 (show 16 * 450 + 9 * b.p2r ≤ 16 * 450 + 9 * p by omega)
  have h2 := ceilDiv_mono b.trea 39999 40000 (show 4 * 600 + 3 * b.p2r ≤ 4 * 600 + 3 * p by omega)
  have h3 := ceilDiv_mono b.trea 9999 10000 (show 800 + b.p2r ≤ 800 + p by omega)
  unfold Bank.level Bank.cbrMet Bank.excess
  apply levelOf_mono
  · simp only [Bank.cet1Used, Bank.cet1Req, Bank.t1Req, Bank.totalReq, bpUp] at *; omega
  · exact Nat.le_refl _
  · simp only [Bank.cet1Used, Bank.cet1Req, Bank.t1Req, Bank.totalReq, bpUp, Bank.cbrAmount,
      ] at *
    intro hm; apply decide_eq_true; have := of_decide_eq_true hm; omega

/-- A higher combined buffer requirement (for example a countercyclical buffer increase) never
    raises the MDA level. -/
theorem level_antitone_cbr (b : Bank) (bs : BufferRates) (h : b.buffers.cbr ≤ bs.cbr) :
    ({ b with buffers := bs } : Bank).level ≤ b.level := by
  have hk : b.buffers.cbr * b.trea ≤ bs.cbr * b.trea := Nat.mul_le_mul_right _ h
  have ha := ceilDiv_mono b.trea 9999 10000 h
  unfold Bank.level Bank.cbrMet Bank.excess
  apply levelOf_mono
  · simp only [Bank.cet1Used, Bank.cet1Req, Bank.t1Req, Bank.totalReq] at *; omega
  · exact hk
  · simp only [Bank.cet1Used, Bank.cet1Req, Bank.t1Req, Bank.totalReq, Bank.cbrAmount, bpUp,
      ] at *
    intro hm; apply decide_eq_true; have := of_decide_eq_true hm; omega

/-- In the first quartile the factor is 0: no distribution at all. -/
theorem mda_zero_first_quartile (b : Bank) (profits : Nat) (h : b.cbrMet = false)
    (hq : 40000 * b.excess < b.buffers.cbr * b.trea) : b.mda profits = 0 := by
  have : b.level = 0 := by
    unfold Bank.level levelOf; rw [h]; simp; omega
  simp [Bank.mda, Bank.mdaFactor, h, this]

/-! ## Leverage ratio buffer and the L-MDA, CRR Art. 92(1a) and CRD Art. 141b -/

/-- The L-MDA level: Tier 1 above the leverage requirement against quartiles of the leverage
    ratio buffer (`gsiiRate / 2` bp of TEM; so `80000 * excess` against `n * gsiiRate * TEM`). -/
def leverageLevel (l : Leverage) (tier1 : Nat) : Nat :=
  levelOf (l.bufferMet tier1) (80000 * l.excess tier1) (l.gsiiRate * l.tem)

/-- CRR Art. 92(1a), last subparagraph: when a G-SII fails both buffers, the higher capital
    conservation requirement applies (the lower level). -/
def combinedLevel (b : Bank) (l : Leverage) : Nat := min b.level (leverageLevel l b.capital.tier1)

/-- The combined level is never above either level. -/
theorem combinedLevel_le (b : Bank) (l : Leverage) :
    combinedLevel b l ≤ b.level ∧ combinedLevel b l ≤ leverageLevel l b.capital.tier1 := by
  unfold combinedLevel; omega

/-- The L-MDA level is monotone in Tier 1. -/
theorem leverageLevel_mono (l : Leverage) {t₁ t₂ : Nat} (h : t₁ ≤ t₂) :
    leverageLevel l t₁ ≤ leverageLevel l t₂ := by
  unfold leverageLevel Leverage.bufferMet Leverage.excess
  apply levelOf_mono
  · omega
  · exact Nat.le_refl _
  · intro hm; apply decide_eq_true; have := of_decide_eq_true hm; omega

end EuLaw.Banking.Buffers
