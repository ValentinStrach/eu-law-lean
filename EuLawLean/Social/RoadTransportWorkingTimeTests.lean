import EuLawLean.Social.RoadTransportWorkingTime

/-!
# Tests: Directive 2002/15/EC, working time in mobile road transport

Realistic working weeks of lorry drivers checked at build time. Times are minutes from 00.00 on
Monday of week 0 (Art. 3(g)). Night time is 00.00 to 04.00 unless stated otherwise.
-/

namespace EuLaw.Social.RoadTransportWorkingTimeTests

open EuLaw.Social.RoadTransportWorkingTime
open EuLaw.Time (Date)

/-! ## Art. 2 and Art. 3(e): scope -/

/-- A genuine owner-driver with a Community licence and several customers. -/
def ownerDriver : SelfEmployedCriteria := ⟨true, true, true, true, true, true⟩
/-- A "self-employed" driver who works for one customer only, which sets his hours. -/
def bogusDriver : SelfEmployedCriteria := ⟨true, true, true, false, true, false⟩

def situation (p : Person) (d : Date) : Situation := ⟨p, true, true, d⟩

-- Art. 2(1): self-employed drivers are covered from 23 March 2009, not before.
#guard !inScope (situation (.driver ownerDriver) ⟨2009, 3, 22⟩)
#guard inScope (situation (.driver ownerDriver) ⟨2009, 3, 23⟩)
#guard regime (situation (.driver ownerDriver) ⟨2008, 6, 1⟩) == .noWorkingTimeRules
-- Art. 3(e), last subparagraph: the bogus self-employed driver is a mobile worker, in 2008 too.
#guard (Person.driver bogusDriver).status == .mobileWorker
#guard regime (situation (.driver bogusDriver) ⟨2008, 6, 1⟩) == .roadTransport
-- Art. 3(d): apprentices are mobile workers; Art. 6: same rest rules.
#guard regime (situation (.employed (trainee := true)) ⟨2026, 12, 11⟩) == .roadTransport
#guard restRulesApply true
-- Art. 2(2): a mobile worker of an undertaking whose activity Regulation 561/2006 does not cover
-- (Art. 2(1) of that Regulation: for example national carriage of goods in a vehicle of at most
-- 3.5 tonnes) falls under Directive 2003/88, whose Arts. 6 and 7 among Arts. 3 to 8 apply.
#guard regime ⟨.employed, true, false, ⟨2026, 12, 11⟩⟩ == .workingTimeDirective
#guard wtdArticlesForMobileWorkers == [6, 7]

/-! ## Art. 3(a), (b): working time and availability -/

-- Waiting at a loading dock for an unknown time is working time; a ferry crossing announced in
-- advance is a period of availability; so is the co-driver's time beside the driver.
#guard (Task.waiting true false).category false == .workingTime
#guard (Task.waiting false false).category false == .workingTime
#guard (Task.waiting false true).category false == .availability
#guard Task.teamPassenger.category false == .availability
-- Art. 3(a)(2): invoicing is working time for an employee, not for an owner-driver.
#guard Task.generalAdmin.category false == .workingTime
#guard Task.generalAdmin.category true == .excluded

/-! ## A working week -/

/-- A busy day from 06.00: checks, 4.5 hours of driving, 45-minute break, 3 hours of driving,
    one hour of unloading, one hour of driving, paperwork: 10 hours of work, 10.75 hours of
    duty. -/
def busyDay : List Entry := [work 15, drive 270, pause 45, drive 180, load 60, drive 60, work 15]

/-- A lighter day: 8 hours of work with a 45-minute break. -/
def lightDay : List Entry := [work 15, drive 270, pause 45, drive 180, work 15]

/-- Duration of a list of entries. -/
def dur (l : List Entry) : Nat := (l.map (·.duration)).sum

/-- Five days from Monday 06.00, daily rests filling each 24 hours, weekly rest at home until the
    next Monday 06.00. -/
def workWeek (d : List Entry) : List Entry :=
  (List.range 4).flatMap (fun _ => d ++ [pause (day - dur d)]) ++ d ++
    [pause (week - 4 * day - dur d) .home]

#guard dur busyDay == 645 && dur lightDay == 525
#guard dur (workWeek busyDay) == week

/-- One busy week from Monday 06.00. -/
def oneWeek : Log := { start := 360, entries := workWeek busyDay }

-- 50 hours of work in the week: within the 60-hour maximum, every day with its 45-minute break.
#guard (weeklyTotals false oneWeek).take 1 == [3000]
#guard compliant {} oneWeek
-- The same week also complies with Regulation 561/2006 (8.5 hours of driving a day), and its
-- rests with Art. 6.
#guard EuLaw.Social.DrivingTime.compliant {} (toTachograph false oneWeek)
#guard restInfringements {} {} oneWeek == []

/-- `n` weeks, busy and light in turn when `alternate` is set, all busy otherwise. -/
def season (n : Nat) (alternate : Bool) : Log :=
  { start := 360,
    entries := (List.range n).flatMap fun i =>
      workWeek (if alternate && i % 2 == 1 then lightDay else busyDay) }

-- Art. 4(a): 17 weeks of 50 hours break the 48-hour average over four months.
#guard (infringements {} (season 17 false)).any fun
  | .average _ _ => true
  | _ => false
-- Busy and light weeks in turn average 45.2 hours: lawful.
#guard compliant {} (season 17 true)
-- With fixed reference periods the first 17 weeks are checked too.
#guard !compliant { rolling := false } (season 17 false)

