import EuLawLean.Social.WorkingTime
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# Directive 2005/47/EC on working conditions for cross-border rail crews

Art. 1 implements the CER and ETF Agreement of 27 January 2004. Sources checked on
12 December 2026, OJ L 195, 27.7.2005, pp. 15-20:
* <https://eur-lex.europa.eu/eli/dir/2005/47/oj> (32005L0047, original in force,
  no later consolidated version or amending text found).
* <https://eur-lex.europa.eu/eli/agree_internation/2005/47/oj> (42005A0727(01)).
  Clause numbers below refer to that Agreement. No proposal is applied.
* Commission implementation report COM(2012) 627, sections 3.1-3.5 and 4.2,
  <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:52012DC0627>.

Use one worker's chronological record, in whole minutes on a uniform clock starting at
midnight. Each shift runs between daily rests. Supply all duties, including domestic
legs within the shift. Activity labels reflect national findings on work, disposal
and duties under Clause 2(3). The special rules displace the general rules only for
the aspects they address (recital 9 and Clause 1, last paragraph). We reuse the
timeline and interval arithmetic of WorkingTime without importing its rest thresholds.

Scope, shift limits, rest sequences, weekly and annual entitlements, and record keeping
are separate checks. Inputs include legal classifications, the reference periods and
the contents of national arrangements. No inference about mixed rosters across
jurisdictions, station lists, national transposition in fact or enforcement practice.
-/

namespace EuLaw.Social.RailWorkingTime

open EuLaw.Time EuLaw.Institutions
open WorkingTime (day week timeline overlap)

/-! ## Assignment to a service -/

/-- Art. 1, Clauses 1 and 2(1). Distance is measured beyond the border in metres. -/
inductive Traffic where
  | passenger (localOrRegional : Bool)
  | freight (metres : Nat)
  | other
  deriving DecidableEq, Repr

/-- Art. 1, Clauses 1 and 2(1)-(2). The certificate count is the requirement under
the Directive 2001/14/EC test as referenced, not a count of physical documents held
today (see the single certificate under Directive (EU) 2016/798, Art. 10).
The worker must cross with the train (COM(2012) 627, section 4.2). -/
structure Assignment where
  railwayUndertaking : Bool
  crewMember : Bool
  crossesWithTrain : Bool
  certificatesRequired : Nat
  assignedMinutes : Nat
  traffic : Traffic
  betweenListedBorderStations : Bool := false
  startsAndEndsInSameMemberState : Bool := false
  usesForeignInfrastructureWithoutStopping : Bool := false
  deriving Repr

/-- Art. 1, Clause 1. Optional application is a choice only within the eligible class. -/
inductive Scope where
  | outside | optional | mandatory
  deriving DecidableEq, Repr

/-- Art. 1, Clause 1, second and third paragraphs. Transit requires both conditions. -/
def Assignment.optionalTraffic (a : Assignment) : Bool :=
  a.betweenListedBorderStations ||
    (a.startsAndEndsInSameMemberState && a.usesForeignInfrastructureWithoutStopping) ||
    match a.traffic with
    | .passenger localOrRegional => localOrRegional
    | .freight metres => decide (metres ≤ 15000)
    | .other => false

/-- Art. 1, Clauses 1 and 2(1)-(2). The hour tests assignment per daily shift. -/
def scope (a : Assignment) : Scope :=
  if a.railwayUndertaking && a.crewMember && a.crossesWithTrain &&
      decide (2 ≤ a.certificatesRequired) && decide (60 < a.assignedMinutes) then
    if a.optionalTraffic then .optional else .mandatory
  else .outside

/-- Art. 1, Clause 1. The national choice affects only the optional categories. -/
def applies (a : Assignment) (includeOptional : Bool) : Bool :=
  match scope a with
  | .outside => false
  | .optional => includeOptional
  | .mandatory => true

/-- Art. 1, Clause 2(2). Even opting in cannot bring a one-hour assignment within scope. -/
theorem short_assignment (a : Assignment) (h : a.assignedMinutes ≤ 60) (opt : Bool) :
    applies a opt = false := by
  simp [applies, scope, Nat.not_lt.mpr h]

