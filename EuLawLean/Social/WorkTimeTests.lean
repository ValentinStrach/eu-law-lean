import EuLawLean.Social.DrivingTime
import EuLawLean.Social.WorkingTime

/-!
# Tests: driving times (Regulation 561/2006) and working time (Directive 2003/88/EC)

Realistic weeks checked at build time. Times are minutes from 00.00 on Monday of week 0.
-/

namespace EuLaw.Social.WorkTimeTests

/-! ## Regulation 561/2006 -/

section Driving

open EuLaw.Social.DrivingTime

/-- A 9-hour driving day: 15 minutes of checks, 4.5 hours, 45-minute break, 4.5 hours, 30
    minutes of unloading (10.5 hours of duty). -/
def day9 : List Interval := [work 15, drive 270, rest 45, drive 270, work 30]

/-- A 10-hour driving day (12 hours of duty): two breaks of 45 minutes. -/
def day10 : List Interval :=
  [work 15, drive 270, rest 45, drive 270, rest 45, drive 60, work 15]

/-- A 7-hour driving day (9.25 hours of duty). -/
def day7 : List Interval := [work 30, drive 240, rest 45, drive 180, work 60]

-- Each day plus its daily rest fills 24 hours.
#guard (day9.map (·.duration)).sum + 810 == 1440
#guard (day10.map (·.duration)).sum + 720 == 1440
#guard (day7.map (·.duration)).sum + 885 == 1440

/-- A week from Monday 06.00: 9, 10, 9, 10, 9 hours of driving (47 hours), regular daily rests,
    weekly rest at home from Friday 16.30 to Monday 06.00 (61.5 hours). -/
def busyWeek : List Interval :=
  day9 ++ [rest 810] ++ day10 ++ [rest 720] ++ day9 ++ [rest 810] ++ day10 ++ [rest 720] ++
  day9 ++ [rest 3690 .home]

-- One such week complies.
#guard endOf 360 busyWeek == 10080 + 360
#guard compliant {} { start := 360, intervals := busyWeek }
-- Two such weeks in a row do not: 94 hours in two consecutive weeks (Art. 6(3)).
#guard infringements {} { start := 360, intervals := busyWeek ++ busyWeek } ==
  [.fortnightlyDriving 0 5640]

/-- Three 10-hour days in the week. -/
def threeLongDays : List Interval :=
  day10 ++ [rest 720] ++ day10 ++ [rest 720] ++ day9 ++ [rest 810] ++ day10 ++ [rest 720] ++
  day9 ++ [rest 3690 .home]

-- Art. 6(1): the 10-hour day is allowed only twice a week.
#guard infringements {} { start := 360, intervals := threeLongDays } == [.extendedDays 0 3]

/-- `n` working days of 7 hours of driving, then the given weekly rest. -/
def week7 (n : Nat) (wr : Interval) : List Interval :=
  (List.replicate (n - 1) (day7 ++ [rest 885])).flatten ++ day7 ++ [wr]

-- Two weeks of 35 hours alternating with a busy week: compliant over four weeks.
#guard compliant {} ⟨360,
  busyWeek ++ week7 5 (rest 3330 .home) ++ busyWeek ++ week7 5 (rest 3330 .home)⟩

/-! ### Art. 7: breaks -/

-- 15 + 30 minutes: a valid split break.
#guard compliant {} { intervals := [drive 120, rest 15, drive 150, rest 30, drive 270] }
-- 30 + 15 minutes: not a valid split, 9 hours of driving period.
#guard infringements {} { intervals := [drive 120, rest 30, drive 150, rest 15, drive 270] } ==
  [.noBreak 315 540]
-- 15 + 15 minutes: only in occasional passenger services (Regulation 2024/1258).
#guard infringements {} { intervals := [drive 120, rest 15, drive 150, rest 15, drive 270] } ==
  [.noBreak 300 540]
