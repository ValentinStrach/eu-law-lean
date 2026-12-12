import EuLawLean.Climate.FreeAllocation
import EuLawLean.Time.Calendar

/-!
# Changes to free allocation at sub-installation level

Commission Implementing Regulation (EU) 2019/1842, EU ETS
https://eur-lex.europa.eu/eli/reg_impl/2019/1842/oj/eng
Consolidation 02019R1842-20260101, checked on 12 December 2026.
https://eur-lex.europa.eu/eli/reg_impl/2019/1842/2026-01-01/eng
Amendment (EU) 2025/772, Art. 3, for allocations from 1 January 2026.
https://eur-lex.europa.eu/eli/reg_impl/2025/772/oj/eng

Interpretation follows the non-binding Commission Guidance Document 7, 23 January 2026,
sections 2 and 3 and Annex 2, especially the direction of changes and the net threshold.
https://climate.ec.europa.eu/document/download/c5462114-fb0b-4928-bd28-323a71d4ad8e_en?filename=7_gd7_activity_level_changes_en.pdf

Inputs are non-negative quantities in consistent units for one sub-installation.
Rationals preserve exact ratios of whole units, including half units and recurring
decimals. The caller supplies verified attributions, the historical activity level (HAL)
and the applicable allocation formula under Delegated Regulation (EU) 2019/331.
The ordinary review below is for operating year four onwards, in 2026 to 2030.
It does not reconstruct the former energy-efficiency exception for 2021 to 2025.
-/

namespace EuLaw.Climate.ActivityLevels

open EuLaw.Time

/-- Art. 2(1), (1a) and Art. 4(1). Years Y-2 and Y-1, in that order, for report year Y. -/
structure Window where
  older : Rat
  newer : Rat
  deriving Repr

/-- Art. 2(1), (1a) and Art. 6(4). The unrounded two-year arithmetic mean. -/
def Window.mean (w : Window) : Rat := (w.older + w.newer) / 2

/-- Art. 4(2) and Art. 5(5). Calendar year of start counts as the first year,
even for a mid-year start. -/
inductive Basis where
  | current | historical | rolling
  deriving DecidableEq, Repr

/-- Art. 4(2) and Art. 5(5). A new entrant or new sub-installation uses its own
annual activity twice, then the HAL, then the two-year average. -/
def basis (start year : Nat) : Option Basis :=
  if year < start then none
  else if year < start + 2 then some .current
  else if year = start + 2 then some .historical
  else some .rolling

/-- Art. 4(1)-(2). No average is determined for the first three calendar years. -/
def average (start year : Nat) (past : Window) : Option Rat :=
  if basis start year = some .rolling then some past.mean else none

/-- Art. 4(2). A computed average implies three earlier calendar years of operation. -/
theorem average_after_three {start year : Nat} {w : Window} {v : Rat}
    (h : average start year w = some v) : start + 3 ≤ year := by
  unfold average at h
  split at h
  · rename_i h'
    unfold basis at h'
    split at h' <;> first | contradiction | skip
    split at h' <;> first | contradiction | skip
    split at h' <;> first | contradiction | omega
  · contradiction

/-- Art. 5(1a), Annex I. Annual heat by eligibility for one product. Non-eligible
heat includes non-ETS imports and imports from monitoring-only entities. -/
structure Heat where
  eligible : Rat
  ineligible : Rat
  deriving Repr

/-- Art. 5(1a), Annex I as illustrated by GD7 example 13. Apply the current
eligible fraction to expected heat for this product alone. A zero denominator
with nonzero expected heat calls for assessment. -/
def eligiblePart (expectedHeat : Rat) (h : Heat) : Option Rat :=
  if expectedHeat = 0 then some 0
  else if h.eligible + h.ineligible > 0 then
    some (expectedHeat * h.eligible / (h.eligible + h.ineligible))
  else none

/-- Art. 5(1a), Annex I. Heat needs a split in each year. Fuel and process
emissions use the corresponding baseline quantity directly. -/
inductive Attribution where
  | heat (older newer : Option Heat)
  | fuelOrProcess
  deriving Repr

/-- Art. 5(1a), Annex I. One product under its PRODCOM code. Historic quantities
are total net heat (both eligible and non-eligible), fuel or attributable process
emissions across the relevant baseline years. -/
structure Product where
  historicQuantity : Rat
  historicOutput : Rat
  production : Window
  attribution : Attribution
  deriving Repr