/-- Art. 1, Clause 1. A choice can change the outcome exactly on optional services. -/
theorem choice_matters (a : Assignment) :
    applies a true ≠ applies a false ↔ scope a = .optional := by
  unfold applies
  cases scope a <;> decide

/-! ## Computing work and driving from one shift -/

/-- Art. 1, Clause 2(3)-(4), (8)-(9). Every block other than a break is work.
A scheduled stop with continuing responsibility counts as driving. Preparation,
shutdown and work after handing over the unit do not. -/
inductive Activity where
  | operate | interruptionInCharge | prepare | shutDown | otherWork | pause
  deriving DecidableEq, Repr

/-- Art. 1, Clause 2(9). Scheduled time with responsibility for the traction unit. -/
def Activity.driving : Activity → Bool
  | .operate | .interruptionInCharge => true
  | _ => false

/-- Art. 1, Clause 2(3)-(4), (9). Consecutive blocks have disjoint durations. -/
structure Block where
  activity : Activity
  minutes : Nat
  deriving Repr

/-- Art. 1, Clause 2(3)-(4). The complement of working time is rest. -/
def Block.working (b : Block) : Nat := if b.activity == .pause then 0 else b.minutes

/-- Art. 1, Clause 2(9). Exclude preparation and shutdown even when they are work. -/
def Block.driving (b : Block) : Nat := if b.activity.driving then b.minutes else 0

/-- Art. 1, Clauses 2(3) and 5. All work during the shift counts towards a break. -/
def workMinutes (bs : List Block) : Nat := (bs.map Block.working).sum

/-- Art. 1, Clauses 2(9) and 7. Only scheduled driving counts towards either cap. -/
def driveMinutes (bs : List Block) : Nat := (bs.map Block.driving).sum

/-- Art. 1, Clause 2(3), (9). Driving is bounded by work however many stops occur. -/
theorem driving_le_work (bs : List Block) : driveMinutes bs ≤ workMinutes bs := by
  induction bs with
  | nil => exact Nat.le_refl _
  | cons b bs ih =>
    rw [driveMinutes, workMinutes, List.map_cons, List.map_cons, List.sum_cons, List.sum_cons]
    apply Nat.add_le_add _ ih
    cases b with
    | mk a m => cases a <;> simp [Block.working, Block.driving, Activity.driving]

/-- Art. 1, Clause 2(5). A national night extends from this many minutes before
midnight until this many minutes after midnight each day. -/
structure Night where
  beforeMidnight : Nat
  afterMidnight : Nat
  deriving Repr

/-- Art. 1, Clause 2(5). At least seven hours including the whole 00:00-05:00 core.
The upper bound prevents overlapping daily copies of the same night. -/
def Night.valid (n : Night) : Bool :=
  decide (300 ≤ n.afterMidnight ∧ 420 ≤ n.beforeMidnight + n.afterMidnight ∧
    n.beforeMidnight + n.afterMidnight ≤ day)

/-- Art. 1, Clause 2(5). Cumulative night minutes before t, including partial days. -/
def Night.elapsed (n : Night) (t : Nat) : Nat :=
  t / day * (n.beforeMidnight + n.afterMidnight) +
    min (t % day) n.afterMidnight + (t % day - (day - n.beforeMidnight))

/-- Art. 1, Clause 2(3), (6). Count all work overlapping the national night,
even when the shift crosses midnight. Breaks advance the clock only. -/
def nightWork (n : Night) : Nat → List Block → Nat
  | _, [] => 0
  | t, b :: bs =>
    (n.elapsed (t + b.working) - n.elapsed t) + nightWork n (t + b.minutes) bs

/-- Art. 1, Clauses 2(6) and 7. Exactly three hours of night work trigger the lower cap. -/
def drivingLimit (nightMinutes : Nat) : Nat := if 180 ≤ nightMinutes then 480 else 540

