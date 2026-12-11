import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Social.WorkingTime

/-!
# Directive 2014/112/EU: working time in inland waterway transport

Source: Council Directive 2014/112/EU of 19 December 2014 implementing the European Agreement
concerning certain aspects of the organisation of working time in inland waterway transport,
concluded by the European Barge Union (EBU), the European Skippers Organisation (ESO) and the
European Transport Workers' Federation (ETF), OJ L 367, 23.12.2014, p. 86,
ELI <http://data.europa.eu/eli/dir/2014/112/oj>, CELEX 32014L0112.
Version used: the original text 32014L0112, retrieved from CELLAR on 11 December 2026
(<http://publications.europa.eu/resource/celex/32014L0112>). CELLAR records no amending act and
no corrigendum. Pending proposals were not checked against their text; none is modelled.

The Directive has six articles; the operative rules are in the Agreement annexed to it, whose
provisions are numbered "Paragraph" 1 to 17 (cited here as "Annex, Para. N"). Under recital 7
and Art. 14 of Directive 2003/88/EC they are more specific rules that prevail over that
Directive, which is reused here (`EuLaw.Social.WorkingTime`) for schedules and comparison.

Checked figures and rules:
* Art. 1: the Directive implements the Agreement of 15 February 2012 set out in the Annex.
* Art. 2(1): Member States may maintain or introduce more favourable provisions; Art. 2(2): no
  reduction of the general level of protection; Art. 2(3): more favourable Union or national
  provisions are unaffected (also Annex, Para. 17(1) and (2)).
* Art. 3: effective, proportionate and dissuasive penalties set by Member States.
* Art. 4(1): transposition by 31 December 2016 at the latest.
* Art. 5: entry into force on the twentieth day following publication (23.12.2014), that is
  12 January 2015. Art. 6: addressed to the Member States.
* Annex, Para. 1: mobile workers employed as crew members or shipboard personnel on board a
  craft operated within the territory of a Member State in the commercial inland waterway
  transport sector (1); inland waterway transport operators are not workers (2); safety of
  shipping rules prevail where they protect better as regards rest periods (3), (4); workers
  outside the commercial sector may be covered with the consent of the social partners where the
  Agreement is more favourable (5).
* Annex, Para. 2: (b) passenger vessel: day trip or cabin vessel for more than 12 passengers;
  (c) working time includes on-call time; (d) rest time excludes short breaks of up to
  15 minutes; (e) rest day: 24 hours of uninterrupted rest; (h) night time: 23:00 to 06:00;
  (i) night worker: at least three hours of daily working time at night as a normal course, or a
  proportion of annual working time set nationally; (m) season: at most nine consecutive months
  out of 12.
* Annex, Para. 3: standard eight-hour day (1); average 48 hours per week within a 12-month
  reference period (2); maximum 2 304 hours in the reference period, (52 - 4) x 48, with paid
  annual leave and sick leave neutral and public holiday rest entitlements deducted (3); pro
  rata for shorter employment relationships (4).
* Annex, Para. 4(1): at most 14 hours in any 24-hour period and 84 hours in any seven-day period.
  Para. 4(2): with more working days than rest days, an average of 72 hours per week over a
  four-month period.
* Annex, Para. 5(1): no more than 31 consecutive working days. Para. 5(2): if working days do
  not exceed rest days, the same number of consecutive rest days follows immediately, save the
  exceptions (a) to (c). Para. 5(3): otherwise at least 0.2 rest days per consecutive working
  day for days 1 to 10, 0.3 for days 11 to 20 and 0.4 for days 21 to 31 (10 days: 2; 20 days: 5;
  31 days: 9.4), partial days granted only as full days.
* Annex, Para. 6: passenger vessels in the season, instead of Paras. 4 and 5: at most 12 hours
  per 24-hour period and 72 hours per seven-day period (1); 0.2 rest days credited per working
  day, at least two rest days actually granted during every period of 31 days (2).
* Annex, Para. 7: rest of at least (a) 10 hours in each 24-hour period, of which at least six
  hours uninterrupted, and (b) 84 hours in any seven-day period.
* Annex, Para. 8: a rest break where daily working time exceeds six hours, details set by
  collective agreement or national law.
* Annex, Para. 9: night time of seven hours; at most 42 hours of working time during night time
  per seven-day period.
* Annex, Para. 10: paid annual leave of at least four weeks, pro rata for less than a year; no
  allowance in lieu except on termination.
* Annex, Para. 11: workers under 18 are covered by Directive 94/33/EC; night work of young people
  over 16 no longer in compulsory schooling may be authorised for a recognised training course
  with compensatory rest.
* Annex, Para. 12: records of daily working and rest time, kept on board until at least the end
  of the reference period, endorsed no later than by the end of the following month, with the
  six items (a) to (f); the worker keeps a copy for one year.
* Annex, Para. 13: hours necessary in an emergency, followed by adequate rest as soon as
  practicable.
* Annex, Para. 14: free annual health assessment; transfer of night workers with related health
  problems to day work whenever possible.
* Annex, Para. 17(4): review two years after the end of the implementation period.

Figures stated from memory in the request and corrected by the text: the Agreement is divided
into "Paragraphs", not "Clauses"; maximum working time is Para. 4 and minimum rest Para. 7 (not
the same clause); Para. 5 does not require as many rest days as working days in every case (that
holds only when working days do not exceed rest days; otherwise 31 working days earn 9.4, hence
10, rest days); annual leave is Para. 10 and night work Para. 9 (42 hours per seven days, which
is correct).

Case law: in C-55/18 CCOO (Grand Chamber, 14 May 2019), paragraph 64 of the grounds mentions
Para. 12 of the Annex as an express recording obligation for a defined category of workers; the
operative part concerns Directive 2003/88 only, and nothing here relies on it beyond that remark.

## Model

Schedules reuse `WorkingTime.Schedule`: a sequence of periods in minutes from minute `start`;
minute 0 is midnight starting day 0. Rest days and blocks of working days (Para. 5) use a list
of days, `true` for a working day and `false` for a rest day.

## Assumptions

* Para. 2(c): on-call time is working time whatever the constraints, so every stand-by period
  counts (the 2003/88 distinction of `WorkingTime.Kind.standby` is not applied).
* Para. 2(d): a non-working run of at most 15 minutes is a short break, neither working time nor
  rest time; longer non-working runs, leave included, are rest time.
* Paras. 4(1), 6(1) and 7: "any" or "each" 24-hour and seven-day period is checked on the
  windows starting at each start of work that lie wholly within the schedule (as for Art. 3 of
  Directive 2003/88 in `WorkingTime`). The six uninterrupted hours of Para. 7(a) are the longest
  non-working run inside the window.
* Para. 9: "per seven day period" is read as consecutive seven-day periods from the start of the
  schedule (the text says "any" in Paras. 4 and 7, not here); night time is 23:00 to 06:00 of
  each day.
* Para. 3: the pro rata maximum is 2 304 hours times the days of employment over the days of the
  12-month reference period, rounded down, minus the public holiday rest entitlements.
* Para. 4(2): the four-month period is counted in calendar days from a start date; no
  neutralisation is applied (Para. 3(3) concerns the 12-month average).
* Para. 5(2): "the same number" of rest days is read as at least that number (more rest is more
  favourable, Art. 2(1)); whether the period is balanced out (5(2)(c)) is an input. The last
  block of a schedule is checked only against the 31-day limit, its rest days may fall later.
* Para. 5(3): partial rest days are rounded up to full days.
* Para. 6(2): "every period of 31 days" is read as every window of 31 consecutive days.
* Para. 11(2): "over the age of 16" is read as aged 16 or more in completed years.
* Para. 12(2): the reference period is the 12 months from its start date. Para. 14(1):
  "annual" means within 12 months of the previous assessment.
* Para. 13: an infringement is excused where its window overlaps an emergency followed by
  adequate rest; whether the work was necessary is an input.

Not modelled: the qualitative content of Arts. 2(2) and 3, Annex Paras. 15 and 16 and 17(3), and
the details of breaks (Para. 8), left to collective agreements or national law.
-/

namespace EuLaw.Social.InlandWaterwaysWorkingTime

open EuLaw.Time
open EuLaw.Social.WorkingTime (Run timeline endOf runs overlap longestRest workStarts)

/-! ## Figures (minutes unless stated) -/

/-- Annex, Para. 3(1): the working hours standard, an eight-hour day. -/
def standardDay : Nat := 480
/-- Annex, Para. 3(2): average weekly working time, 48 hours. -/
def averageWeekly : Nat := 2880
/-- Annex, Para. 3(3): weeks in the calculation basis of the 12-month reference period. -/
def refWeeks : Nat := 52
/-- Annex, Para. 3(3): weeks of leave deducted in the calculation basis. -/
def leaveWeeks : Nat := 4
/-- Annex, Para. 3(3): maximum working time in the reference period, in hours. -/
def maxRefHours : Nat := 2304
/-- Annex, Para. 4(1)(a): maximum working time in any 24-hour period, 14 hours. -/
def dailyMax : Nat := 840
/-- Annex, Para. 4(1)(b): maximum working time in any seven-day period, 84 hours. -/
def weeklyMax : Nat := 5040
/-- Annex, Para. 4(2): average weekly maximum over four months, 72 hours. -/
def average72 : Nat := 4320
/-- Annex, Para. 5(1): maximum consecutive working days. -/
def maxConsecutiveDays : Nat := 31
/-- Annex, Para. 6(1)(a): seasonal passenger vessels, 12 hours per 24-hour period. -/
def seasonalDailyMax : Nat := 720
/-- Annex, Para. 6(1)(b): seasonal passenger vessels, 72 hours per seven-day period. -/
def seasonalWeeklyMax : Nat := 4320
/-- Annex, Para. 7(a): minimum rest in each 24-hour period, 10 hours. -/
def dailyRestMin : Nat := 600
/-- Annex, Para. 7(a): of which at least six hours uninterrupted. -/
def uninterruptedMin : Nat := 360
/-- Annex, Para. 7(b): minimum rest in any seven-day period, 84 hours. -/
def weeklyRestMin : Nat := 5040
/-- Annex, Para. 2(d): short breaks of up to 15 minutes are not rest time. -/
def shortBreakMax : Nat := 15
/-- Annex, Para. 8: a break is due where daily working time exceeds six hours. -/
def breakThreshold : Nat := 360
/-- Annex, Para. 2(h): night time starts at 23:00 (minute of the day). -/
def nightStart : Nat := 1380
/-- Annex, Para. 2(h): night time ends at 06:00 (minute of the day). -/
def nightEnd : Nat := 360
/-- Annex, Para. 9: maximum working time during night time per seven-day period, 42 hours. -/
def nightWeeklyMax : Nat := 2520
/-- Annex, Para. 2(i)(aa): three hours of daily working time at night make a night worker. -/
def nightWorkerMin : Nat := 180
/-- Annex, Para. 2(b): a passenger vessel carries more than 12 passengers. -/
def passengerThreshold : Nat := 12
/-- Annex, Para. 2(m): a season lasts at most nine consecutive months. -/
def seasonMaxMonths : Nat := 9

/-- Annex, Para. 3(3): the calculation basis, (52 weeks - 4 weeks' leave) x 48 hours. -/
theorem maxRefHours_basis : (refWeeks - leaveWeeks) * 48 = maxRefHours := by decide

/-- Annex, Para. 2(h) and Para. 9: night time lasts seven hours. -/
theorem night_seven_hours : WorkingTime.day - nightStart + nightEnd = 420 := by decide

/-- Annex, Para. 9: 42 hours per seven days is six of the seven night hours on average. -/
theorem night_six_of_seven : nightWeeklyMax = 7 * 360 ∧ nightWeeklyMax < 7 * 420 := by decide

/-! ## Consistency of maximum working time and minimum rest (Paras. 4 and 7) -/

/-- Annex, Paras. 4(1)(a) and 7(a): 14 hours of work and 10 hours of rest fill 24 hours. -/
theorem daily_partition : dailyMax + dailyRestMin = WorkingTime.day := by decide

/-- Annex, Paras. 4(1)(b) and 7(b): 84 hours of work and 84 hours of rest fill seven days. -/
theorem weekly_partition : weeklyMax + weeklyRestMin = WorkingTime.week := by decide

/-- Annex, Paras. 6(1) and 7: the seasonal limits leave room beyond the minimum rest. -/
theorem seasonal_partition :
    seasonalDailyMax + dailyRestMin < WorkingTime.day ∧
    seasonalWeeklyMax + weeklyRestMin < WorkingTime.week := by decide

/-- Annex, Paras. 4(1)(a) and 7(a): in a 24-hour period split into work, short breaks and rest,
    the minimum rest implies the maximum working time. -/
theorem rest_bounds_work (work brk rest : Nat) (h : work + brk + rest = WorkingTime.day)
    (hr : dailyRestMin ≤ rest) : work ≤ dailyMax := by
  simp only [dailyRestMin, dailyMax, WorkingTime.day] at *; omega

/-- Annex, Paras. 4(1)(b) and 7(b): the same for seven-day periods. -/
theorem weekly_rest_bounds_work (work brk rest : Nat) (h : work + brk + rest = WorkingTime.week)
    (hr : weeklyRestMin ≤ rest) : work ≤ weeklyMax := by
  simp only [weeklyRestMin, weeklyMax, WorkingTime.week] at *; omega

/-- Annex, Paras. 2(d), 4(1)(a) and 7(a), counterexample: the converse fails, because short
    breaks are neither work nor rest; 14 hours of work with a 15-minute break leave less than
    10 hours of rest. -/
theorem work_not_bounds_rest :
    ∃ work brk rest : Nat, work + brk + rest = WorkingTime.day ∧ work ≤ dailyMax ∧
      brk ≤ shortBreakMax ∧ rest < dailyRestMin :=
  ⟨840, 15, 585, by decide, by decide, by decide, by decide⟩

/-! ## Comparison with Directive 2003/88/EC -/

/-- Annex, Para. 7(a) and Art. 3 of Directive 2003/88: daily rest is one hour shorter. -/
theorem daily_rest_shorter : dailyRestMin + 60 = WorkingTime.dailyRest := by decide

/-- Annex, Para. 7(b) and Art. 5 of Directive 2003/88: weekly rest is longer (84 h > 35 h). -/
theorem weekly_rest_longer : WorkingTime.weeklyRest < weeklyRestMin := by decide

/-- Annex, Para. 3(2) and Arts. 6(b), 16(b), 19 of Directive 2003/88: the same 48-hour average,
    over 12 months (the longest reference period allowed by Art. 19) instead of four. -/
theorem average_same_longer_period :
    averageWeekly = WorkingTime.weeklyMax ∧ refWeeks = WorkingTime.RefPeriod.twelveMonths.weeks ∧
    WorkingTime.RefPeriod.fourMonths.weeks < refWeeks := by decide

/-- Annex, Para. 9 and Art. 8(a) of Directive 2003/88: 42 night hours per seven days is less
    than eight hours per 24-hour period. -/
theorem night_stricter : nightWeeklyMax < 7 * WorkingTime.nightMax := by decide

/-- Annex, Para. 8 and Art. 4 of Directive 2003/88: the same six-hour break threshold. -/
theorem break_same : breakThreshold = WorkingTime.breakThreshold := by decide

/-! ## Scope and definitions (Annex, Paras. 1 and 2) -/

/-- Annex, Para. 1: the facts deciding whether a person is covered. -/
structure Person where
  /-- Para. 2(l): employed as travelling personnel by an inland waterway transport undertaking. -/
  mobileWorker : Bool
  /-- Para. 1(1): crew member or shipboard personnel on board a craft. -/
  onBoard : Bool
  /-- Para. 1(1): the craft is operated within the territory of a Member State. -/
  inMemberState : Bool
  /-- Para. 1(1): commercial inland waterway transport sector. -/
  commercial : Bool
  /-- Para. 1(2), 2(f): an inland waterway transport operator. -/
  operator : Bool
  /-- Para. 1(5): outside the commercial sector, covered by collective agreements whose parties
      were consulted and consented, the Agreement being more favourable. -/
  socialPartnersConsent : Bool := false
  deriving Repr

/-- Annex, Para. 1(1), (2) and (5): the Agreement applies. -/
def inScope (p : Person) : Bool :=
  !p.operator && p.mobileWorker && p.onBoard && p.inMemberState &&
    (p.commercial || p.socialPartnersConsent)

/-- Annex, Para. 1(2): an operator is never covered. -/
theorem operator_excluded (p : Person) (h : p.operator = true) : inScope p = false := by
  simp [inScope, h]

/-- Annex, Para. 2(b): a passenger vessel (day trip or cabin vessel for more than 12). -/
def isPassengerVessel (dayTripOrCabin : Bool) (passengers : Nat) : Bool :=
  dayTripOrCabin && decide (passengerThreshold < passengers)

/-- Annex, Para. 2(i): a night worker, by the three-hour test (aa) or by the national
    proportion of annual working time (bb), the latter an input. -/
def isNightWorker (normalNightMinutesPerDay : Nat) (nationalProportionMet : Bool) : Bool :=
  decide (nightWorkerMin ≤ normalNightMinutesPerDay) || nationalProportionMet

/-- Annex, Para. 2(m): a season: at most nine consecutive months tied to external circumstances. -/
def isSeason (consecutiveMonths : Nat) (externalCircumstances : Bool) : Bool :=
  externalCircumstances && decide (consecutiveMonths ≤ seasonMaxMonths)

/-! ## Schedules (Annex, Paras. 2, 4, 6, 7 and 9) -/

/-- Annex, Para. 2(c): all on-call time is working time (see Assumptions). -/
def normalise (p : WorkingTime.Period) : WorkingTime.Period :=
  match p.kind with
  | .standby _ => ⟨.standby true, p.duration⟩
  | _ => p

/-- Annex, Para. 2(c), (d): the runs of working and non-working time of a schedule. -/
def runsOf (s : WorkingTime.Schedule) : List Run :=
  runs (timeline s.start (s.periods.map normalise))

/-- Helper for Annex, Para. 4: the end of the schedule. -/
def finishOf (s : WorkingTime.Schedule) : Nat := endOf s.start s.periods

/-- Annex, Para. 2(c): working minutes inside `[lo, hi)`. -/
def workIn (rs : List Run) (lo hi : Nat) : Nat :=
  rs.foldl (fun acc r => if r.1 then acc + overlap lo hi r.2.1 r.2.2 else acc) 0

/-- Annex, Para. 2(d): rest minutes inside `[lo, hi)`, short breaks of up to 15 minutes
    excluded. -/
def restIn (rs : List Run) (lo hi : Nat) : Nat :=
  rs.foldl (fun acc r =>
    if r.1 || decide (r.2.2 ≤ shortBreakMax) then acc else acc + overlap lo hi r.2.1 r.2.2) 0

/-- Annex, Para. 2(h): the night intervals of days `0` to `n`, 23:00 of the previous day to
    06:00 (the first one starts at minute 0). -/
def nightWindows (n : Nat) : List (Nat × Nat) :=
  (List.range (n + 1)).map fun d =>
    (if d = 0 then 0 else d * WorkingTime.day - (WorkingTime.day - nightStart),
     d * WorkingTime.day + nightEnd)

/-- Annex, Paras. 2(h) and 9: working minutes during night time inside `[lo, hi)`. -/
def nightIn (rs : List Run) (lo hi : Nat) : Nat :=
  (nightWindows (hi / WorkingTime.day + 1)).foldl
    (fun acc w => acc + workIn rs (max lo w.1) (min hi w.2)) 0

/-- Annex, Paras. 1(4), 6 and Art. 2(1): the rules applying to the worker. -/
structure Params where
  /-- Para. 6: passenger vessel during the season, where the seasonal rules are applied. -/
  seasonal : Bool := false
  /-- Para. 1(4), Art. 2(1): a longer daily rest under safety of shipping or national rules. -/
  minDailyRest : Nat := 0
  /-- Para. 1(4), Art. 2(1): a longer weekly rest under safety of shipping or national rules. -/
  minWeeklyRest : Nat := 0
  deriving Repr

/-- Annex, Paras. 4(1)(a) and 6(1)(a): maximum working time per 24-hour period. -/
def Params.maxPerDay (p : Params) : Nat := if p.seasonal then seasonalDailyMax else dailyMax
/-- Annex, Paras. 4(1)(b) and 6(1)(b): maximum working time per seven-day period. -/
def Params.maxPerWeek (p : Params) : Nat := if p.seasonal then seasonalWeeklyMax else weeklyMax
/-- Annex, Paras. 7(a) and 1(4): minimum rest per 24-hour period, the more protective rule. -/
def Params.dailyRest (p : Params) : Nat := max dailyRestMin p.minDailyRest
/-- Annex, Paras. 7(b) and 1(4): minimum rest per seven-day period, the more protective rule. -/
def Params.weeklyRest (p : Params) : Nat := max weeklyRestMin p.minWeeklyRest

/-- Annex, Paras. 4(1)(a), 6(1)(a) and 7(a): the 24 hours from minute `t`, if inside the
    schedule, contain at most the daily maximum of work, at least the daily minimum of rest, and
    six uninterrupted hours of rest. -/
def DayOk (p : Params) (rs : List Run) (finish t : Nat) : Prop :=
  t + WorkingTime.day ≤ finish →
    workIn rs t (t + WorkingTime.day) ≤ p.maxPerDay ∧
    p.dailyRest ≤ restIn rs t (t + WorkingTime.day) ∧
    uninterruptedMin ≤ longestRest rs t (t + WorkingTime.day)

instance (p : Params) (rs : List Run) (f t : Nat) : Decidable (DayOk p rs f t) :=
  inferInstanceAs (Decidable (_ → _ ∧ _ ∧ _))

/-- Annex, Paras. 4(1)(b), 6(1)(b) and 7(b): the seven days from minute `t`, if inside the
    schedule, contain at most the weekly maximum of work and at least 84 hours of rest. -/
def WeekOk (p : Params) (rs : List Run) (finish t : Nat) : Prop :=
  t + WorkingTime.week ≤ finish →
    workIn rs t (t + WorkingTime.week) ≤ p.maxPerWeek ∧
    p.weeklyRest ≤ restIn rs t (t + WorkingTime.week)

instance (p : Params) (rs : List Run) (f t : Nat) : Decidable (WeekOk p rs f t) :=
  inferInstanceAs (Decidable (_ → _ ∧ _))

/-- Annex, Para. 9: each full seven-day period from the start has at most 42 night hours. -/
def nightOk (rs : List Run) (start finish : Nat) : Bool :=
  (List.range ((finish - start) / WorkingTime.week)).all fun i =>
    decide (nightIn rs (start + i * WorkingTime.week) (start + i * WorkingTime.week +
      WorkingTime.week) ≤ nightWeeklyMax)

/-- Annex, Paras. 4, 6(1), 7 and 9: the schedule complies. -/
def compliant (p : Params) (s : WorkingTime.Schedule) : Bool :=
  (workStarts (runsOf s)).all (fun t => decide (DayOk p (runsOf s) (finishOf s) t)) &&
  (workStarts (runsOf s)).all (fun t => decide (WeekOk p (runsOf s) (finishOf s) t)) &&
  nightOk (runsOf s) s.start (finishOf s)

/-- Annex, Paras. 4, 6(1), 7 and 9: an infringement found in a schedule, with the start minute
    `t` of its window. -/
inductive Infringement where
  /-- Annex, Para. 4(1)(a) or 6(1)(a): too much work in the 24 hours from `t`. -/
  | dailyMax (t worked : Nat)
  /-- Annex, Para. 4(1)(b) or 6(1)(b): too much work in the seven days from `t`. -/
  | weeklyMax (t worked : Nat)
  /-- Annex, Para. 7(a): less than 10 hours of rest in the 24 hours from `t`. -/
  | dailyRest (t rest : Nat)
  /-- Annex, Para. 7(a): no six uninterrupted hours of rest in the 24 hours from `t`. -/
  | uninterrupted (t longest : Nat)
  /-- Annex, Para. 7(b): less than 84 hours of rest in the seven days from `t`. -/
  | weeklyRest (t rest : Nat)
  /-- Annex, Para. 9: more than 42 night hours in the seven-day period from `t`. -/
  | night (t worked : Nat)
  deriving DecidableEq, Repr

/-- Annex, Para. 13: the window `[t, t + len)` of an infringement. -/
def Infringement.window : Infringement → Nat × Nat
  | .dailyMax t _ | .dailyRest t _ | .uninterrupted t _ => (t, t + WorkingTime.day)
  | .weeklyMax t _ | .weeklyRest t _ | .night t _ => (t, t + WorkingTime.week)

/-- Annex, Paras. 4, 6(1), 7 and 9: the infringements of a schedule, for diagnosis. -/
def infringements (p : Params) (s : WorkingTime.Schedule) : List Infringement :=
  let rs := runsOf s
  let fin := finishOf s
  let st := workStarts rs
  let d := WorkingTime.day
  let w := WorkingTime.week
  (st.filterMap fun t => if t + d ≤ fin ∧ p.maxPerDay < workIn rs t (t + d) then
      some (.dailyMax t (workIn rs t (t + d))) else none) ++
  (st.filterMap fun t => if t + w ≤ fin ∧ p.maxPerWeek < workIn rs t (t + w) then
      some (.weeklyMax t (workIn rs t (t + w))) else none) ++
  (st.filterMap fun t => if t + d ≤ fin ∧ restIn rs t (t + d) < p.dailyRest then
      some (.dailyRest t (restIn rs t (t + d))) else none) ++
  (st.filterMap fun t => if t + d ≤ fin ∧ longestRest rs t (t + d) < uninterruptedMin then
      some (.uninterrupted t (longestRest rs t (t + d))) else none) ++
  (st.filterMap fun t => if t + w ≤ fin ∧ restIn rs t (t + w) < p.weeklyRest then
      some (.weeklyRest t (restIn rs t (t + w))) else none) ++
  ((List.range ((fin - s.start) / w)).filterMap fun i =>
    let lo := s.start + i * w
    if nightWeeklyMax < nightIn rs lo (lo + w) then some (.night lo (nightIn rs lo (lo + w)))
    else none)

/-- Annex, Para. 13: an emergency between minutes `lo` and `hi`, whether the hours were necessary
    for the safety of the craft, persons or cargo or for assistance (13(1)), and whether
    adequate rest followed as soon as practicable (13(3)). -/
structure Emergency where
  lo : Nat
  hi : Nat
  necessary : Bool
  restAfter : Bool
  deriving Repr

/-- Annex, Para. 13: an infringement is excused if its window overlaps an emergency where the
    work was necessary and adequate rest followed. -/
def excused (es : List Emergency) (i : Infringement) : Bool :=
  es.any fun e => e.necessary && e.restAfter && decide (e.lo < i.window.2) &&
    decide (i.window.1 < e.hi)

/-- Annex, Para. 13: the infringements left after the emergency excuse. -/
def remaining (es : List Emergency) (is : List Infringement) : List Infringement :=
  is.filter fun i => !excused es i

/-- Annex, Para. 13(3): without adequate rest afterwards, nothing is excused. -/
theorem no_rest_no_excuse (es : List Emergency) (h : ∀ e ∈ es, e.restAfter = false)
    (is : List Infringement) : remaining es is = is := by
  unfold remaining
  rw [List.filter_eq_self]
  intro i _
  have : excused es i = false := by
    unfold excused
    rw [List.any_eq_false]
    intro e he
    simp [h e he]
  simp [this]

/-! ## Stricter rules (Para. 1(4), Art. 2(1)) -/

/-- Helper for Annex, Para. 1(4): a longer national daily rest raises the minimum. -/
theorem dailyRest_mono {p q : Params} (h : p.minDailyRest ≤ q.minDailyRest) :
    p.dailyRest ≤ q.dailyRest := by
  unfold Params.dailyRest; omega

/-- Helper for Annex, Para. 1(4): a longer national weekly rest raises the minimum. -/
theorem weeklyRest_mono {p q : Params} (h : p.minWeeklyRest ≤ q.minWeeklyRest) :
    p.weeklyRest ≤ q.weeklyRest := by
  unfold Params.weeklyRest; omega

/-- Annex, Para. 1(4) and Art. 2(1): a schedule meeting more protective rest rules meets the
    Agreement's own. -/
theorem compliant_of_stricter {p q : Params} (s : WorkingTime.Schedule)
    (hs : p.seasonal = q.seasonal) (hd : p.minDailyRest ≤ q.minDailyRest)
    (hw : p.minWeeklyRest ≤ q.minWeeklyRest) (h : compliant q s = true) :
    compliant p s = true := by
  have hd' := dailyRest_mono hd
  have hw' := weeklyRest_mono hw
  have hdm : p.maxPerDay = q.maxPerDay := by unfold Params.maxPerDay; rw [hs]
  have hwm : p.maxPerWeek = q.maxPerWeek := by unfold Params.maxPerWeek; rw [hs]
  simp only [compliant, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  refine ⟨⟨fun t ht hle => ?_, fun t ht hle => ?_⟩, h3⟩
  · obtain ⟨a, b, c⟩ := h1 t ht hle
    exact ⟨hdm ▸ a, Nat.le_trans hd' b, c⟩
  · obtain ⟨a, b⟩ := h2 t ht hle
    exact ⟨hwm ▸ a, Nat.le_trans hw' b⟩

/-- Annex, Para. 6(1): the seasonal limits are lower than those of Para. 4(1). -/
theorem seasonal_stricter_limits :
    ({ seasonal := true } : Params).maxPerDay < ({} : Params).maxPerDay ∧
    ({ seasonal := true } : Params).maxPerWeek < ({} : Params).maxPerWeek := by decide

/-! ## Non-vacuity witness: the tight 14/10 pattern -/

/-- Annex, Paras. 4 and 7: six days of 14 hours of work and 10 hours of rest, then a rest day,
    starting at 06:00 of day 0 (work from 06:00 to 20:00). -/
def tightWeek : WorkingTime.Schedule :=
  ⟨0, [WorkingTime.rest 360] ++
    (List.replicate 6 [WorkingTime.work 840, WorkingTime.rest 600]).flatten ++
    [WorkingTime.rest 1440, WorkingTime.work 840, WorkingTime.rest 600]⟩

/-- Annex, Paras. 4, 7 and 9: the tight pattern meets every limit exactly (non-vacuity). -/
theorem tightWeek_compliant : compliant {} tightWeek = true := by decide

/-! ## Averages (Annex, Paras. 3 and 4(2)) -/

/-- Annex, Para. 3(2): days of the 12-month reference period starting on `start`. -/
def refDays (start : Date) : Nat := (start.addMonths 12).toDays - start.toDays

/-- Annex, Para. 3(3), (4): the maximum working minutes for `employed` days of a reference
    period of `ref` days, pro rata and rounded down, minus public holiday rest entitlements. -/
def annualCap (ref employed holidayMinutes : Nat) : Nat :=
  maxRefHours * 60 * min employed ref / ref - holidayMinutes

/-- Annex, Para. 3(3): leave and sick leave are neutral, so only working minutes count. -/
def annualOk (ref employed holidayMinutes worked : Nat) : Bool :=
  decide (worked ≤ annualCap ref employed holidayMinutes)

/-- Annex, Para. 3(3): a full reference period without public holidays gives 2 304 hours. -/
theorem annualCap_full (ref : Nat) (h : 0 < ref) : annualCap ref ref 0 = maxRefHours * 60 := by
  unfold annualCap
  rw [Nat.min_self, Nat.mul_div_cancel _ h, Nat.sub_zero]

/-- Annex, Para. 3(4): the pro rata maximum grows with the duration of employment. -/
theorem annualCap_mono (ref h : Nat) {a b : Nat} (hab : a ≤ b) :
    annualCap ref a h ≤ annualCap ref b h := by
  unfold annualCap
  have h1 : min a ref ≤ min b ref := by omega
  have h2 := Nat.div_le_div_right (c := ref) (Nat.mul_le_mul_left (maxRefHours * 60) h1)
  omega

/-- Annex, Para. 4(2): days of the four-month period starting on `start`. -/
def fourMonthDays (start : Date) : Nat := (start.addMonths 4).toDays - start.toDays

/-- Annex, Para. 4(2): `worked` minutes over `days` days average at most 72 hours a week
    (cross-multiplied, no rounding). -/
def average72Ok (worked days : Nat) : Bool := decide (worked * 7 ≤ average72 * days)

/-- Annex, Para. 4(2): the average check is monotone in the minutes worked. -/
theorem average72Ok_mono {a b : Nat} (days : Nat) (h : a ≤ b) (hb : average72Ok b days = true) :
    average72Ok a days = true := by
  simp only [average72Ok, decide_eq_true_eq] at *
  have := Nat.mul_le_mul_right 7 h
  omega

/-- Annex, Paras. 3(2) and 4: 48 < 72 < 84 hours. -/
theorem averages_ordered : averageWeekly < average72 ∧ average72 < weeklyMax := by decide

/-! ## Working days and rest days (Annex, Paras. 5 and 6(2)) -/

/-- Annex, Para. 5(3): tenths of a rest day earned by the `i`th consecutive working day. -/
def rateTenths (i : Nat) : Nat := if i ≤ 10 then 2 else if i ≤ 20 then 3 else 4

/-- Annex, Para. 5(3): tenths of rest days earned by `n` consecutive working days. -/
def restTenths : Nat → Nat
  | 0 => 0
  | n + 1 => restTenths n + rateTenths (n + 1)

/-- Annex, Para. 5(3), last sentence: the minimum consecutive rest days, partial days granted as
    full days. -/
def minRestDays (n : Nat) : Nat := (restTenths n + 9) / 10

/-- Annex, Para. 5(3)(a) to (c): the three examples of the text, 2, 5 and 9.4 rest days. -/
theorem restTenths_examples :
    restTenths 10 = 20 ∧ restTenths 20 = 50 ∧ restTenths 31 = 94 := by decide

/-- Annex, Para. 5(3): 31 consecutive working days require 10 full rest days. -/
theorem minRestDays_examples :
    minRestDays 10 = 2 ∧ minRestDays 20 = 5 ∧ minRestDays 31 = 10 ∧ minRestDays 1 = 1 := by decide

/-- Helper for Annex, Para. 5(3): each day earns at most 0.4 rest days. -/
theorem rateTenths_le (i : Nat) : rateTenths i ≤ 4 := by
  unfold rateTenths; split <;> (try split) <;> omega

/-- Helper for Annex, Para. 5(3): at most 0.4 rest days per working day. -/
theorem restTenths_le (n : Nat) : restTenths n ≤ 4 * n := by
  induction n with
  | zero => exact Nat.zero_le _
  | succ n ih =>
    show restTenths n + rateTenths (n + 1) ≤ 4 * (n + 1)
    have := rateTenths_le (n + 1)
    omega

/-- Annex, Paras. 5(2) and 5(3): the minimum of Para. 5(3) never exceeds the working days, so
    the 1:1 rule of Para. 5(2) is the more demanding one. -/
theorem minRestDays_le (n : Nat) : minRestDays n ≤ n := by
  unfold minRestDays
  have := restTenths_le n
  omega

/-- Helper for Annex, Para. 5(3): one more working day earns no fewer rest days. -/
theorem restTenths_le_succ (n : Nat) : restTenths n ≤ restTenths (n + 1) :=
  Nat.le_add_right _ _

/-- Annex, Para. 5(3): more consecutive working days require at least as many rest days. -/
theorem minRestDays_mono {m n : Nat} (h : m ≤ n) : minRestDays m ≤ minRestDays n := by
  have : restTenths m ≤ restTenths n := by
    induction h with
    | refl => exact Nat.le_refl _
    | step _ ih => exact Nat.le_trans ih (restTenths_le_succ _)
  unfold minRestDays
  omega

/-- Annex, Para. 5(2), (3): the pattern of the work schedule. -/
inductive Pattern where
  /-- Para. 5(3): more working days than rest days. -/
  | moreWorking
  /-- Para. 5(2): working days no more than rest days. -/
  | notMoreWorking
  deriving DecidableEq, Repr

/-- Annex, Para. 5(2), (3): the pattern of a work schedule given as days. -/
def Pattern.of (days : List Bool) : Pattern :=
  if (days.filter (!·)).length < (days.filter id).length then .moreWorking else .notMoreWorking

/-- Annex, Para. 5: a block of consecutive working days followed by consecutive rest days. -/
structure Block where
  working : Nat
  rest : Nat
  deriving DecidableEq, Repr

/-- Helper for Annex, Para. 5: splits days into blocks. -/
def blocksAux : List Bool → Block → List Block
  | [], b => if b.working = 0 ∧ b.rest = 0 then [] else [b]
  | true :: ds, b =>
    if b.rest = 0 then blocksAux ds ⟨b.working + 1, 0⟩ else b :: blocksAux ds ⟨1, 0⟩
  | false :: ds, b => blocksAux ds ⟨b.working, b.rest + 1⟩

/-- Annex, Para. 5: the blocks of a list of days (`true`: working day; `false`: rest day,
    Para. 2(e)). -/
def blocks (days : List Bool) : List Block := blocksAux days ⟨0, 0⟩

/-- Annex, Para. 5(2), (3): the rest days following a block are enough. `balanced` is
    Para. 5(2)(c): the extended or exchanged period is balanced out in the reference period. -/
def restEnough (p : Pattern) (balanced : Bool) (b : Block) : Bool :=
  match p with
  | .moreWorking => decide (minRestDays b.working ≤ b.rest)
  | .notMoreWorking =>
    decide (b.working ≤ b.rest) || (balanced && decide (minRestDays b.working ≤ b.rest))

/-- Annex, Para. 5: every block respects the 31-day limit and, except the last, is followed by
    enough rest days. -/
def daysOk (balanced : Bool) (days : List Bool) : Bool :=
  let bs := blocks days
  bs.all (fun b => decide (b.working ≤ maxConsecutiveDays)) &&
  bs.dropLast.all (restEnough (Pattern.of days) balanced)

/-- Annex, Para. 5(2): in a 1:1 pattern, a block followed by as many rest days also meets the
    minimum of Para. 5(3). -/
theorem notMore_implies_more (b : Block) (h : restEnough .notMoreWorking false b = true) :
    restEnough .moreWorking false b = true := by
  simp only [restEnough, Bool.or_false, Bool.false_and, decide_eq_true_eq] at *
  exact Nat.le_trans (minRestDays_le _) h

/-- Annex, Para. 5(2)(c), counterexample: without balancing, the Para. 5(3) minimum does not
    suffice in a 1:1 pattern. -/
theorem minimum_not_enough_unbalanced :
    restEnough .moreWorking false ⟨10, 2⟩ = true ∧
    restEnough .notMoreWorking false ⟨10, 2⟩ = false ∧
    restEnough .notMoreWorking true ⟨10, 2⟩ = true := by decide

/-- Annex, Para. 6(2): rest days credited, in tenths, for `w` working days in the season. -/
def creditedTenths (w : Nat) : Nat := 2 * w

/-- Annex, Para. 6(2): every 31 consecutive days of the season contain at least two rest days. -/
def seasonalRestOk (days : List Bool) : Bool :=
  (List.range (days.length + 1 - 31)).all fun i =>
    decide (2 ≤ (((days.drop i).take 31).filter (!·)).length)

/-- Annex, Paras. 5(3) and 6(2): the seasonal credit equals the Para. 5(3) rate of the first ten
    days. -/
theorem seasonal_credit_first_ten (w : Nat) (h : w ≤ 10) : restTenths w = creditedTenths w := by
  induction w with
  | zero => rfl
  | succ n ih =>
    show restTenths n + rateTenths (n + 1) = 2 * (n + 1)
    rw [ih (by omega)]
    unfold creditedTenths rateTenths
    simp only [h, ↓reduceIte]
    omega

/-! ## Annual leave (Annex, Para. 10) -/

/-- Annex, Para. 10: four weeks of paid annual leave, in days, as in Art. 7 of Directive
    2003/88 (`WorkingTime.minimumLeaveDays`). -/
def minimumLeaveDays (daysPerWeek : Nat) : Nat := WorkingTime.minimumLeaveDays daysPerWeek

/-- Annex, Para. 10: `granted` days meet the pro rata entitlement for `months` of employment in
    the year (cross-multiplied). -/
def leaveOk (granted daysPerWeek months : Nat) : Bool :=
  decide (minimumLeaveDays daysPerWeek * min months 12 ≤ granted * 12)

/-- Annex, Para. 10, second subparagraph: an allowance in lieu only on termination. -/
def allowanceInLieu (terminated : Bool) : Bool := WorkingTime.allowanceInLieuAllowed terminated

/-- Annex, Para. 10 and Art. 7 of Directive 2003/88: the same four weeks. -/
theorem leave_same (d : Nat) : minimumLeaveDays d = 4 * d := rfl

/-! ## Minors (Annex, Para. 11) -/

/-- Annex, Para. 11(1): the regime of a worker by age. -/
inductive MinorRegime where
  /-- Para. 11(1): under 18, Directive 94/33/EC. -/
  | youngWorkers
  /-- 18 or over: the Agreement alone. -/
  | agreementOnly
  deriving DecidableEq, Repr

/-- Annex, Para. 11(1): workers under 18 are covered by Directive 94/33/EC. -/
def minorRegime (age : Nat) : MinorRegime := if age < 18 then .youngWorkers else .agreementOnly

/-- Annex, Para. 11(2): night work of a young person in the prohibited period may be authorised
    by legislative or regulatory provision. -/
def minorNightWorkAllowed (age : Nat) (compulsorySchooling authorisedByLaw
    neededForTraining compensatoryRest : Bool) : Bool :=
  decide (16 ≤ age) && decide (age < 18) && !compulsorySchooling && authorisedByLaw &&
    neededForTraining && compensatoryRest

/-! ## Records (Annex, Para. 12) -/

/-- Annex, Para. 12(4): a daily record. -/
structure Record where
  /-- (a) name of the vessel. -/
  vessel : String
  /-- (b) name of the worker. -/
  worker : String
  /-- (c) name of the competent boatmaster. -/
  boatmaster : String
  /-- (d) date. -/
  date : Date
  /-- (e) working day (`true`) or rest day. -/
  workingDay : Bool
  /-- (f) beginning and end of the daily working or rest periods (minutes of the day). -/
  periods : List (Nat × Nat)
  deriving Repr

/-- Annex, Para. 12(4): the record has the minimum information. -/
def Record.complete (r : Record) : Bool :=
  r.vessel != "" && r.worker != "" && r.boatmaster != "" && !r.periods.isEmpty &&
    r.periods.all fun pr => decide (pr.1 < pr.2)

/-- Annex, Para. 12(3): endorsement no later than the last day of the month following `d`. -/
def endorsementDeadline (d : Date) : Date :=
  Date.ofDays ((Institutions.OfficialJournal.firstDayOfNthMonthFollowing d 2).toDays - 1)

/-- Annex, Para. 12(2): records stay on board until at least the last day of the 12-month
    reference period starting on `refStart`. -/
def keepOnBoardUntil (refStart : Date) : Date := Date.ofDays ((refStart.addMonths 12).toDays - 1)

/-- Annex, Para. 12(5): the worker keeps the copy for one year from receipt. -/
def copyKeptUntil (received : Date) : Date := received.addMonths 12

/-- Annex, Para. 12(5): the copy is kept at least until its receipt date. -/
theorem copy_after_receipt {d : Date} (hd : d.Valid) : d ≤ copyKeptUntil d :=
  Date.toDays_le_addMonths hd 12

/-! ## Health (Annex, Para. 14) -/

/-- Annex, Para. 14(1): the next free health assessment is due 12 months after the last. -/
def nextAssessment (last : Date) : Date := last.addMonths 12

/-- Annex, Para. 14(2): a night worker with health problems connected with night work is
    transferred to suitable day work whenever possible. -/
def transferToDayWork (nightWorker healthProblem possible : Bool) : Bool :=
  nightWorker && healthProblem && possible

/-! ## The Directive (Arts. 1 to 6) -/

/-- Art. 1: the Agreement implemented, concluded on 15 February 2012. -/
def agreementConcluded : Date := ⟨2012, 2, 15⟩
/-- Art. 6 and signature: the Directive, addressed to the Member States, done on 19 December
    2014. -/
def adopted : Date := ⟨2014, 12, 19⟩
/-- Art. 5: publication in OJ L 367 of 23 December 2014. -/
def published : Date := ⟨2014, 12, 23⟩
/-- Art. 5: entry into force on 12 January 2015. -/
def inForce : Date := ⟨2015, 1, 12⟩
/-- Art. 4(1): transposition deadline. -/
def transposition : Date := ⟨2016, 12, 31⟩
/-- Annex, Para. 17(4): review two years after the end of the implementation period. -/
def review : Date := transposition.addMonths 24

/-- Art. 5: the twentieth day following publication is 12 January 2015. -/
theorem art5_inForce :
    Institutions.OfficialJournal.entryIntoForce published none = inForce := by decide

/-- Arts. 1, 4 and 5, Annex Para. 17(4): the dates are in order; review on 31 December 2018. -/
theorem dates_ordered :
    agreementConcluded < adopted ∧ adopted < published ∧ published < inForce ∧
    inForce < transposition ∧ review = ⟨2018, 12, 31⟩ := by decide

/-- Art. 3: Member States lay down effective, proportionate and dissuasive penalties (inputs). -/
def penaltiesAdequate (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

/-- Art. 2(1), (3): a national rule may only be more favourable: a minimum rest may be raised,
    a maximum working time lowered. -/
def moreFavourableRest (national agreement : Nat) : Bool := decide (agreement ≤ national)

/-! ## Arts. 2 and 3: minimum requirements and penalties -/

/-- Art. 2: a change of the national level of protection (on an ordinal scale) from `before`
    to `after`, against the level the Agreement requires (`minimum`). Art. 2(1): more favourable
    provisions are always allowed. Art. 2(2), first sentence: implementation is never a ground
    for a reduction. Second sentence: other changes remain open if the minimum requirements are
    respected. -/
def changeLawful (minimum before after : Nat) (groundIsImplementation : Bool) : Bool :=
  decide (minimum ≤ after) && (!groundIsImplementation || decide (before ≤ after))

/-- Art. 2(1): raising the level is always lawful once the minimum was met. -/
theorem more_favourable_lawful (m b a : Nat) (g : Bool) (hb : m ≤ b) (ha : b ≤ a) :
    changeLawful m b a g = true := by
  simp [changeLawful]
  omega

/-- Art. 2(2): no reduction grounded on implementation. -/
theorem no_reduction_by_implementation (m b a : Nat) (h : a < b) :
    changeLawful m b a true = false := by
  simp [changeLawful]
  omega

/-- Art. 2(3): where a Union or national provision, custom or practice is more favourable to the
    workers, it prevails over the Directive: the applicable level is the higher one. -/
def applicableLevel (directive : Nat) (moreFavourable : Option Nat) : Nat :=
  match moreFavourable with
  | some l => max directive l
  | none => directive

theorem applicable_ge_directive (d : Nat) (o : Option Nat) : d ≤ applicableLevel d o := by
  cases o with
  | none => exact Nat.le_refl d
  | some l => exact Nat.le_max_left d l

/-- Art. 3: Member States determine the penalties for infringements of the national
    provisions; these are effective, proportionate and dissuasive (findings of national law). -/
structure Penalties where
  determined : Bool
  effective : Bool
  proportionate : Bool
  dissuasive : Bool
  deriving DecidableEq, Repr

def Penalties.ok (p : Penalties) : Bool :=
  p.determined && p.effective && p.proportionate && p.dissuasive

end EuLaw.Social.InlandWaterwaysWorkingTime