#guard compliant { occasionalPassenger := true }
  { intervals := [drive 120, rest 15, drive 150, rest 15, drive 270] }
-- Other work is not a break: 4.5 hours of driving around a loading stop is a full period.
#guard infringements {} { intervals := [drive 200, work 60, drive 100] } == [.noBreak 260 300]
-- Art. 7 theorem instance: segments of at most 4.5 hours, each followed by 45 minutes.
example : breakInfringements {} ⟨0,
    [[drive 200, work 30, drive 70], [drive 270]].flatMap (· ++ [rest fullBreak])⟩ =
    [] :=
  art7_simple {} 0 _ (by decide)

/-! ### Art. 8: daily rests -/

/-- Four reduced daily rests (9 hours) in one week. -/
def fourReduced : List Interval :=
  (List.replicate 4 (day9 ++ [rest 540])).flatten ++ day9 ++ [rest 2700 .home]

-- Art. 8(4): at most three reduced daily rests between two weekly rests.
#guard infringements {} { intervals := fourReduced } == [.reducedDailyRests 4140 4]

-- Art. 4(g): 3 hours then 9 hours is a regular (split) daily rest, so none is reduced.
#guard compliant {} ⟨0,
  (List.replicate 4 [work 15, drive 270, rest 180, drive 270, work 30, rest 540]).flatten ++
  day9 ++ [rest 2700 .home]⟩

-- Art. 8(2): 16 hours of duty leave only 8 hours of rest inside the 24 hours.
#guard infringements {} ⟨0,
  [work 60, drive 270, rest 45, drive 270, work 315, rest 660, drive 60]⟩ == [.dailyRest 1440]
-- 15 hours of duty leave 9 hours: a reduced daily rest, allowed.
#guard compliant {} ⟨0,
  [work 60, drive 270, rest 45, drive 270, work 255, rest 660, drive 60]⟩
-- Art. 8(5): with two drivers, 9 hours within 30 hours.
#guard compliant { multiManning := true } ⟨0,
  [work 60, drive 270, rest 45, drive 270, work 315, avail 300, rest 540, drive 60]⟩

/-! ### Art. 8: weekly rests -/

-- Art. 8(6): a seventh working day pushes the weekly rest beyond six 24-hour periods.
#guard (infringements {} { intervals := week7 7 (rest 2700 .home) }).contains (.weeklyRestLate 8640)
-- Art. 8(6a): allowed in a single occasional passenger service (12-day derogation).
#guard compliant { occasionalPassenger := true, twelveDay := true }
  { intervals := week7 7 (rest 2700 .home) }

-- Art. 8(8): a regular weekly rest in the cab is prohibited; a reduced one is not.
#guard infringements {} { intervals := week7 5 (rest 2700) } == [.weeklyRestInVehicle 6315]
#guard compliant {} { intervals := week7 5 (rest 1440) }

/-- A 6-hour driving day (8.25 hours of duty). -/
def day6 : List Interval := [work 30, drive 180, rest 45, drive 180, work 60]

/-- `n` working days of 6 hours of driving, then the given weekly rest. -/
def week6 (n : Nat) (wr : Interval) : List Interval :=
  (List.replicate (n - 1) (day6 ++ [rest 945])).flatten ++ day6 ++ [wr]

/-- International goods transport: two reduced weekly rests abroad in the cab, then a regular
    weekly rest at home with both compensations (2 × 21 hours) attached, then regular rests. -/
def intlPattern (comp : Nat) : List Interval :=
  week6 6 (rest 1440 .vehicle true) ++ week6 6 (rest 1440 .vehicle true) ++
  week6 5 (rest (2700 + comp) .home) ++ week6 5 (rest 2700 .accommodation) ++
  week6 5 (rest 2700 .home) ++ week6 5 (rest 2700 .home)

