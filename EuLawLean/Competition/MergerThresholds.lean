/-!
# Regulation (EC) No 139/2004 (EU Merger Regulation): Community dimension, Art. 1

Source: OJ L 24, 29.1.2004, p. 1,
<http://publications.europa.eu/resource/celex/32004R0139>, text retrieved from CELLAR on
10 December 2026. The only consolidated version in CELLAR is 02004R0139-20040218 (the original
text with its corrigendum): Art. 1 has never been amended, and the Council has never used its
power under Art. 1(5) to revise the Art. 1(3) thresholds.

* Art. 1(2): a concentration has a Community dimension where (a) the combined aggregate
  worldwide turnover of all the undertakings concerned is more than EUR 5 000 million; and
  (b) the aggregate Community-wide turnover of each of at least two of the undertakings concerned
  is more than EUR 250 million, unless each of the undertakings concerned achieves more than
  two-thirds of its aggregate Community-wide turnover within one and the same Member State.
* Art. 1(3): a concentration that does not meet the Art. 1(2) thresholds has a Community
  dimension where (a) combined worldwide turnover is more than EUR 2 500 million; (b) in each
  of at least three Member States, the combined aggregate turnover of all the undertakings
  concerned is more than EUR 100 million; (c) in each of at least three Member States included
  for the purpose of point (b), the aggregate turnover of each of at least two of the
  undertakings concerned is more than EUR 25 million; and (d) the aggregate Community-wide
  turnover of each of at least two of the undertakings concerned is more than EUR 100 million;
  with the same two-thirds exception.

## Status on 10 December 2026

* No amendment of Regulation 139/2004 has been adopted or proposed. The Commission's review of
  its substantive merger guidelines produced draft Merger Guidelines (published 30 April 2026,
  consultation closed 26 June 2026), to replace the 2004 horizontal and 2008 non-horizontal
  guidelines; final adoption was announced for Q4 2026 and had not been found at the date of
  retrieval. The guidelines concern the substantive assessment (Art. 2), not jurisdiction, and
  are not modelled.
* Below-threshold deals: see `EuLaw.Competition.MergerProcedure` (Art. 22 after Illumina/Grail).

## Modelling

Turnover figures are natural numbers of euros, computed under Art. 5 (see
`EuLaw.Competition.Turnover`); "more than" is strict. EEA turnover (relevant to the cooperation
with the EFTA Surveillance Authority under Art. 57 of the EEA Agreement and its Protocol 24) is
not modelled.
An undertaking concerned is represented by its worldwide turnover, its Union-wide turnover and
its turnover in each Member State; `Undertaking.Valid` requires the national figures to add up to
at most the Union figure, and that to at most the worldwide figure.

The two-thirds rule: "achieves more than two-thirds of its aggregate Community-wide turnover
within one and the same Member State" is `3 * national > 2 * union` (exact, no rounding), and
it must hold for each undertaking concerned, with the same Member State for all.
-/

namespace EuLaw.Competition

/-- The 27 Member States (Commission country codes; Greece is `EL`). -/
inductive MemberState where
  | AT | BE | BG | CY | CZ | DE | DK | EE | EL | ES | FI | FR | HR | HU
  | IE | IT | LT | LU | LV | MT | NL | PL | PT | RO | SE | SI | SK
  deriving DecidableEq, Repr

/-- All Member States. -/
def MemberState.all : List MemberState :=
  [.AT, .BE, .BG, .CY, .CZ, .DE, .DK, .EE, .EL, .ES, .FI, .FR, .HR, .HU,
   .IE, .IT, .LT, .LU, .LV, .MT, .NL, .PL, .PT, .RO, .SE, .SI, .SK]

theorem MemberState.mem_all (m : MemberState) : m ∈ MemberState.all := by
  cases m <;> simp [MemberState.all]

/-- EUR 1 million, in euros. -/
def million : Nat := 1000000

/-- An undertaking concerned, with its aggregate turnover (Art. 5) in euros. -/
structure Undertaking where
  /-- Aggregate worldwide turnover. -/
  worldwide : Nat
  /-- Aggregate Community-wide (Union-wide) turnover. -/
  union : Nat
  /-- Aggregate turnover in each Member State. -/
  national : MemberState → Nat

/-- Sum of the national turnovers over all Member States. -/
def Undertaking.nationalSum (u : Undertaking) : Nat :=
  MemberState.all.foldr (fun m acc => u.national m + acc) 0

/-- Consistent figures: national turnovers add up to at most the Union turnover, which is at
    most the worldwide turnover. -/
def Undertaking.Valid (u : Undertaking) : Prop := u.nationalSum ≤ u.union ∧ u.union ≤ u.worldwide