/-- Art. 1, Clauses 2(6) and 7. For 481 to 540 minutes of driving the classification
of the shift decides compliance, irrespective of how much driving occurred at night. -/
theorem only_by_day (d n : Nat) (lo : 480 < d) (hi : d ≤ 540) :
    d ≤ drivingLimit n ↔ n < 180 := by
  unfold drivingLimit
  split <;> omega

/-- Art. 1, Clause 5(a)-(b). With a second driver, national rules govern the break. -/
inductive Role where
  | loneDriver | pairedDriver | otherCrew
  deriving DecidableEq, Repr

/-- Art. 1, Clause 5(a)-(b). Read "between" inclusively. For other staff the
threshold is strictly exceeded. None means a referral to national law. -/
def breakMinimum (role : Role) (work : Nat) : Option Nat :=
  match role with
  | .loneDriver => some (if 480 < work then 45 else if 360 ≤ work then 30 else 0)
  | .pairedDriver => none
  | .otherCrew => some (if 360 < work then 30 else 0)

/-- Art. 1, Clauses 2, 5 and 7. Breaks must be taken during work. For a lone
driver, effective recovery must be established separately from the duration. -/
structure Shift where
  start : Nat
  role : Role
  blocks : List Block
  effectiveRecuperation : Bool := false
  nationalBreaksMet : Bool := false
  deriving Repr

/-- Art. 1, Clauses 2(3)-(4), 3 and 4. A shift separating daily rests must
begin and end with work. Empty shifts cannot discharge obligations. -/
def Shift.boundedByWork (s : Shift) : Bool :=
  let bs := s.blocks.filter (·.minutes != 0)
  bs.head?.any (·.working != 0) && bs.getLast?.any (·.working != 0)

/-- Art. 1, Clause 5. Only internal pauses count. Merge consecutive breaks
before measuring their length. A delayed train may require
rescheduling. The suggested timing in hours three to six is not a hard threshold. -/
def breakParts (bs : List Block) : List Nat :=
  let periods := (bs.filter (·.minutes != 0)).map fun b =>
    if b.activity == .pause then WorkingTime.rest b.minutes else WorkingTime.work b.minutes
  let rs := WorkingTime.runs (timeline 0 periods)
  let inside := (rs.dropWhile (!·.1)).reverse.dropWhile (!·.1)
  inside.filterMap fun r => if r.1 then none else some r.2.2

/-- Art. 1, Clause 5. Count parts of the break together, subject to effective
recuperation for a lone driver. For other crew require a single 30-minute break. -/
def Shift.breaksOK (s : Shift) : Bool :=
  match breakMinimum s.role (workMinutes s.blocks) with
  | none => s.nationalBreaksMet
  | some 0 => true
  | some m =>
    if s.role == .otherCrew then (breakParts s.blocks).any (m ≤ ·)
    else s.effectiveRecuperation && decide (m ≤ (breakParts s.blocks).sum)

/-- Art. 1, Clauses 2(6), (8)-(9) and 7. A second driver affects breaks only.
Non-drivers may have other duties but cannot be credited with driving. -/
def Shift.drivingOK (s : Shift) (n : Night) : Bool :=
  if s.role == .otherCrew then driveMinutes s.blocks == 0
  else decide (driveMinutes s.blocks ≤ drivingLimit (nightWork n s.start s.blocks))

/-! ## Two-week limit -/

/-- Art. 1, Clauses 2(9) and 7. Use the common timeline with a mask for driving:
a false entry advances the clock without contributing to the driving total. -/
def Shift.drivingIntervals (s : Shift) : List (Nat × Nat) :=
  let mask := s.blocks.map fun b =>
    if b.activity.driving then WorkingTime.work b.minutes else WorkingTime.rest b.minutes
  (timeline s.start mask).filterMap fun (t, p) =>
    if p.kind.isWorkingTime then some (t, p.duration) else none

/-- Art. 1, Clause 7. Only the part of each driving interval within [lo, hi) counts. -/
def drivingIn (lo hi : Nat) (intervals : List (Nat × Nat)) : Nat :=
  (intervals.map fun x => overlap lo hi x.1 x.2).sum

