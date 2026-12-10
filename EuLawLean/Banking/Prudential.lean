import EuLawLean.Time.Calendar

/-!
# Prudential requirements: CRR 575/2013 as amended by CRR3 (Regulation 2024/1623)

Source: Regulation (EU) No 575/2013 (CRR), consolidated versions 02013R0575-20260626 and
02013R0575-20270101, retrieved from CELLAR on 10 December 2026. The last amendments are
Regulation (EU) 2024/1623 (CRR3, OJ L 19.6.2024), Regulation (EU) 2024/2987, Regulation (EU)
2025/1215, Commission Delegated Regulations (EU) 2024/2795 and 2025/1496 (postponing the market
risk framework) and Commission Delegated Regulation (EU) 2026/1221 of 4 June 2026 (temporary
adjustments to the market risk framework).

## Status on 10 December 2026

* CRR3 applies from 1 January 2025 (Art. 3 of Regulation 2024/1623; some provisions applied
  from 9 July 2024).
* Market risk (FRTB, Part Three Title IV as amended by CRR3): postponed to 1 January 2026 by
  Delegated Regulation 2024/2795 and to 1 January 2027 by Delegated Regulation 2025/1496 (OJ
  19.9.2025), the last postponement the Art. 461a empowerment allows. Delegated Regulation
  2026/1221 (consolidated in 02013R0575-20270101) does not postpone again: it applies temporary
  adjustments, including a multiplier offsetting capital impacts, for three years from
  1 January 2027. Until then the market risk rules as in force on 8 July 2024 apply.
* Pending: Commission Communication on the competitiveness of the banking sector, COM(2026) 615
  of 17 July 2026 (diagnostic; a legislative package, including a separate regime for smaller
  banks, is announced for 2027). Not modelled.

## Provisions modelled (checked against the consolidated text)

* Art. 92(1): CET1 ratio 4.5 %, Tier 1 ratio 6 %, total capital ratio 8 %, leverage ratio 3 %.
* Art. 92(1a): a G-SII keeps a leverage ratio buffer equal to its total exposure measure times
  50 % of its G-SII buffer rate (CRD Art. 131), met with Tier 1 capital only; the Tier 1 used for
  it does not count toward other leverage-based requirements.
* Art. 92(3): TREA = max{U-TREA; x · S-TREA} with x = 72.5 % (output floor).
* Art. 465(1): institutions may apply x = 50 % (2025), 55 % (2026), 60 % (2027), 65 % (2028),
  70 % (2029). Art. 465(2): until 31 December 2029 institutions may compute
  TREA = max{U-TREA; min{x · S-TREA; 125 % · U-TREA}} (the formula is an image in the OJ; the
  125 % cap is confirmed by the supervisory literature, e.g. CSSF/ABBL CRR3 material).
  The brief's figures are correct.
* Art. 392: a large exposure is one equal to or above 10 % of Tier 1 capital.
* Art. 395(1): limit 25 % of Tier 1; for exposures to institutions or investment firms, 25 % or
  EUR 150 million, whichever is higher, provided the exposures to non-institution connected
  clients stay within 25 %; where EUR 150 million is higher than 25 %, an institution-set
  reasonable limit applies that does not exceed 100 % of Tier 1. A G-SII's exposure to another
  G-SII or non-EU G-SII: 15 % of Tier 1.
* Art. 412(1) and Delegated Regulation (EU) 2015/61 (LCR, as amended by Delegated Regulation
  2018/1620): Art. 4(1) LCR = liquidity buffer / net liquidity outflows over 30 calendar days,
  at least 100 %; Art. 33(1) inflows capped at 75 % of outflows (the exemptions of
  Art. 33(2) to (6) are not modelled); Art. 17(1) and Annex I: at least 60 % Level 1 and 30 %
  Level 1 other than extremely high quality covered bonds, at most 15 % Level 2B, at most 40 %
  Level 2, enforced by the Annex I cap formulas (b'', c'', d'').
* Art. 428b(2): NSFR (available stable funding / required stable funding) at least 100 %.

## Units and rounding