instance (u : Undertaking) : Decidable u.Valid := inferInstanceAs (Decidable (_ ∧ _))

/-- `u` has no more turnover than `v` on every figure. -/
def Undertaking.Le (u v : Undertaking) : Prop :=
  u.worldwide ≤ v.worldwide ∧ u.union ≤ v.union ∧ ∀ m, u.national m ≤ v.national m

/-! ## The thresholds -/

/-- Combined aggregate worldwide turnover of all the undertakings concerned. -/
def combinedWorldwide (us : List Undertaking) : Nat := us.foldr (fun u acc => u.worldwide + acc) 0

/-- Combined aggregate turnover of all the undertakings concerned in Member State `m`. -/
def combinedNational (us : List Undertaking) (m : MemberState) : Nat :=
  us.foldr (fun u acc => u.national m + acc) 0

/-- Number of undertakings concerned with Union-wide turnover above `t`. -/
def countUnionAbove (t : Nat) (us : List Undertaking) : Nat := us.countP (fun u => t < u.union)

/-- Number of undertakings concerned with turnover in `m` above `t`. -/
def countNationalAbove (t : Nat) (m : MemberState) (us : List Undertaking) : Nat :=
  us.countP (fun u => t < u.national m)

/-- `u` achieves more than two-thirds of its Union-wide turnover in Member State `m`. -/
def Undertaking.twoThirdsIn (u : Undertaking) (m : MemberState) : Bool :=
  2 * u.union < 3 * u.national m

/-- The two-thirds exception (final part of Art. 1(2) and 1(3)): each undertaking concerned
    achieves more than two-thirds of its Union-wide turnover in one and the same Member State. -/
def twoThirdsRule (us : List Undertaking) : Bool :=
  MemberState.all.any (fun m => us.all (fun u => u.twoThirdsIn m))

/-- Art. 1(2)(a) and (b), without the two-thirds exception. -/
def art1_2Thresholds (us : List Undertaking) : Bool :=
  decide (5000 * million < combinedWorldwide us) && decide (2 ≤ countUnionAbove (250 * million) us)

/-- Art. 1(3)(b) and (c): a Member State where the undertakings concerned together have more
    than EUR 100 million and at least two of them more than EUR 25 million each. -/
def qualifyingState (us : List Undertaking) (m : MemberState) : Bool :=
  decide (100 * million < combinedNational us m) && decide (2 ≤ countNationalAbove (25 * million) m us)

/-- Number of Member States qualifying under Art. 1(3)(b) and (c). -/
def qualifyingStates (us : List Undertaking) : Nat := MemberState.all.countP (qualifyingState us)

/-- Art. 1(3)(a) to (d), without the two-thirds exception. -/
def art1_3Thresholds (us : List Undertaking) : Bool :=
  decide (2500 * million < combinedWorldwide us) && decide (3 ≤ qualifyingStates us) &&
    decide (2 ≤ countUnionAbove (100 * million) us)

/-- Art. 1(2): Community dimension under the primary thresholds. -/
def art1_2 (us : List Undertaking) : Bool := art1_2Thresholds us && !twoThirdsRule us

/-- Art. 1(3): Community dimension under the alternative thresholds, for a concentration that
    does not meet the Art. 1(2) thresholds. -/
def art1_3 (us : List Undertaking) : Bool := !art1_2 us && art1_3Thresholds us && !twoThirdsRule us

/-- Art. 1: Community dimension. -/
def communityDimension (us : List Undertaking) : Bool := art1_2 us || art1_3 us

/-! ## Theorems -/

/-- Art. 1(2) and 1(3) together: Community dimension is reached by meeting either set of
    thresholds, provided the two-thirds exception does not apply (the "does not meet the
    thresholds laid down in paragraph 2" condition of Art. 1(3) makes no difference to the
    result). -/
theorem communityDimension_iff (us : List Undertaking) :
    communityDimension us = true ↔
      (art1_2Thresholds us = true ∨ art1_3Thresholds us = true) ∧ twoThirdsRule us = false := by
  unfold communityDimension art1_3 art1_2
  cases art1_2Thresholds us <;> cases art1_3Thresholds us <;> cases twoThirdsRule us <;> simp

/-- The two-thirds exception excludes Community dimension under both paragraphs. -/
theorem twoThirds_no_dimension {us : List Undertaking} (h : twoThirdsRule us = true) :
    communityDimension us = false := by
  cases hc : communityDimension us
  · rfl
  · have := (communityDimension_iff us).mp hc; rw [h] at this; simp at this

/-- A single undertaking concerned never gives Community dimension: both paragraphs require at
    least two undertakings above the Union-wide threshold. -/
