/-!
# Regulation (EU) 2021/2115 (CAP Strategic Plans): direct payments

Source: Regulation (EU) 2021/2115 of 2 December 2021, OJ L 435, 6.12.2021, p. 1,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32021R2115>, consolidated
version 02021R2115-20260818 (the latest on 10 December 2026), retrieved from CELLAR on
10 December 2026,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:02021R2115-20260818>.

Amendments relevant to this file:
* Regulation (EU) 2024/1468 of 14 May 2024 (OJ L, 2024/1468, 24.5.2024): conditionality (see
  `EuLaw.Agriculture.CAP.Conditionality`) and a new Art. 31(1a) eco-scheme for non-productive
  areas; no change to Arts. 17 to 30.
* Regulation (EU) 2025/2649 of 19 December 2025 (OJ L, 2025/2649, 31.12.2025), the CAP
  simplification package, in force on 1 January 2026 (Art. 4): Art. 28 replaced (small farmer
  payment raised from EUR 1 250 to EUR 3 000, and Member States may keep eco-scheme payments on
  top of it, Art. 28(2)); new Art. 12(1a) (no conditionality for small farmers); new Art. 19
  (up to 3 % of direct payments as a contribution to risk management tools).
* Commission Delegated Regulation (EU) 2026/1, Regulations (EU) 2026/471 (wine), 2026/1768
  (exceptional EAFRD support, Arts. 78b and 96a, adaptation of 2027 allocations) and 2026/1739
  (position of farmers in the food supply chain) do not change Arts. 4, 17, 18, 28, 29 or 30.

Provisions modelled:
* Art. 4(5): if a Member State treats as active farmers those whose direct payments for the
  previous year did not exceed a certain amount, that amount is at most EUR 5 000.
* Art. 4(6): the young farmer upper age limit is set between 35 and 40 years.
* Art. 17(1): optional capping: the basic income support for sustainability (BISS) exceeding
  EUR 100 000 is reduced by 100 %.
* Art. 17(2): optional degressivity: the amount exceeding EUR 60 000 may be reduced by up to
  85 %; additional tranches above EUR 60 000 may be set, each with a reduction equal to or higher
  than the previous one.
* Art. 17(3): before applying capping or degressivity, Member States may subtract salaries
  (with taxes and social contributions), the equivalent cost of unpaid labour and the labour
  cost element of contracting costs.
* Art. 18(1): minimum area, or alternatively a minimum amount.
* Art. 28 (as replaced by Regulation 2025/2649): optional small farmer payment, a lump sum or
  amounts per hectare, at most EUR 3 000 per farmer per year (EUR 1 250 in the original text).
* Art. 29(3) and (4): redistributive income support per hectare, up to a maximum number of
  hectares per farmer, the amount per hectare not exceeding the national average of direct
  payments per hectare (Art. 29(5): the Annex V ceiling divided by the planned BISS hectares).
* Art. 98(1): at least 10 % of the Annex IX allocation reserved for redistributive support.
* Art. 30: complementary income support for young farmers newly set up for the first time,
  entitled to BISS, for at most five years from the first application, per hectare (optionally
  up to a maximum number of hectares) or as a lump sum. Art. 95 and Annex XII: minimum amounts
  reserved for generational renewal (recital 91 of the original text: at least 3 % of the annual
  direct payments envelope); the Annex XII amount is an input.

Arithmetic and rounding: amounts are natural numbers of euros. A reduction of `p` percent of an
amount `x` is `x * p / 100` rounded down, so the farmer keeps the rounding remainder (in favour
of the farmer). Percentages above 100 are read as 100. Each degressivity tranche is rounded on
its own. Areas are in ares (1 ha = 100 ares) so that decimal hectares are exact.

How the labour cost deduction works (Art. 17(3)): the reduction is computed on the BISS minus
the labour costs, and that reduction is then taken off the full BISS. So with capping, a farmer
receives at most EUR 100 000 plus the deducted labour costs (never more than the BISS). This is
the reading applied in the CAP Strategic Plans and under the predecessor rule (Art. 11(2) of
Regulation (EU) No 1307/2013); the text says only "before applying paragraph 1 or 2, Member
States may subtract".