/-- Art. 1, Clause 7, second paragraph. Splitting at a week boundary counts a
straddling interval exactly once, including when it crosses midnight. -/
theorem split_driving (lo mid hi : Nat) (h : lo ≤ mid) (k : mid ≤ hi)
    (xs : List (Nat × Nat)) :
    drivingIn lo hi xs = drivingIn lo mid xs + drivingIn mid hi xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    unfold drivingIn at *
    simp only [List.map_cons, List.sum_cons]
    have cut : overlap lo hi x.1 x.2 =
        overlap lo mid x.1 x.2 + overlap mid hi x.1 x.2 := by
      unfold overlap
      omega
    rw [cut, ih]
    omega

/-- Art. 1, Clause 7, second paragraph. The 80-hour limit concerns two weeks
together. The Agreement imposes no separate 40-hour driving limit per week. -/
def fortnightOK (lo : Nat) (xs : List (Nat × Nat)) : Bool :=
  decide (drivingIn lo (lo + 2 * week) xs ≤ 4800)

/-- Art. 1, Clause 7, second paragraph. Given a first week within the entire budget,
the exact remaining allowance for the second is 80 hours less the first week's driving. -/
theorem second_week_allowance (lo : Nat) (xs : List (Nat × Nat))
    (h : drivingIn lo (lo + week) xs ≤ 4800) :
    fortnightOK lo xs = true ↔
      drivingIn (lo + week) (lo + 2 * week) xs ≤ 4800 - drivingIn lo (lo + week) xs := by
  simp only [fortnightOK, decide_eq_true_eq]
  rw [split_driving lo (lo + week) _ (by omega) (by omega) xs]
  omega

/-- Art. 1, Clause 7, second paragraph. Assume rolling two-week windows. For a finite
record the sum of overlaps is piecewise linear in the window start. Check zero and
each point at which either edge meets an interval endpoint. Outside the supplied
record the contribution is zero. -/
def rollingDrivingOK (shifts : List Shift) : Bool :=
  let xs := shifts.flatMap Shift.drivingIntervals
  let starts := xs.flatMap fun (t, m) => [t, t + m, t - 2 * week, t + m - 2 * week]
  (0 :: starts).all fun lo => fortnightOK lo xs

/-! ## Consecutive daily rests -/

/-- Art. 1, Clauses 2(7), 3 and 4. One uninterrupted rest immediately following
a shift. Away means that rest cannot be taken at the normal place of residence,
understood as the home depot by the signatories (COM(2012) 627, section 3.2).
Significance is a finding about a scheduled reduction. The Agreement sets no
numerical cut-off. A second away rest requires a specific, compensated arrangement
under Clause 4, footnote 1 (COM(2012) 627, section 3.2). -/
structure Rest where
  minutes : Nat
  away : Bool := false
  significant : Bool := false
  negotiatedWithCompensation : Bool := false
  deriving Repr

/-- Art. 1, Clauses 3 and 4. Each 24-hour period starts with the shift.
Longer rests remain available for weekly rest and compensation. -/
structure Turn where
  shift : Shift
  rest : Rest
  deriving Repr

/-- Art. 1, Clauses 3 and 4. Pauses advance the start of the daily rest. -/
def Turn.restStart (t : Turn) : Nat :=
  t.shift.start + (t.shift.blocks.map Block.minutes).sum

/-- Art. 1, Clauses 3 and 4. Minutes of the uninterrupted rest inside the 24 hours. -/
def Turn.credited (t : Turn) : Nat :=
  overlap t.shift.start (t.shift.start + day) t.restStart t.rest.minutes

/-- Art. 1, Clause 3, second paragraph. Reduction is measured against the
12 hours due within the day. An away rest incurs no such debt. -/
def Turn.shortfall (t : Turn) : Nat := if t.rest.away then 0 else 720 - t.credited

/-- Art. 1, Clauses 3 and 4. Initial state for a fresh sequence has no debt or
prior reduction. Preserve this state across reference periods in a longer roster. -/
structure RestState where
  nextStart : Option Nat := none
  reduceFrom : Nat := 0
  owed : Nat := 0
  awayRun : Nat := 0
  barAway : Bool := false
  deriving Repr

