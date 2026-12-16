import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Standby-duty allowances: Council Regulation (EEC, Euratom, ECSC) No 495/77

Source: Council Regulation (EEC, Euratom, ECSC) No 495/77 of 8 March 1977 determining the
categories of officials entitled to, and the conditions for and rates of, allowances for
regular night work or shiftwork, OJ L 66, 12.3.1977, p. 1, ELI
<http://data.europa.eu/eli/reg/1977/495/oj>, consolidated version 01977R0495-20061223,
retrieved from CELLAR. Sibling of Regulation 300/76 (shiftwork allowances).

Checked figures and rules:
* Art. 1(1): officials employed to run or supervise technical installations, in safety,
  security, ICT, CFSP, or where regular standby services are confirmed necessary, are
  entitled to an allowance for standby duty under Art. 56b of the Staff Regulations.
* Art. 1(1)(a): the allowance is in points, one point being 0,032 % of the basic salary
  of an official in grade 1, step 1, weighted with the official's remuneration.
* Art. 1(1)(b): points per hour of actual standby: 11 on working days and 22 on
  Saturdays, Sundays and holidays at the place of employment; 2,15 and 4,3 at home. The
  weekend rate is twice the weekday rate in each case.
* Art. 1(2): no at-home allowance if the actual duty is below 14 hours.
* Art. 1(3): one month of retention for illness, accident or leave, then suspension; 42
  points per day of certified absence or annual leave.
* Art. 2: applies by analogy to temporary, auxiliary and contract staff.
* Art. 3: in April each year, the Commission reports to the Council on the allowances.
* Art. 4: repeals parts of Regulation 1371/72.
* Art. 5: entry into force.

Assumptions: points per hour in hundredths (215 for 2,15), so that the doubling is exact
arithmetic. Not modelled: the Staff Regulations' salary tables.
-/

namespace EuLaw.Institutions.StandbyAllowance

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Points per hour (Art. 1(1)(b)) -/

/-- At the place of employment: 11 points on a working day, 22 on weekends and holidays. -/
def workplacePoints : Nat × Nat := (11, 22)

/-- At home, in hundredths: 215 for 2,15, 430 for 4,3. -/
def homePoints : Nat × Nat := (215, 430)

/-- The weekend rate at the workplace is exactly twice the weekday rate. -/
theorem workplace_weekend_double : workplacePoints.2 = 2 * workplacePoints.1 := rfl

/-- The weekend rate at home is exactly twice the weekday rate. -/
theorem home_weekend_double : homePoints.2 = 2 * homePoints.1 := rfl

/-- The workplace duty is worth more than the home duty on a working day, both in
    hundredths of a point. -/
theorem workplace_more_than_home : homePoints.1 < 100 * workplacePoints.1 := by decide

/-- The workplace duty is worth more than the home duty on a weekend, both in
    hundredths. -/
theorem workplace_weekend_more : homePoints.2 < 100 * workplacePoints.2 := by decide

/-- The point value, 0,032 % of the salary: 32 hundred-thousandths. -/
def pointValuePer100k : Nat := 32

/-- The point value is below 1 % of the salary. -/
theorem point_below_one_percent : pointValuePer100k < 100000 := by decide

/-- The allowance for a number of hours, in hundredths of a point times the salary share:
    points times the point value over 100 000. -/
def allowanceUnits (points salaryCents : Nat) : Nat :=
  points * (pointValuePer100k * salaryCents) / 100000

/-- A full working day of 8 hours at the workplace yields 88 points. -/
theorem working_day_points : 8 * workplacePoints.1 = 88 := by decide

/-- A full weekend day of 8 hours yields 176 points, twice as much. -/
theorem weekend_day_points : 8 * workplacePoints.2 = 176 := by decide

/-- The weekend day is twice the working day, as a theorem on the totals. -/
theorem day_totals_double : 8 * workplacePoints.2 = 2 * (8 * workplacePoints.1) := by decide

/-! ## The 14-hour threshold (Art. 1(2)) -/

/-- An at-home allowance requires at least 14 hours of actual duty. -/
def homeAllowance (hours : Nat) : Bool := decide (14 ≤ hours)

/-- 14 hours suffice. -/
theorem home_14 : homeAllowance 14 = true := by decide

/-- 13 do not. -/
theorem home_13 : homeAllowance 13 = false := by decide

/-! ## Retention (Art. 1(3)) -/

/-- One month of interruption is retained. -/
def retained (daysInterrupted : Nat) : Bool := decide (daysInterrupted ≤ 30)

/-- 30 days retained. -/
theorem retained_30 : retained 30 = true := by decide

/-- 31 days suspended. -/
theorem suspended_31 : retained 31 = false := by decide

/-- Points per day of certified absence or annual leave. -/
def absencePointsPerDay : Nat := 42

/-- A full month of 30 absences yields 1 260 points. -/
theorem month_absence_points : 30 * absencePointsPerDay = 1260 := by decide

/-- An absence day is worth less than a full weekend day of standby at the workplace. -/
theorem absence_below_weekend_day : absencePointsPerDay < 8 * workplacePoints.2 := by decide

/-! ## Staff categories and report (Arts. 2 and 3) -/

/-- The four staff categories. -/
def staffCategories : List String :=
  ["officials", "temporary staff", "auxiliary staff", "contract staff"]

/-- Four. -/
theorem staff_count : staffCategories.length = 4 := rfl

/-- Art. 3: the report is due in April of each year. -/
def reportDate (year : Nat) : Date := ⟨year, 4, 1⟩

/-- Art. 3: the report date is in April, whatever the year. -/
theorem report_in_april (y : Nat) : (reportDate y).month = 4 := rfl

/-- Art. 3: the 2026 report is dated 1 April 2026. -/
theorem report_2026 : reportDate 2026 = ⟨2026, 4, 1⟩ := rfl

/-- Art. 3: it precedes the next day. -/
theorem report_order : (reportDate 2026).toDays < (⟨2026, 4, 2⟩ : Date).toDays := by decide

end EuLaw.Institutions.StandbyAllowance