Assumptions:
* Art. 17(2): the 85 % limit is read as applying to every tranche (no tranche may reduce more
  than 85 %), the tranches being above EUR 60 000 and the percentages non-decreasing. Degressivity
  tranches above EUR 100 000 have no effect when capping applies.
* Capping and degressivity combine: degressivity applies to the amount up to EUR 100 000 and
  capping removes the rest.
* Art. 28: the EUR 3 000 maximum is applied from claim year 2026, Regulation 2025/2649 having
  entered into force on 1 January 2026 without a later date for Art. 1, point (7); EUR 1 250
  applies for claim years 2023 to 2025. A Member State still needs a CAP Strategic Plan
  amendment to use the higher amount.
* Art. 30: the age limit is checked against the age in the year of the first application (the
  usual choice in the CAP Strategic Plans); the five years run from the first claim year.
* Art. 29: a single amount per hectare is modelled (Member States may set different amounts for
  ranges of hectares).

Not modelled: payment entitlements and convergence (Arts. 23 to 27), eco-schemes (Art. 31),
coupled support (Arts. 32 to 41), Art. 17(4) application at member level, Art. 19.
-/

namespace EuLaw.Agriculture.CAP.DirectPayments

/-! ## Reductions by a percentage -/

/-- What is kept of `x` after a reduction of `p` percent (percentages above 100 read as 100),
    the reduction rounded down. -/
def keptPart (p x : Nat) : Nat := x - x * min p 100 / 100

theorem pct_le (q x : Nat) (hq : q ≤ 100) : x * q / 100 ≤ x := by
  calc x * q / 100 ≤ x * 100 / 100 := Nat.div_le_div_right (Nat.mul_le_mul_left _ hq)
    _ = x := Nat.mul_div_cancel _ (by decide)

theorem keptPart_le (p x : Nat) : keptPart p x ≤ x := Nat.sub_le _ _

/-- What is kept grows with the amount. -/
theorem keptPart_mono (p : Nat) {x y : Nat} (h : x ≤ y) : keptPart p x ≤ keptPart p y := by
  unfold keptPart
  have hq : min p 100 ≤ 100 := Nat.min_le_right _ _
  generalize min p 100 = q at hq ⊢
  have he : y * q = x * q + (y - x) * q := by rw [← Nat.add_mul, Nat.add_sub_of_le h]
  have h1 : (y - x) * q ≤ (y - x) * 100 := Nat.mul_le_mul_left _ hq
  have h2 : y * q / 100 ≤ x * q / 100 + (y - x) := by
    calc y * q / 100 ≤ (x * q + (y - x) * 100) / 100 := Nat.div_le_div_right (by omega)
      _ = x * q / 100 + (y - x) := Nat.add_mul_div_right _ _ (by decide)
  have h3 := pct_le q x hq
  omega

/-- What is kept grows at most as fast as the amount. -/
theorem keptPart_lip (p : Nat) {x y : Nat} (h : x ≤ y) :
    keptPart p y ≤ keptPart p x + (y - x) := by
  unfold keptPart
  have hq : min p 100 ≤ 100 := Nat.min_le_right _ _
  generalize min p 100 = q at hq ⊢
  have h1 : x * q / 100 ≤ y * q / 100 := Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  have h2 := pct_le q y hq
  have h3 := pct_le q x hq
  omega

/-! ## Well-behaved reduction schemes

A reduction scheme maps a gross amount to the amount kept. It is well behaved if what is kept
never decreases with the gross amount, grows at most as fast as it (so the reduction itself
never decreases), and never exceeds it. -/

/-- The three properties of a well-behaved reduction scheme. -/
structure WellBehaved (f : Nat → Nat) : Prop where
  mono : ∀ {x y}, x ≤ y → f x ≤ f y
  lip : ∀ {x y}, x ≤ y → f y ≤ f x + (y - x)
  le_self : ∀ x, f x ≤ x