Amounts are natural numbers (EUR million in the tests); rates in basis points (1 % = 100 bp).
Ratio tests are exact, by cross-multiplication (`rate * base ≤ 10000 * capital`). The floored
amount `x · S-TREA` and the 125 % cap are rounded up to the unit (prudent: never below the exact
value). LCR amounts are scaled by 3060 so that the Annex I fractions 70/30, 40/60 and 15/85 are
exact (the divisions in `Liquidity.l2a` and `Liquidity.l2b` divide exactly).

## Assumptions

* The transitional factors and the 125 % cap are options ("may apply"); the institution is
  assumed to use the factor of Art. 465(1) and states whether it uses the cap.
* U-TREA and S-TREA, the total exposure measure, liquidity amounts after haircuts and run-off
  rates, and ASF/RSF are inputs.
* Not modelled: the computation of risk-weighted exposure amounts, Art. 465(3) to (5) (unrated
  corporates, mortgages), Art. 92(3) second subparagraph (Member State waiver for subsidiaries),
  the unwinding of secured transactions in Annex I of Delegated Regulation 2015/61 (adjusted
  amounts are inputs), and large exposure exemptions (Arts. 400 and 401).
-/

namespace EuLaw.Banking.Prudential

open EuLaw.Time

/-! ## Dates -/

/-- Regulation 2024/1623, Art. 3: CRR3 applies from 1 January 2025. -/
def crr3Application : Date := ⟨2025, 1, 1⟩
/-- Delegated Regulation 2025/1496: the CRR3 market risk framework applies from
    1 January 2027. -/
def frtbApplication : Date := ⟨2027, 1, 1⟩
/-- Delegated Regulation 2026/1221: temporary adjustments apply from 1 January 2027 for three
    years, until 31 December 2029. -/
def frtbAdjustmentEnd : Date := ⟨2029, 12, 31⟩
/-- Art. 465(2): the 125 % cap is available until 31 December 2029. -/
def floorCapEnd : Date := ⟨2029, 12, 31⟩

/-- Whether the CRR3 market risk framework (FRTB) applies on a date. -/
def frtbApplies (d : Date) : Bool := decide (frtbApplication ≤ d)

/-- Whether the temporary FRTB adjustments of Delegated Regulation 2026/1221 apply on a date. -/
def frtbAdjustmentApplies (d : Date) : Bool :=
  decide (frtbApplication ≤ d) && decide (d ≤ frtbAdjustmentEnd)

/-! ## Rates (basis points) -/

/-- Art. 92(1)(a): CET1 ratio 4.5 %. -/
def cet1Min : Nat := 450
/-- Art. 92(1)(b): Tier 1 ratio 6 %. -/
def t1Min : Nat := 600
/-- Art. 92(1)(c): total capital ratio 8 %. -/
def totalMin : Nat := 800
/-- Art. 92(1)(d): leverage ratio 3 %. -/
def leverageMin : Nat := 300

/-- `rate` bp of `x`, rounded up. -/
def bpUp (rate x : Nat) : Nat := (rate * x + 9999) / 10000

theorem bpUp_spec (rate x : Nat) : rate * x ≤ 10000 * bpUp rate x := by unfold bpUp; omega

/-- `capital` is at least `rate` bp of `base` (exact). -/
def meetsRatio (capital rate base : Nat) : Bool := decide (rate * base ≤ 10000 * capital)

/-! ## Output floor, Arts. 92(3) and 465 -/

/-- The factor x of the output floor in bp, for a calendar year (Art. 465(1) during the phase-in,
    Art. 92(3) from 2030). Before 2025 there is no output floor (factor 0). -/
def floorFactor (year : Nat) : Nat :=
  if year < 2025 then 0
  else if year = 2025 then 5000
  else if year = 2026 then 5500
  else if year = 2027 then 6000
  else if year = 2028 then 6500
  else if year = 2029 then 7000
  else 7250

/-- The output floor factor never decreases over the phase-in: a later year never has a lower
    factor. -/