/-- Art. 5(1a), Annex I, equation 1. No quotient when baseline output is missing
or zero. A new product belongs in the remaining activity, outside this list. -/
def Product.expected (p : Product) : Option Window :=
  if 0 < p.historicOutput then
    let efficiency := p.historicQuantity / p.historicOutput
    let a := efficiency * p.production.older
    let b := efficiency * p.production.newer
    match p.attribution with
    | .fuelOrProcess => some ⟨a, b⟩
    | .heat old recent => do
      let x ← old.bind (eligiblePart a)
      let y ← recent.bind (eligiblePart b)
      pure ⟨x, y⟩
  else none

/-- Art. 5(1a), Annex I. Calculate both annual sums before averaging. Remaining
amounts include new products and heat exports. Attribution under Annex VII, section
3.2 of Regulation 2019/331 and its documentation in the approved plan are inputs. -/
def expected (products : List Product) (remaining : Window) : Option Window :=
  products.foldlM (fun acc p => do
    let x ← p.expected
    pure ⟨acc.older + x.older, acc.newer + x.newer⟩) remaining

/-- Art. 5(1)-(3), Art. 6(4). Direction matters even at equal absolute deviations. -/
inductive Band where
  | initial
  | increase (step : Nat)
  | decrease (step : Nat)
  deriving DecidableEq, Repr

/-- Art. 5(1)-(3), Art. 6(4). For positive baselines, intervals are (15,20],
(20,25], etc. in absolute percentage points. Equality at 20 does not exceed 20.
The exact basis is retained separately from the interval index. -/
def band (initial value : Rat) : Band :=
  let steps := ((value - initial).abs * 20 / initial).ceil.toNat
  if steps ≤ 3 then .initial
  else if initial < value then .increase steps else .decrease steps

/-- Art. 5(1)-(3), Art. 6(4). The central band is exactly the weak bound of
three five-percentage-point units. No fractional excess disappears at a boundary. -/
theorem central_iff (i v : Rat) :
    band i v = .initial ↔ (v - i).abs * 20 / i ≤ 3 := by
  let x := (v - i).abs * 20 / i
  have bound : x.ceil ≤ (3 : Int) ↔ x ≤ 3 := by
    simpa using (Rat.ceil_le_iff (x := x) (y := 3))
  change band i v = .initial ↔ x ≤ 3
  rw [← bound]
  unfold band
  change (if x.ceil.toNat ≤ 3 then Band.initial else _) = _ ↔ _
  split
  · simp only [true_iff]
    omega
  · split <;> simp only [reduceCtorEq, false_iff] <;> omega

/-- Art. 5(1)-(3), Art. 6(4). Compare with the last *applied* interval in this
period, always using the initial denominator. Revert to the initial value inside
the central band. This is a proposal before Art. 6a. -/
def proposal (initial applied observed : Rat) : Rat :=
  if band initial observed = .initial then initial
  else if band initial observed = band initial applied then applied else observed

/-- Art. 5(2) and Art. 6(4). Staying in a non-central interval retains the last
applied value even when the annual mean changes. -/
theorem same_interval {i a v : Rat} (same : band i v = band i a)
    (outside : band i v ≠ .initial) : proposal i a v = a := by
  simp [proposal, outside, same.symm]

/-- Art. 5(3) and Art. 6(4). A return within 15% proposes the original value,
independently of the previous adjustment. -/
theorem reset {i v : Rat} (h : band i v = .initial) (a : Rat) :
    proposal i a v = i := by simp [proposal, h]

/-- Art. 2(3), (4), (4a) and Art. 5(1). The three fall-back categories share the
same two tests. Missing data must not silently turn a fall-back into a product. -/
inductive Method where
  | product
  | fallback (attribution : Option Window)
  deriving Repr

/-- Art. 5(1)-(3). Actual activity gates the expected-activity test. For a fall-back
we read a return of either measure to within 15% as a proposal to restore the HAL.
A missing required attribution or non-positive HAL gives no calculation. -/
def activityProposal (hal applied : Rat) (actual : Window) (method : Method) : Option Rat :=
  if hal ≤ 0 then none
  else if band hal actual.mean = .initial then some hal
  else match method with
    | .product => some (proposal hal applied actual.mean)
    | .fallback attribution => attribution.map fun w => proposal hal applied w.mean