theorem WellBehaved.id : WellBehaved (fun x => x) :=
  ⟨fun h => h, fun h => by omega, fun _ => Nat.le_refl _⟩

theorem WellBehaved.comp {f g : Nat → Nat} (hf : WellBehaved f) (hg : WellBehaved g) :
    WellBehaved (fun x => f (g x)) where
  mono h := hf.mono (hg.mono h)
  lip {x y} h := by
    have h1 := hf.lip (hg.mono h)
    have h2 := hg.lip h
    have h3 := hg.mono h
    show f (g y) ≤ f (g x) + (y - x)
    omega
  le_self x := Nat.le_trans (hf.le_self _) (hg.le_self _)

/-- Art. 17(1): capping at EUR 100 000. -/
def capAt (c x : Nat) : Nat := min x c

theorem capAt_wellBehaved (c : Nat) : WellBehaved (capAt c) where
  mono h := by simp only [capAt, Nat.min_def]; split <;> split <;> omega
  lip h := by simp only [capAt, Nat.min_def]; split <;> split <;> omega
  le_self x := Nat.min_le_left _ _

/-! ## Art. 17(2): degressivity -/

/-- Art. 17(2): a degressivity scheme. `bounded` lists the tranches above EUR 60 000 that have
    an upper bound, as (upper bound in euros, reduction in percent), in ascending order; `above`
    is the reduction in percent for the amount above the last bound (above EUR 60 000 if there
    is no bounded tranche). -/
structure Degressivity where
  bounded : List (Nat × Nat)
  above : Nat
  deriving DecidableEq, Repr

/-- Art. 17(2): the threshold above which degressivity may apply. -/
def degressivityThreshold : Nat := 60000

/-- Art. 17(2): the maximum reduction percentage. -/
def maxDegressivityPercent : Nat := 85

/-- Amount kept of the part of `x` above `lo`, tranche by tranche. A bound below the current
    lower bound is read as the lower bound (empty tranche). -/
def keepAbove (lo : Nat) : List (Nat × Nat) → Nat → Nat → Nat
  | [], last, x => keptPart last (x - lo)
  | (hi, p) :: ts, last, x =>
    if x ≤ max hi lo then keptPart p (x - lo)
    else keptPart p (max hi lo - lo) + keepAbove (max hi lo) ts last x

theorem keepAbove_le (lo : Nat) (ts : List (Nat × Nat)) (last x : Nat) :
    keepAbove lo ts last x ≤ x - lo := by
  induction ts generalizing lo with
  | nil => exact keptPart_le _ _
  | cons t ts ih =>
    obtain ⟨hi, p⟩ := t
    simp only [keepAbove]
    split
    · exact keptPart_le _ _
    · have h1 := keptPart_le p (max hi lo - lo)
      have h2 := ih (max hi lo)
      have h3 : lo ≤ max hi lo := Nat.le_max_right _ _
      omega

theorem keepAbove_mono (lo : Nat) (ts : List (Nat × Nat)) (last : Nat) {x y : Nat}
    (h : x ≤ y) : keepAbove lo ts last x ≤ keepAbove lo ts last y := by
  induction ts generalizing lo with
  | nil => exact keptPart_mono _ (by omega)
  | cons t ts ih =>
    obtain ⟨hi, p⟩ := t
    simp only [keepAbove]
    split <;> split
    · exact keptPart_mono _ (by omega)
    · exact Nat.le_trans (keptPart_mono p (by omega : x - lo ≤ max hi lo - lo))
        (Nat.le_add_right _ _)
    · omega
    · exact Nat.add_le_add_left (ih _) _

theorem keepAbove_lip (lo : Nat) (ts : List (Nat × Nat)) (last : Nat) {x y : Nat}
    (h : x ≤ y) : keepAbove lo ts last y ≤ keepAbove lo ts last x + (y - x) := by
  induction ts generalizing lo with
  | nil =>
    have := keptPart_lip last (by omega : x - lo ≤ y - lo)
    simp only [keepAbove]
    omega
  | cons t ts ih =>
    obtain ⟨hi, p⟩ := t
    simp only [keepAbove]
    split <;> split
    · have := keptPart_lip p (by omega : x - lo ≤ y - lo)
      omega
    · omega
    · have h1 := keptPart_lip p (by omega : x - lo ≤ max hi lo - lo)
      have h2 := keepAbove_le (max hi lo) ts last y
      omega
    · have := ih (max hi lo)
      omega

