import EuLawLean.Time.Calendar

/-!
# Directive 73/131/EEC: guidance premium for beef and sheep farms

Source: Council Directive 73/131/EEC of 15 May 1973 on the guidance premium provided for in
Article 10 of the Council Directive of 17 April 1972 on the modernization of farms, OJ L 153,
9.6.1973, p. 24, ELI <http://data.europa.eu/eli/dir/1973/131/oj>, consolidated version of
28 November 1978 (`01973L0131-19781128`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/01973L0131-19781128>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (never amended after the 1978 consolidation).
* Art. 2: addressed to the Member States.

## Provisions modelled

* Art. 1: the eligibility condition, the share of earnings from cattle and sheep sales must
  EXCEED 50 % of all farm sales, proved strictly (exactly 50 % refused, 51 % accepted).
* Art. 1: the premium per hectare (45, 30 and 15 units of account in the first, second and third
  year), the per-farm ceilings (4 000, 3 000 and 1 500), and the premium as the capped product,
  with the cap proved on both sides (88 hectares under it, 89 capped in the first year), the
  ceiling always binding the amount, and the rates and ceilings proved to decrease year on year.
* Art. 2: the addressees, the Member States.

## Assumptions and readings

* The share of earnings is a whole percentage.
* The premium is computed for a farm eligible for the year in question; hectares are whole.
* The units of account are counted as plain natural numbers, as the text gives them.
-/

namespace EuLaw.Agriculture.GuidancePremium

open EuLaw.Time

/-! ## Art. 1: eligibility -/

/-- Art. 1: the cattle and sheep earnings must exceed 50 % of all farm sales. -/
def eligible (cattleSheepSharePct : Nat) : Bool :=
  decide (50 < cattleSheepSharePct)

/-- Exactly 50 % is not enough. -/
theorem exactly_half_not_eligible : eligible 50 = false := by decide

/-- 51 % is. -/
theorem just_above_half : eligible 51 = true := by decide

/-- A pure cattle and sheep farm qualifies. -/
theorem all_livestock : eligible 100 = true := by decide

/-- No livestock earnings, no premium. -/
theorem no_livestock : eligible 0 = false := by decide

/-! ## Art. 1: rates, ceilings and the premium -/

/-- Art. 1: the premium per hectare, in units of account, for each of the three years. -/
def ratePerHectare : Nat → Nat
  | 1 => 45
  | 2 => 30
  | 3 => 15
  | _ => 0

/-- Art. 1: the ceiling per farm, in units of account, for each of the three years. -/
def ceilingPerFarm : Nat → Nat
  | 1 => 4000
  | 2 => 3000
  | 3 => 1500
  | _ => 0

/-- Art. 1: the premium is the rate times the hectares, capped by the ceiling. -/
def premium (year hectares : Nat) : Nat :=
  min (ratePerHectare year * hectares) (ceilingPerFarm year)

/-- The premium never exceeds the ceiling. -/
theorem premium_le_ceiling (y h : Nat) : premium y h ≤ ceilingPerFarm y :=
  Nat.min_le_right _ _

/-- Below the ceiling, the premium is the rate times the hectares. -/
theorem premium_eq_mul {y h : Nat} (hy : ratePerHectare y * h ≤ ceilingPerFarm y) :
    premium y h = ratePerHectare y * h :=
  Nat.min_eq_left hy

/-- Above it, the ceiling is paid. -/
theorem premium_eq_ceiling {y h : Nat} (hy : ceilingPerFarm y ≤ ratePerHectare y * h) :
    premium y h = ceilingPerFarm y :=
  Nat.min_eq_right hy

/-- First year, 50 hectares: 2 250, under the 4 000 ceiling. -/
theorem first_year_50 : premium 1 50 = 2250 := by decide

/-- First year, 88 hectares: 3 960, still under it. -/
theorem first_year_88 : premium 1 88 = 3960 := by decide

/-- First year, 89 hectares: 4 005 would exceed, so the ceiling is paid. -/
theorem first_year_89 : premium 1 89 = 4000 := by decide

/-- The rates decrease year on year. -/
theorem rates_decrease :
    ratePerHectare 3 ≤ ratePerHectare 2 ∧ ratePerHectare 2 ≤ ratePerHectare 1 := by decide

/-- The ceilings decrease year on year. -/
theorem ceilings_decrease :
    ceilingPerFarm 3 ≤ ceilingPerFarm 2 ∧ ceilingPerFarm 2 ≤ ceilingPerFarm 1 := by decide

/-- A hectare is worth strictly less in the second year than in the first. -/
theorem second_year_hectare_worth_less : ratePerHectare 2 < ratePerHectare 1 := by decide

/-- On a capped farm, the second year pays strictly less than the first. -/
theorem capped_second_year_less : premium 2 1000 < premium 1 1000 := by decide

/-! ## Art. 2: addressees -/

/-- Art. 2: addressed to the Member States. -/
def addressees : List String := ["Member States"]

theorem addressed_to_member_states : addressees = ["Member States"] := rfl

end EuLaw.Agriculture.GuidancePremium
