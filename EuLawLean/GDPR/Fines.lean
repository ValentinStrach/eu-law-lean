/-!
# Regulation (EU) 2016/679 (GDPR): administrative fines, Art. 83

Source: OJ L 119, 4.5.2016, p. 1,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32016R0679>, text retrieved from
CELLAR on 10 December 2026, unamended at that date. Regulation (EU) 2025/2518 (additional
procedural rules on the enforcement of the GDPR, applicable from 2 April 2027) adds procedure for
cross-border cases (for example preliminary findings listing the Art. 83(2) elements a lead
authority intends to rely on) but does not amend Art. 83. The Digital Omnibus proposal
COM(2025) 837 does not touch Art. 83 and is not adopted (see `EuLaw.GDPR.Rights`).

* Art. 83(3): for the same or linked processing operations infringing several provisions, the
  total amount does not exceed the amount specified for the gravest infringement.
* Art. 83(4): up to EUR 10 000 000, or for an undertaking up to 2 % of the total worldwide annual
  turnover of the preceding financial year, whichever is higher, for (a) obligations of the
  controller and processor under Arts. 8, 11, 25 to 39, 42 and 43; (b) obligations of the
  certification body under Arts. 42 and 43; (c) obligations of the monitoring body under
  Art. 41(4).
* Art. 83(5): up to EUR 20 000 000 or 4 %, whichever is higher, for (a) the basic principles,
  including conditions for consent, under Arts. 5, 6, 7 and 9; (b) data subjects' rights under
  Arts. 12 to 22; (c) transfers under Arts. 44 to 49; (d) obligations under Member State law
  adopted under Chapter IX (Arts. 85 to 91); (e) non-compliance with an order, limitation or
  suspension under Art. 58(2), or failure to provide access under Art. 58(1).
* Art. 83(6): non-compliance with an order under Art. 58(2): EUR 20 000 000 or 4 %.
* Art. 83(7): each Member State may lay down whether and to what extent fines may be imposed on
  its public authorities and bodies.

## EDPB Guidelines 04/2022

EDPB Guidelines 04/2022 on the calculation of administrative fines under the GDPR, version 2.1
(adopted 24 May 2023, minor correction 29 June 2023),
<https://www.edpb.europa.eu/system/files/2023-06/edpb_guidelines_042022_calculationofadministrativefines_en.pdf>.
Five steps: (1) identify the processing operations and the infringements, applying Art. 83(3);
(2) find the starting point; (3) aggravating and mitigating circumstances; (4) the legal maximum;
(5) effectiveness, proportionality and dissuasiveness. Only step 2 and step 4 are computed here.

Step 2 (Chapter 4), checked against the text:
* para. 60: seriousness low: starting amount between 0 and 10 % of the applicable legal maximum;
  medium: 10 to 20 %; high: 20 to 100 %.
* paras. 65 and 66: for undertakings, the authority "may consider" proceeding on the basis of a
  share of that starting amount by annual turnover: up to EUR 2m: 0.2 to 0.4 %; EUR 2m up until
  10m: 0.3 to 2 %; 10m up until 50m: 1.5 to 10 %; 50m up until 100m: 8 to 20 %; 100m up until
  250m: 15 to 50 %; 250m up until 500m: 40 to 100 %; above 500m: no adjustment (the size is
  already reflected in the dynamic maximum).
Step 4 (Chapter 6.1): the static maximum applies unless the turnover-based one is higher, which
happens when turnover exceeds EUR 500 million (footnote 49). Example 8c: a body that is not an
undertaking is subject to the static maximum, unless the Member State has laid down other rules
under Art. 83(7).

Arithmetic and rounding: amounts are natural numbers of euros. A percentage `p` of `x` is
`x * p / 100`, rounded down (in favour of the person fined); the turnover adjustments are in
tenths of a percent (per mille) because of the 0.2 %, 0.3 % and 1.5 % bounds, and the adjusted
starting range is `max * s * a / 100000`, rounded down, with one division only.

Assumptions:
* Whether the offender is an undertaking (in the sense of Arts. 101 and 102 TFEU, recital 150),
  and its total worldwide annual turnover of the preceding financial year, are inputs.