/-- Art. 17(2): the amount kept after degressivity. The first EUR 60 000 is never reduced. -/
def Degressivity.apply (d : Degressivity) (x : Nat) : Nat :=
  if x ≤ degressivityThreshold then x
  else degressivityThreshold + keepAbove degressivityThreshold d.bounded d.above x

theorem Degressivity.wellBehaved (d : Degressivity) : WellBehaved d.apply where
  mono {x y} h := by
    simp only [Degressivity.apply]
    have := keepAbove_mono degressivityThreshold d.bounded d.above h
    split <;> split <;> omega
  lip {x y} h := by
    simp only [Degressivity.apply]
    have := keepAbove_lip degressivityThreshold d.bounded d.above h
    have := keepAbove_le degressivityThreshold d.bounded d.above y
    split <;> split <;> omega
  le_self x := by
    simp only [Degressivity.apply]
    have := keepAbove_le degressivityThreshold d.bounded d.above x
    split <;> omega

theorem Degressivity.min_le_apply (d : Degressivity) (x : Nat) :
    min x degressivityThreshold ≤ d.apply x := by
  simp only [Degressivity.apply, Nat.min_def]
  split <;> (try split) <;> omega

/-- The bounds are above EUR 60 000 and strictly ascending. -/
def boundsAscending : Nat → List (Nat × Nat) → Bool
  | _, [] => true
  | lo, (hi, _) :: ts => decide (lo < hi) && boundsAscending hi ts

/-- The percentages are non-decreasing and at most `cap`. -/
def pctsNonDecreasing : Nat → List Nat → Nat → Bool
  | prev, [], cap => decide (prev ≤ cap)
  | prev, p :: ps, cap => decide (prev ≤ p) && pctsNonDecreasing p ps cap

/-- Art. 17(2): the scheme is lawful: tranches above EUR 60 000, each reduction at most 85 %
    and equal to or higher than the previous one. -/
def Degressivity.lawful (d : Degressivity) : Bool :=
  boundsAscending degressivityThreshold d.bounded &&
    pctsNonDecreasing 0 (d.bounded.map Prod.snd ++ [d.above]) maxDegressivityPercent

/-! ## Art. 17: the reduction scheme of a Member State -/

/-- A Member State's choices under Art. 17. -/
structure Scheme where
  /-- Art. 17(1): capping at EUR 100 000. -/
  capping : Bool
  /-- Art. 17(2): degressivity, if any. -/
  degressivity : Option Degressivity
  /-- Art. 17(3): subtraction of labour costs before capping and degressivity. -/
  deductLabour : Bool
  deriving DecidableEq, Repr

/-- Art. 17(1): the capping threshold. -/
def cappingThreshold : Nat := 100000

/-- Capping, if chosen. -/
def Scheme.capFn (s : Scheme) : Nat → Nat :=
  if s.capping then capAt cappingThreshold else fun x => x

/-- Degressivity, if chosen. -/
def Scheme.degFn (s : Scheme) : Nat → Nat :=
  match s.degressivity with
  | some d => d.apply
  | none => fun x => x

/-- The amount kept of a BISS amount `z` (after the labour cost subtraction): degressivity on
    the amount up to the capping threshold. -/
def Scheme.retained (s : Scheme) (z : Nat) : Nat := s.degFn (s.capFn z)

theorem Scheme.wellBehaved (s : Scheme) : WellBehaved s.retained := by
  have hc : WellBehaved s.capFn := by
    unfold Scheme.capFn; split
    · exact capAt_wellBehaved _
    · exact WellBehaved.id
  have hd : WellBehaved s.degFn := by
    unfold Scheme.degFn; split
    · exact Degressivity.wellBehaved _
    · exact WellBehaved.id
  exact WellBehaved.comp (f := s.degFn) (g := s.capFn) hd hc

