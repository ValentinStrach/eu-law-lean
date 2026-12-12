import EuLawLean.Environment.AmbientAir

/-!
# Directive (EU) 2024/2881, ozone and exposure reduction

<https://eur-lex.europa.eu/eli/dir/2024/2881/oj/eng>, CELEX 32024L2881, OJ L, 20.11.2024.
English text checked as of 12 December 2026. No subsequent amendment found in CELLAR.
Uses the concentration scale of AmbientAir (pg/m³). For the exposure indicator the caller
supplies annual spatial means for a single territorial unit. Each year has equal weight.
Art. 4 covers rural background sites where there is no urban area. The choice of sites,
natural-source evidence and the technical consistency of deductions under Implementing
Decision (EU) 2026/2488 Art. 3(2) are external inputs. No intermediate division is rounded.
-/

namespace EuLaw.Environment.AmbientAir

/-- Art. 13(2), Annex I Section 2 A. Use only one-hour observations from 08:00 to 20:00
CET in May to July. Input hours are identified by their starting hour. The result is
in (pg/m³) × hours. The caller validates coverage and the calendar. -/
def aot40 (hours : List (Nat × Nat × Nat)) : Nat :=
  (hours.map fun (month, startHour, value) =>
    if 5 ≤ month ∧ month ≤ 7 ∧ 8 ≤ startHour ∧ startHour < 20 then value - ug 80 else 0).sum

/-- Art. 13(2), Annex I Section 2 B and notes 3 to 5. Count days, not windows.
The caller supplies the valid daily maxima of one usable calendar year. -/
def ozoneDays (daily : List Mean) : Option Nat :=
  if daily.isEmpty || daily.any (·.divisor == 0) then none
  else some (daily.filter (·.above (ug 120))).length

/-- Art. 13(2), Annex I Section 2 B, note 4. One slot per year in the prescribed window.
Missing years do not contribute zeros. The fallback uses all remaining valid years. -/
def averageAtMost (window minimum cap : Nat) (years : List (Option Nat)) : Option Bool :=
  let valid := years.filterMap id
  if years.length != window || valid.length < minimum then none
  else some (decide (valid.sum ≤ cap * valid.length))

/-- Art. 13(2), Annex I Section 2 B, notes 4 and 5. One or more valid years out of three.
Use the target applicable at assessment. For Art. 19(4) test the 2030 target prospectively. -/
def ozoneHealth (assessmentYear : Nat) (days : List (Option Nat)) : Option Bool :=
  averageAtMost 3 1 (if assessmentYear < 2030 then 25 else 18) days

/-- Art. 13(2), Annex I Section 2 B, note 4. At least three valid years in five. -/
def ozoneVegetation (amounts : List (Option Nat)) : Option Bool :=
  averageAtMost 5 3 (ug 18000) amounts

/-- Art. 13(2), Annex I Section 2 C. Test the separate long-term objectives for
1 January 2050, using a complete year of valid daily maxima and the May to July AOT40.
Exceeding these objectives is not a failure of the Section 2 B target test. -/
def ozoneObjectives (daily : List Mean) (aot : Nat) : Option (Bool × Bool) :=
  if daily.isEmpty || daily.any (·.divisor == 0) then none
  else some (decide ((daily.filter (·.above (ug 100))).length ≤ 3), decide (aot ≤ ug 6000))

/-- Art. 13(3), Annex I Section 5. One exposure indicator per pollutant and territorial unit. -/
inductive Exposure where
  | pm25 | no2
  deriving DecidableEq, Repr

/-- Art. 13(3), Annex I Section 5 C. No reduction obligation at or below the objective. -/
def objective : Exposure → Nat
  | .pm25 => ug 5
  | .no2 => ug 10

/-- Art. 13(5), Annex I Section 5 A and B. Use the actual year and the two preceding
years. The only optional exclusion is 2020 in the reference window for 2030 to 2032. -/
def indicatorYears (target : Nat) (reference exclude2020 : Bool) : List Nat :=
  let y := if reference then target - 10 else target
  let years := [y - 2, y - 1, y]
  if reference && exclude2020 && decide (2030 ≤ target ∧ target ≤ 2032) then
    years.filter (· != 2020)
  else years

/-- Art. 13(3) and (5), Annex I Section 5 A and B. No arbitrary omission of a missing
year. The source series includes the deductions required by Section 5 A and Art. 16. -/
def indicator (target : Nat) (reference exclude2020 : Bool)
    (annual : Nat → Option Nat) : Option Mean := do
  let values ← (indicatorYears target reference exclude2020).mapM annual
  return ⟨values.sum, values.length⟩

/-- Art. 13(3), Annex I Section 5 B. The fraction retained after the reduction, with a
possible absolute ceiling. Compare the unrounded base indicator to each boundary. -/
def reductionBand (p : Exposure) (base : Mean) : Nat × Option Nat :=
  match p with
  | .pm25 =>
    if base.total < ug 10 * base.divisor then (90, some (ng 8500))
    else if base.total < ug 12 * base.divisor then (85, some (ug 9))
    else (75, none)
  | .no2 =>
    if base.total < ug 20 * base.divisor then (85, some (ug 15))
    else (75, none)

/-- Art. 13(3), Annex I Section 5 B and C. Apply both the percentage reduction and
the upper bound where one exists. A fall below the concentration objective is never
required. Inputs must be indicators with positive divisors. -/
def reductionMet (p : Exposure) (base current : Mean) : Bool :=
  let (pct, cap) := reductionBand p base
  !current.above (objective p) ||
    (decide (current.total * base.divisor * 100 ≤ base.total * current.divisor * pct) &&
      cap.all (fun c => !current.above c))

/-- Art. 13(3) and (5), Annex I Section 5. A missing required indicator yields no finding.
A current indicator at the objective suffices even if reference data are unavailable.
The current and reference functions allow a documented base estimate under Implementing
Decision (EU) 2026/2488 Art. 3(2) where historical natural-source data are lacking. -/
def exposureCheck (p : Exposure) (year : Nat) (exclude2020 : Bool)
    (reference current : Nat → Option Nat) : Option Bool :=
  if year < 2030 then none else do
    let now ← indicator year false false current
    if !now.above (objective p) then return true
    let before ← indicator year true exclude2020 reference
    return reductionMet p before now

/-- Art. 13(3), Annex I Section 5 C. Very low historical exposure cannot force a
territorial unit already meeting the concentration objective to go below it. -/
theorem objectiveSuffices (p : Exposure) (base current : Mean)
    (h : current.total ≤ objective p * current.divisor) :
    reductionMet p base current = true := by
  have he : current.above (objective p) = false := by
    simp [Mean.above, Nat.not_lt.mpr h]
  simp [reductionMet, he]

/-- Art. 13(3), Annex I Section 5 B. Selecting the optional exclusion changes neither
the current year nor either of the other two years of the current indicator. -/
theorem currentUnchanged (year : Nat) (annual : Nat → Option Nat) :
    indicator year false true annual = indicator year false false annual := by
  simp [indicator, indicatorYears]

/-- Art. 13(3), Annex I Section 5 B. The exception expires after the 2032 assessment. -/
theorem ordinaryReferenceResumes (year : Nat) (h : 2032 < year) :
    indicatorYears year true true = [year - 12, year - 11, year - 10] := by
  simp [indicatorYears, Nat.not_le.mpr h, Nat.sub_sub]

end EuLaw.Environment.AmbientAir
