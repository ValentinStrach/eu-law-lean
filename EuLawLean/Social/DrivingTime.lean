/-!
# Regulation (EC) No 561/2006: driving times, breaks and rest periods

Source: consolidated version 02006R0561-20241231, retrieved from CELLAR on 10 December 2026
(<http://publications.europa.eu/resource/celex/02006R0561-20241231>), the latest consolidated
version at that date. Amended by Regulation (EC) No 1073/2009 (M1), Regulation (EU) No 165/2014
(M2), Regulation (EU) 2020/1054 (M3, Mobility Package I, applicable from 20 August 2020) and
Regulation (EU) 2024/1258 (M4, occasional passenger services by bus and coach, applicable from
22 May 2024). Pending, not modelled: proposal COM(2025) 993 (procedure 2025/0422(COD), vehicle
simplification package of 16 December 2025), which would let Member States exempt non-commercial
motor caravans from the Regulation; not adopted at 10 December 2026 as far as could be verified.

Checked figures (Art. 4 definitions and Arts. 6 to 8, 12):
* Art. 6(1): daily driving time at most 9 hours, extendable to at most 10 hours not more than
  twice during the week. Art. 6(2): weekly driving time at most 56 hours. Art. 6(3): at most
  90 hours in any two consecutive weeks. Art. 4(i): a week runs from 00.00 Monday to 24.00
  Sunday. Art. 4(k): daily driving time is the driving between two daily rest periods (or a
  daily and a weekly rest period).
* Art. 7: after a driving period of 4.5 hours, an uninterrupted break of at least 45 minutes,
  unless a rest period is taken; replaceable by at least 15 minutes followed by at least
  30 minutes. Since Regulation 2024/1258, in occasional passenger services, also by two breaks of
  at least 15 minutes each. Art. 4(q): the driving period is the accumulated driving since the
  last rest period or break, continuous or broken.
* Art. 4(g): regular daily rest at least 11 hours, or split into at least 3 hours then at least
  9 hours; reduced daily rest at least 9 hours and less than 11. Art. 8(2): within each 24 hours
  after the end of the previous daily or weekly rest a new daily rest must have been taken; the
  portion inside the 24 hours decides whether it is regular or reduced. Art. 8(4): at most three
  reduced daily rests between two weekly rests. Art. 8(5): multi-manning, at least 9 hours
  within 30 hours.
* Art. 4(h): regular weekly rest at least 45 hours; reduced weekly rest less than 45 hours, at
  least 24 consecutive hours. Art. 8(6): in any two consecutive weeks two regular weekly rests,
  or one regular and one reduced; a weekly rest starts no later than the end of six 24-hour
  periods after the previous one. Third subparagraph (added by 2020/1054): a driver in
  international transport of goods may take two consecutive reduced weekly rests outside the
  Member State of establishment, provided that in any four consecutive weeks there are at least
  four weekly rests, at least two of them regular. Correction to the brief: this derogation is
  limited to the international carriage of goods, and the driver must start both reduced rests
  outside the Member State of the employer's establishment and of his residence.
* Art. 8(6a) (as amended by 2024/1258): in a single occasional passenger service, the weekly
  rest may be postponed for up to 12 consecutive 24-hour periods after a regular weekly rest.
* Art. 8(6b): each reduction is compensated by an equivalent rest en bloc before the end of the
  third week following the week in question; Art. 8(7): attached to another rest of at least
  9 hours.
* Art. 8(8): regular weekly rests, and weekly rests of more than 45 hours taken in compensation,
  are not taken in a vehicle. Art. 8(8a): the undertaking organises the work so that the driver
  can return to the operational centre or to his residence within each period of four
  consecutive weeks, to spend at least one regular weekly rest (or a weekly rest of more than
  45 hours taken in compensation) there.
* Art. 12, second and third subparagraphs (added by 2020/1054): in exceptional circumstances,
  the daily and weekly driving time may be exceeded by up to one hour to reach the operational
  centre or the residence for a weekly rest, or by up to two hours for a regular weekly rest if
  an uninterrupted break of 30 minutes was taken immediately before the additional driving. The
  derogation covers Art. 6(1) and (2) and Art. 8(2), not the fortnightly limit of Art. 6(3) and
  not Art. 7.

## Model

A log is a sequence of intervals (driving, other work, availability, rest), each with a duration
in minutes, starting at minute `start` counted from 00.00 on Monday of week 0. Each rest
interval carries its place (vehicle, other accommodation, home: the residence or the employer's
operational centre) and whether it is taken abroad in the sense of Art. 8(6), third and fourth
subparagraphs. A driving interval may carry the Art. 12 flag: the driver has recorded the reason
for exceeding the limits.

## Assumptions

* The log starts at the end of a regular weekly rest (so the 24-hour and six-day windows run
  from `start`) and is complete: a final rest is as long as recorded.
* A rest of at least 9 hours ends the day for the daily driving time; a rest of at least 24
  hours is a weekly rest. Smaller rests are breaks, and a rest of at least 3 hours inside the
  24-hour window is the first part of a split daily rest.
* An extended day (more than 9 hours) counts in the week in which the day starts; a weekly rest
  counts in the week in which it starts (Art. 8(9) allows either week).
* Art. 12: the additional driving is the flagged driving of a day ending with a weekly rest at
  home; the two-hour variant needs a regular weekly rest and a rest of at least 30 minutes
  immediately before the first flagged interval of the day. The flagged driving is checked
  against the allowance; the unflagged driving against Art. 6(1) and (2). Compensation of the
  extension, and the first subparagraph (safety of persons, vehicle or load), are not modelled.
* Compensation (Art. 8(6b), (7)): a rest of at least 9 hours and less than 24 hours compensates
  with the part exceeding 9 hours, a weekly rest of at least 45 hours with the part exceeding
  45 hours; reductions are assigned in chronological order to the first rest with enough excess
  left, so that one rest can compensate two reductions (Art. 8(6b), second subparagraph). A missing compensation is reported only once its deadline is in the log.
* Art. 8(6) derogation: two consecutive reduced weekly rests are allowed for international
  carriage of goods when both are abroad; the four-week condition is checked as: the next two
  weekly rests in the log are regular. Any other pair of consecutive reduced weekly rests
  infringes the first subparagraph.
* Art. 8(8a) is an obligation of the undertaking, not of the driver: the checker reports four
  consecutive weeks without a regular weekly rest at home as an indication only.

Not modelled: Arts. 3 and 13 to 15 (scope and national exceptions), Art. 8(2a) (25-hour
derogation in occasional passenger services), the conditions (b) to (d) of Art. 8(6a), Art. 9
(ferry and train), the multi-manning break in a moving vehicle, Art. 6(2) second limb (Directive
2002/15/EC working time), and the link with Art. 6(5) records.
-/

namespace EuLaw.Social.DrivingTime

/-! ## Limits, in minutes -/

/-- Art. 6(1): 9 hours. -/
def dailyDrivingLimit : Nat := 540
/-- Art. 6(1): extended day, 10 hours. -/
def extendedDailyDrivingLimit : Nat := 600
/-- Art. 6(1): at most two extended days per week. -/
def maxExtendedDays : Nat := 2
/-- Art. 6(2): 56 hours. -/
def weeklyDrivingLimit : Nat := 3360
/-- Art. 6(3): 90 hours in two consecutive weeks. -/
def fortnightlyDrivingLimit : Nat := 5400
/-- Art. 7: driving period of 4.5 hours. -/
def drivingPeriodLimit : Nat := 270
/-- Art. 7: break of 45 minutes. -/
def fullBreak : Nat := 45
/-- Art. 7: first part of a split break (and each part in occasional passenger services). -/
def firstBreakPart : Nat := 15
/-- Art. 7: second part of a split break. -/
def secondBreakPart : Nat := 30
/-- Art. 4(g): regular daily rest, 11 hours. -/
def regularDailyRest : Nat := 660
/-- Art. 4(g): reduced daily rest, 9 hours; also the second part of a split rest. -/
def reducedDailyRest : Nat := 540
/-- Art. 4(g): first part of a split daily rest, 3 hours. -/
def splitFirstPart : Nat := 180
/-- Art. 8(4): at most three reduced daily rests between two weekly rests. -/
def maxReducedDailyRests : Nat := 3
/-- Art. 4(h): regular weekly rest, 45 hours. -/
def regularWeeklyRest : Nat := 2700
/-- Art. 4(h): reduced weekly rest, at least 24 hours. -/
def reducedWeeklyRest : Nat := 1440
/-- Art. 8(2): 24 hours. -/
def dailyWindow : Nat := 1440
/-- Art. 8(5): 30 hours in multi-manning. -/
def multiManningWindow : Nat := 1800
/-- Art. 8(6): six 24-hour periods. -/
def weeklyRestDeadline : Nat := 8640
/-- Art. 8(6a): twelve 24-hour periods. -/
def twelveDayDeadline : Nat := 17280
/-- Art. 4(i): one week. -/
def weekLength : Nat := 10080
/-- Art. 12: break immediately before the two-hour extension. -/
def art12PriorBreak : Nat := 30

/-! ## Logs -/

/-- Activities recorded by the tachograph. -/
inductive Activity where
  | driving
  | otherWork
  | availability
  | rest
  deriving DecidableEq, Repr

/-- Where a rest is taken. -/
inductive Place where
  | vehicle
  /-- Suitable accommodation other than the vehicle (Art. 8(8)). -/
  | accommodation
  /-- The driver's place of residence or the employer's operational centre (Arts. 8(8a), 12). -/
  | home
  deriving DecidableEq, Repr

/-- One interval of the log. -/
structure Interval where
  activity : Activity
  /-- Minutes. -/
  duration : Nat
  /-- Art. 12, second or third subparagraph, declared for this driving. -/
  art12 : Bool := false
  place : Place := .vehicle
  /-- Rest started outside the Member State of establishment and of residence (Art. 8(6)). -/
  abroad : Bool := false
  deriving DecidableEq, Repr

/-- Driving for `m` minutes. -/
def drive (m : Nat) : Interval := { activity := .driving, duration := m }
/-- Driving for `m` minutes under Art. 12. -/
def driveArt12 (m : Nat) : Interval := { activity := .driving, duration := m, art12 := true }
/-- Other work for `m` minutes. -/
def work (m : Nat) : Interval := { activity := .otherWork, duration := m }
/-- Availability for `m` minutes. -/
def avail (m : Nat) : Interval := { activity := .availability, duration := m }
/-- Rest (or break) for `m` minutes. -/
def rest (m : Nat) (place : Place := .vehicle) (abroad : Bool := false) : Interval :=
  { activity := .rest, duration := m, place, abroad }

/-- The driver's situation. -/
structure Context where
  /-- Occasional passenger service (Arts. 7, 8(6a)). -/
  occasionalPassenger : Bool := false
  /-- International carriage of goods (Art. 8(6), third subparagraph). -/
  internationalGoods : Bool := false
  /-- Multi-manning (Art. 8(5)). -/
  multiManning : Bool := false
  /-- Single occasional passenger service using the 12-day derogation (Art. 8(6a)). -/
  twelveDay : Bool := false
  deriving Repr

/-- A driver's log. -/
structure Log where
  /-- Minute at which the log starts, from 00.00 on Monday of week 0. -/
  start : Nat := 0
  intervals : List Interval

/-- Minutes of driving in an interval. -/
def Interval.driving (i : Interval) : Nat := if i.activity = .driving then i.duration else 0
/-- Driving not covered by Art. 12. -/
def Interval.normalDriving (i : Interval) : Nat :=
  if i.activity = .driving ∧ i.art12 = false then i.duration else 0
/-- Driving declared under Art. 12. -/
def Interval.extraDriving (i : Interval) : Nat :=
  if i.activity = .driving ∧ i.art12 = true then i.duration else 0
/-- A rest of at least `m` minutes. -/
def Interval.restOf (i : Interval) (m : Nat) : Bool := i.activity = .rest ∧ m ≤ i.duration

/-- The shape of an interval: everything but the kind of duty (driving, other work and
    availability are all mapped to other work). Rest checks only depend on the shape. -/
def Interval.shape (i : Interval) : Interval :=
  { i with activity := if i.activity = .rest then .rest else .otherWork }

/-- Each interval with its start minute. -/
def timeline : Nat → List Interval → List (Nat × Interval)
  | _, [] => []
  | t, i :: is => (t, i) :: timeline (t + i.duration) is

/-- Minute at which the intervals end. -/
def endOf : Nat → List Interval → Nat
  | t, [] => t
  | t, i :: is => endOf (t + i.duration) is

/-! ## Infringements -/

/-- An infringement found in the log; times are minutes from the origin. -/
inductive Infringement where
  /-- Art. 6(1): daily driving time (unflagged) above 10 hours, for the day starting at `t`. -/
  | dailyDriving (t minutes : Nat)
  /-- Art. 6(1): more than two days above 9 hours in week `w`. -/
  | extendedDays (w count : Nat)
  /-- Art. 6(2): weekly driving time above 56 hours. -/
  | weeklyDriving (w minutes : Nat)
  /-- Art. 6(3): driving in weeks `w` and `w + 1` above 90 hours. -/
  | fortnightlyDriving (w minutes : Nat)
  /-- Art. 12: driving declared under Art. 12 above the allowance, for the day starting at `t`. -/
  | art12Excess (t minutes allowance : Nat)
  /-- Art. 7: driving interval starting at `t` brings the driving period to `minutes`. -/
  | noBreak (t minutes : Nat)
  /-- Art. 8(2) or (5): no daily rest completed within the window ending at `t`. -/
  | dailyRest (t : Nat)
  /-- Art. 8(4): the reduced daily rest at `t` is the `count`-th since the last weekly rest. -/
  | reducedDailyRests (t count : Nat)
  /-- Art. 8(6) or (6a): no weekly rest started by `t`. -/
  | weeklyRestLate (t : Nat)
  /-- Art. 8(6): the reduced weekly rest at `t` follows another reduced weekly rest. -/
  | consecutiveReduced (t : Nat)
  /-- Art. 8(6), third subparagraph: after two reduced weekly rests ending at `t`, the next two
      weekly rests are not both regular. -/
  | derogationCondition (t : Nat)
  /-- Art. 8(6b): reduced weekly rest at `t` not compensated (missing minutes). -/
  | noCompensation (t deficit : Nat)
  /-- Art. 8(8): weekly rest of at least 45 hours at `t` taken in the vehicle. -/
  | weeklyRestInVehicle (t : Nat)
  /-- Art. 8(8a), undertaking: no regular weekly rest at home in weeks `w` to `w + 3`. -/
  | noReturnHome (w : Nat)
  deriving DecidableEq, Repr

/-! ## Art. 6: driving limits -/

/-- Running state of a day. -/
structure DayAcc where
  start : Nat
  normal : Nat := 0
  extra : Nat := 0
  /-- The previous interval is a rest of at least 30 minutes. -/
  prevBreak : Bool := false
  /-- An Art. 12 interval has been seen in the day. -/
  seenArt12 : Bool := false
  /-- The first Art. 12 interval of the day immediately follows a 30-minute rest. -/
  art12AfterBreak : Bool := false

/-- A day: driving between two daily rests, and the Art. 12 allowance. -/
structure Day where
  start : Nat
  normal : Nat
  extra : Nat
  allowance : Nat
  deriving DecidableEq, Repr

/-- Art. 12: allowance of a day given the rest that ends it. -/
def allowance (a : DayAcc) (r : Interval) : Nat :=
  if r.place = .home ∧ reducedWeeklyRest ≤ r.duration then
    if regularWeeklyRest ≤ r.duration ∧ a.art12AfterBreak = true then 120 else 60
  else 0

/-- Adds a non-ending interval to the day. -/
def DayAcc.step (a : DayAcc) (i : Interval) : DayAcc :=
  { a with
    normal := a.normal + i.normalDriving
    extra := a.extra + i.extraDriving
    prevBreak := i.restOf art12PriorBreak
    seenArt12 := a.seenArt12 || i.art12
    art12AfterBreak := if a.seenArt12 = false ∧ i.art12 = true then a.prevBreak else
      a.art12AfterBreak }

/-- Art. 4(k): splits the log into days at each rest of at least 9 hours. -/
def days : DayAcc → Nat → List Interval → List Day
  | a, _, [] => [⟨a.start, a.normal, a.extra, 0⟩]
  | a, t, i :: is =>
    if i.restOf reducedDailyRest then
      ⟨a.start, a.normal, a.extra, allowance a i⟩ ::
        days { start := t + i.duration } (t + i.duration) is
    else days (a.step i) (t + i.duration) is

/-- Driving (selected by `f`) of an interval starting at `t`, within `[lo, hi)`. -/
def drivingIn (f : Interval → Nat) (lo hi : Nat) (s : Nat × Interval) : Nat :=
  if f s.2 = 0 then 0 else min (s.1 + s.2.duration) hi - max s.1 lo

/-- Driving (selected by `f`) in week `w`. -/
def weekDriving (f : Interval → Nat) (tl : List (Nat × Interval)) (w : Nat) : Nat :=
  (tl.map (drivingIn f (w * weekLength) ((w + 1) * weekLength))).sum

/-- The weeks covered by the log. -/
def weeks (start finish : Nat) : List Nat :=
  List.range' (start / weekLength) (finish / weekLength - start / weekLength + 1)

/-- Art. 6(1): the days above 9 hours in week `w`. -/
def extendedCount (ds : List Day) (w : Nat) : Nat :=
  (ds.filter (fun d => d.start / weekLength = w ∧ dailyDrivingLimit < d.normal)).length

/-- Day-level infringements: Art. 6(1) daily limit and Art. 12 allowance. -/
def dayInfringement (d : Day) : List Infringement :=
  (if extendedDailyDrivingLimit < d.normal then [.dailyDriving d.start d.normal] else []) ++
  (if d.allowance < d.extra then [.art12Excess d.start d.extra d.allowance] else [])

/-- Week-level infringements: Art. 6(1) extended days, Art. 6(2), Art. 6(3). -/
def weekInfringement (ds : List Day) (tl : List (Nat × Interval)) (w : Nat) :
    List Infringement :=
  (if maxExtendedDays < extendedCount ds w then [.extendedDays w (extendedCount ds w)] else []) ++
  (if weeklyDrivingLimit < weekDriving Interval.normalDriving tl w then
    [.weeklyDriving w (weekDriving Interval.normalDriving tl w)] else []) ++
  (if fortnightlyDrivingLimit < weekDriving Interval.driving tl w +
      weekDriving Interval.driving tl (w + 1) then
    [.fortnightlyDriving w (weekDriving Interval.driving tl w +
      weekDriving Interval.driving tl (w + 1))] else [])

/-- Art. 6 and Art. 12: driving limit infringements. -/
def drivingInfringements (log : Log) : List Infringement :=
  let ds := days { start := log.start } log.start log.intervals
  let tl := timeline log.start log.intervals
  ds.flatMap dayInfringement ++
    (weeks log.start (endOf log.start log.intervals)).flatMap (weekInfringement ds tl)

/-! ## Art. 7: breaks -/

/-- Driving period so far, and whether the first part of a split break has been taken. -/
structure BreakState where
  acc : Nat := 0
  half : Bool := false

/-- Art. 7: effect of one interval on the driving period. -/
def breakStep (occ : Bool) (s : BreakState) (i : Interval) : BreakState :=
  if i.activity = .driving then { s with acc := s.acc + i.duration }
  else if i.activity = .rest then
    if fullBreak ≤ i.duration then {}
    else if s.half = true ∧ (secondBreakPart ≤ i.duration ∨
      (occ = true ∧ firstBreakPart ≤ i.duration)) then {}
    else if firstBreakPart ≤ i.duration then { s with half := true }
    else s
  else s

/-- Art. 7: driving intervals that bring the driving period above 4.5 hours. -/
def breakGo (occ : Bool) : BreakState → Nat → List Interval → List Infringement
  | _, _, [] => []
  | s, t, i :: is =>
    let s' := breakStep occ s i
    if i.activity = .driving ∧ drivingPeriodLimit < s'.acc then
      .noBreak t s'.acc :: breakGo occ s' (t + i.duration) is
    else breakGo occ s' (t + i.duration) is

/-- Art. 7 infringements. -/
def breakInfringements (ctx : Context) (log : Log) : List Infringement :=
  breakGo ctx.occasionalPassenger {} log.start log.intervals

/-! ## Art. 8: rest periods (functions of the shape only) -/

/-- Art. 8(2) or (5): the window for a daily rest. -/
def Context.window (ctx : Context) : Nat :=
  if ctx.multiManning then multiManningWindow else dailyWindow

/-- State of the daily rest check. -/
structure RestState where
  /-- End of the previous daily or weekly rest. -/
  windowStart : Nat
  /-- A rest of at least 3 hours has been taken in the window (split daily rest). -/
  splitFirst : Bool := false
  /-- Reduced daily rests since the last weekly rest. -/
  reduced : Nat := 0

/-- Arts. 8(2), (4), (5): daily rests. -/
def dailyRestGo (ctx : Context) (finish : Nat) :
    RestState → List (Nat × Interval) → List Infringement
  | s, [] =>
    if s.windowStart + ctx.window < finish then [.dailyRest (s.windowStart + ctx.window)] else []
  | s, (t, i) :: rest =>
    let w := s.windowStart + ctx.window
    if i.restOf reducedDailyRest then
      let portion := if t < w then min (t + i.duration) w - t else 0
      let isReduced := ctx.multiManning = false ∧ reducedDailyRest ≤ portion ∧
        portion < regularDailyRest ∧ s.splitFirst = false
      let weekly := reducedWeeklyRest ≤ i.duration
      let count := if weekly then 0 else if isReduced then s.reduced + 1 else s.reduced
      (if portion < reducedDailyRest then [.dailyRest w] else []) ++
      (if ¬weekly ∧ isReduced ∧ maxReducedDailyRests < s.reduced + 1 then
        [.reducedDailyRests t (s.reduced + 1)] else []) ++
      dailyRestGo ctx finish { windowStart := t + i.duration, reduced := count } rest
    else
      dailyRestGo ctx finish
        { s with splitFirst := s.splitFirst || (i.restOf splitFirstPart && decide (t + i.duration ≤ w)) }
        rest

/-- The weekly rests (rests of at least 24 hours). -/
def weeklyRests (tl : List (Nat × Interval)) : List (Nat × Interval) :=
  tl.filter (fun s => s.2.restOf reducedWeeklyRest)

/-- Art. 8(6) second subparagraph, Art. 8(6a): each weekly rest starts in time. -/
def weeklyLateGo (deadline finish : Nat) : Nat → List (Nat × Interval) → List Infringement
  | prev, [] => if prev + deadline < finish then [.weeklyRestLate (prev + deadline)] else []
  | prev, (t, i) :: rest =>
    (if prev + deadline < t then [.weeklyRestLate (prev + deadline)] else []) ++
      weeklyLateGo deadline finish (t + i.duration) rest

/-- A reduced weekly rest. -/
def isReducedWeekly (s : Nat × Interval) : Bool := s.2.duration < regularWeeklyRest

/-- Art. 8(6) first and third subparagraphs, on the sequence of weekly rests. `prev` is the
    previous weekly rest if it is reduced and not part of a derogation pair; `need` counts the
    weekly rests that must still be regular after a derogation pair ending at `tEnd`. -/
def patternGo (intl : Bool) :
    Option (Nat × Interval) → Nat → Nat → List (Nat × Interval) → List Infringement
  | _, _, _, [] => []
  | prev, need, tEnd, a :: rest =>
    if 0 < need then
      (if isReducedWeekly a then [.derogationCondition tEnd] else []) ++
        patternGo intl none (need - 1) tEnd rest
    else if isReducedWeekly a then
      match prev with
      | some p =>
        if intl ∧ p.2.abroad ∧ a.2.abroad then patternGo intl none 2 (a.1 + a.2.duration) rest
        else .consecutiveReduced a.1 :: patternGo intl (some a) 0 tEnd rest
      | none => patternGo intl (some a) 0 tEnd rest
    else patternGo intl none 0 tEnd rest

/-- Art. 8(6b), (7): the part of a rest that can serve as compensation. -/
def compensationExcess (d : Nat) : Nat :=
  if regularWeeklyRest ≤ d then d - regularWeeklyRest
  else if d < reducedWeeklyRest ∧ reducedDailyRest ≤ d then d - reducedDailyRest
  else 0

/-- Art. 8(6b): first-fit compensation of each reduced weekly rest. Candidates are
    `(start, end, excess still available)`; a rest may compensate several reductions
    (Art. 8(6b), second subparagraph). -/
def compensationGo (finish : Nat) :
    List (Nat × Nat × Nat) → List (Nat × Interval) → List Infringement
  | _, [] => []
  | cands, (t, i) :: rest =>
    if regularWeeklyRest ≤ i.duration then compensationGo finish cands rest
    else
      let deficit := regularWeeklyRest - i.duration
      let deadline := (t / weekLength + 4) * weekLength
      match cands.find? (fun c => decide (t + i.duration ≤ c.1) && decide (c.2.1 ≤ deadline) &&
          decide (deficit ≤ c.2.2)) with
      | some c => compensationGo finish
          (cands.map (fun x => if x.1 = c.1 then (x.1, x.2.1, x.2.2 - deficit) else x)) rest
      | none => (if deadline ≤ finish then [.noCompensation t deficit] else []) ++
          compensationGo finish cands rest

/-- Art. 8(8): rests of at least 45 hours in the vehicle. -/
def inVehicle (tl : List (Nat × Interval)) : List Infringement :=
  (tl.filter (fun s => s.2.restOf regularWeeklyRest && s.2.place == .vehicle)).map
    (fun s => .weeklyRestInVehicle s.1)

/-- Art. 8(8a): each full four-week period has a regular weekly rest at home. -/
def returnHome (start finish : Nat) (tl : List (Nat × Interval)) : List Infringement :=
  ((weeks start finish).filter (fun w => (w + 4) * weekLength ≤ finish &&
    !tl.any (fun s => s.2.restOf regularWeeklyRest && s.2.place == .home &&
      decide (w * weekLength ≤ s.1) && decide (s.1 < (w + 4) * weekLength)))).map .noReturnHome

/-- Art. 8 infringements, computed on a shape timeline. -/
def restCore (ctx : Context) (start : Nat) (tl : List (Nat × Interval)) : List Infringement :=
  let finish := tl.foldl (fun _ s => s.1 + s.2.duration) start
  let wr := weeklyRests tl
  let deadline := if ctx.occasionalPassenger ∧ ctx.twelveDay then twelveDayDeadline
    else weeklyRestDeadline
  dailyRestGo ctx finish { windowStart := start } tl ++
  weeklyLateGo deadline finish start wr ++
  patternGo ctx.internationalGoods none 0 0 wr ++
  compensationGo finish ((tl.filter (fun s => s.2.restOf reducedDailyRest)).map
    (fun s => (s.1, s.1 + s.2.duration, compensationExcess s.2.duration))) wr ++
  inVehicle tl ++
  returnHome start finish tl

/-- Art. 8 infringements of a log. -/
def restInfringements (ctx : Context) (log : Log) : List Infringement :=
  restCore ctx log.start ((timeline log.start log.intervals).map (fun s => (s.1, s.2.shape)))

/-! ## The checker -/

/-- All infringements found in the log. -/
def infringements (ctx : Context) (log : Log) : List Infringement :=
  drivingInfringements log ++ breakInfringements ctx log ++ restInfringements ctx log

/-- The log complies with Arts. 6 to 8 and 12. -/
def compliant (ctx : Context) (log : Log) : Bool := (infringements ctx log).isEmpty

/-! ## Theorems: Art. 7 on simple forms -/

/-- Driving minutes of a list of intervals. -/
def totalDriving (l : List Interval) : Nat := (l.map Interval.driving).sum

theorem breakStep_acc_le (occ : Bool) (s : BreakState) (i : Interval) :
    (breakStep occ s i).acc ≤ s.acc + i.driving := by
  unfold breakStep Interval.driving
  by_cases hd : i.activity = .driving
  · simp [hd]
  · simp only [hd, ite_false]
    split
    · split
      · simp
      · split
        · simp
        · split <;> simp
    · simp

theorem breakStep_full (occ : Bool) (s : BreakState) (i : Interval) (hr : i.activity = .rest)
    (hd : fullBreak ≤ i.duration) : breakStep occ s i = {} := by
  simp [breakStep, hr, hd]

/-- A segment with at most 4.5 hours of driving followed by a 45-minute rest raises no Art. 7
    infringement and resets the driving period. -/
theorem breakGo_segment (occ : Bool) (seg more : List Interval) (r : Interval)
    (hr : r.activity = .rest) (hd : fullBreak ≤ r.duration) :
    ∀ (s : BreakState) (t : Nat), s.acc + totalDriving seg ≤ drivingPeriodLimit →
      ∃ t', breakGo occ s t (seg ++ r :: more) = breakGo occ {} t' more := by
  induction seg with
  | nil =>
    intro s t _
    refine ⟨t + r.duration, ?_⟩
    simp [breakGo, breakStep_full occ s r hr hd, hr]
  | cons i seg ih =>
    intro s t h
    have hle := breakStep_acc_le occ s i
    have hsum : totalDriving (i :: seg) = i.driving + totalDriving seg := by
      simp [totalDriving]
    obtain ⟨t', ht'⟩ := ih (breakStep occ s i) (t + i.duration) (by omega)
    refine ⟨t', ?_⟩
    have hno : ¬(i.activity = .driving ∧ drivingPeriodLimit < (breakStep occ s i).acc) := by
      intro ⟨_, hlt⟩
      have : 0 ≤ totalDriving seg := Nat.zero_le _
      omega
    simp only [List.cons_append, breakGo, hno, ite_false]
    exact ht'

/-- Art. 7, soundness on simple forms: a log made of segments, each with at most 4.5 hours of
    driving and each followed by a rest of at least 45 minutes, has no Art. 7 infringement. -/
theorem art7_simple (ctx : Context) (start : Nat) (segs : List (List Interval))
    (h : ∀ seg ∈ segs, totalDriving seg ≤ drivingPeriodLimit) :
    breakInfringements ctx { start, intervals := segs.flatMap (· ++ [rest fullBreak]) } = [] := by
  unfold breakInfringements
  simp only
  suffices ∀ t, breakGo ctx.occasionalPassenger {} t (segs.flatMap (· ++ [rest fullBreak])) = []
    from this start
  induction segs with
  | nil => intro t; simp [breakGo]
  | cons seg segs ih =>
    intro t
    have hseg := h seg (by simp)
    obtain ⟨t', ht'⟩ := breakGo_segment ctx.occasionalPassenger seg
      (segs.flatMap (· ++ [rest fullBreak])) (rest fullBreak) rfl (Nat.le_refl _) {} t
      (by simpa using hseg)
    simp only [List.flatMap_cons, List.append_assoc, List.singleton_append]
    rw [ht']
    exact ih (fun s hs => h s (by simp [hs])) t'

/-- Art. 7, the other direction on the simplest form: driving more than 4.5 hours without any
    break is an infringement. -/
theorem art7_continuous (ctx : Context) (start m : Nat) (h : drivingPeriodLimit < m) :
    breakInfringements ctx { start, intervals := [drive m] } = [.noBreak start m] := by
  simp [breakInfringements, breakGo, breakStep, drive, h]

/-! ## Theorems: monotonicity -/

/-- Pointwise relation between two lists. -/
inductive Forall2 {α β : Type} (R : α → β → Prop) : List α → List β → Prop
  | nil : Forall2 R [] []
  | cons {a b l₁ l₂} : R a b → Forall2 R l₁ l₂ → Forall2 R (a :: l₁) (b :: l₂)

/-- `i'` is `i`, or `i` is driving and `i'` is the same interval recorded as other work. -/
def Weaker (i' i : Interval) : Prop :=
  i' = i ∨ (i.activity = .driving ∧ i' = { i with activity := .otherWork })

theorem Weaker.duration {i' i : Interval} (h : Weaker i' i) : i'.duration = i.duration := by
  rcases h with h | ⟨_, h⟩ <;> subst h <;> rfl

theorem Weaker.shape {i' i : Interval} (h : Weaker i' i) : i'.shape = i.shape := by
  rcases h with h | ⟨hd, h⟩
  · subst h; rfl
  · subst h; simp [Interval.shape, hd]

theorem Weaker.restOf {i' i : Interval} (h : Weaker i' i) (m : Nat) :
    i'.restOf m = i.restOf m := by
  rcases h with h | ⟨hd, h⟩
  · subst h; rfl
  · subst h; simp [Interval.restOf, hd]

theorem Weaker.art12 {i' i : Interval} (h : Weaker i' i) : i'.art12 = i.art12 := by
  rcases h with h | ⟨_, h⟩ <;> subst h <;> rfl

theorem Weaker.place {i' i : Interval} (h : Weaker i' i) : i'.place = i.place := by
  rcases h with h | ⟨_, h⟩ <;> subst h <;> rfl

theorem Weaker.normal {i' i : Interval} (h : Weaker i' i) :
    i'.normalDriving ≤ i.normalDriving := by
  rcases h with h | ⟨_, h⟩
  · subst h; exact Nat.le_refl _
  · subst h; simp [Interval.normalDriving]

theorem Weaker.extra {i' i : Interval} (h : Weaker i' i) :
    i'.extraDriving ≤ i.extraDriving := by
  rcases h with h | ⟨_, h⟩
  · subst h; exact Nat.le_refl _
  · subst h; simp [Interval.extraDriving]

theorem Weaker.driving {i' i : Interval} (h : Weaker i' i) : i'.driving ≤ i.driving := by
  rcases h with h | ⟨_, h⟩
  · subst h; exact Nat.le_refl _
  · subst h; simp [Interval.driving]

/-- Recording driving as other work leaves the shape of the log unchanged. -/
theorem shape_timeline_eq {l' l : List Interval} (h : Forall2 Weaker l' l) (t : Nat) :
    (timeline t l').map (fun s => (s.1, s.2.shape)) =
      (timeline t l).map (fun s => (s.1, s.2.shape)) := by
  induction h generalizing t with
  | nil => rfl
  | cons hw _ ih =>
    simp only [timeline, List.map_cons, hw.shape, hw.duration, ih]

theorem endOf_eq {l' l : List Interval} (h : Forall2 Weaker l' l) (t : Nat) :
    endOf t l' = endOf t l := by
  induction h generalizing t with
  | nil => rfl
  | cons hw _ ih => simp only [endOf, hw.duration, ih]

/-- Days compared: less driving, same start and allowance. -/
def DayLe (d' d : Day) : Prop :=
  d'.start = d.start ∧ d'.normal ≤ d.normal ∧ d'.extra ≤ d.extra ∧ d'.allowance = d.allowance

/-- Day accumulators compared. -/
def AccLe (a' a : DayAcc) : Prop :=
  a'.start = a.start ∧ a'.normal ≤ a.normal ∧ a'.extra ≤ a.extra ∧
  a'.prevBreak = a.prevBreak ∧ a'.seenArt12 = a.seenArt12 ∧ a'.art12AfterBreak = a.art12AfterBreak

theorem days_le {l' l : List Interval} (h : Forall2 Weaker l' l) :
    ∀ (a' a : DayAcc) (t : Nat), AccLe a' a → Forall2 DayLe (days a' t l') (days a t l) := by
  induction h with
  | nil =>
    intro a' a t ha
    obtain ⟨h1, h2, h3, -⟩ := ha
    exact .cons ⟨h1, h2, h3, rfl⟩ .nil
  | @cons i' i l₁ l₂ hw _ ih =>
    intro a' a t ha
    obtain ⟨h1, h2, h3, h4, h5, h6⟩ := ha
    simp only [days, hw.restOf, hw.duration]
    split
    · refine .cons ⟨h1, h2, h3, ?_⟩ (ih _ _ _ ⟨rfl, Nat.le_refl _, Nat.le_refl _, rfl, rfl, rfl⟩)
      simp [allowance, hw.place, hw.duration, h6]
    · apply ih
      refine ⟨h1, ?_, ?_, ?_, ?_, ?_⟩
      · simp only [DayAcc.step]; have := hw.normal; omega
      · simp only [DayAcc.step]; have := hw.extra; omega
      · simp [DayAcc.step, hw.restOf]
      · simp [DayAcc.step, h5, hw.art12]
      · simp [DayAcc.step, h5, h6, h4, hw.art12]

theorem timeline_le {l' l : List Interval} (h : Forall2 Weaker l' l) (t : Nat) :
    Forall2 (fun s' s => s'.1 = s.1 ∧ Weaker s'.2 s.2) (timeline t l') (timeline t l) := by
  induction h generalizing t with
  | nil => exact .nil
  | cons hw _ ih =>
    simp only [timeline, hw.duration]
    exact .cons ⟨rfl, hw⟩ (ih _)

theorem drivingIn_le (f : Interval → Nat) (hf : ∀ i' i, Weaker i' i → f i' ≤ f i)
    (hd : ∀ i' i, Weaker i' i → i'.duration = i.duration) (lo hi : Nat)
    {s' s : Nat × Interval} (h : s'.1 = s.1 ∧ Weaker s'.2 s.2) :
    drivingIn f lo hi s' ≤ drivingIn f lo hi s := by
  obtain ⟨h1, h2⟩ := h
  have := hf _ _ h2
  have hdur := hd _ _ h2
  unfold drivingIn
  rw [h1, hdur]
  split <;> split <;> omega

theorem sum_map_le {α β : Type} {R : α → β → Prop} (f : α → Nat) (g : β → Nat)
    (hfg : ∀ a b, R a b → f a ≤ g b) {l' : List α} {l : List β} (h : Forall2 R l' l) :
    (l'.map f).sum ≤ (l.map g).sum := by
  induction h with
  | nil => simp
  | cons hab _ ih => simp only [List.map_cons, List.sum_cons]; have := hfg _ _ hab; omega

theorem weekDriving_le (f : Interval → Nat) (hf : ∀ i' i, Weaker i' i → f i' ≤ f i)
    {l' l : List Interval} (h : Forall2 Weaker l' l) (t w : Nat) :
    weekDriving f (timeline t l') w ≤ weekDriving f (timeline t l) w :=
  sum_map_le _ _ (fun _ _ hs => drivingIn_le f hf (fun _ _ h => h.duration) _ _ hs)
    (timeline_le h t)

theorem length_filter_le {α β : Type} {R : α → β → Prop} (p : α → Bool) (q : β → Bool)
    (hpq : ∀ a b, R a b → p a = true → q b = true) {l' : List α} {l : List β}
    (h : Forall2 R l' l) : (l'.filter p).length ≤ (l.filter q).length := by
  induction h with
  | nil => simp
  | @cons a b _ _ hab _ ih =>
    have := hpq a b hab
    cases hp : p a <;> cases hq : q b <;> simp [hp, hq] at this ⊢ <;> omega

theorem extendedCount_le {ds' ds : List Day} (h : Forall2 DayLe ds' ds) (w : Nat) :
    extendedCount ds' w ≤ extendedCount ds w := by
  unfold extendedCount
  refine length_filter_le _ _ ?_ h
  rintro d' d ⟨h1, h2, -, -⟩
  simp only [decide_eq_true_eq, h1]
  intro ⟨hw, hn⟩
  exact ⟨hw, by omega⟩

theorem flatMap_nil_of_forall2 {α β γ : Type} {R : α → β → Prop} (f : α → List γ)
    (g : β → List γ) (hfg : ∀ a b, R a b → g b = [] → f a = []) {l' : List α} {l : List β}
    (h : Forall2 R l' l) : l.flatMap g = [] → l'.flatMap f = [] := by
  induction h with
  | nil => simp
  | cons hab _ ih =>
    simp only [List.flatMap_cons, List.append_eq_nil_iff]
    exact fun ⟨h1, h2⟩ => ⟨hfg _ _ hab h1, ih h2⟩

theorem flatMap_nil_mono {α γ : Type} (f g : α → List γ) (hfg : ∀ a, g a = [] → f a = [])
    (l : List α) : l.flatMap g = [] → l.flatMap f = [] := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.flatMap_cons, List.append_eq_nil_iff]
    exact fun ⟨h1, h2⟩ => ⟨hfg _ h1, ih h2⟩

/-- Art. 6 and Art. 12: recording some driving as other work never creates a driving-limit
    infringement. -/
theorem drivingInfringements_mono (log log' : Log) (hs : log'.start = log.start)
    (h : Forall2 Weaker log'.intervals log.intervals) :
    drivingInfringements log = [] → drivingInfringements log' = [] := by
  unfold drivingInfringements
  simp only [List.append_eq_nil_iff, hs, endOf_eq h]
  have hd := days_le h { start := log.start } { start := log.start } log.start
    ⟨rfl, Nat.le_refl _, Nat.le_refl _, rfl, rfl, rfl⟩
  intro ⟨h1, h2⟩
  refine ⟨flatMap_nil_of_forall2 _ _ ?_ hd h1, flatMap_nil_mono _ _ ?_ _ h2⟩
  · intro d' d ⟨_, hn, he, ha⟩
    simp only [dayInfringement, List.append_eq_nil_iff]
    intro ⟨e1, e2⟩
    constructor
    · split at e1
      · simp at e1
      · simp only [ite_eq_right_iff]; intro; omega
    · split at e2
      · simp at e2
      · simp only [ite_eq_right_iff]; intro; omega
  · intro w
    have c := extendedCount_le hd w
    have wk := weekDriving_le _ (fun _ _ hw => hw.normal) h log.start w
    have f1 := weekDriving_le _ (fun _ _ hw => hw.driving) h log.start w
    have f2 := weekDriving_le _ (fun _ _ hw => hw.driving) h log.start (w + 1)
    simp only [weekInfringement, List.append_eq_nil_iff]
    intro ⟨⟨e1, e2⟩, e3⟩
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · split at e1
      · simp at e1
      · simp only [ite_eq_right_iff]; intro; omega
    · split at e2
      · simp at e2
      · simp only [ite_eq_right_iff]; intro; omega
    · split at e3
      · simp at e3
      · simp only [ite_eq_right_iff]; intro; omega

/-- Break states compared: shorter driving period, same split-break progress. -/
def BreakLe (s' s : BreakState) : Prop := s'.acc ≤ s.acc ∧ s'.half = s.half

theorem breakStep_le (occ : Bool) {s' s : BreakState} (hs : BreakLe s' s) {i' i : Interval}
    (hw : Weaker i' i) : BreakLe (breakStep occ s' i') (breakStep occ s i) := by
  obtain ⟨h1, h2⟩ := hs
  rcases hw with h | ⟨hd, h⟩
  · subst h
    unfold breakStep
    by_cases hd : i'.activity = .driving
    · simp only [hd, ite_true]; exact ⟨by simp; omega, h2⟩
    · simp only [hd, ite_false, h2]
      split
      · split
        · exact ⟨Nat.le_refl _, rfl⟩
        · split
          · exact ⟨Nat.le_refl _, rfl⟩
          · split
            · exact ⟨h1, rfl⟩
            · exact ⟨h1, h2⟩
      · exact ⟨h1, h2⟩
  · subst h
    simp only [breakStep, hd, ite_true]
    simp only [reduceCtorEq, ite_false]
    exact ⟨by simp; omega, h2⟩

theorem breakGo_mono (occ : Bool) {l' l : List Interval} (h : Forall2 Weaker l' l) :
    ∀ (s' s : BreakState) (t : Nat), BreakLe s' s → breakGo occ s t l = [] →
      breakGo occ s' t l' = [] := by
  induction h with
  | nil => intros; simp [breakGo]
  | @cons i' i _ _ hw _ ih =>
    intro s' s t hs hg
    have hle := breakStep_le occ hs hw
    simp only [breakGo, hw.duration] at hg ⊢
    split at hg
    · simp at hg
    · rename_i hno
      have hno' : ¬(i'.activity = .driving ∧ drivingPeriodLimit < (breakStep occ s' i').acc) := by
        rcases hw with e | ⟨hd, e⟩
        · subst e
          intro ⟨ha, hlt⟩
          exact hno ⟨ha, by have := hle.1; omega⟩
        · subst e; simp
      simp only [hno', ite_false]
      exact ih _ _ _ hle hg

/-- Monotonicity: recording some driving as other work (same timeline) never creates an
    infringement of Arts. 6 to 8 or 12. Rest checks only depend on the shape, which is unchanged;
    driving limits and Art. 7 only get easier. -/
theorem compliant_mono (ctx : Context) (log log' : Log) (hs : log'.start = log.start)
    (h : Forall2 Weaker log'.intervals log.intervals) :
    compliant ctx log = true → compliant ctx log' = true := by
  unfold compliant infringements
  simp only [List.isEmpty_iff, List.append_eq_nil_iff]
  intro ⟨⟨h1, h2⟩, h3⟩
  refine ⟨⟨drivingInfringements_mono log log' hs h h1, ?_⟩, ?_⟩
  · unfold breakInfringements at *
    rw [hs]
    exact breakGo_mono _ h {} {} _ ⟨Nat.le_refl _, rfl⟩ h2
  · unfold restInfringements at *
    rw [hs, shape_timeline_eq h]
    exact h3

/-- Recording the driving intervals selected by `mask` as other work. -/
def recordAsWork : List Bool → List Interval → List Interval
  | b :: bs, i :: is =>
    (if b ∧ i.activity = .driving then { i with activity := .otherWork } else i) ::
      recordAsWork bs is
  | _, is => is

theorem recordAsWork_weaker : ∀ (mask : List Bool) (l : List Interval),
    Forall2 Weaker (recordAsWork mask l) l
  | b :: bs, i :: is => by
    refine .cons ?_ (recordAsWork_weaker bs is)
    by_cases hc : b = true ∧ i.activity = .driving
    · simp only [hc, and_self, ite_true]; exact .inr ⟨hc.2, rfl⟩
    · simp only [hc, ite_false]; exact .inl rfl
  | [], l => by
    simp only [recordAsWork]
    induction l with
    | nil => exact .nil
    | cons i is ih => exact .cons (.inl rfl) ih
  | _ :: _, [] => .nil

/-- Removing driving (any selection of driving intervals recorded as other work instead)
    preserves compliance. -/
theorem compliant_recordAsWork (ctx : Context) (log : Log) (mask : List Bool) :
    compliant ctx log = true →
      compliant ctx { log with intervals := recordAsWork mask log.intervals } = true :=
  compliant_mono ctx log _ rfl (recordAsWork_weaker mask log.intervals)

/-! ## Facts about the limits -/

/-- Art. 6: two extended days and four normal days stay within the weekly limit
    (2 × 10 + 4 × 9 = 56 hours), and two maximal weeks exceed the fortnightly limit. -/
theorem limits_consistent :
    2 * extendedDailyDrivingLimit + 4 * dailyDrivingLimit = weeklyDrivingLimit ∧
    fortnightlyDrivingLimit < 2 * weeklyDrivingLimit := by decide

/-- Art. 7: the split break adds up to the full break. -/
theorem split_break : firstBreakPart + secondBreakPart = fullBreak := by decide

/-- Art. 4(g): the split daily rest totals 12 hours, more than a regular daily rest. -/
theorem split_rest : regularDailyRest < splitFirstPart + reducedDailyRest := by decide

end EuLaw.Social.DrivingTime