/-- Art. 17(3): the amount on which the reduction is computed. -/
def Scheme.base (s : Scheme) (biss labour : Nat) : Nat :=
  if s.deductLabour then biss - labour else biss

/-- Art. 17: the reduction of the BISS of a farmer with gross BISS `biss` and eligible labour
    costs `labour` (salaries, unpaid labour, labour element of contracting costs). -/
def Scheme.reduction (s : Scheme) (biss labour : Nat) : Nat :=
  s.base biss labour - s.retained (s.base biss labour)

/-- Art. 17: the BISS paid after capping and degressivity. -/
def Scheme.payment (s : Scheme) (biss labour : Nat) : Nat :=
  biss - s.reduction biss labour

/-- Closed form: with the labour deduction, the farmer keeps the deducted labour costs (up to
    the BISS) plus what the scheme leaves of the rest. -/
theorem Scheme.payment_eq (s : Scheme) (biss labour : Nat) :
    s.payment biss labour =
      if s.deductLabour then min biss labour + s.retained (biss - labour)
      else s.retained biss := by
  have h := s.wellBehaved.le_self
  simp only [Scheme.payment, Scheme.reduction, Scheme.base]
  split
  · have := h (biss - labour); simp only [Nat.min_def]; split <;> omega
  · have := h biss; omega

/-! ## Theorems on Art. 17 -/

/-- Capping and degressivity never raise the payment. -/
theorem payment_le_biss (s : Scheme) (biss labour : Nat) : s.payment biss labour ≤ biss :=
  Nat.sub_le _ _

/-- No scheme at all: the BISS is paid in full. -/
theorem payment_noScheme (biss labour : Nat) (b : Bool) :
    ({ capping := false, degressivity := none, deductLabour := b } : Scheme).payment biss labour
      = biss := by
  simp [Scheme.payment, Scheme.reduction, Scheme.retained, Scheme.capFn, Scheme.degFn]

/-- A higher gross BISS never gives a lower payment, whatever the scheme (even across the
    degressivity tranches and the capping threshold). -/