/-- Art. 1, Clauses 3 and 4. Require the next shift to follow the recorded rest.
Measure the seven-day interval between starts of reduced rests. Compensation is
added to a full home rest, so its extension may continue beyond the 24-hour window. -/
def Turn.restOK (t : Turn) (s : RestState) : Bool :=
  s.nextStart.all (· == t.shift.start) &&
    if t.rest.away then
      decide (480 ≤ t.credited) && !s.barAway &&
        (s.awayRun == 0 || (s.awayRun == 1 && t.rest.negotiatedWithCompensation))
    else if t.credited < 720 then
      decide (540 ≤ t.credited ∧ s.reduceFrom ≤ t.restStart) && s.owed == 0
    else decide (720 + s.owed ≤ t.rest.minutes)

/-- Art. 1, Clause 3, second and third paragraphs, and Clause 4. Only a home rest
settles debt. A significantly reduced home rest following an away rest rules out
another away rest next. -/
def Turn.advance (t : Turn) (s : RestState) : RestState :=
  { nextStart := some (t.restStart + t.rest.minutes)
    reduceFrom := if t.shortfall > 0 then t.restStart + week else s.reduceFrom
    owed := if t.rest.away then s.owed else t.shortfall
    awayRun := if t.rest.away then s.awayRun + 1 else 0
    barAway := s.awayRun != 0 && t.shortfall != 0 && t.rest.significant }

/-- Art. 1, Clauses 3 and 4. A closed record must discharge the return home
and compensation duties. An unfinished sequence can be extended using advance. -/
def restsOK : RestState → List Turn → Bool
  | s, [] => s.owed == 0 && s.awayRun == 0
  | s, t :: ts => t.shift.boundedByWork && t.restOK s && restsOK (t.advance s) ts

/-- Art. 1, Clause 3. The nine-hour floor bounds compensation by three hours. -/
theorem compensation_bound (t : Turn) (s : RestState) (h : t.restOK s = true) :
    t.shortfall ≤ 180 := by
  simp only [Turn.restOK, Bool.and_eq_true] at h
  unfold Turn.shortfall
  split
  · omega
  · rename_i home
    simp [home] at h
    split at h <;> simp_all <;> omega

/-- Art. 1, Clauses 3 and 4. An intervening away rest preserves both the debt
and the earliest permissible start of another reduction. -/
theorem away_preserves (t : Turn) (s : RestState) (away : t.rest.away = true) :
    (t.advance s).owed = s.owed ∧ (t.advance s).reduceFrom = s.reduceFrom := by
  simp [Turn.advance, Turn.shortfall, away]

/-- Art. 1, Clause 3. A home rest with outstanding debt cannot itself be reduced. -/
theorem home_repays (t : Turn) (s : RestState) (home : t.rest.away = false)
    (debt : 0 < s.owed) (ok : t.restOK s = true) :
    720 + s.owed ≤ t.rest.minutes ∧ (t.advance s).owed = 0 := by
  simp [Turn.restOK, home, Nat.ne_of_gt debt] at ok
  simp [Turn.advance, Turn.shortfall, home]
  omega

/-- Art. 1, Clauses 3 and 4. A valid reduction followed by one away rest and
then a valid home rest gives at least 24 hours across the two home rests. -/
theorem two_home_rests (first away last : Turn) (s : RestState)
    (h₁ : first.rest.away = false) (h₂ : away.rest.away = true)
    (h₃ : last.rest.away = false) (red : first.credited < 720)
    (ok : last.restOK (away.advance (first.advance s)) = true) :
    1440 ≤ first.credited + last.rest.minutes := by
  have debt : (away.advance (first.advance s)).owed = 720 - first.credited := by
    rw [(away_preserves away _ h₂).1]
    simp [Turn.advance, Turn.shortfall, h₁]
  have paid := (home_repays last _ h₃ (by rw [debt]; omega) ok).1
  omega

