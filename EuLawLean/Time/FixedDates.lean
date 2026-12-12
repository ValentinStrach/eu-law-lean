import EuLawLean.Time.Reg1182_71

/-!
# Fixed dates under Council Regulation (EEC, Euratom) No 1182/71

Source <https://eur-lex.europa.eu/eli/reg/1971/1182/1971-06-08/eng>, consolidated
01971R1182-19710608 including the corrigendum in OJ L 124, p. 88. See also the
[French text](https://eur-lex.europa.eu/eli/reg/1971/1182/oj/fra) for Arts. 4 and 5.

Use the ordinary `periodEnd` for a period under Art. 3. Use this module when an act fixes
the moment of a legal effect (Art. 4) or the day for an implementing action (Art. 5).
A number of days fixing a particular date is read as the numbered day after the event,
consistent with the French text. A general time allowance in which a party may act earlier
does not by itself establish such a specified date.

Dates are valid civil dates in the relevant jurisdiction. A boundary is represented by
the day number at whose beginning it falls. Expiry at the end of one day is the same
boundary as the beginning of the next. The model does not convert between time zones.
-/

namespace EuLaw.Time.Reg1182_71

/-- Art. 6. The Regulation took effect on 1 July 1971. -/
def regulationStart : Date := ⟨1971, 7, 1⟩

/-- Arts. 1 and 6. The textual scope includes acts already passed. The date is that
    of application of these rules. Issuing authority, treaty basis and any special
    rule displacing the default are findings for the provision in question. -/
def defaultRulesApply (onDay : Date) (councilOrCommission eecOrEuratom specialRule : Bool) : Bool :=
  decide (regulationStart ≤ onDay) && councilOrCommission && eecOrEuratom && !specialRule

/-- Art. 2(1). The relevant public holidays depend on where action is to be taken. -/
inductive Venue where
  | memberState | institution
  deriving Repr, DecidableEq

/-- Art. 2(1) and (2). Apply the selected calendar to the shared working-day test. -/
def workingAt (venue : Venue) (stateDays institutionDays : List Date) (d : Date) : Bool :=
  isWorkingDay (match venue with
    | .memberState => stateDays
    | .institution => institutionDays) d.toDays

/-- Art. 2(1). A missing transmission by one State does not excuse a failure to
    publish the lists received. The last two flags concern publication in the OJ. -/
def holidayNotices (transmittedByState : List Bool) (allReceivedPublished
    institutionalHolidaysAdded : Bool) : Bool :=
  transmittedByState.all id && allReceivedPublished && institutionalHolidaysAdded

/-- Art. 3(1), (2)(a), (3) and (4). On a continuous hour index, exclude the entire
    hour containing the event. The end is the first hour outside the period. Hours
    are exempt from the next-working-day adjustment. Use for durations below two
    days where the minimum in Art. 3(5) cannot arise. -/
def hourlyWindow (eventHour duration : Nat) (_positive : 0 < duration)
    (_short : duration < 48) : Nat × Nat :=
  (eventHour + 1, eventHour + 1 + duration)

/-- Art. 3(2)(d). A fractional month expressed as a rational number of months has
    a fixed day equivalent. Calendar months in the whole part still use Art. 3(2)(c).
    The caller supplies only the non-negative proper fraction. -/
def fractionalDays (fractionOfMonth : Rat) : Rat := 30 * fractionOfMonth

/-- Art. 4(1) and Art. 5(1). Keep the Art. 3(1) to (3) endpoint of a period in
    ordinary calendar units. Neither the weekend extension nor the two-working-day
    minimum applies. Compare with `periodEnd` for an ordinary period under Art. 3. -/
def unadjustedLastDay (event : Date) (p : Period) : Date :=
  Date.ofDays (p.lastDay event)

/-- Arts. 4(1) and 5(1). The unadjusted endpoint is never later than the ordinary
    deadline calculated with the same event, period and local public holidays. -/
theorem unadjusted_no_later (event : Date) (p : Period) (hol : List Date) :
    (unadjustedLastDay event p).toDays ≤ periodEnd hol event p := by
  simp only [unadjustedLastDay, Date.toDays_ofDays]
  exact lastDay_le_periodEnd hol event p

/-- Art. 4(2), (3) and Art. 5(2). Either a named date or a positive ordinal
    after a triggering event. The day of the event is excluded. -/
inductive FixedDay where
  | named (date : Date)
  | following (event : Date) (ordinal : Nat) (positive : 0 < ordinal)
  deriving Repr

/-- Arts. 4 and 5. No holiday calendar is an input to a fixed day. -/
def FixedDay.date : FixedDay → Date
  | .named d => d
  | .following event ordinal _ => unadjustedLastDay event (.days ordinal)

/-- Art. 3(1) as applied by Arts. 4(1) and 5(1). A numbered day after the event
    never includes the date of the event itself. -/
theorem following_excludes_event (event : Date) (n : Nat) (h : 0 < n) :
    event.toDays < (FixedDay.following event n h).date.toDays := by
  simp [FixedDay.date, unadjustedLastDay, Period.lastDay, h]

/-- Art. 4(2) and (3). Each of the six events may concern a whole act or only
    a particular provision. -/
inductive Effect where
  | entryIntoForce | takingEffect | application
  | expiry | termination | cessation
  deriving DecidableEq, Repr

/-- Art. 4. A starting event occurs at the first instant of the fixed day. An
    ending event occurs when its last hour expires, with the entire fixed day included. -/
def Effect.boundary (effect : Effect) (whenFixed : FixedDay) : Nat :=
  match effect with
  | .entryIntoForce | .takingEffect | .application => whenFixed.date.toDays
  | .expiry | .termination | .cessation => whenFixed.date.toDays + 1

/-- Art. 4. Assess the life of a provision during a civil day using the named
    commencement and expiry. -/
def applicableOn (start finish : FixedDay) (d : Date) : Bool :=
  decide (Effect.application.boundary start ≤ d.toDays ∧
    d.toDays < Effect.cessation.boundary finish)

/-- Art. 4(2) and (3). A provision commencing and expiring on the same day is
    applicable throughout exactly that day. -/
theorem one_day_provision (whenFixed : FixedDay) (d : Date) :
    applicableOn whenFixed whenFixed d = true ↔ d.toDays = whenFixed.date.toDays := by
  unfold applicableOn
  rw [decide_eq_true_iff]
  simp only [Effect.boundary]
  omega

/-- Art. 4(3). A provision no longer applies at the start of the day after expiry. -/
theorem following_day_outside (start finish : FixedDay) :
    applicableOn start finish (finish.date.addDays 1) = false := by
  simp [applicableOn, Effect.boundary]

/-- Art. 5(1) and (2). For an action required or permitted on a specified date,
    the entire day is available. The hour is the local civil hour of performance. -/
def actionAt (specified : FixedDay) (performance : Date) (hour : Fin 24) : Bool :=
  let first := specified.date.toDays * 24
  let performed := performance.toDays * 24 + hour.val
  decide (first ≤ performed ∧ performed < first + 24)

/-- Art. 5(2). For any hour within a day it is the day itself that matters. -/
theorem action_at_iff (specified : FixedDay) (performance : Date) (hour : Fin 24) :
    actionAt specified performance hour = true ↔ performance.toDays = specified.date.toDays := by
  have hh := hour.isLt
  simp [actionAt]
  omega

end EuLaw.Time.Reg1182_71