theorem single_no_dimension (u : Undertaking) : communityDimension [u] = false := by
  have hc : ∀ t, countUnionAbove t [u] ≤ 1 := fun t => List.countP_le_length
  have h2 : art1_2Thresholds [u] = false := by
    have := hc (250 * million)
    simp only [art1_2Thresholds, Bool.and_eq_false_iff, decide_eq_false_iff_not]; right; omega
  have h3 : art1_3Thresholds [u] = false := by
    have := hc (100 * million)
    simp only [art1_3Thresholds, Bool.and_eq_false_iff, decide_eq_false_iff_not]; right; omega
  cases hc : communityDimension [u]
  · rfl
  · have := (communityDimension_iff [u]).mp hc; rw [h2, h3] at this; simp at this

/-- Art. 1(2)(a) implies Art. 1(3)(a): the worldwide threshold of paragraph 3 is lower. -/
theorem art1_2a_imp_art1_3a {us : List Undertaking} (h : 5000 * million < combinedWorldwide us) :
    2500 * million < combinedWorldwide us := by unfold million at *; omega

theorem countP_le_of_imp {α : Type} (p q : α → Bool) (h : ∀ a, p a = true → q a = true) :
    ∀ l : List α, l.countP p ≤ l.countP q
  | [] => by simp
  | a :: l => by
    have ih := countP_le_of_imp p q h l
    simp only [List.countP_cons]
    cases hp : p a <;> cases hq : q a <;> simp_all <;> omega

/-- Art. 1(2)(b) implies Art. 1(3)(d): the Union-wide threshold of paragraph 3 is lower. -/
theorem art1_2b_imp_art1_3d (us : List Undertaking)
    (h : 2 ≤ countUnionAbove (250 * million) us) : 2 ≤ countUnionAbove (100 * million) us :=
  Nat.le_trans h (countP_le_of_imp _ _ (fun u hu => by
    simp only [decide_eq_true_eq] at hu ⊢; unfold million at *; omega) us)

/-- A concentration meeting the Art. 1(2) thresholds also meets those of Art. 1(3) as soon as
    three Member States qualify under Art. 1(3)(b) and (c). -/
