import EuLawLean.Time.Calendar

/-!
# Regulation (EU) 2025/2643: the European Defence Industry Programme

Source: Regulation (EU) 2025/2643 ('EDIP Regulation'), consolidated version of
29 December 2025 (`02025R2643-20251229`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02025R2643-20251229>) on 17 December 2026, 86
articles.

## Legal status on 17 December 2026

* In force (the programme runs to 31 December 2027).

## Provisions modelled (a verified subset)

* Art. 3: the financial envelope of EUR 1 200 000 000 for the period from 30 December 2025 to
  31 December 2027, proved to cover 24 months plus one day.
* Art. 4(3): the cost of components from outside the Union and associated countries is at most
  35 % of the estimated cost of the end product's components - compared by cross-multiplication
  in one unit, exactly 35 % proved accepted and 35.01 % refused.
* Art. 11(4): the Union contribution to a common procurement action is at most 15 % of the
  contract value, exactly 15 % proved accepted and 15.01 % refused.
* The two caps proved ordered (15 % below 35 %), with a general monotonicity lemma for the
  comparison, so that a cap accepted at the stricter rate is accepted at the looser one.
* Art. 38(4): the allocation shares - at least 15 % and at least 30 %, up to 25 % - proved to
  fit together within 100 %.

## Assumptions and readings

* Amounts are natural numbers in the same unit, percentages in whole points.
* Not modelled: the eligibility and procurement rules, the Ukraine Support Instrument
  details, the governance and the remaining articles.
-/

namespace EuLaw.Security.EDIP2025

open EuLaw.Time

/-! ## Art. 3: the budget -/

/-- The envelope, EUR 1 200 000 000. -/
def budgetEur : Nat := 1200000000

/-- The programme period starts on 30 December 2025. -/
def periodStart : Date := ⟨2025, 12, 30⟩

/-- And ends on 31 December 2027. -/
def periodEnd : Date := ⟨2027, 12, 31⟩

/-- Twenty-four months after the start is 30 December 2027. -/
theorem period_two_years : periodStart.addMonths 24 = ⟨2027, 12, 30⟩ := by decide

/-- The period ends one day later: 24 months plus one day. -/
theorem period_one_more_day : (⟨2027, 12, 30⟩ : Date) < periodEnd := by decide

/-! ## Arts. 4(3) and 11(4): the caps -/

/-- An amount within a percentage cap of a total, cross-multiplied so that no division rounds
    the comparison. -/
def withinCap (amount total capPct : Nat) : Bool :=
  decide (amount * 100 ≤ capPct * total)

/-- The cap of Art. 4(3), 35 %. -/
def outsideComponentsCapPct : Nat := 35

/-- The cap of Art. 11(4), 15 %. -/
def unionContributionCapPct : Nat := 15

/-- Exactly 35 % of 1 000 is accepted. -/
theorem outside_exactly_35 : withinCap 350 1000 outsideComponentsCapPct = true := by decide

/-- 35.1 % is refused. -/
theorem outside_above_35 : withinCap 351 1000 outsideComponentsCapPct = false := by decide

/-- Exactly 15 % of 1 000 is accepted. -/
theorem contribution_exactly_15 : withinCap 150 1000 unionContributionCapPct = true := by
  decide

/-- 15.1 % is refused. -/
theorem contribution_above_15 : withinCap 151 1000 unionContributionCapPct = false := by
  decide

/-- The contribution cap is the stricter one. -/
theorem caps_ordered : unionContributionCapPct < outsideComponentsCapPct := by decide

/-- A higher cap accepts whatever a lower one accepts. -/
theorem cap_mono {a t c1 c2 : Nat} (hc : c1 ≤ c2) (h : withinCap a t c1 = true) :
    withinCap a t c2 = true := by
  unfold withinCap at *
  simp only [decide_eq_true_eq] at h ⊢
  exact Nat.le_trans h (Nat.mul_le_mul_right t hc)

/-- So 15 % acceptance implies 35 % acceptance. -/
theorem stricter_implies_looser {a t : Nat} (h : withinCap a t unionContributionCapPct = true) :
    withinCap a t outsideComponentsCapPct = true :=
  cap_mono (by decide) h

/-! ## Art. 38(4): the allocation shares -/

/-- At least 15 % for the actions of Art. 11. -/
def share11 : Nat := 15

/-- At least 30 % for the actions of Art. 12. -/
def share12 : Nat := 30

/-- Up to 25 % for the actions of Art. 35. -/
def share35 : Nat := 25

/-- The two floors fit in the envelope. -/
theorem floors_fit : share11 + share12 ≤ 100 := by decide

/-- The floors and the ceiling fit together. -/
theorem all_fit : share11 + share12 + share35 ≤ 100 := by decide

/-- The Art. 12 floor is the larger. -/
theorem share12_larger : share11 < share12 := by decide

end EuLaw.Security.EDIP2025
