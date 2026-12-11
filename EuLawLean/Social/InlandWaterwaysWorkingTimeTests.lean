import EuLawLean.Social.InlandWaterwaysWorkingTime

/-!
# Tests: Directive 2014/112/EU, working time in inland waterway transport

Concrete cases checked at build time. Times are minutes from midnight of day 0. The crews,
vessels and schedules are invented illustrations, not the law or practice of any Member State.
-/

namespace EuLaw.Social.InlandWaterwaysWorkingTimeTests

open EuLaw.Time
open EuLaw.Social.InlandWaterwaysWorkingTime

/-- Minute `m` of hour `h` on day `d`. -/
def at' (d h m : Nat) : Nat := d * 1440 + h * 60 + m

/-- A schedule from sorted working intervals `(start, end)`, rest in between and until `fin`. -/
def build : Nat → List (Nat × Nat) → Nat → WorkingTime.Schedule
  | t, [], fin => ⟨0, [WorkingTime.rest (fin - t)]⟩
  | t, (a, b) :: more, fin =>
    ⟨0, WorkingTime.rest (a - t) :: WorkingTime.work (b - a) :: (build b more fin).periods⟩

/-- The same working interval on days `0` to `n - 1`. -/
def daily (n h1 h2 : Nat) : List (Nat × Nat) :=
  (List.range n).map fun d => (at' d h1 0, at' d h2 0)

-- Paras. 4 and 7: the tight 14/10 pattern with a rest day complies, and is exactly at the limits
#guard compliant {} tightWeek
#guard infringements {} tightWeek == []
#guard workIn (runsOf tightWeek) (at' 0 6 0) (at' 1 6 0) == dailyMax
#guard restIn (runsOf tightWeek) (at' 0 6 0) (at' 1 6 0) == dailyRestMin
#guard workIn (runsOf tightWeek) (at' 0 6 0) (at' 7 6 0) == weeklyMax
#guard restIn (runsOf tightWeek) (at' 0 6 0) (at' 7 6 0) == weeklyRestMin

-- Comparison: the same pattern infringes the 11-hour daily rest of Directive 2003/88 (Art. 3)
#guard !WorkingTime.compliant {} tightWeek
#guard (WorkingTime.infringements {} tightWeek).any fun i => match i with | .dailyRest _ _ => true | _ => false

-- Para. 1(4): a safety of shipping rule requiring 11 hours of rest prevails
def safety11 : Params := { minDailyRest := 660 }
#guard !compliant safety11 tightWeek
#guard (infringements safety11 tightWeek).length == 7