theorem payment_mono (s : Scheme) (labour : Nat) {b b' : Nat} (h : b ≤ b') :
    s.payment b labour ≤ s.payment b' labour := by
  rw [s.payment_eq, s.payment_eq]
  split
  · have := s.wellBehaved.mono (show b - labour ≤ b' - labour by omega)
    simp only [Nat.min_def]; split <;> split <;> omega
  · exact s.wellBehaved.mono h

/-- Art. 17(1): with capping and no labour deduction, the payment is at most EUR 100 000. -/
theorem payment_le_cap (s : Scheme) (hc : s.capping = true) (hd : s.deductLabour = false)
    (biss labour : Nat) : s.payment biss labour ≤ 100000 := by
  rw [s.payment_eq, hd]
  simp only [Bool.false_eq_true, ite_false, Scheme.retained, Scheme.capFn, hc, ite_true]
  have h1 := (show WellBehaved s.degFn by
    unfold Scheme.degFn; split
    · exact Degressivity.wellBehaved _
    · exact WellBehaved.id).le_self (capAt cappingThreshold biss)
  have h2 : capAt cappingThreshold biss ≤ 100000 := Nat.min_le_right _ _
  omega

/-- Art. 17(1) and (3): with capping and the labour deduction, the payment is at most
    EUR 100 000 plus the deducted labour costs. -/
theorem payment_le_cap_add_labour (s : Scheme) (hc : s.capping = true) (biss labour : Nat) :
    s.payment biss labour ≤ 100000 + labour := by
  rw [s.payment_eq]
  have hd : WellBehaved s.degFn := by
    unfold Scheme.degFn; split
    · exact Degressivity.wellBehaved _
    · exact WellBehaved.id
  simp only [Scheme.retained, Scheme.capFn, hc, ite_true]
  have h1 := hd.le_self (capAt cappingThreshold (biss - labour))
  have h2 := hd.le_self (capAt cappingThreshold biss)
  have h3 : ∀ z, capAt cappingThreshold z ≤ 100000 := fun z => Nat.min_le_right _ _
  have := h3 (biss - labour); have := h3 biss
  split
  · have : min biss labour ≤ labour := Nat.min_le_right _ _
    omega
  · omega

/-- Art. 17(1): capping alone pays exactly the lower of the BISS and EUR 100 000. -/
theorem payment_capping_only (biss : Nat) :
    ({ capping := true, degressivity := none, deductLabour := false } : Scheme).payment biss 0
      = min biss 100000 := by
  simp [Scheme.payment_eq, Scheme.retained, Scheme.capFn, Scheme.degFn, capAt,
    cappingThreshold]

/-- Art. 17(3): subtracting labour costs never lowers the payment. -/
theorem deductLabour_helps (s : Scheme) (biss labour : Nat) :
    ({ s with deductLabour := false } : Scheme).payment biss labour ≤
      ({ s with deductLabour := true } : Scheme).payment biss labour := by
  rw [Scheme.payment_eq, Scheme.payment_eq]
  simp only [Bool.false_eq_true, ite_false, ite_true]
  have hl := (show WellBehaved ({ s with deductLabour := true } : Scheme).retained from
    Scheme.wellBehaved _).lip (show biss - labour ≤ biss by omega)
  have he : ({ s with deductLabour := false } : Scheme).retained =
      ({ s with deductLabour := true } : Scheme).retained := rfl
  rw [he]
  simp only [Nat.min_def] at *
  split <;> omega

/-- Art. 17(2): the first EUR 60 000 is never reduced, with or without capping and labour
    deduction. -/
theorem min_60000_le_payment (s : Scheme) (biss labour : Nat) :
    min biss 60000 ≤ s.payment biss labour := by
  have hr : ∀ z, min z 60000 ≤ s.retained z := by
    intro z
    have hc : min z 60000 ≤ s.capFn z ∧ min (s.capFn z) 60000 = min z 60000 := by
      unfold Scheme.capFn
      cases s.capping
      · simp only [Bool.false_eq_true, ite_false]; exact ⟨Nat.min_le_left _ _, trivial⟩
      · simp only [ite_true, capAt, cappingThreshold]; omega
    unfold Scheme.retained Scheme.degFn
    cases s.degressivity with
    | none => exact hc.1
    | some d =>
      have := d.min_le_apply (s.capFn z)
      simp only [degressivityThreshold] at this
      dsimp only
      omega
  rw [s.payment_eq]
  split
  · have := hr (biss - labour); omega
  · exact hr biss

/-! ## Area-based BISS (Arts. 21 and 22) -/

/-- Art. 22(1): uniform amount per hectare. Areas in ares; the amount is rounded down. -/
def bissGross (ratePerHa areaAres : Nat) : Nat := ratePerHa * areaAres / 100

/-- More eligible hectares never lower the payment, before or after capping and degressivity. -/
theorem payment_mono_area (s : Scheme) (rate labour : Nat) {a a' : Nat} (h : a ≤ a') :
    s.payment (bissGross rate a) labour ≤ s.payment (bissGross rate a') labour :=
  payment_mono s labour (Nat.div_le_div_right (Nat.mul_le_mul_left _ h))

/-! ## Art. 4: definitions -/

/-- Art. 4(5), last sentence: the maximum amount of direct payments for the previous year below
    which a Member State may consider farmers to be active. -/
def activeFarmerThresholdMax : Nat := 5000

/-- Art. 4(5): a Member State's threshold is lawful. -/
def activeFarmerThresholdLawful (threshold : Nat) : Bool :=
  decide (threshold ≤ activeFarmerThresholdMax)

/-- Art. 4(5): a farmer whose previous-year direct payments did not exceed the threshold is
    active, if the Member State uses that rule. -/
def activeByThreshold (threshold previousPayments : Nat) : Bool :=
  decide (previousPayments ≤ threshold)

/-- Art. 4(6)(a): the upper age limit for young farmers is between 35 and 40 years. -/
def youngFarmerAgeLimitLawful (limit : Nat) : Bool := decide (35 ≤ limit ∧ limit ≤ 40)

/-! ## Art. 18: minimum requirements -/

/-- Art. 18(1): a minimum area (in ares) or, alternatively, a minimum amount (in euros). -/
inductive Minimum where
  | area (ares : Nat)
  | amount (euros : Nat)
  deriving DecidableEq, Repr

/-- Art. 18(1) and (2): whether direct payments may be granted. `animalOnly` is the case of
    Art. 18(2): a farmer receiving animal-related support per animal who holds fewer hectares
    than the minimum area, to whom the minimum amount `animalMinAmount` applies instead. -/
def meetsMinimum (m : Minimum) (areaAres amount : Nat) (animalOnly : Bool := false)
    (animalMinAmount : Nat := 0) : Bool :=
  match m with
  | .area a => if animalOnly then decide (animalMinAmount ≤ amount) else decide (a ≤ areaAres)
  | .amount e => decide (e ≤ amount)

/-! ## Art. 28: payment for small farmers -/

/-- Art. 28(3): the maximum annual small farmer payment for a claim year: EUR 3 000 from claim
    year 2026 (Regulation 2025/2649), EUR 1 250 before (original Art. 28, second paragraph). -/
def smallFarmerMax (claimYear : Nat) : Nat := if claimYear ≤ 2025 then 1250 else 3000

/-- Art. 28: the payment is within the maximum. -/
def smallFarmerPaymentLawful (claimYear amount : Nat) : Bool :=
  decide (amount ≤ smallFarmerMax claimYear)

/-- Regulation 2025/2649 raised the maximum. -/
theorem smallFarmerMax_raised : smallFarmerMax 2025 = 1250 ∧ smallFarmerMax 2026 = 3000 :=
  ⟨rfl, rfl⟩

/-- The maximum never decreases over claim years. -/
theorem smallFarmerMax_mono {y y' : Nat} (h : y ≤ y') : smallFarmerMax y ≤ smallFarmerMax y' := by
  simp only [smallFarmerMax]; split <;> split <;> omega

/-- Art. 28(4): different lump sums linked to area thresholds: the list of (minimum area in
    ares, lump sum), the largest threshold not exceeding the area applies. -/
def smallFarmerLumpSum (bands : List (Nat × Nat)) (areaAres : Nat) : Nat :=
  bands.foldl (fun acc b => if b.1 ≤ areaAres then b.2 else acc) 0

/-! ## Art. 29 and Art. 98: redistributive income support -/

/-- Art. 29(3): redistributive payment: amount per hectare up to a maximum number of hectares
    (areas in ares, rounded down). -/
def redistributivePayment (ratePerHa maxAres areaAres : Nat) : Nat :=
  ratePerHa * min areaAres maxAres / 100

/-- Art. 29(4) and (5): the amount per hectare does not exceed the national average of direct
    payments per hectare, the Annex V ceiling divided by the planned BISS hectares (compared
    without division, so exactly). -/
def redistributiveRateLawful (ratePerHa annexVCeiling plannedHa : Nat) : Bool :=
  decide (ratePerHa * plannedHa ≤ annexVCeiling)

/-- Art. 98(1): at least 10 % of the Annex IX allocation is reserved. -/
def redistributiveReserveLawful (reserved annexIX : Nat) : Bool :=
  decide (annexIX * 10 ≤ reserved * 100)

/-- Art. 29(3): hectares above the maximum earn nothing more. -/
theorem redistributive_le_max (rate maxAres area : Nat) :
    redistributivePayment rate maxAres area ≤ redistributivePayment rate maxAres maxAres := by
  simp only [redistributivePayment, Nat.min_self]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.min_le_right _ _))