-- Art. 8(6), third subparagraph, and 8(6b): compliant.
#guard compliant { internationalGoods := true } { intervals := intlPattern 2520 }
-- Without the derogation (domestic transport, or passengers), consecutive reduced rests infringe.
#guard (infringements {} { intervals := intlPattern 2520 }).contains (.consecutiveReduced 16830)
-- Compensation of only one reduction: the second reduction is not compensated in time.
#guard infringements { internationalGoods := true } { intervals := intlPattern 1260 } ==
  [.noCompensation 16830 1260]
-- Art. 8(8): the 87-hour rest taken in compensation could not be taken in the cab.
#guard (infringements { internationalGoods := true } ⟨0,
  week6 6 (rest 1440 .vehicle true) ++ week6 6 (rest 1440 .vehicle true) ++
  week6 5 (rest 5220 .vehicle) ++ week6 5 (rest 2700 .home)⟩).contains
  (.weeklyRestInVehicle 24525)

-- Art. 8(8a): five weeks away from home (weekly rests in hotels): the undertaking has not
-- organised a return within four weeks.
#guard infringements {} { intervals := (List.replicate 5 (week7 5 (rest 2700 .accommodation))).flatten } ==
  [.noReturnHome 0]

/-! ### Art. 12: reaching home for the weekly rest -/

/-- A 10-hour day, then `extra` minutes declared under Art. 12, then a weekly rest at home. -/
def homeRun (breakBefore : Bool) (extra weekly : Nat) : List Interval :=
  [work 15, drive 270, rest 45, drive 270, rest 45, drive 60] ++
  (if breakBefore then [rest 30] else []) ++ [driveArt12 extra, rest weekly .home]

-- One hour more is allowed before any weekly rest at home.
#guard compliant {} { intervals := homeRun false 60 1500 }
-- Two hours need the 30-minute break immediately before ...
#guard infringements {} { intervals := homeRun false 120 2700 } == [.art12Excess 0 120 60]
#guard compliant {} { intervals := homeRun true 120 2700 }
-- ... and a regular weekly rest.
#guard infringements {} { intervals := homeRun true 120 1500 } == [.art12Excess 0 120 60]
-- Without the declaration, 11 hours of driving infringe Art. 6(1).
#guard infringements {} ⟨0,
  [work 15, drive 270, rest 45, drive 270, rest 45, drive 60, rest 30, drive 120, rest 2700 .home]⟩
  == [.dailyDriving 0 720]

/-! ### Monotonicity -/

-- Recording the third driving block of a 10-hour day as other work keeps compliance.
#guard compliant {} ⟨360,
  recordAsWork [false, true, false, false, false, true] busyWeek⟩

end Driving

/-! ## Directive 2003/88/EC -/

section Working

open EuLaw.Social.WorkingTime

/-- Office day from midnight: 9.00 to 13.00 and 14.00 to 18.00. -/
def officeDay : List Period := [rest 540, work 240, rest 60, work 240, rest 360]
/-- Office week: five office days and a weekend. -/
def officeWeek : List Period := (List.replicate 5 officeDay).flatten ++ [rest 2880]

#guard compliant {} { periods := officeWeek }
#guard weekData 0 10080 (timeline 0 officeWeek) == [⟨2400, 0⟩]
-- 17 weeks (four months): 40 hours on average.
#guard compliant {} { periods := (List.replicate 17 officeWeek).flatten }
-- Art. 4 with a 30-minute minimum (as under German law): the one-hour lunch is a break.
#guard compliant { minBreak := 30 } { periods := officeWeek }
-- Without lunch, an 8-hour day has no break (Art. 4).
#guard infringements {} { periods := [rest 540, work 480, rest 2340, rest 7200] } ==
  [.noBreak 540 480]
-- C-55/18 CCOO: compliance cannot be established without a recording system.
#guard infringements { recording := false } { periods := officeWeek } == [.noRecording]

/-! ### On-call time (SIMAP, Jaeger) -/

/-- A hospital doctor: 10 hours of work, 14 hours on call in the hospital (sleeping in the
    on-call room), 2 hours of handover, then rest. -/
