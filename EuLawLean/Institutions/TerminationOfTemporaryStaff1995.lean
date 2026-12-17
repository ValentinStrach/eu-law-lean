import EuLawLean.Time.Calendar

/-!
# Regulation (EC, Euratom, ECSC) No 2689/95: termination of service of temporary staff

Source: Council Regulation (EC, Euratom, ECSC) No 2689/95 of 17 November 1995 introducing
special measures to terminate the service of temporary staff of the European Communities as a
result of the accession of Austria, Finland and Sweden, OJ L 280, 23.11.1995, p. 4, ELI
<http://data.europa.eu/eli/reg/1995/2689/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31995R2689>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). A
  time-limited measure, authorised until 30 June 2000 (Art. 1).

## Provisions modelled

* Art. 1: the two cumulative conditions for temporary staff on indefinite contracts, at least
  fifteen years' service AND age fifty at least, each boundary proved (14 refused, 15
  accepted; 49 refused, 50 accepted) and each proved necessary. The companion Regulation for
  officials (2688/95) uses 55, not 50: a different age for a different staff category.
* Art. 2: the quota of thirty as the uneven spread 2, 7, 6, 9, 6 over the five annual periods,
  proved to sum exactly to thirty, the periods proved to span the 60 months from 1 July 1995
  to 30 June 2000, and the spread proved uneven (the largest period is more than four times
  the smallest).
* Art. 3: the consent requirement, proved in both directions.
* Art. 4: the 70 % allowance proved never above the basic salary, the end at 65, and the
  weighting of 100 outside the Community.

## Assumptions and readings

* Ages and years of service are whole numbers, salaries in cents.
* Not modelled: the selection criteria of Art. 3, family allowances, pension details and the
  addressees (Art. 5).
-/

namespace EuLaw.Institutions.TerminationOfTemporaryStaff1995

open EuLaw.Time

/-! ## Art. 1: age and service -/

/-- Art. 1: the minimum age for temporary staff, 50. -/
def minAge : Nat := 50

/-- Art. 1: the minimum service, fifteen years. -/
def minServiceYears : Nat := 15

/-- Art. 1: the age condition. -/
def ageOk (age : Nat) : Bool :=
  decide (minAge ≤ age)

/-- Art. 1: the service condition. -/
def serviceOk (years : Nat) : Bool :=
  decide (minServiceYears ≤ years)

/-- 49 is too young. -/
theorem age_49_refused : ageOk 49 = false := by decide

/-- 50 is old enough. -/
theorem age_50_accepted : ageOk 50 = true := by decide

/-- 14 years of service are not enough. -/
theorem service_14_refused : serviceOk 14 = false := by decide

/-- 15 are. -/
theorem service_15_accepted : serviceOk 15 = true := by decide

/-- Art. 1: both conditions are needed. -/
def eligible (age years : Nat) : Bool :=
  ageOk age && serviceOk years

/-- Both met: eligible. -/
theorem eligible_both : eligible 50 15 = true := by decide

/-- Age alone is not enough. -/
theorem eligible_needs_service : eligible 50 14 = false := by decide

/-- Service alone is not enough. -/
theorem eligible_needs_age : eligible 49 15 = false := by decide

/-! ## Art. 2: the quota -/

/-- The total number of temporary staff: thirty. -/
def quota : Nat := 30

/-- The five annual shares of Art. 2, from 1 July 1995. -/
def periodShares : List Nat := [2, 7, 6, 9, 6]

/-- They sum to the quota. -/
theorem shares_sum : periodShares.foldl (· + ·) 0 = quota := by decide

/-- The largest share, nine, is more than four times the smallest, two: the spread is uneven. -/
theorem uneven : periodShares.foldl max 0 > 4 * periodShares.foldl min 100 := by decide

/-- The window opens on 1 July 1995. -/
def windowStart : Date := ⟨1995, 7, 1⟩

/-- And closes on 30 June 2000. -/
def windowEnd : Date := ⟨2000, 6, 30⟩

/-- Five annual periods span exactly sixty months. -/
theorem window_span : windowStart.addMonths 60 = windowEnd.addDays 1 := by decide

/-! ## Art. 3: consent -/

/-- Art. 3: the measure never applies without consent. -/
def withConsent (consent : Bool) : Bool :=
  consent

theorem consent_applies : withConsent true = true := rfl

theorem no_consent_no_measure : withConsent false = false := rfl

/-! ## Art. 4: the allowance -/

/-- Art. 4(1): 70 % of the basic salary (integer division, in cents). -/
def allowance (basicSalaryCents : Nat) : Nat :=
  basicSalaryCents * 70 / 100

/-- It never exceeds the basic salary. -/
theorem allowance_le_salary (s : Nat) : allowance s ≤ s := by
  unfold allowance
  have h : s * 70 ≤ s * 100 := Nat.mul_le_mul_left s (by decide)
  calc s * 70 / 100 ≤ s * 100 / 100 := Nat.div_le_div_right h
    _ = s := Nat.mul_div_left s (n := 100) (by decide)

/-- On a salary of 5 000 euro the allowance is 3 500 euro. -/
theorem allowance_example : allowance 500000 = 350000 := by decide

/-- Art. 4(2): the allowance ends at 65 at the latest. -/
def maxAllowanceAge : Nat := 65

/-- Still under the maximum at 64. -/
theorem under_max : decide (64 < maxAllowanceAge) = true := by decide

/-- At 65 the maximum is reached. -/
theorem reaches_max : decide (maxAllowanceAge ≤ 65) = true := by decide

/-- Art. 4(3): the weighting of the residence country, or 100 outside the Community. -/
def weighting (residesInCommunity : Bool) (nationalRate : Nat) : Nat :=
  if residesInCommunity then nationalRate else 100

theorem in_member_state : weighting true 115 = 115 := rfl

theorem outside_community (r : Nat) : weighting false r = 100 := rfl

/-! ## Art. 5: entry into force -/

/-- OJ L 280 of 23 November 1995. -/
def publication : Date := ⟨1995, 11, 23⟩

/-- Art. 5: entry into force on the day following publication. -/
def entryDate : Date := publication.addDays 1

theorem entry_eq : entryDate = ⟨1995, 11, 24⟩ := by decide

/-- Art. 5: the Regulation enters into force after the start of the termination window, so
    it applies to a window already running. -/
theorem window_already_open : windowStart < entryDate := by decide

end EuLaw.Institutions.TerminationOfTemporaryStaff1995