* Turnover tiers: "up until" is read as "not exceeding" (paras. 65 and 66 say "an annual turnover
  not exceeding 2 million euros", etc.), so EUR 10m exactly falls in the 2m-10m tier.
* The turnover adjustment is applied whenever the offender is an undertaking; the guidelines
  leave it to the authority's discretion (para. 68).
* Art. 83(7): a national rule for public authorities is represented as a national maximum
  (0 if no fine may be imposed, as under § 43(3) of the German BDSG); the fine never exceeds the
  GDPR static maximum. Without a national rule, the static maximum applies (Example 8c).
* Art. 41(4) and Arts. 42 and 43: only infringements of those articles by the bodies or persons
  named in Art. 83(4) are concerned; the article number is taken as given.
* Art. 83(3) is applied to a list of infringements already found to concern the same or linked
  processing operations.

Not modelled: steps 3 and 5 (Art. 83(2) factors), the concept of undertaking and group turnover
(Chapter 6.2), Art. 84 penalties, fines under national procedural law (Art. 83(8), (9)).
-/

namespace EuLaw.GDPR.Fines

/-! ## Infringements and tiers -/

/-- The infringed provision. -/
inductive Infringement where
  /-- An obligation under the given article of the GDPR. -/
  | article (n : Nat)
  /-- Art. 83(5)(d): obligations under Member State law adopted under Chapter IX. -/
  | memberStateLawChapterIX
  /-- Art. 83(5)(e), 83(6): non-compliance with an order, limitation or suspension under
      Art. 58(2). -/
  | order58_2
  /-- Art. 83(5)(e): failure to provide access in violation of Art. 58(1). -/
  | access58_1
  deriving DecidableEq, Repr

/-- The fining tiers. -/
inductive Tier where
  /-- Art. 83(4): EUR 10 million or 2 %. -/
  | lower
  /-- Art. 83(5) and (6): EUR 20 million or 4 %. -/
  | upper
  deriving DecidableEq, Repr

/-- Art. 83(4) and (5): the tier of an infringement; `none` if Art. 83 does not cover it
    (Art. 84 penalties may apply). -/
def Infringement.tier : Infringement → Option Tier
  | .article n =>
      if n = 8 ∨ n = 11 ∨ (25 ≤ n ∧ n ≤ 39) ∨ n = 41 ∨ n = 42 ∨ n = 43 then some .lower
      else if n = 5 ∨ n = 6 ∨ n = 7 ∨ n = 9 ∨ (12 ≤ n ∧ n ≤ 22) ∨ (44 ≤ n ∧ n ≤ 49) then
        some .upper
      else none
  | .memberStateLawChapterIX => some .upper
  | .order58_2 => some .upper
  | .access58_1 => some .upper

/-- Static maximum in euros. -/
def Tier.fixed : Tier → Nat
  | .lower => 10000000
  | .upper => 20000000

/-- Turnover-based maximum, in percent. -/
def Tier.percent : Tier → Nat
  | .lower => 2
  | .upper => 4

/-- Gravity order: `upper` is the graver tier. -/
def Tier.max : Tier → Tier → Tier
  | .lower, t => t
  | .upper, _ => .upper

/-! ## The legal maximum (step 4) -/

/-- Who is fined. -/
inductive Offender where
  /-- An undertaking with the given total worldwide annual turnover of the preceding financial
      year, in euros. -/
  | undertaking (turnover : Nat)
  /-- A controller or processor that is not an undertaking (EDPB Example 8c). -/
  | nonUndertaking
  /-- Art. 83(7): a public authority or body; `some m` if the Member State caps fines at `m`
      euros (0: no fines), `none` if it has laid down no rule. -/
  | publicAuthority (nationalCap : Option Nat)
  deriving DecidableEq, Repr

/-- `p` percent of `x`, rounded down. -/
def pct (x p : Nat) : Nat := x * p / 100

/-- Art. 83(4)-(7): the maximum fine for one infringement of the given tier. -/
def cap (t : Tier) : Offender → Nat
  | .undertaking turnover => max t.fixed (pct turnover t.percent)
  | .nonUndertaking => t.fixed
  | .publicAuthority none => t.fixed
  | .publicAuthority (some m) => min m t.fixed

/-- Art. 83(3): the maximum total fine for infringements in the same or linked processing
    operations: the amount for the gravest infringement. -/
def totalCap (infs : List Infringement) (o : Offender) : Nat :=
  (infs.filterMap Infringement.tier).foldr (fun t acc => max (cap t o) acc) 0

/-- Art. 83(3): the total fine is within the legal maximum. -/
def totalLawful (infs : List Infringement) (o : Offender) (total : Nat) : Bool :=
  decide (total ≤ totalCap infs o)

/-! ## The starting point (step 2) -/

/-- EDPB 04/2022 para. 60: seriousness of the infringement. -/
inductive Seriousness where
  | low | medium | high
  deriving DecidableEq, Repr

/-- Para. 60: starting amount range, in percent of the legal maximum. -/
def Seriousness.range : Seriousness → Nat × Nat
  | .low => (0, 10)
  | .medium => (10, 20)
  | .high => (20, 100)

/-- Paras. 65 and 66: share of the starting amount by turnover, in per mille. -/
def turnoverAdjustment (turnover : Nat) : Nat × Nat :=
  if turnover ≤ 2000000 then (2, 4)
  else if turnover ≤ 10000000 then (3, 20)
  else if turnover ≤ 50000000 then (15, 100)
  else if turnover ≤ 100000000 then (80, 200)
  else if turnover ≤ 250000000 then (150, 500)
  else if turnover ≤ 500000000 then (400, 1000)
  else (1000, 1000)

/-- The adjustment applies to undertakings only. -/
def Offender.adjustment : Offender → Nat × Nat
  | .undertaking turnover => turnoverAdjustment turnover
  | _ => (1000, 1000)

/-- Step 2: range of the starting amount for further calculation, in euros (lower bound,
    upper bound), for a single infringement of tier `t`. -/
def startingRange (t : Tier) (o : Offender) (s : Seriousness) : Nat × Nat :=
  let m := cap t o
  (m * s.range.1 * o.adjustment.1 / 100000, m * s.range.2 * o.adjustment.2 / 100000)

/-! ## Theorems -/

/-- Art. 83(4)-(6): for an undertaking, the cap is the higher of the fixed amount and the
    percentage of turnover. -/
theorem cap_undertaking (t : Tier) (turnover : Nat) :
    cap t (.undertaking turnover) = max t.fixed (turnover * t.percent / 100) := rfl

/-- Art. 83(4)-(6): an undertaking can always be fined at least the fixed amount. -/
theorem fixed_le_cap_undertaking (t : Tier) (turnover : Nat) :
    t.fixed ≤ cap t (.undertaking turnover) := Nat.le_max_left _ _

/-- The cap never decreases with turnover. -/
theorem cap_mono_turnover (t : Tier) {a b : Nat} (h : a ≤ b) :
    cap t (.undertaking a) ≤ cap t (.undertaking b) := by
  simp only [cap, pct]
  have : a * t.percent / 100 ≤ b * t.percent / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  omega

/-- Above EUR 500 million of turnover, the cap is the percentage. -/
theorem cap_dynamic (t : Tier) (turnover : Nat) (h : 500000000 ≤ turnover) :
    cap t (.undertaking turnover) = turnover * t.percent / 100 := by
  cases t <;> simp only [cap, pct, Tier.fixed, Tier.percent] <;> omega

/-- Up to EUR 500 million of turnover, the cap is the fixed amount (EDPB footnote 49). -/
theorem cap_static (t : Tier) (turnover : Nat) (h : turnover ≤ 500000000) :
    cap t (.undertaking turnover) = t.fixed := by
  cases t <;> simp only [cap, pct, Tier.fixed, Tier.percent] <;> omega

/-- Art. 83(5) never allows less than Art. 83(4). -/
theorem cap_lower_le_upper (o : Offender) : cap .lower o ≤ cap .upper o := by
  cases o with
  | undertaking turnover =>
    simp only [cap, pct, Tier.fixed, Tier.percent]
    have : turnover * 2 / 100 ≤ turnover * 4 / 100 :=
      Nat.div_le_div_right (Nat.mul_le_mul_left _ (by decide))
    omega
  | nonUndertaking => decide
  | publicAuthority n => cases n <;> simp [cap, Tier.fixed] <;> omega

/-- Every cap is at most the Art. 83(5) cap. -/
theorem cap_le_upper (t : Tier) (o : Offender) : cap t o ≤ cap .upper o := by
  cases t
  · exact cap_lower_le_upper o
  · exact Nat.le_refl _

/-- A body that is not an undertaking is never fined more than EUR 20 million. -/
theorem nonUndertaking_le_twenty_million (t : Tier) : cap t .nonUndertaking ≤ 20000000 := by
  cases t <;> decide

/-- Art. 83(7): no fine on a public authority where national law excludes fines. -/
theorem publicAuthority_excluded (t : Tier) : cap t (.publicAuthority (some 0)) = 0 := by
  simp [cap]

theorem foldr_max_ge (f : Tier → Nat) (l : List Tier) (t : Tier) (h : t ∈ l) :
    f t ≤ l.foldr (fun t acc => max (f t) acc) 0 := by
  induction l with
  | nil => simp at h
  | cons x xs ih =>
    simp only [List.foldr_cons]
    rcases List.mem_cons.mp h with h | h
    · subst h; exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih h) (Nat.le_max_right _ _)