def doctor : List Period := [rest 480, work 600, onCall 840, work 120, rest 8040]

-- The whole 26 hours are working time: no daily rest after 8.00 and no break.
#guard infringements {} { periods := doctor } == [.dailyRest 480 0, .noBreak 480 1560]
-- Stand-by at home without significant constraints is rest: 10 hours of work, 14 hours of
-- rest, 2 hours of work; the daily rest is respected, only the 10-hour day lacks a break.
#guard infringements {} { periods := [rest 480, work 600, standby false 840, work 120, rest 8040] }
  == [.noBreak 480 600]

/-! ### Stand-by at home (Matzak) -/

/-- A firefighter: 38 hours of work a week (Monday to Thursday 8.00 to 16.00, Friday 8.00 to
    14.00), and in duty weeks stand-by at home from Friday 18.00 to Sunday 24.00 (54 hours) with
    an 8-minute response time (Matzak). -/
def firefighterWeek (constrained onDuty : Bool) : List Period :=
  (List.replicate 4 [rest 480, work 240, rest 30, work 240, rest 450]).flatten ++ [rest 480, work 360, rest 240] ++
  (if onDuty then [standby constrained 3240] else [rest 3240])

/-- Four weeks, the last one a stand-by week. -/
def firefighter (constrained : Bool) : List Period :=
  (List.range 4).flatMap fun i => firefighterWeek constrained (i == 3)

-- Matzak: the constrained stand-by is working time. With a four-week reference period (a
-- national choice shorter than four months) the average is (3 × 38 + 92) / 4 = 51.5 hours.
#guard averageInfringements 0 true 4 (weekData 0 40320 (timeline 0 (firefighter true))) ==
  [.averageWeekly 0 12360 0]
-- Stand-by without such constraints is rest: 38 hours on average.
#guard averageInfringements 0 true 4 (weekData 0 40320 (timeline 0 (firefighter false))) == []
#guard compliant {} { periods := firefighter false }

/-! ### Art. 6: average over the reference period -/

/-- A week of `h` hours of work: five equal days from 8.00 with a 30-minute break. -/
def weekOf (h : Nat) : List Period :=
  (List.replicate 5 [rest 480, work (h * 6), rest 30, work (h * 6), rest (930 - h * 12)]).flatten ++
  [rest 2880]

-- 10 weeks of 55 hours and 7 of 40 hours: 830 hours over 17 weeks, 48.8 hours on average.
#guard infringements {} { periods :=
  (List.replicate 10 (weekOf 55)).flatten ++ (List.replicate 7 (weekOf 40)).flatten } ==
  [.averageWeekly 0 49800 0]
#guard average 49800 0 17 == 2929
-- The same with 2 weeks of the 40-hour weeks replaced by paid annual leave: the leave is
-- neutral, so the average is 750 hours over 15 weeks = 50 hours: still an infringement.
#guard averageOk 45000 20160 17 == false
-- 9 weeks of 55 hours, 8 of 40 hours: 815 hours, 47.9 hours on average.
#guard compliant {} { periods :=
  (List.replicate 9 (weekOf 55)).flatten ++ (List.replicate 8 (weekOf 40)).flatten }
-- Art. 22: with the opt-out, Art. 6 is not applied.
#guard compliant { optOut := true } { periods :=
  (List.replicate 10 (weekOf 55)).flatten ++ (List.replicate 7 (weekOf 40)).flatten }
-- Art. 19: with a six-month reference period (collective agreement), 9 more weeks of 40 hours
-- bring the average to (830 + 360) / 26 = 45.8 hours.
#guard compliant { refPeriod := .sixMonths } { periods :=
  (List.replicate 10 (weekOf 55)).flatten ++ (List.replicate 16 (weekOf 40)).flatten }