/-- Art. 1, Clauses 2(5), 3-5 and 7. Combined check on a closed sequence of
covered shifts. Weekly and annual rest and the employer's records are checked separately. -/
def rosterOK (n : Night) (ts : List Turn) : Bool :=
  n.valid && restsOK {} ts &&
    ts.all (fun t => t.shift.breaksOK && t.shift.drivingOK n) &&
    rollingDrivingOK (ts.map Turn.shift)

/-! ## Weekly rest, annual entitlement and records -/

/-- Art. 1, Clause 6, first paragraph. Check one supplied seven-day reference
period. There must be a single run of 24 + 12 hours inside it, even when a
shorter daily rest would otherwise have been possible. -/
def weeklyOK (lo : Nat) (ts : List Turn) : Bool :=
  ts.any fun t => decide (day + 720 ≤ overlap lo (lo + week) t.restStart t.rest.minutes)

/-- Art. 1, Clause 6, second paragraph. One pair drawn from the year's distinct
24-hour periods. The accompanying 12 hours are additional. -/
structure DoubleRest where
  consecutiveMinutes : Nat
  includesSaturdayAndSunday : Bool
  deriving Repr

/-- Art. 1, Clause 6. The supplied counts cover disjoint 24-hour periods.
The pairs are a selection from them, each period used at most once.
The flexible twelve pairs may also include both weekend days. -/
def annualOK (weekly additional : Nat) (pairs : List DoubleRest) : Bool :=
  decide (52 ≤ weekly ∧ 104 ≤ weekly + additional ∧ 2 * pairs.length ≤ weekly + additional ∧
    24 ≤ pairs.length ∧ 12 ≤ (pairs.filter DoubleRest.includesSaturdayAndSunday).length) &&
    pairs.all (fun p => decide (2 * day + 720 ≤ p.consecutiveMinutes))

