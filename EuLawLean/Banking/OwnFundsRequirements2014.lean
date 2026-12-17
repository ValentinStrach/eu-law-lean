import EuLawLean.Time.Calendar

/-!
# Delegated Regulation (EU) No 241/2014: own funds requirements

Source: Commission Delegated Regulation (EU) No 241/2014 supplementing Regulation (EU)
No 575/2013 with regard to regulatory technical standards for own funds requirements for
institutions, consolidated version of 9 May 2023 (`02014R0241-20230509`), retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/02014R0241-20230509>) on
17 December 2026, 69 articles.

## Legal status on 17 December 2026

* In force, as amended (the consolidated text used here).

## Provisions modelled (a verified subset)

* Art. 28: the distribution on an instrument with a dividend multiple is at most 125 % of
  the distribution on a voting CET1 instrument - compared by cross-multiplication, exactly
  125 % proved accepted and 126 % refused.
* Art. 27: a payout ratio under 30 % is deemed low - strictly, 29 % proved low and 30 % not.
* Art. 32b: the general prior permission does not exceed 10 % of the outstanding eligible
  liabilities - exactly 10 % proved accepted and 11 % refused.
* Art. 34c: a change in the firm's business resulting in a 100 % or greater change in projected
  fixed overheads is material - 100 % proved material and 99 % not.
* The four thresholds proved strictly ordered.

## Assumptions and readings

* Percentages are whole points, amounts in the same unit, the comparisons cross-multiplied so
  that no division rounds them.
* Not modelled: the 65 other articles (own funds instruments and items, deductions, the
  permission procedures and the transitional provisions).
-/

namespace EuLaw.Banking.OwnFundsRequirements2014

/-- An amount within a percentage of a base, cross-multiplied. -/
def withinCap (amount base capPct : Nat) : Bool :=
  decide (amount * 100 ≤ capPct * base)

/-- A percentage is at least a threshold. -/
def reaches (value threshold : Nat) : Bool :=
  decide (threshold ≤ value)

/-! ## Art. 28: the dividend multiple -/

/-- The cap, 125 %. -/
def dividendMultipleCapPct : Nat := 125

/-- Exactly 125 % is accepted. -/
theorem exactly_125 : withinCap 125 100 dividendMultipleCapPct = true := by decide

/-- 126 % is refused. -/
theorem above_125 : withinCap 126 100 dividendMultipleCapPct = false := by decide

/-! ## Art. 27: the low payout ratio -/

/-- The threshold, 30 %. -/
def lowPayoutThresholdPct : Nat := 30

/-- A ratio is low when strictly under the threshold. -/
def isLowPayout (ratio : Nat) : Bool :=
  decide (ratio < lowPayoutThresholdPct)

/-- 29 % is low. -/
theorem twenty_nine_low : isLowPayout 29 = true := by decide

/-- 30 % is not: the text says "under 30 %". -/
theorem thirty_not_low : isLowPayout 30 = false := by decide

/-! ## Art. 32b: the general prior permission -/

/-- The cap, 10 %. -/
def permissionCapPct : Nat := 10

/-- Exactly 10 % is accepted. -/
theorem exactly_ten : withinCap 10 100 permissionCapPct = true := by decide

/-- 11 % is refused. -/
theorem above_ten : withinCap 11 100 permissionCapPct = false := by decide

/-! ## Art. 34c: materiality -/

/-- The materiality threshold, 100 %. -/
def materialChangeThresholdPct : Nat := 100

/-- A change is material from the threshold. -/
def isMaterial (changePct : Nat) : Bool :=
  reaches changePct materialChangeThresholdPct

/-- Doubling is material. -/
theorem doubling_material : isMaterial 100 = true := by decide

/-- Just under is not. -/
theorem below_not_material : isMaterial 99 = false := by decide

/-! ## The four thresholds ordered -/

/-- The four thresholds are strictly ordered: 10 < 30 < 100 < 125. -/
theorem thresholds_ordered :
    permissionCapPct < lowPayoutThresholdPct ∧ lowPayoutThresholdPct < materialChangeThresholdPct ∧
      materialChangeThresholdPct < dividendMultipleCapPct :=
  ⟨by decide, by decide, by decide⟩

end EuLaw.Banking.OwnFundsRequirements2014