-- Para. 4(1)(a), 7(a): 15 hours of work, 9 of rest
def fifteen : WorkingTime.Schedule := build 0 (daily 3 6 21) (at' 3 0 0)
#guard !compliant {} fifteen
#guard (infringements {} fifteen).take 2 == [Infringement.dailyMax (at' 0 6 0) 900, Infringement.dailyMax (at' 1 6 0) 900]
#guard (infringements {} fifteen).contains (.dailyRest (at' 0 6 0) 540)

-- Para. 7(a): 7 + 7 hours of work around one hour of rest; 10 hours of rest of which 9
-- uninterrupted: compliant
def splitShift : WorkingTime.Schedule :=
  build 0 ((List.range 3).flatMap fun d => [(at' d 6 0, at' d 13 0), (at' d 14 0, at' d 21 0)])
    (at' 3 0 0)
#guard compliant {} splitShift

-- Para. 7(a): rest broken into pieces of less than six hours
def choppy : WorkingTime.Schedule :=
  build 0 ((List.range 3).flatMap fun d =>
    [(at' d 0 0, at' d 4 0), (at' d 9 0, at' d 14 0), (at' d 19 0, at' d 24 0)]) (at' 3 0 0)
#guard (infringements {} choppy).contains (.uninterrupted 0 300)
#guard (infringements {} choppy).all fun i => match i with | .dailyRest _ _ => false | _ => true

-- Para. 2(d): breaks of up to 15 minutes are not rest; 16 minutes are
def breaks (b : Nat) : WorkingTime.Schedule :=
  ⟨0, [WorkingTime.work 420, WorkingTime.rest b, WorkingTime.work 420, WorkingTime.rest 585,
    WorkingTime.work 60, WorkingTime.rest 1000]⟩
#guard restIn (runsOf (breaks 15)) 0 1440 == 585
#guard restIn (runsOf (breaks 16)) 0 1440 == 600
#guard !compliant {} (breaks 15)
#guard compliant {} ⟨0, [WorkingTime.work 420, WorkingTime.rest 16, WorkingTime.work 420,
  WorkingTime.rest 600, WorkingTime.rest 1000]⟩

-- Para. 2(c): stand-by counts as working time even without significant constraints
def standbyDay : WorkingTime.Schedule :=
  ⟨0, [WorkingTime.work 600, WorkingTime.standby false 300, WorkingTime.rest 540,
    WorkingTime.rest 1440]⟩
#guard (infringements {} standbyDay).contains (.dailyMax 0 900)

-- Para. 4(1)(b): seven days of 13 hours: 91 hours in seven days
def thirteen : WorkingTime.Schedule := build 0 (daily 8 6 19) (at' 8 0 0)
#guard (infringements {} thirteen).contains (.weeklyMax (at' 0 6 0) 5460)
#guard (infringements {} thirteen).contains (.weeklyRest (at' 0 6 0) 4620)

-- Para. 6(1): seasonal passenger vessel, 12 hours a day and 72 a week
def twelveSix : WorkingTime.Schedule :=
  build 0 (daily 6 8 20 ++ [(at' 7 8 0, at' 7 20 0)]) (at' 8 0 0)
#guard compliant { seasonal := true } twelveSix
#guard compliant {} twelveSix
def thirteenSix : WorkingTime.Schedule :=
  build 0 (daily 6 7 20 ++ [(at' 7 7 0, at' 7 20 0)]) (at' 8 0 0)
#guard compliant {} thirteenSix
#guard !compliant { seasonal := true } thirteenSix
#guard (infringements { seasonal := true } thirteenSix).head? == some (Infringement.dailyMax (at' 0 7 0) 780)

-- Para. 9: night work 23:00 to 06:00 every night: 43 night hours in the first seven days
def nights : WorkingTime.Schedule :=
  ⟨0, [WorkingTime.rest 1380] ++ (List.replicate 7 [WorkingTime.work 420,
    WorkingTime.rest 1020]).flatten⟩
#guard nightIn (runsOf nights) 0 10080 == 2580
#guard (infringements {} nights).contains (.night 0 2580)
-- six nights of seven hours: 42 hours, the limit
def sixNights : WorkingTime.Schedule :=
  ⟨0, [WorkingTime.rest 1380] ++ (List.replicate 6 [WorkingTime.work 420,
    WorkingTime.rest 1020]).flatten ++ [WorkingTime.rest 1440]⟩
#guard nightIn (runsOf sixNights) 0 10080 == 2520
#guard compliant {} sixNights
-- work from 20:00 to 02:00 has three night hours
#guard nightIn (runsOf (build 0 [(at' 0 20 0, at' 1 2 0)] (at' 2 0 0))) 0 2880 == 180
#guard nightIn (runsOf (build 0 [(at' 0 0 0, at' 0 8 0)] (at' 1 0 0))) 0 1440 == 360

-- Para. 13: an emergency followed by adequate rest excuses the infringements of its windows
def storm : Emergency := ⟨at' 0 6 0, at' 0 22 0, true, true⟩
#guard remaining [storm] (infringements {} fifteen) |>.all fun i => decide (at' 0 22 0 ≤ i.window.1)
#guard remaining [{ storm with restAfter := false }] (infringements {} fifteen) ==
  infringements {} fifteen

-- Para. 5(3): minimum consecutive rest days
#guard (List.range 32).map minRestDays ==
  [0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5, 5, 6, 6, 7, 7, 7, 8, 8, 9, 9, 9, 10]
#guard restTenths 15 == 35

-- Para. 5: days, `true` working, `false` rest
def w (n : Nat) : List Bool := List.replicate n true
def r (n : Nat) : List Bool := List.replicate n false
#guard blocks (w 3 ++ r 1 ++ w 2) == [Block.mk 3 1, Block.mk 2 0]
#guard blocks (r 2 ++ w 3) == [Block.mk 0 2, Block.mk 3 0]
-- 31 on, 10 off, repeated: more working days, compliant
#guard Pattern.of (w 31 ++ r 10 ++ w 31) == Pattern.moreWorking
#guard daysOk false (w 31 ++ r 10 ++ w 31)
-- 31 on, 9 off: one rest day short
#guard !daysOk false (w 31 ++ r 9 ++ w 31)
-- 32 consecutive working days
#guard !daysOk false (w 32 ++ r 10)
-- 14 on, 14 off: the 1:1 pattern
#guard Pattern.of (w 14 ++ r 14 ++ w 14 ++ r 14) == Pattern.notMoreWorking
#guard daysOk false (w 14 ++ r 14 ++ w 14 ++ r 14)
-- 1:1 pattern with exchanged days: 16 on, 4 off, 12 on, 24 off; lawful only if balanced
#guard Pattern.of (w 16 ++ r 4 ++ w 12 ++ r 24) == Pattern.notMoreWorking
#guard !daysOk false (w 16 ++ r 4 ++ w 12 ++ r 24)
#guard daysOk true (w 16 ++ r 4 ++ w 12 ++ r 24)
-- but not below the Para. 5(3) minimum (16 days: 4 rest days)
#guard !daysOk true (w 16 ++ r 3 ++ w 12 ++ r 24)

-- Para. 6(2): seasonal rest days
#guard creditedTenths 150 == 300
#guard seasonalRestOk (w 14 ++ r 1 ++ w 15 ++ r 1 ++ w 14)
#guard !seasonalRestOk (w 15 ++ r 1 ++ w 30)
#guard seasonalRestOk (w 29)

-- Para. 3: the 12-month reference period
#guard refDays ⟨2026, 1, 1⟩ == 365
#guard refDays ⟨2027, 3, 1⟩ == 366
#guard annualCap 365 365 0 == 138240
#guard annualCap 365 365 (8 * 480) == 134400
-- 181 days of employment: 1 142 hours and 31 minutes, rounded down to the minute
#guard annualCap 365 181 0 == 68551
#guard annualOk 365 365 0 (2304 * 60)
#guard !annualOk 365 365 0 (2304 * 60 + 1)

-- Para. 4(2): 72 hours over four months
#guard fourMonthDays ⟨2026, 1, 1⟩ == 120
#guard fourMonthDays ⟨2026, 3, 1⟩ == 122
#guard average72Ok (average72 * 120 / 7) 120
#guard !average72Ok (84 * 60 * 120 / 7) 120

-- Para. 10: leave
#guard minimumLeaveDays 5 == 20
#guard leaveOk 20 5 12
#guard leaveOk 10 5 6
#guard !leaveOk 9 5 6
#guard !allowanceInLieu false && allowanceInLieu true

-- Paras. 1 and 2: scope and definitions
def deckhand : Person := ⟨true, true, true, true, false, false⟩
#guard inScope deckhand
#guard !inScope { deckhand with operator := true }
#guard !inScope { deckhand with commercial := false }
#guard inScope { deckhand with commercial := false, socialPartnersConsent := true }
#guard isPassengerVessel true 13 && !isPassengerVessel true 12 && !isPassengerVessel false 200
#guard isNightWorker 180 false && !isNightWorker 179 false && isNightWorker 0 true
#guard isSeason 9 true && !isSeason 10 true && !isSeason 6 false

-- Para. 11: minors
#guard minorRegime 17 == MinorRegime.youngWorkers && minorRegime 18 == MinorRegime.agreementOnly
#guard minorNightWorkAllowed 16 false true true true
#guard !minorNightWorkAllowed 15 false true true true
#guard !minorNightWorkAllowed 17 true true true true

-- Para. 12: records
def log : Record := ⟨"Rhenus 7", "A. Example", "B. Example", ⟨2026, 3, 10⟩, true, [(360, 1200)]⟩
#guard log.complete
#guard !({ log with boatmaster := "" }).complete
#guard endorsementDeadline ⟨2026, 1, 15⟩ == ⟨2026, 2, 28⟩
#guard endorsementDeadline ⟨2028, 1, 31⟩ == ⟨2028, 2, 29⟩
#guard endorsementDeadline ⟨2026, 12, 3⟩ == ⟨2027, 1, 31⟩
#guard keepOnBoardUntil ⟨2026, 1, 1⟩ == ⟨2026, 12, 31⟩
#guard copyKeptUntil ⟨2026, 4, 30⟩ == ⟨2027, 4, 30⟩

-- Para. 14: health
#guard nextAssessment ⟨2026, 5, 4⟩ == ⟨2027, 5, 4⟩
#guard transferToDayWork true true true && !transferToDayWork true true false

-- Arts. 4 and 5
#guard Institutions.OfficialJournal.entryIntoForce published none == ⟨2015, 1, 12⟩
#guard review == ⟨2018, 12, 31⟩
#guard moreFavourableRest 660 dailyRestMin && !moreFavourableRest 540 dailyRestMin

end EuLaw.Social.InlandWaterwaysWorkingTimeTests