/-! ## Art. 4(b): a second employer -/

-- Light weeks of 40 hours plus a Saturday job of 10 hours (600 minutes) at another employer:
-- 50 hours a week, above the average over 17 weeks; the weekly maximum still holds.
def lightSeason : Log :=
  { start := 360, entries := (List.range 17).flatMap fun _ => workWeek lightDay }

#guard compliant {} lightSeason
#guard !compliant { otherEmployers := List.replicate 17 600 } lightSeason
#guard ((infringements { otherEmployers := List.replicate 17 600 } lightSeason).all fun
  | .average _ _ => true
  | _ => false)

/-! ## Art. 5: breaks -/

def checkDay (se : Bool) (l : List Entry) : List Infringement :=
  infringements { selfEmployed := se } { start := 360, entries := l ++ [pause 660] }

-- A 45-minute break split as 15 + 30 minutes (Art. 5(2)).
#guard checkDay false [drive 270, pause 15, drive 60, pause 30, drive 200, load 60] == []
-- Two 10-minute pauses are not breaks: 6.5 hours of consecutive work.
#guard checkDay false [drive 200, pause 10, drive 100, pause 10, drive 90] ==
  [.consecutive 680 390, .breakTotal 360 390 0]
-- Nine hours of work need 30 minutes, 9 hours and 1 minute need 45.
#guard checkDay false [drive 270, pause 30, drive 270] == []
#guard checkDay false [drive 270, pause 30, drive 271] == [.breakTotal 360 541 30]
-- Waiting at the dock for an unknown time (working time) makes the run too long and the day
-- 10.5 hours of work; announced waiting elsewhere (availability) neither counts as work nor as
-- a break.
#guard checkDay false [drive 240, wait true false 90, load 60, pause 30, drive 240] ==
  [.consecutive 690 390, .breakTotal 360 630 30]
#guard checkDay false [drive 240, avail 90, load 60, pause 30, drive 240] == []
-- A ferry crossing of five hours, announced in advance, between two driving periods.
#guard checkDay false [drive 270, pause 45, drive 120, avail 300, drive 150] == []
-- An owner-driver's two hours of invoicing before driving do not count (Art. 3(a)(2)); for an
-- employee they do, and the first block becomes 6.5 hours.
#guard checkDay true [admin 120, drive 270, pause 45, drive 270, pause 15, load 60] == []
#guard checkDay false [admin 120, drive 270, pause 45, drive 270, pause 15, load 60] ==
  [.consecutive 480 390]

/-! ## Art. 7: night work -/

/-- A bakery delivery round from 03.00 (night work until 04.00): 10 hours of work. -/
def bakeryRound : List Entry := [load 30, drive 240, pause 30, drive 240, pause 15, load 60, work 30]

#guard (bakeryRound.map (Entry.working false)).sum == 600
#guard (infringements {} { start := 180, entries := bakeryRound ++ [pause 660] }) == []
-- Half an hour more breaks the ten-hour limit, because the round starts in night time.
#guard (infringements {} { start := 180, entries := bakeryRound ++ [work 30, pause 660] }) ==
  [.nightWork 180 630]
-- The same round from 04.00 involves no night work.
#guard (infringements {} { start := 240, entries := bakeryRound ++ [work 30, pause 660] }) == []
-- With a national night time of 01.00 to 05.00, the 04.00 round is night work again.
#guard (infringements { nightStart := 60, nightEnd := 300 }
    { start := 240, entries := bakeryRound ++ [work 30, pause 660] }) == [.nightWork 240 630]

/-! ## Art. 8 and Art. 10: national parameters -/

-- Six-month reference period: only under an Art. 8(1) derogation; never 12 months.
#guard !(({ refWeeks := 26 } : Params).valid)
#guard ({ refWeeks := 26, art4Derogation := true } : Params).valid
#guard !(({ refWeeks := 52, art4Derogation := true } : Params).valid)
-- Art. 10: a stricter national weekly maximum and night limit are allowed.
#guard ({ weeklyLimit := 3000, nightLimit := 540 } : Params).valid
-- Art. 3(h): night time must last at least four hours and end by 07.00.
#guard !(({ nightStart := 120, nightEnd := 300 } : Params).valid)
#guard !(({ nightStart := 240, nightEnd := 480 } : Params).valid)
#guard infringements { refWeeks := 26 } oneWeek == [.nationalRule]

/-! ## Art. 9: information and records -/

#guard infringements { recorded := false } oneWeek == [.notRecorded]
#guard infringements { informed := false } oneWeek == [.notInformed]
-- Art. 9(a) protects mobile workers; an owner-driver has no one to inform him.
#guard infringements { informed := false, selfEmployed := true } oneWeek == []
-- Records of 2025 are kept until 31 December 2027 inclusive.
#guard !mayDestroy ⟨2025, 12, 31⟩ ⟨2027, 12, 31⟩
#guard mayDestroy ⟨2025, 12, 31⟩ ⟨2028, 1, 1⟩
-- A period ending on 29 February 2024: kept until 28 February 2026.
#guard retainUntil ⟨2024, 2, 29⟩ == ⟨2026, 2, 28⟩
#guard employerRecords .mobileWorker && !employerRecords .selfEmployed

/-! ## Dates -/

#guard transpositionDeadline == entryIntoForce.addMonths 36
#guard selfEmployedFrom == entryIntoForce.addMonths 84
#guard nightWorkAssessment == entryIntoForce.addMonths 60

end EuLaw.Social.RoadTransportWorkingTimeTests
