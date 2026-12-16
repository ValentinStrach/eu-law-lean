import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Shiftwork allowances of officials: Council Regulation (EEC, Euratom, ECSC)
No 300/76

Source: Council Regulation (EEC, Euratom, ECSC) No 300/76 of 9 February 1976 determining
the categories of officials entitled to allowances for shiftwork, and the rates and
conditions thereof, OJ L 38, 13.2.1976, p. 1, ELI <http://data.europa.eu/eli/reg/1976/300/oj>,
consolidated version 01976R0300-20190101, retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): four monthly allowances, by the shift organisation of the department:
  EUR 420,64 for a two-shift basis excluding Saturdays, Sundays and public holidays;
  EUR 634,89 for a two-shift basis with one shift at night, including those days;
  EUR 694,17 for a round-the-clock basis excluding those days; EUR 946,38 for a
  continuous basis. The allowance is adjusted by the weighting of the official's
  salary.
* Art. 1(2): for a partial month, one thirtieth of the allowance per day of shift.
* Art. 1(3): the allowance is retained for an interruption of one month at most
  (illness, accident, shutdown, training, annual leave), suspended beyond.
* Art. 2: the arduous-work allowances of Art. 56c of the Staff Regulations are capped
  at 600 points.
* Art. 3: the Regulation applies by analogy to temporary, auxiliary and contract staff.
* Art. 4: the repeal of Arts. 1 and 4(2) of Regulation 1371/72.
* Art. 5: entry into force on the day following publication; application from
  1 February 1976.

Assumptions: amounts in cents, weightings and shares in basis points. Not modelled:
the weighting table, which is set elsewhere in the Staff Regulations.
-/

namespace EuLaw.Institutions.ShiftworkAllowance

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

/-! ## The four rates (Art. 1(1)) -/

/-- The four monthly allowances in cents, in the order of the text. -/
def monthlyAllowancesCents : List Nat := [42064, 63489, 69417, 94638]

/-- Four rates. -/
theorem rate_count : monthlyAllowancesCents.length = 4 := rfl

/-- The rates increase with the intensity of the shift organisation. -/
theorem rates_increasing : 42064 < 63489 ∧ 63489 < 69417 ∧ 69417 < 94638 := by decide

/-- The two-shift day rate is the lowest. -/
theorem lowest_is_42064 : monthlyAllowancesCents[0]? = some 42064 := by decide

/-- The continuous rate is the highest. -/
theorem highest_is_94638 : monthlyAllowancesCents[3]? = some 94638 := by decide

/-- The continuous rate is more than twice the two-shift day rate. -/
theorem continuous_over_double : 2 * 42064 < 94638 := by decide

/-- The allowance is weighted with the salary's weighting, in basis points. -/
def weightedAllowance (allowanceCents weightingBp : Nat) : Nat :=
  allowanceCents * weightingBp / 10000

/-- At a weighting of 100 %, the allowance is unchanged. -/
theorem weighting_neutral : weightedAllowance 42064 10000 = 42064 := by
  unfold weightedAllowance
  exact Nat.mul_div_left 42064 (show 0 < 10000 by decide)

/-- A higher weighting increases the allowance. -/
theorem weighting_mono (a b : Nat) (h : a ≤ b) :
    weightedAllowance 42064 a ≤ weightedAllowance 42064 b := by
  unfold weightedAllowance
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-! ## Proration (Art. 1(2)) -/

/-- One thirtieth per day of shift work. -/
def proratedAllowance (allowanceCents days : Nat) : Nat := allowanceCents * days / 30

/-- A full month of 30 days gives the full allowance. -/
theorem full_month (a : Nat) : proratedAllowance a 30 = a := by
  unfold proratedAllowance
  exact Nat.mul_div_left a (by decide)

/-- Half a month on the two-shift rate is EUR 210,32. -/
theorem half_month : proratedAllowance 42064 15 = 21032 := by decide

/-- No shift, no allowance. -/
theorem no_days : proratedAllowance 42064 0 = 0 := by decide

/-- The proration is at most the full allowance. -/
theorem proration_bounded (a d : Nat) (h : d ≤ 30) : proratedAllowance a d ≤ a := by
  unfold proratedAllowance
  calc a * d / 30 ≤ a * 30 / 30 := Nat.div_le_div_right (Nat.mul_le_mul_left a h)
    _ = a := Nat.mul_div_left a (show 0 < 30 by decide)

/-! ## Retention (Art. 1(3)) -/

/-- The retention for an interruption of one month at most.
    -/
def allowanceRetained (daysInterrupted : Nat) : Bool := decide (daysInterrupted ≤ 30)

/-- One month, retained. -/
theorem retained_at_month : allowanceRetained 30 = true := by decide

/-- One day more, suspended. -/
theorem suspended_after : allowanceRetained 31 = false := by decide

/-! ## Arduous work cap (Art. 2) -/

/-- At most 600 points of arduous-work allowances. -/
def arduousCap : Nat := 600

/-- 600 points are within the cap. -/
theorem cap_at_600 : 600 ≤ arduousCap := by
  unfold arduousCap
  decide

/-- 601 are not. -/
theorem cap_at_601 : ¬ 601 ≤ arduousCap := by
  unfold arduousCap
  decide

/-! ## Staff categories (Art. 3) -/

/-- The four categories covered, officials and three others.
    -/
def staffCategories : List String :=
  ["officials", "temporary staff", "auxiliary staff", "contract staff"]

/-- Four. -/
theorem category_count : staffCategories.length = 4 := rfl

/-- The three non-official categories. -/
theorem three_others :
    (staffCategories.tail).length = 3 := rfl

/-! ## Dates (Art. 5) -/

/-- Art. 5: entry into force on the day following publication. -/
def entryRule (publication : Date) : Date := entryIntoForce publication (some .dayFollowing)

/-- Art. 5: the entry rule is one day after the publication.
    -/
theorem entry_rule_offset (d : Date) : (entryRule d).toDays = d.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 5: application from 1 February 1976. -/
def appliesFrom : Date := ⟨1976, 2, 1⟩

/-- Art. 5: whether an application date is reached. -/
def appliesOn (d : Date) : Bool := decide (appliesFrom.toDays ≤ d.toDays)

/-- Art. 5: on 1 February 1976, applies. -/
theorem applies_on_date : appliesOn ⟨1976, 2, 1⟩ = true := by decide

/-- Art. 5: on 31 January 1976, not yet. -/
theorem not_before : appliesOn ⟨1976, 1, 31⟩ = false := by decide

end EuLaw.Institutions.ShiftworkAllowance