theorem foldr_max_le (f : Tier → Nat) (l : List Tier) (b : Nat) (h : ∀ t ∈ l, f t ≤ b) :
    l.foldr (fun t acc => max (f t) acc) 0 ≤ b := by
  induction l with
  | nil => exact Nat.zero_le _
  | cons x xs ih =>
    simp only [List.foldr_cons]
    exact Nat.max_le.mpr ⟨h x (List.mem_cons_self ..),
      ih fun t ht => h t (List.mem_cons_of_mem _ ht)⟩

theorem foldr_max_mem (f : Tier → Nat) (l : List Tier) (hl : l ≠ []) :
    ∃ t ∈ l, l.foldr (fun t acc => max (f t) acc) 0 = f t := by
  induction l with
  | nil => exact absurd rfl hl
  | cons x xs ih =>
    simp only [List.foldr_cons]
    cases xs with
    | nil => exact ⟨x, List.mem_cons_self .., by simp⟩
    | cons y ys =>
      obtain ⟨t, ht, he⟩ := ih (by simp)
      rw [he]
      by_cases hc : f t ≤ f x
      · exact ⟨x, List.mem_cons_self .., Nat.max_eq_left hc⟩
      · exact ⟨t, List.mem_cons_of_mem _ ht, Nat.max_eq_right (by omega)⟩