theorem art1_2_imp_art1_3 {us : List Undertaking} (h : art1_2Thresholds us = true)
    (h3 : 3 ≤ qualifyingStates us) : art1_3Thresholds us = true := by
  simp only [art1_2Thresholds, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [art1_3Thresholds, Bool.and_eq_true, decide_eq_true_eq]
  exact ⟨⟨art1_2a_imp_art1_3a h.1, h3⟩, art1_2b_imp_art1_3d us h.2⟩

/-! ## Monotonicity -/

/-- Pointwise comparison of two lists of undertakings concerned. -/
def LeAll : List Undertaking → List Undertaking → Prop
  | [], [] => True
  | u :: us, v :: vs => u.Le v ∧ LeAll us vs
  | _, _ => False

theorem combinedWorldwide_mono : ∀ {us vs : List Undertaking}, LeAll us vs →
    combinedWorldwide us ≤ combinedWorldwide vs
  | [], [], _ => Nat.le_refl _
  | _ :: _, _ :: _, ⟨h, hs⟩ => by
    have := combinedWorldwide_mono hs
    simp only [combinedWorldwide, List.foldr_cons] at *; have := h.1; omega

theorem combinedNational_mono (m : MemberState) : ∀ {us vs : List Undertaking}, LeAll us vs →
    combinedNational us m ≤ combinedNational vs m
  | [], [], _ => Nat.le_refl _
  | _ :: _, _ :: _, ⟨h, hs⟩ => by
    have := combinedNational_mono m hs
    simp only [combinedNational, List.foldr_cons] at *; have := h.2.2 m; omega

theorem countP_mono_LeAll (p : Undertaking → Bool)
    (hp : ∀ u v, u.Le v → p u = true → p v = true) :
    ∀ {us vs : List Undertaking}, LeAll us vs → us.countP p ≤ vs.countP p
  | [], [], _ => Nat.le_refl _
  | u :: _, v :: _, ⟨h, hs⟩ => by
    have ih := countP_mono_LeAll p hp hs
    simp only [List.countP_cons]
    cases hu : p u
    · cases p v <;> simp <;> omega
    · simp [hp u v h hu]; omega

theorem countUnionAbove_mono (t : Nat) {us vs : List Undertaking} (h : LeAll us vs) :
    countUnionAbove t us ≤ countUnionAbove t vs :=
  countP_mono_LeAll _ (fun _ _ hle hu => by
    simp only [decide_eq_true_eq] at hu ⊢; exact Nat.lt_of_lt_of_le hu hle.2.1) h

theorem countNationalAbove_mono (t : Nat) (m : MemberState) {us vs : List Undertaking}
    (h : LeAll us vs) : countNationalAbove t m us ≤ countNationalAbove t m vs :=
  countP_mono_LeAll _ (fun _ _ hle hu => by
    simp only [decide_eq_true_eq] at hu ⊢; exact Nat.lt_of_lt_of_le hu (hle.2.2 m)) h

/-- The Art. 1(2) thresholds are monotone: more turnover never takes a concentration out of
    them. -/
theorem art1_2Thresholds_mono {us vs : List Undertaking} (h : LeAll us vs)
    (hu : art1_2Thresholds us = true) : art1_2Thresholds vs = true := by
  simp only [art1_2Thresholds, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨Nat.lt_of_lt_of_le hu.1 (combinedWorldwide_mono h),
    Nat.le_trans hu.2 (countUnionAbove_mono _ h)⟩

theorem qualifyingStates_mono {us vs : List Undertaking} (h : LeAll us vs) :
    qualifyingStates us ≤ qualifyingStates vs :=
  countP_le_of_imp _ _ (fun m hm => by
    simp only [qualifyingState, Bool.and_eq_true, decide_eq_true_eq] at hm ⊢
    exact ⟨Nat.lt_of_lt_of_le hm.1 (combinedNational_mono m h),
      Nat.le_trans hm.2 (countNationalAbove_mono _ m h)⟩) _

/-- The Art. 1(3) thresholds are monotone. -/
theorem art1_3Thresholds_mono {us vs : List Undertaking} (h : LeAll us vs)
    (hu : art1_3Thresholds us = true) : art1_3Thresholds vs = true := by
  simp only [art1_3Thresholds, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨⟨Nat.lt_of_lt_of_le hu.1.1 (combinedWorldwide_mono h),
    Nat.le_trans hu.1.2 (qualifyingStates_mono h)⟩, Nat.le_trans hu.2 (countUnionAbove_mono _ h)⟩

/-- The two-thirds exception is the only source of non-monotonicity: if the larger figures do
    not fall under it, Community dimension is preserved. -/
theorem communityDimension_mono_of_not_twoThirds {us vs : List Undertaking} (h : LeAll us vs)
    (hu : communityDimension us = true) (hv : twoThirdsRule vs = false) :
    communityDimension vs = true := by
  rw [communityDimension_iff] at *
  refine ⟨?_, hv⟩
  rcases hu.1 with h2 | h3
  · exact Or.inl (art1_2Thresholds_mono h h2)
  · exact Or.inr (art1_3Thresholds_mono h h3)

/-! ### Counterexample: Community dimension is not monotone in turnover -/

/-- Undertaking A before: EUR 6 000 million worldwide, EUR 300 million in the Union, half in
    Germany and half in France. -/
def cexA : Undertaking :=
  ⟨6000 * million, 300 * million, fun m => match m with
    | .DE => 150 * million | .FR => 150 * million | _ => 0⟩

/-- Undertaking A after growing in Germany: EUR 500 million in the Union, of which 350 in
    Germany (70 %, more than two-thirds). -/
def cexA' : Undertaking :=
  ⟨6200 * million, 500 * million, fun m => match m with
    | .DE => 350 * million | .FR => 150 * million | _ => 0⟩

/-- Undertaking B: EUR 400 million worldwide, all of it in Germany. -/
def cexB : Undertaking :=
  ⟨400 * million, 400 * million, fun m => match m with | .DE => 400 * million | _ => 0⟩

theorem cex_valid : cexA.Valid ∧ cexA'.Valid ∧ cexB.Valid := by decide

theorem cex_le : LeAll [cexA, cexB] [cexA', cexB] := by
  refine ⟨⟨by decide, by decide, fun m => ?_⟩, ⟨by decide, by decide, fun _ => Nat.le_refl _⟩,
    trivial⟩
  cases m <;> decide

theorem cex_before : communityDimension [cexA, cexB] = true := by decide

theorem cex_after : communityDimension [cexA', cexB] = false := by decide

/-- Community dimension is not monotone in turnover: an undertaking that grows (in every
    figure, consistently) can take a concentration out of the Regulation, because the growth
    concentrates its Union turnover in the Member State where the other party also achieves
    more than two-thirds of its own. -/
theorem communityDimension_not_monotone :
    ¬ ∀ us vs : List Undertaking, (∀ u ∈ us, u.Valid) → (∀ v ∈ vs, v.Valid) → LeAll us vs →
      communityDimension us = true → communityDimension vs = true := by
  intro hmono
  have := hmono [cexA, cexB] [cexA', cexB]
    (by intro u hu; simp at hu; rcases hu with rfl | rfl <;> decide)
    (by intro u hu; simp at hu; rcases hu with rfl | rfl <;> decide) cex_le cex_before
  rw [cex_after] at this; exact absurd this (by decide)

end EuLaw.Competition