/-- Art. 1, Clause 6. The ordinary 52 weekly periods leave at least another 52
periods due, independently of how the double rests are arranged. -/
theorem extra_periods (extra : Nat) (pairs : List DoubleRest) (h : annualOK 52 extra pairs) :
    52 ≤ extra := by
  simp only [annualOK, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 1, Clause 8. Check the undertaking's retention plan for one daily record.
Use the calendar anniversary, with the last day of the month for leap day. -/
structure DailyRecord where
  date : Date
  retainedThrough : Date
  keptInUndertaking : Bool
  dailyWorkRecorded : Bool
  restPeriodsRecorded : Bool
  actualHoursAvailable : Bool
  deriving Repr

/-- Art. 1, Clause 8. A planned roster alone cannot supply the actual hours. -/
def DailyRecord.compliant (r : DailyRecord) : Bool :=
  r.keptInUndertaking && r.dailyWorkRecorded && r.restPeriodsRecorded &&
    r.actualHoursAvailable && decide (r.date.Valid ∧ r.retainedThrough.Valid ∧
      r.date.addMonths 12 ≤ r.retainedThrough)

/-! ## National protection and implementation of the Directive -/

/-- Art. 2(1)-(2) and Clause 9. Use an ordinal measure of overall protection.
The minimum requirements are checked independently, since gains on one item
cannot offset a breach on another. An independent justification for a reduction
in changed circumstances must be assessed outside the model. -/
def protectionOK (previous proposed : Nat) (meetsMinima independentlyJustified : Bool) : Bool :=
  meetsMinima && (decide (previous ≤ proposed) || independentlyJustified)

/-- Art. 2(2) and Clause 9. Implementation alone cannot justify regression,
even where the specific minimum requirements remain met. -/
theorem no_regression (previous proposed : Nat) (lower : proposed < previous) :
    protectionOK previous proposed true false = false := by
  simp [protectionOK, Nat.not_le.mpr lower]

/-- Art. 2(1). A more favourable arrangement meeting the minima needs no exception. -/
theorem more_favourable (a b : Nat) (h : a ≤ b) (otherGrounds : Bool) :
    protectionOK a b true otherGrounds = true := by
  simp [protectionOK, h]

/-- Art. 6. OJ L 195 was published on 27 July 2005. Use the operative publication
rule and OJ date, despite the 18 July adoption date also shown as the date of
effect in EUR-Lex metadata. -/
def inForce : Date :=
  OfficialJournal.entryIntoForce ⟨2005, 7, 27⟩ (some .dayOfPublication)

/-- Art. 4, last sentence, and Art. 5, first paragraph. Inclusive in the English text. -/
def implementationDeadline : Date := ⟨2008, 7, 27⟩

/-- Art. 3. The reporting deadline is exclusive. -/
def reportBefore : Date := ⟨2011, 7, 27⟩

/-- Art. 1, Clauses 11 and 12. The two-year periods have different origins:
signature for evaluation and the end of the implementation period for review. -/
def evaluationAndReview : Date × Date :=
  ((Date.mk 2004 1 27).addMonths 24, implementationDeadline.addMonths 24)

/-- Art. 3. The Commission reports on implementation in the context of sector
developments after consulting management and labour at European level. -/
def reportOK (sent : Date) (consultedEU implementationInContext
    sentToParliament sentToCouncil : Bool) : Bool :=
  consultedEU && implementationInContext && sentToParliament && sentToCouncil &&
    decide (sent.Valid ∧ sent < reportBefore)

/-- Art. 4. Qualitative legal findings and notice of subsequent changes in good
time are inputs. The initial notification to the Commission has a fixed deadline. -/
structure Penalties where
  setAndEnforced : Bool
  effective : Bool
  proportionate : Bool
  dissuasive : Bool
  notified : Date
  amendmentsNotifiedInGoodTime : Bool
  deriving Repr

/-- Art. 4. All three characteristics and both notification duties are cumulative. -/
def Penalties.compliant (p : Penalties) : Bool :=
  p.setAndEnforced && p.effective && p.proportionate && p.dissuasive &&
    p.amendmentsNotifiedInGoodTime && decide (p.notified.Valid ∧ p.notified ≤ implementationDeadline)

/-- Art. 5, first paragraph. Necessary measures in force after consultation or
the necessary agreement adopted by the social partners. -/
inductive Route where
  | nationalMeasures (inForceOn : Date) (priorConsultation : Bool)
  | socialPartnerAgreement (adoptedOn : Date)
  deriving Repr

/-- Art. 5, first paragraph. For a national measure, adoption alone is insufficient. -/
def Route.timely : Route → Bool
  | .nationalMeasures d consulted =>
    consulted && decide (d.Valid ∧ d ≤ implementationDeadline)
  | .socialPartnerAgreement d => decide (d.Valid ∧ d ≤ implementationDeadline)

/-- Art. 5, all three paragraphs. The State remains responsible under either route.
The reference condition concerns provisions adopted by the State, in the text
or upon official publication, using the State's own method. -/
structure Implementation where
  route : Route
  textForwardedImmediately : Bool
  outcomeGuaranteedAtAllTimes : Bool
  commissionInformedImmediately : Bool
  stateProvisionsAdopted : Bool
  referenceInText : Bool
  referenceAtPublication : Bool
  deriving Repr

/-- Art. 5. The agreement route does not dispense with the duty to guarantee results. -/
def Implementation.compliant (i : Implementation) : Bool :=
  let needsReference := match i.route with
    | .nationalMeasures .. => true
    | .socialPartnerAgreement _ => i.stateProvisionsAdopted
  i.route.timely && i.textForwardedImmediately && i.outcomeGuaranteedAtAllTimes &&
    i.commissionInformedImmediately &&
    (!needsReference || i.referenceInText || i.referenceAtPublication)

/-- Arts. 3-6 and Art. 1, Clauses 11 and 12. Evaluation precedes transposition,
then review falls before the Commission's reporting cut-off. -/
theorem milestones :
    inForce < evaluationAndReview.1 ∧ evaluationAndReview.1 < implementationDeadline ∧
    implementationDeadline < evaluationAndReview.2 ∧ evaluationAndReview.2 < reportBefore := by
  decide

/-- Art. 7. The addressees are the Member States. Use current membership for
present-day compliance, without reconstructing accession or withdrawal dates. -/
def addressees : List MemberState := allStates

end EuLaw.Social.RailWorkingTime