/-- Art. 83(3): the total cap is at least the cap of each infringement covered by Art. 83. -/
theorem cap_le_totalCap (infs : List Infringement) (o : Offender) (i : Infringement)
    (t : Tier) (hi : i ∈ infs) (ht : i.tier = some t) : cap t o ≤ totalCap infs o :=
  foldr_max_ge (fun t => cap t o) _ t (List.mem_filterMap.mpr ⟨i, hi, ht⟩)

/-- Art. 83(3): the total cap is the cap of the gravest infringement: it is the cap of one of
    the infringements (if any is covered by Art. 83). -/
theorem totalCap_is_gravest (infs : List Infringement) (o : Offender)
    (h : infs.filterMap Infringement.tier ≠ []) :
    ∃ i ∈ infs, ∃ t, i.tier = some t ∧ totalCap infs o = cap t o := by
  obtain ⟨t, ht, he⟩ := foldr_max_mem (fun t => cap t o) _ h
  obtain ⟨i, hi, hit⟩ := List.mem_filterMap.mp ht
  exact ⟨i, hi, t, hit, he⟩

/-- Art. 83(3): several infringements never allow more than the Art. 83(5) maximum. -/
theorem totalCap_le_upper (infs : List Infringement) (o : Offender) :
    totalCap infs o ≤ cap .upper o :=
  foldr_max_le _ _ _ fun t _ => cap_le_upper t o

/-- Art. 83(3): adding infringements of the same tier does not raise the maximum. -/
theorem totalCap_one_tier (infs : List Infringement) (o : Offender) (t : Tier)
    (h : ∀ i ∈ infs, i.tier = some t ∨ i.tier = none) : totalCap infs o ≤ cap t o := by
  apply foldr_max_le
  intro t' ht'
  obtain ⟨i, hi, hit⟩ := List.mem_filterMap.mp ht'
  rcases h i hi with h | h <;> rw [h] at hit <;> cases hit
  exact Nat.le_refl _

/-- Art. 83(5)(b): every right of Arts. 12 to 22 is in the upper tier. -/
theorem rights_upper (n : Nat) (h1 : 12 ≤ n) (h2 : n ≤ 22) :
    (Infringement.article n).tier = some .upper := by
  simp only [Infringement.tier]
  split
  · omega
  · split
    · rfl
    · omega

/-- Art. 83(4)(a): security (Art. 32) and breach notification (Arts. 33, 34) are in the lower
    tier. -/
theorem security_breach_lower :
    (Infringement.article 32).tier = some .lower ∧ (Infringement.article 33).tier = some .lower ∧
    (Infringement.article 34).tier = some .lower := by decide

/-- Step 2: the starting range is ordered and within [0, legal maximum]. -/
theorem startingRange_le_cap (t : Tier) (o : Offender) (s : Seriousness) :
    (startingRange t o s).1 ≤ (startingRange t o s).2 ∧ (startingRange t o s).2 ≤ cap t o := by
  have hs : s.range.1 ≤ s.range.2 ∧ s.range.2 ≤ 100 := by cases s <;> decide
  have ha : o.adjustment.1 ≤ o.adjustment.2 ∧ o.adjustment.2 ≤ 1000 := by
    cases o with
    | undertaking turnover =>
      simp only [Offender.adjustment, turnoverAdjustment]
      repeat (first | decide | split)
    | nonUndertaking => decide
    | publicAuthority _ => simp [Offender.adjustment]
  simp only [startingRange]
  constructor
  · exact Nat.div_le_div_right
      (Nat.mul_le_mul (Nat.mul_le_mul_left _ hs.1) ha.1)
  · apply Nat.div_le_of_le_mul
    have : cap t o * s.range.2 * o.adjustment.2 ≤ cap t o * 100 * 1000 :=
      Nat.mul_le_mul (Nat.mul_le_mul_left _ hs.2) ha.2
    omega

end EuLaw.GDPR.Fines