/-- Art. 29(3): the payment never decreases with the area. -/
theorem redistributive_mono (rate maxAres : Nat) {a a' : Nat} (h : a ≤ a') :
    redistributivePayment rate maxAres a ≤ redistributivePayment rate maxAres a' := by
  simp only [redistributivePayment]
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  simp only [Nat.min_def]; split <;> split <;> omega

/-! ## Art. 30: complementary income support for young farmers -/

/-- Art. 30(3): the maximum duration in years. -/
def youngFarmerMaxYears : Nat := 5

/-- A Member State's young farmer intervention. -/
structure YoungFarmerScheme where
  /-- Art. 4(6)(a): the upper age limit. -/
  ageLimit : Nat
  /-- Art. 30(3), second subparagraph: payment per hectare or lump sum. -/
  form : Sum (Nat × Option Nat) Nat
  deriving DecidableEq, Repr

/-- A young farmer applicant. -/
structure YoungFarmer where
  /-- Age in the year of the first application for the young farmer payment. -/
  ageAtFirstApplication : Nat
  /-- Claim year of the first application. -/
  firstClaimYear : Nat
  /-- Newly set up for the first time as head of the holding (Art. 30(2), Art. 4(6)(b)). -/
  newlySetUp : Bool
  /-- Meets the training or skills conditions (Art. 4(6)(c)). -/
  skills : Bool
  /-- Entitled to a BISS payment (Art. 30(2)). -/
  entitledToBiss : Bool
  deriving DecidableEq, Repr