theorem floorFactor_mono {y₁ y₂ : Nat} (h : y₁ ≤ y₂) : floorFactor y₁ ≤ floorFactor y₂ := by
  unfold floorFactor; (repeat' split) <;> omega

/-- From 2030 the factor is the full 72.5 % of Art. 92(3). -/
theorem floorFactor_full {y : Nat} (h : 2030 ≤ y) : floorFactor y = 7250 := by
  unfold floorFactor; (repeat' split) <;> omega

/-- The factor never exceeds 72.5 %. -/
theorem floorFactor_le (y : Nat) : floorFactor y ≤ 7250 := by
  unfold floorFactor; (repeat' split) <;> omega

/-- Inputs of the TREA computation. -/
structure RiskExposure where
  /-- Un-floored TREA, Art. 92(4) (internal models where permitted). -/
  unfloored : Nat
  /-- Standardised TREA, Art. 92(5). -/
  standardised : Nat
  /-- The institution elects the Art. 465(2) transitional cap (125 % of U-TREA). -/
  capElected : Bool := false
  deriving Repr

/-- `x · S-TREA` for a year, rounded up. -/
def RiskExposure.floorAmount (r : RiskExposure) (year : Nat) : Nat :=
  bpUp (floorFactor year) r.standardised

/-- Art. 465(2): 125 % of U-TREA, rounded up. -/
def RiskExposure.capAmount (r : RiskExposure) : Nat := (125 * r.unfloored + 99) / 100

/-- Whether the Art. 465(2) cap applies in a year (elected and the year is at most 2029). -/
def RiskExposure.capApplies (r : RiskExposure) (year : Nat) : Bool := r.capElected && year ≤ 2029

/-- The total risk exposure amount, Art. 92(3) with Art. 465(1) and (2). -/
def RiskExposure.trea (r : RiskExposure) (year : Nat) : Nat :=
  if r.capApplies year then max r.unfloored (min (r.floorAmount year) r.capAmount)
  else max r.unfloored (r.floorAmount year)

/-- Whether the output floor binds (TREA above U-TREA). -/
def RiskExposure.floorBinds (r : RiskExposure) (year : Nat) : Bool := r.unfloored < r.trea year

/-- TREA is never below the un-floored amount: the floor only adds. -/
theorem trea_ge_unfloored (r : RiskExposure) (y : Nat) : r.unfloored ≤ r.trea y := by
  unfold RiskExposure.trea; split <;> omega

/-- Without the transitional cap, TREA is at least x · S-TREA (exactly, not only after
    rounding). -/
theorem trea_ge_floor (r : RiskExposure) (y : Nat) (h : r.capApplies y = false) :
    floorFactor y * r.standardised ≤ 10000 * r.trea y := by
  have := bpUp_spec (floorFactor y) r.standardised
  unfold RiskExposure.trea RiskExposure.floorAmount; simp [h]; omega

/-- From 2030, TREA is at least 72.5 % of S-TREA whatever the institution elected. -/
theorem trea_full_floor (r : RiskExposure) (y : Nat) (h : 2030 ≤ y) :
    7250 * r.standardised ≤ 10000 * r.trea y := by
  have hc : r.capApplies y = false := by
    unfold RiskExposure.capApplies; cases r.capElected <;> simp; omega
  have := trea_ge_floor r y hc
  rwa [floorFactor_full h] at this

/-- Until 2029, with the cap, the floor adds at most 25 % to U-TREA (up to rounding). -/
theorem trea_le_cap (r : RiskExposure) (y : Nat) (h : r.capApplies y = true) :
    r.trea y ≤ max r.unfloored r.capAmount := by
  unfold RiskExposure.trea; simp [h]; omega

/-- The output floor does not decrease over the phase-in: for the same balance sheet, TREA in a
    later year is at least TREA in an earlier year (also when the cap falls away in 2030). -/
theorem trea_mono_year (r : RiskExposure) {y₁ y₂ : Nat} (h : y₁ ≤ y₂) :
    r.trea y₁ ≤ r.trea y₂ := by
  have hf : r.floorAmount y₁ ≤ r.floorAmount y₂ := by
    unfold RiskExposure.floorAmount bpUp
    exact Nat.div_le_div_right (Nat.add_le_add_right
      (Nat.mul_le_mul_right _ (floorFactor_mono h)) _)
  unfold RiskExposure.trea RiskExposure.capApplies
  cases r.capElected <;> simp <;> (repeat' split) <;> omega

/-- TREA is monotone in S-TREA. -/
theorem trea_mono_standardised (r : RiskExposure) (y s : Nat) (h : r.standardised ≤ s) :
    r.trea y ≤ ({ r with standardised := s } : RiskExposure).trea y := by
  have hf : r.floorAmount y ≤ ({ r with standardised := s } : RiskExposure).floorAmount y := by
    unfold RiskExposure.floorAmount bpUp
    exact Nat.div_le_div_right (Nat.add_le_add_right (Nat.mul_le_mul_left _ h) _)
  have hcap : ({ r with standardised := s } : RiskExposure).capApplies y = r.capApplies y := rfl
  have hca : ({ r with standardised := s } : RiskExposure).capAmount = r.capAmount := rfl
  have hu : ({ r with standardised := s } : RiskExposure).unfloored = r.unfloored := rfl
  unfold RiskExposure.trea
  rw [hcap, hca, hu]
  cases r.capApplies y <;> simp <;> omega

/-! ## Own funds requirements, Art. 92(1) -/

/-- Own funds by tier (after deductions). -/
structure Capital where
  cet1 : Nat
  at1 : Nat := 0
  t2 : Nat := 0
  deriving Repr, DecidableEq

/-- Tier 1 capital, Art. 25. -/
def Capital.tier1 (c : Capital) : Nat := c.cet1 + c.at1
/-- Own funds, Art. 72. -/
def Capital.ownFunds (c : Capital) : Nat := c.cet1 + c.at1 + c.t2

/-- Art. 92(1)(a) to (c) for a TREA. -/
def Capital.meetsPillar1 (c : Capital) (trea : Nat) : Bool :=
  meetsRatio c.cet1 cet1Min trea && meetsRatio c.tier1 t1Min trea &&
    meetsRatio c.ownFunds totalMin trea

/-- Art. 92(1)(d) for a total exposure measure. -/
def Capital.meetsLeverage (c : Capital) (tem : Nat) : Bool := meetsRatio c.tier1 leverageMin tem

/-- More capital in every tier keeps compliance with Art. 92(1)(a) to (c). -/
theorem meetsPillar1_mono (c d : Capital) (trea : Nat) (h1 : c.cet1 ≤ d.cet1)
    (h2 : c.at1 ≤ d.at1) (h3 : c.t2 ≤ d.t2) (h : c.meetsPillar1 trea = true) :
    d.meetsPillar1 trea = true := by
  unfold Capital.meetsPillar1 meetsRatio Capital.tier1 Capital.ownFunds at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  obtain ⟨⟨a, b⟩, c⟩ := h
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · exact Nat.le_trans a (Nat.mul_le_mul_left _ h1)
  · exact Nat.le_trans b (Nat.mul_le_mul_left _ (by omega))
  · exact Nat.le_trans c (Nat.mul_le_mul_left _ (by omega))

/-- A higher TREA (for example a binding output floor) never turns a breach into compliance. -/
theorem meetsPillar1_antitone (c : Capital) {t₁ t₂ : Nat} (h : t₁ ≤ t₂)
    (hc : c.meetsPillar1 t₂ = true) : c.meetsPillar1 t₁ = true := by
  simp [Capital.meetsPillar1, meetsRatio] at *
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · exact Nat.le_trans (Nat.mul_le_mul_left _ h) hc.1.1
  · exact Nat.le_trans (Nat.mul_le_mul_left _ h) hc.1.2
  · exact Nat.le_trans (Nat.mul_le_mul_left _ h) hc.2

/-- With CET1 alone, the binding requirement is the 8 % total capital ratio: 8 % of TREA in
    CET1 is enough for all three ratios. -/
theorem cet1_only_total_binds (cet1 trea : Nat) :
    ({ cet1 } : Capital).meetsPillar1 trea = meetsRatio cet1 totalMin trea := by
  unfold Capital.meetsPillar1 meetsRatio Capital.tier1 Capital.ownFunds cet1Min t1Min totalMin
  rw [Bool.eq_iff_iff]; simp only [Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · intro h; exact h.2
  · intro h; exact ⟨⟨by omega, by omega⟩, h⟩

/-! ## Leverage ratio and G-SII leverage ratio buffer, Art. 92(1)(d) and (1a) -/

/-- Leverage inputs: total exposure measure (Art. 429(4)), Pillar 2 leverage requirement
    (CRD Art. 104(1)(a), excessive leverage, met with Tier 1) and the G-SII buffer rate
    (0 for a non-G-SII), all in bp. -/
structure Leverage where
  tem : Nat
  p2rLr : Nat := 0
  gsiiRate : Nat := 0
  deriving Repr

/-- Tier 1 needed for 3 % plus the leverage P2R, rounded up. -/
def Leverage.requirement (l : Leverage) : Nat := bpUp (leverageMin + l.p2rLr) l.tem

/-- Art. 92(1a): the leverage ratio buffer, TEM times 50 % of the G-SII rate, rounded up
    (computed as `gsiiRate * tem / 20000`). -/
def Leverage.buffer (l : Leverage) : Nat := (l.gsiiRate * l.tem + 19999) / 20000

/-- Tier 1 above the leverage requirement, available for the leverage ratio buffer (Art. 92(1a)
    second subparagraph: Tier 1 is used once). -/
def Leverage.excess (l : Leverage) (tier1 : Nat) : Nat := tier1 - l.requirement

/-- The leverage ratio buffer is met. -/
def Leverage.bufferMet (l : Leverage) (tier1 : Nat) : Bool := l.buffer ≤ l.excess tier1

/-- A non-G-SII has no leverage ratio buffer. -/
theorem leverage_buffer_zero (l : Leverage) (h : l.gsiiRate = 0) : l.buffer = 0 := by
  simp [Leverage.buffer, h]

/-- Meeting the buffer needs Tier 1 for both the requirement and the buffer (no double
    counting). -/
theorem leverage_bufferMet_iff (l : Leverage) (t1 : Nat) (h : 0 < l.buffer) :
    l.bufferMet t1 = true ↔ l.requirement + l.buffer ≤ t1 := by
  unfold Leverage.bufferMet Leverage.excess; simp only [decide_eq_true_eq]; omega

/-! ## Large exposures, Arts. 392 and 395 -/

/-- An exposure to a client or group of connected clients, after credit risk mitigation
    (Arts. 399 to 403). -/
structure Exposure where
  /-- Part of the exposure to institutions or investment firms in the group. -/
  toInstitutions : Nat := 0
  /-- Part of the exposure to the other connected clients. -/
  toOthers : Nat := 0
  /-- The reporting institution is a G-SII and the client is a G-SII or non-EU G-SII (and the
      12-month compliance period has elapsed). -/
  gsiiToGsii : Bool := false
  /-- For the EUR 150 million alternative: the institution's own reasonable limit (Art. 395(1)
      second subparagraph), at most 100 % of Tier 1; `none` if not set (then 100 %). -/
  ownLimit : Option Nat := none
  deriving Repr

/-- Total exposure value. -/
def Exposure.value (e : Exposure) : Nat := e.toInstitutions + e.toOthers

/-- Art. 392: a large exposure is at least 10 % of Tier 1. -/
def Exposure.isLarge (e : Exposure) (tier1 : Nat) : Bool := decide (10 * tier1 ≤ 100 * e.value)

/-- EUR 150 million (amounts in EUR million). -/
def institutionFloor : Nat := 150

/-- Art. 395(1): compliance with the large exposure limit. -/
def Exposure.withinLimit (e : Exposure) (tier1 : Nat) : Bool :=
  if e.gsiiToGsii then decide (100 * e.value ≤ 15 * tier1)
  else if e.toInstitutions = 0 then decide (100 * e.value ≤ 25 * tier1)
  else if 100 * institutionFloor ≤ 25 * tier1 then
    -- 25 % of Tier 1 is at least EUR 150 million: plain 25 % limit.
    decide (100 * e.value ≤ 25 * tier1)
  else
    -- EUR 150 million is higher: capped at 150, at the institution's reasonable limit (at most
    -- 100 % of Tier 1), and the non-institution part stays within 25 %.
    decide (e.value ≤ institutionFloor) && decide (e.value ≤ min tier1 (e.ownLimit.getD tier1)) &&
      decide (100 * e.toOthers ≤ 25 * tier1)

/-- The G-SII to G-SII limit is stricter: complying with 15 % implies complying with the general
    25 % limit. -/
theorem gsii_limit_stricter (e : Exposure) (t1 : Nat) (h : e.withinLimit t1 = true)
    (hg : e.gsiiToGsii = true) : 100 * e.value ≤ 25 * t1 := by
  simp [Exposure.withinLimit, hg] at h; omega

/-- Whatever the client, an exposure within the limit never exceeds 100 % of Tier 1 or, if
    above 25 % of Tier 1, EUR 150 million. -/
theorem withinLimit_bound (e : Exposure) (t1 : Nat) (h : e.withinLimit t1 = true) :
    e.value ≤ t1 ∧ (25 * t1 < 100 * e.value → e.value ≤ institutionFloor) := by
  unfold Exposure.withinLimit at h
  split at h
  · simp at h; omega
  · split at h
    · simp at h; omega
    · split at h
      · simp at h; omega
      · simp [Option.getD] at h; unfold institutionFloor at *; omega

/-- An exposure to non-institutions only, within the limit, is not above 25 % of Tier 1. -/
theorem nonInstitution_25 (e : Exposure) (t1 : Nat) (h : e.withinLimit t1 = true)
    (hi : e.toInstitutions = 0) : 100 * e.value ≤ 25 * t1 := by
  unfold Exposure.withinLimit at h
  split at h
  · simp at h; omega
  · simp at h; omega

/-- More Tier 1 never makes an exposure breach the limit, when the institution sets no own
    limit. -/
theorem withinLimit_mono_tier1 (e : Exposure) {t₁ t₂ : Nat} (h : t₁ ≤ t₂)
    (hn : e.ownLimit = none) (hc : e.withinLimit t₁ = true) : e.withinLimit t₂ = true := by
  unfold Exposure.withinLimit institutionFloor at *
  simp only [hn, Option.getD] at *
  by_cases hg : e.gsiiToGsii = true
  · simp [hg] at hc ⊢; omega
  · by_cases hi : e.toInstitutions = 0
    · simp [hg, hi] at hc ⊢; omega
    · by_cases ha : 100 * 150 ≤ 25 * t₁
      · have hb : 100 * 150 ≤ 25 * t₂ := by omega
        simp [hg, hi, ha, hb] at hc ⊢; omega
      · by_cases hb : 100 * 150 ≤ 25 * t₂
        · simp [hg, hi, ha, hb] at hc ⊢; omega
        · simp [hg, hi, ha, hb] at hc ⊢; omega

/-! ## Liquidity coverage ratio, Art. 412 and Delegated Regulation 2015/61 -/

/-- LCR inputs (after haircuts and run-off/inflow rates). -/
structure Liquidity where
  /-- Level 1 assets other than extremely high quality covered bonds (`a` in Annex I). -/
  level1 : Nat
  /-- Level 1 extremely high quality covered bonds (`b`). -/
  level1CB : Nat := 0
  /-- Level 2A assets (`c`). -/
  level2A : Nat := 0
  /-- Level 2B assets (`d`). -/
  level2B : Nat := 0
  outflows : Nat
  inflows : Nat := 0
  deriving Repr

/-- Scale of the Annex I computation (3060 = 3 × 4 × 15 × 17, so that 70/30, 40/60 and 15/85
    are exact). -/
def lcrScale : Nat := 3060

/-- Annex I: `b'' = MIN(b, 70/30 a)`, scaled. -/
def Liquidity.cb (l : Liquidity) : Nat := min (3060 * l.level1CB) (7140 * l.level1)

/-- Annex I: `c'' = MIN(c, (a + b'') 40/60, MAX(70/30 a - b'', 0))`, scaled. -/
def Liquidity.l2a (l : Liquidity) : Nat :=
  min (3060 * l.level2A) (min (2 * (3060 * l.level1 + l.cb) / 3) (7140 * l.level1 - l.cb))

/-- Annex I: `d'' = MIN(d, (a + b'' + c'') 15/85, MAX((a + b'') 40/60 - c'', 0),
    MAX(70/30 a - b'' - c'', 0))`, scaled. -/
def Liquidity.l2b (l : Liquidity) : Nat :=
  min (3060 * l.level2B) (min (3 * (3060 * l.level1 + l.cb + l.l2a) / 17)
    (min (2 * (3060 * l.level1 + l.cb) / 3 - l.l2a) (7140 * l.level1 - l.cb - l.l2a)))

/-- Annex I: the liquidity buffer `a + b'' + c'' + d''`, scaled by 3060. -/
def Liquidity.bufferScaled (l : Liquidity) : Nat := 3060 * l.level1 + l.cb + l.l2a + l.l2b

/-- Art. 33(1): inflows capped at 75 % of outflows; net outflows scaled by 4. -/
def Liquidity.netOutflows4 (l : Liquidity) : Nat :=
  4 * l.outflows - min (4 * l.inflows) (3 * l.outflows)

/-- Art. 4(1) and CRR Art. 412(1): LCR at least 100 %. -/
def Liquidity.compliant (l : Liquidity) : Bool :=
  decide (3060 * l.netOutflows4 ≤ 4 * l.bufferScaled)

/-- Net outflows are never below 25 % of gross outflows, whatever the inflows. -/
theorem netOutflows_ge_quarter (l : Liquidity) : l.outflows ≤ l.netOutflows4 := by
  unfold Liquidity.netOutflows4; omega

/-- Art. 17(1)(b) and (c): Level 2 assets are at most 40 % of the buffer, i.e. at most 2/3 of
    the Level 1 part. -/
theorem level2_le_40pct (l : Liquidity) :
    3 * (l.l2a + l.l2b) ≤ 2 * (3060 * l.level1 + l.cb) := by
  unfold Liquidity.l2b Liquidity.l2a; omega

/-- Art. 17(1)(c): Level 2B assets are at most 15 % of the buffer. -/
theorem level2B_le_15pct (l : Liquidity) : 100 * l.l2b ≤ 15 * l.bufferScaled := by
  unfold Liquidity.bufferScaled Liquidity.l2b; omega

/-- Art. 17(1)(a): Level 1 assets other than covered bonds are at least 30 % of the buffer. -/
theorem level1_ge_30pct (l : Liquidity) : 30 * l.bufferScaled ≤ 100 * (3060 * l.level1) := by
  unfold Liquidity.bufferScaled Liquidity.l2b Liquidity.l2a Liquidity.cb; omega

/-- With Level 1 assets other than covered bonds only, the buffer is their amount. -/
theorem buffer_level1_only (l : Liquidity) (h0 : l.level1CB = 0) (h1 : l.level2A = 0)
    (h2 : l.level2B = 0) : l.bufferScaled = 3060 * l.level1 := by
  unfold Liquidity.bufferScaled Liquidity.l2b Liquidity.l2a Liquidity.cb; simp [h0, h1, h2]

/-- The buffer never exceeds the sum of the assets. -/
theorem buffer_le_sum (l : Liquidity) :
    l.bufferScaled ≤ 3060 * (l.level1 + l.level1CB + l.level2A + l.level2B) := by
  unfold Liquidity.bufferScaled Liquidity.l2b Liquidity.l2a Liquidity.cb; omega

/-- Inflows alone never satisfy the LCR: with no Level 1 assets other than covered bonds and
    positive outflows, the institution is in breach (all other assets are capped by Level 1). -/
theorem no_level1_breach (l : Liquidity) (h1 : l.level1 = 0) (h : 0 < l.outflows) :
    l.compliant = false := by
  have := level1_ge_30pct l
  have := netOutflows_ge_quarter l
  simp [Liquidity.compliant, h1] at * <;> omega

/-! ## Net stable funding ratio, Art. 428b -/

/-- Art. 428b(2): available stable funding at least required stable funding. -/
def nsfrCompliant (asf rsf : Nat) : Bool := decide (rsf ≤ asf)

end EuLaw.Banking.Prudential
