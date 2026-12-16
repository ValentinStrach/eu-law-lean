import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Special provisions for officials serving in a third country: Council Regulation
No 3019/87

Source: Council Regulation (Euratom, ECSC, EEC) No 3019/87 of 5 October 1987 laying down
special and exceptional provisions applicable to officials of the European Communities
serving in a third country (inserting Title VIIIa and Annex X of the Staff Regulations),
OJ L 286, 9.10.1987, p. 3, ELI <http://data.europa.eu/eli/reg/1987/3019/oj>, original
text (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: after Article 101, Art. 101a inserts Title VIIIa with Annex X.
* Annex X, Art. 1: only nationals of Member States may be recruited to serve in a third
  country.
* Annex X, Art. 3: a retraining assignment in a Member State may not exceed four years.
* Annex X, Art. 6: annual leave of five calendar days per month of service.
* Annex X, Art. 7: five days per complete month, five for an incomplete month of more
  than 15 days, two and a half for one of 15 days or less; at most 20 days carried over.
* Annex X, Art. 8 and Art. 9: rest leave for difficult living conditions, at most 15
  calendar days a year, not combinable with annual leave; annual leave includes at least
  one period of 20 consecutive days.
* Annex X, Art. 10(1): the allowance for living conditions, a percentage of a reference
  amount, from five parameters: three (health, security, climate) weighted 1 and two
  (isolation, other local conditions) weighted 0,5, each valued 0, 2 or 4, with the
  scale: 10 % for a value of 0, 15 % up to 2, 20 % up to 5, 25 % up to 8, 35 % above 8.
* Annex X, Art. 10(2): the temporary additional allowance, 5 % where families are advised
  not to settle, 10 % where the staff is temporarily reduced.
* Annex X, Arts. 11 to 13: payment in Belgian francs in Belgium or, on request, in the
  local currency with the local weighting; the Council determines the weighting every six
  months, acting within one month, or two on a Member State's request.

Assumptions: the parameter values summed with exact half steps (the weighted total kept
doubled). Not covered: the remaining Annex X articles on emoluments, education and travel.
-/

namespace EuLaw.Institutions.ThirdCountryStaff

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The weighted value (Annex X, Art. 10(1)) -/

/-- The total weighting of the five parameters, in tenths of a unit: 3 x 1 + 2 x 0,5 = 4.
    -/
def totalWeightTenths : Nat := 40

/-- The five parameters, three at weighting 1 and two at 0,5. -/
theorem weight_count : totalWeightTenths = 3 * 10 + 2 * 5 := by decide

/-- The weighted value, doubled to stay exact: two times the sum of the three full
    parameters plus the sum of the two half ones. -/
def doubledValue (v1 v2 v3 v4 v5 : Nat) : Nat :=
  2 * (v1 + v2 + v3) + (v4 + v5)

/-- Each parameter is valued 0, 2 or 4. -/
def allowedValue (v : Nat) : Bool := v == 0 || v == 2 || v == 4

/-- The maximum doubled value, all five at 4: 32, i.e. a value of 16. -/
theorem max_doubled : doubledValue 4 4 4 4 4 = 32 := by decide

/-- The minimum doubled value, all at 0. -/
theorem min_doubled : doubledValue 0 0 0 0 0 = 0 := by decide

/-- One full-weight parameter at 4 adds 8 to the doubled value. -/
theorem one_full_param : doubledValue 4 0 0 0 0 = 8 := by decide

/-- One half-weight parameter at 4 adds 4. -/
theorem one_half_param : doubledValue 0 0 0 4 0 = 4 := by decide

/-- The full-weight parameters count double the half-weight ones. -/
theorem full_counts_double : doubledValue 4 0 0 0 0 = 2 * doubledValue 0 0 0 4 0 := by decide

/-! ## The living-conditions allowance scale (Annex X, Art. 10(1)) -/

/-- The allowance as a percentage, from the DOUBLED value (so 2 is a value of 1, 4 a
    value of 2, 10 a value of 5, 16 a value of 8). -/
def livingConditionsPct (doubled : Nat) : Nat :=
  if doubled = 0 then 10
  else if doubled ≤ 4 then 15
  else if doubled ≤ 10 then 20
  else if doubled ≤ 16 then 25
  else 35

/-- The scale at and around each of its four boundaries, as the text states them. -/
theorem scale_boundaries :
    livingConditionsPct 0 = 10 ∧ livingConditionsPct 1 = 15 ∧
    livingConditionsPct 4 = 15 ∧ livingConditionsPct 5 = 20 ∧
    livingConditionsPct 10 = 20 ∧ livingConditionsPct 11 = 25 ∧
    livingConditionsPct 16 = 25 ∧ livingConditionsPct 17 = 35 := by decide

/-- A country with equivalent living conditions pays nothing: the allowance is only for
    places other than Community-equivalent ones. -/
def allowancePaid (equivalentToCommunity : Bool) : Bool := !equivalentToCommunity

/-- The five possible allowances as data. -/
def allowanceLevels : List Nat := [10, 15, 20, 25, 35]

/-- Five levels. -/
theorem level_count : allowanceLevels.length = 5 := rfl

/-- The maximum weighted value reaches the top level. -/
theorem max_reaches_top : livingConditionsPct (doubledValue 4 4 4 4 4) = 35 := by decide

/-- The zero value gets the lowest level. -/
theorem zero_lowest : livingConditionsPct (doubledValue 0 0 0 0 0) = 10 := by decide

/-! ## The temporary additional allowance (Annex X, Art. 10(2)) -/

/-- The additional allowance: 0 without a personal risk, 5 % where families are advised
    not to settle, 10 % where the staff is temporarily reduced. -/
def additionalPct (personalRisk familiesAdvised staffReduced : Bool) : Nat :=
  if !personalRisk then 0
  else if staffReduced then 10
  else if familiesAdvised then 5
  else 0

/-- No risk, no additional allowance. -/
theorem no_risk : additionalPct false false false = 0 := by decide

/-- Families advised: 5 %. -/
theorem families : additionalPct true true false = 5 := by decide

/-- Staff reduced: 10 %, and the reduction prevails over the advice. -/
theorem reduced : additionalPct true true true = 10 := by decide

/-- The two additional amounts. -/
def additionalLevels : List Nat := [5, 10]

/-- Two levels. -/
theorem additional_count : additionalLevels.length = 2 := rfl

/-! ## Leave (Annex X, Arts. 6, 7 and 9) -/

/-- Art. 6: five days a month, so 60 a year.
    -/
theorem year_of_leave : 12 * 5 = 60 := by decide

/-- Art. 7: the days for an incomplete month, in half days (10 = 5 days, 5 = 2,5). -/
def incompleteMonthHalves (days : Nat) : Nat := if 15 < days then 10 else 5

/-- Art. 7: 15 days gives 2,5 days. -/
theorem at_15 : incompleteMonthHalves 15 = 5 := by decide

/-- Art. 7: 16 days gives 5 days. -/
theorem at_16 : incompleteMonthHalves 16 = 10 := by decide

/-- Art. 7: at most 20 days carried over. -/
def maxCarryOver : Nat := 20

/-- Art. 9: at least one period of 20 consecutive days must be taken. -/
def minConsecutive : Nat := 20

/-- Art. 9: rest leave at most 15 days a year. -/
def maxRestLeave : Nat := 15

/-- The rest leave is below the minimum annual-leave period. -/
theorem rest_below_min : maxRestLeave < minConsecutive := by decide

/-! ## Retraining (Annex X, Art. 3) -/

/-- Art. 3: the retraining assignment may not exceed four years. -/
def retrainingMaxYears : Nat := 4

/-- Art. 3: five years is beyond. -/
theorem five_beyond : decide (4 < 5) = true := by decide

/-- Art. 3: four is within. -/
theorem four_within : decide (4 ≤ retrainingMaxYears) = true := by decide

/-! ## The weighting and the Council (Annex X, Art. 13) -/

/-- Art. 13: the weighting is determined every six months. -/
def weightingMonths : Nat := 6

/-- Art. 13: two determinations a year. -/
theorem twice_a_year : 12 / weightingMonths = 2 := by decide

/-- Art. 13: the written procedure deadline, one month, or two on request. -/
def councilDeadlineMonths (memberStateRequest : Bool) : Nat :=
  if memberStateRequest then 2 else 1

/-- Art. 13: the two deadlines. -/
theorem council_deadlines :
    councilDeadlineMonths false = 1 ∧ councilDeadlineMonths true = 2 := ⟨rfl, rfl⟩

end EuLaw.Institutions.ThirdCountryStaff