/-- Art. 30(2) and (3): eligibility for a claim year. -/
def youngFarmerEligible (s : YoungFarmerScheme) (f : YoungFarmer) (claimYear : Nat) : Bool :=
  youngFarmerAgeLimitLawful s.ageLimit && decide (f.ageAtFirstApplication ≤ s.ageLimit) &&
    f.newlySetUp && f.skills && f.entitledToBiss && decide (f.firstClaimYear ≤ claimYear) &&
    decide (claimYear < f.firstClaimYear + youngFarmerMaxYears)

/-- Art. 30(3): the payment for a claim year (0 if not eligible). Per hectare: (amount per
    hectare, optional maximum area in ares); areas in ares, rounded down. -/
def youngFarmerPayment (s : YoungFarmerScheme) (f : YoungFarmer) (claimYear areaAres : Nat) :
    Nat :=
  if youngFarmerEligible s f claimYear then
    match s.form with
    | .inl (rate, none) => rate * areaAres / 100
    | .inl (rate, some maxAres) => rate * min areaAres maxAres / 100
    | .inr lump => lump
  else 0

/-- Art. 30(3): never more than five years of support. -/
theorem youngFarmer_five_years (s : YoungFarmerScheme) (f : YoungFarmer) (y : Nat)
    (h : youngFarmerEligible s f y = true) :
    f.firstClaimYear ≤ y ∧ y - f.firstClaimYear < 5 := by
  simp only [youngFarmerEligible, Bool.and_eq_true, decide_eq_true_eq, youngFarmerMaxYears]
    at h
  have := of_decide_eq_true h.2
  omega

/-- Art. 30(3): no payment in the sixth year. -/
theorem youngFarmer_sixth_year (s : YoungFarmerScheme) (f : YoungFarmer) (area : Nat) :
    youngFarmerPayment s f (f.firstClaimYear + 5) area = 0 := by
  simp [youngFarmerPayment, youngFarmerEligible, youngFarmerMaxYears]

/-- Art. 4(6)(a): an applicant older than 40 at the first application is never eligible. -/
theorem youngFarmer_over_40 (s : YoungFarmerScheme) (f : YoungFarmer) (y : Nat)
    (h : 40 < f.ageAtFirstApplication) : youngFarmerEligible s f y = false := by
  simp only [youngFarmerEligible, youngFarmerAgeLimitLawful]
  by_cases h1 : 35 ≤ s.ageLimit ∧ s.ageLimit ≤ 40
  · have : ¬ f.ageAtFirstApplication ≤ s.ageLimit := by omega
    simp [this]
  · simp [h1]

/-- Art. 95(1) and Annex XII: the amount reserved for young farmers reaches the Annex XII
    minimum for the Member State and year (an input). -/
def youngFarmerReserveLawful (reserved annexXII : Nat) : Bool := decide (annexXII ≤ reserved)

end EuLaw.Agriculture.CAP.DirectPayments