/-- Art. 5(1), (1a). Outside the actual tolerance a missing required expected
level blocks a fall-back calculation, even if a past allocation is available. -/
theorem attribution_required {hal : Rat} {actual : Window}
    (h : band hal actual.mean ≠ .initial) (applied : Rat) :
    activityProposal hal applied actual (.fallback none) = none := by
  simp [activityProposal, h]

/-- Art. 6(4). One non-activity parameter of Art. 16(5), 19, 20 or 21 of
Regulation 2019/331. Values are in the units of that parameter. -/
structure Parameter where
  initial : Rat
  applied : Rat
  recent : Window
  deriving Repr

/-- Art. 5(1)-(3) and Art. 6(4). Inputs to the allocation formula for one year. -/
structure Values where
  level : Rat
  parameters : List Rat
  deriving Repr, DecidableEq

/-- Art. 6a. Nearest whole allowance, taking a tie upwards as a convention. -/
def nearest (x : Rat) : Nat := (x + 1/2).floor.toNat

/-- Art. 6a and Directive 2003/87/EC, Art. 10a(1a). Apply exposure (per mille)
and, if relevant, CBAM to the corrected amount before rounding. The cross-sectoral
factor, conditionality and linear reduction are downstream of this comparison. -/
def preliminary (year exposure : Nat) (cbam : Bool) (corrected : Rat) : Nat :=
  let border := if cbam then FreeAllocation.cbamFactor year else 1000
  nearest (corrected * exposure * border / 1000000)

/-- Art. 6a. Compare the net preliminary allocation after all proposed changes
against the latest preliminary amount for the *same* year and sub-installation. -/
def select (amount : Values → Nat) (prior candidate : Values) : Values :=
  if amount candidate + 300 ≤ amount prior ∨ amount prior + 300 ≤ amount candidate
  then candidate else prior

/-- Art. 6a. Every change of basis actually applied changes the preliminary amount
by at least 300 allowances in one direction. -/
theorem net_threshold {f : Values → Nat} {a b : Values} (changed : select f a b ≠ a) :
    f b + 300 ≤ f a ∨ f a + 300 ≤ f b := by
  unfold select at changed
  split at changed
  · assumption
  · contradiction

/-- Art. 6a. Exactly 300 is sufficient in either direction. -/
theorem exactly_three_hundred {f : Values → Nat} {a b : Values}
    (h : f a + 300 = f b ∨ f b + 300 = f a) : select f a b = b := by
  unfold select
  split <;> first | rfl | omega

/-- Art. 5(1)-(3), Art. 6(4), Art. 6a. Ordinary annual review. Supply the
same year's preliminary formula for both valuations, with the appropriate
parameter corrections. The first year discards previous-period adjustments.
Zero parameter denominators need separate assessment. Retain the returned
values for next year's review, even when opposing changes cancelled. -/
def review (year : Nat) (hal applied : Rat) (actual : Window) (method : Method)
    (parameters : List Parameter) (amount : Values → Nat) : Option Values := do
  guard (2026 ≤ year && year ≤ 2030)
  let prior := if year = 2026 then hal else applied
  let old := parameters.map fun p => if year = 2026 then p.initial else p.applied
  let level ← activityProposal hal prior actual method
  let updated ← parameters.mapM fun p => do
    guard (0 < p.initial)
    let last := if year = 2026 then p.initial else p.applied
    pure (proposal p.initial last p.recent.mean)
  pure (select amount ⟨prior, old⟩ ⟨level, updated⟩)

/-- Art. 5(4). Separate cessation rule for a valid date, outside Art. 6a.
Include the day of cessation and exclude subsequent days, including in leap years. -/
def cessation (year : Nat) (last : Date) (full : Nat) : Nat :=
  if last.year < year then 0
  else if year < last.year then full
  else nearest ((full : Rat) * (last.toDays + 1 - daysBeforeYear year : Nat) / daysInYear year)

/-- Art. 5(4). No allocation from the year after cessation, even for small amounts. -/
theorem none_after_cessation {year : Nat} {last : Date}
    (h : last.year < year) (full : Nat) : cessation year last full = 0 := by
  simp [cessation, h]

/-- Art. 5(6). Sum the final amounts calculated under Art. 16 or Art. 18 of
Regulation 2019/331 across all sub-installations after the individual reviews. -/
def installation (finalAmounts : List Nat) : Nat := finalAmounts.sum

end EuLaw.Climate.ActivityLevels