-- Average computation theorem: 17 weeks of 48 hours exactly.
example : averageOk (2880 * 17) 0 17 = true := (averageOk_iff _ _).2 (Nat.le_refl _)

/-! ### Art. 5: weekly rest -/

/-- A working day from 6.00 to 18.00 with a one-hour lunch. -/
def longDay : List Period := [rest 360, work 300, rest 60, work 360, rest 360]

-- Saturday morning work until 11.00, then rest to Sunday 24.00: 37 hours, compliant.
#guard compliant {} { periods :=
  (List.replicate 5 longDay).flatten ++ [rest 360, work 300, rest 780, rest 1440] }
-- Saturday until 18.00: 30 hours in the seven-day period, less than 24 + 11 hours (C-477/21
-- MÁV-START: the daily rest is not absorbed by the weekly rest).
#guard infringements {} { periods := (List.replicate 6 longDay).flatten ++ [rest 1440] } ==
  [.weeklyRest 0]
-- Allowed where objective reasons justify 24 hours (Art. 5, second subparagraph).
#guard compliant { weeklyRestJustified := true } { periods :=
  (List.replicate 6 longDay).flatten ++ [rest 1440] }
-- C-306/16 Maio Marques da Rosa: rest at the start of the first seven-day period and at the end
-- of the second, 11 consecutive working days in between, complies.
#guard compliant {} { periods :=
  [rest 2100] ++ (List.replicate 11 [work 480, rest 60, work 120, rest 780]).flatten ++
  [rest 2220] }
-- Art. 16(a): over a 14-day reference period the same pattern is also compliant.
#guard compliant { weeklyRef14 := true } { periods :=
  [rest 2100] ++ (List.replicate 11 [work 480, rest 60, work 120, rest 780]).flatten ++
  [rest 2220] }

/-! ### Art. 8: night work -/

/-- Five night shifts from 22.00 to 8.30 with a 30-minute break (10 hours of work each). -/
def fiveNights : List Period :=
  [rest 1320] ++ (List.replicate 5 [work 300, rest 30, work 300, rest 810]).flatten ++ [rest 1560]

/-- Four night shifts from 22.00 to 10.30 with a 30-minute break (12 hours of work each). -/
def fourNights : List Period :=
  [rest 1320] ++ (List.replicate 4 [work 360, rest 30, work 360, rest 690]).flatten ++ [rest 3000]

-- Art. 8(a): 50 hours over seven days, the weekly rest day excluded: above 8 hours on average.
#guard infringements { nightWorker := true } { periods := fiveNights } == [.nightAverage 0 3000]
-- The same hours are lawful for a worker who is not a night worker.
#guard compliant {} { periods := fiveNights }
-- Four nights of 12 hours: 48 hours, exactly 8 hours on average over six days.
#guard compliant { nightWorker := true } { periods := fourNights }
-- Art. 8(b): with heavy strain, 12-hour nights are not allowed.
#guard infringements { nightWorker := true, heavyStrain := true } { periods := fourNights } ==
  [.nightHeavy 1320 720, .nightHeavy 2760 720, .nightHeavy 4200 720, .nightHeavy 5640 720]

/-! ### Art. 7: annual leave -/

#guard minimumLeaveDays 5 == 20
#guard minimumLeaveDays 3 == 12
#guard !allowanceInLieuAllowed false && allowanceInLieuAllowed true
-- C-214/10 KHS: 15 months after the leave year, a long-term sick worker's leave lapses.
#guard lapsed ⟨false, true, 15, some 15⟩
#guard !lapsed ⟨false, true, 14, some 15⟩
-- C-337/10 Neidel: a nine-month limit cannot extinguish it.
#guard !lapsed ⟨true, true, 30, some 9⟩
-- C-684/16 Max-Planck: no lapse if the employer did not enable the worker to take it.
#guard !lapsed ⟨false, false, 3, none⟩
#guard lapsed ⟨true, false, 0, none⟩

end Working

end EuLaw.Social.WorkTimeTests
