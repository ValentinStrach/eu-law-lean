import EuLawLean.Time.Calendar

/-!
# Directive 2004/38/EC: continuity of residence, Arts. 11(2), 16(3), 16(4), 20(3) and 21

Source: consolidated version 02004L0038-20110616 (see `FamilyMembers.lean` for the legal
status; these provisions are unchanged since 2004).

* Art. 16(3): continuity of residence is not affected by temporary absences not exceeding a
  total of six months a year, or by absences of a longer duration for compulsory military
  service, or by one absence of a maximum of 12 consecutive months for important reasons such
  as pregnancy and childbirth, serious illness, study or vocational training, or a posting in
  another Member State or a third country.
* Art. 11(2): the same three tolerances for the validity of the residence card (there "not
  exceeding six months a year", without "a total of"; the model reads both alike, as the
  Commission's 2023 guidance does).
* Art. 16(4): once acquired, the right of permanent residence is lost only through absence from
  the host Member State for a period exceeding two consecutive years. Art. 20(3): an
  interruption in residence not exceeding two consecutive years does not affect the validity of
  the permanent residence card.
* Art. 21: continuity is broken by any expulsion decision duly enforced against the person.

## Case law

* Onuekwere, C-378/12 (16 January 2014) and MG, C-400/12 (16 January 2014): periods of
  imprisonment are not legal residence for Art. 16 and interrupt the continuity of the
  residence; the 5-year period starts again on release. Modelled as an `Interruption`.
* Ziolkowski and Szeja, C-424/10 and C-425/10 (21 December 2011): "legal residence" in
  Art. 16(1) means residence complying with Art. 7(1); periods in which the conditions were not
  met do not count. Modelled as an `Interruption` of kind `unlawfulResidence` (the model then
  restarts the period after it, the reading of Dias, C-325/09, for absences of less than two
  years being left aside).
* Lassal, C-162/09 (7 October 2010): absences of less than two consecutive years after 5 years
  of residence do not affect the right (consistent with Art. 16(4)).

## Model

Dates are `EuLaw.Time.Date`; computations use day numbers. An absence runs from its first day
away to its last day away, both included; the person is back on the `returnDay`.

* Years are counted from the start of the period of residence: year `k` runs from
  `start.addMonths (12 * k)` (included) to `start.addMonths (12 * (k + 1))` (excluded). The
  Directive does not say whether "a year" is a calendar year, a rolling year or a year of
  residence; anniversary years are the natural reading for a 5-year period and are assumed.
* "Six months" of absence in a year is measured in days: at most 183 days (half of a leap year,
  rounded up, the reading most favourable to the citizen). This is an assumption.
* "One absence of a maximum of 12 consecutive months": the person is back at the latest on the
  same date 12 months after the first day away (`Absence.withinTwelveMonths`). Only one such
  absence is disregarded: the model tries each one in turn (and none). An important-reason
  absence longer than 12 months counts as an ordinary absence (and so breaks continuity).
* Compulsory military service is disregarded whatever its length.
* "Exceeding two consecutive years": the person is still away on the date two years after the
  first day away (`Absence.exceedsTwoYears`).
-/

namespace EuLaw.Citizenship.Continuity

open EuLaw.Time

/-- Why the person was away. -/
inductive Reason where
  /-- A temporary absence (holidays, business trips, ...). -/
  | ordinary
  /-- Compulsory military service (no length limit). -/
  | military
  /-- An important reason: pregnancy and childbirth, serious illness, study or vocational
      training, a posting in another Member State or a third country. -/
  | important
  deriving DecidableEq, Repr

/-- A period away from the host Member State, first and last day away included. -/
structure Absence where
  firstDay : Date
  lastDay : Date
  reason : Reason := .ordinary
  deriving DecidableEq, Repr

/-- Kinds of events that break continuity (Art. 21 and case law). -/
inductive InterruptionKind where
  /-- Art. 21: an expulsion decision duly enforced. -/
  | expulsion
  /-- Onuekwere, MG: imprisonment. -/
  | imprisonment
  /-- Ziolkowski: residence not complying with Art. 7(1). -/
  | unlawfulResidence
  deriving DecidableEq, Repr

/-- A period that does not count as legal residence and breaks continuity. -/
structure Interruption where
  firstDay : Date
  lastDay : Date
  kind : InterruptionKind
  deriving DecidableEq, Repr

namespace Absence

/-- Day number of the day the person is back. -/
def returnDay (a : Absence) : Nat := a.lastDay.toDays + 1

/-- Number of days away. -/
def days (a : Absence) : Nat := a.returnDay - a.firstDay.toDays

/-- Art. 16(3): at most 12 consecutive months. -/
def withinTwelveMonths (a : Absence) : Bool := a.returnDay ≤ (a.firstDay.addMonths 12).toDays

/-- Art. 16(4): more than two consecutive years. -/
def exceedsTwoYears (a : Absence) : Bool := (a.firstDay.addMonths 24).toDays < a.returnDay

/-- Number of days away within the day numbers `[lo, hi)`. -/
def overlap (a : Absence) (lo hi : Nat) : Nat := min a.returnDay hi - max a.firstDay.toDays lo

/-- The absence may be the one disregarded absence for an important reason. -/
def exemptable (a : Absence) : Bool := a.reason == .important && a.withinTwelveMonths

/-- Whether the absence counts towards the six months, when `exempt` is the absence chosen as
    the one important-reason absence. Military service never counts. -/
def counted (exempt : Option Absence) (a : Absence) : Bool :=
  match a.reason with
  | .military => false
  | .ordinary => true
  | .important => !(a.exemptable && exempt == some a)

end Absence

/-- Art. 16(3): the largest total absence tolerated per year, in days (see the assumptions). -/
def sixMonthsDays : Nat := 183

/-- Day number of the start of year `k` of a period of residence starting on `start`. -/
def yearStart (start : Date) (k : Nat) : Nat := (start.addMonths (12 * k)).toDays

/-- Days of counted absence within `[lo, hi)`. -/
def absentDays (abs : List Absence) (exempt : Option Absence) (lo hi : Nat) : Nat :=
  ((abs.filter (Absence.counted exempt)).map (fun a => a.overlap lo hi)).sum

/-- Each of the first `n` years of residence has at most six months of counted absence. -/
def yearsOk (abs : List Absence) (exempt : Option Absence) (start : Date) (n : Nat) : Bool :=
  (List.range n).all fun k =>
    absentDays abs exempt (yearStart start k) (yearStart start (k + 1)) ≤ sixMonthsDays

/-- The possible choices of the one disregarded important-reason absence. -/
def exemptChoices (abs : List Absence) : List (Option Absence) :=
  none :: (abs.filter Absence.exemptable).map some

/-- Art. 16(3): the absences do not break the continuity of `n` years of residence from
    `start`. -/
def continuous (abs : List Absence) (start : Date) (n : Nat) : Bool :=
  (exemptChoices abs).any fun e => yearsOk abs e start n

/-- An interruption overlaps the day numbers `[lo, hi)`. -/
def Interruption.hits (i : Interruption) (lo hi : Nat) : Bool :=
  i.firstDay.toDays < hi && lo ≤ i.lastDay.toDays

/-! ## Theorems -/

/-- Without absences, residence is always continuous. -/
theorem continuous_nil (start : Date) (n : Nat) : continuous [] start n = true := by
  simp [continuous, exemptChoices, yearsOk, absentDays, sixMonthsDays]

/-- Continuity of a longer period implies continuity of any shorter period from the same
    start. -/
theorem continuous_of_le {abs : List Absence} {start : Date} {n m : Nat} (h : n ≤ m)
    (hc : continuous abs start m = true) : continuous abs start n = true := by
  simp only [continuous, List.any_eq_true] at hc ⊢
  obtain ⟨e, he, hy⟩ := hc
  refine ⟨e, he, ?_⟩
  simp only [yearsOk, List.all_eq_true, List.mem_range] at hy ⊢
  exact fun k hk => hy k (by omega)

/-- Compulsory military service never counts, whatever its length. -/
theorem military_not_counted (e : Option Absence) (a : Absence) (h : a.reason = .military) :
    a.counted e = false := by
  simp [Absence.counted, h]

/-- An absence of any length for military service does not affect continuity. -/
theorem continuous_military (a : Absence) (h : a.reason = .military) (start : Date) (n : Nat) :
    continuous [a] start n = true := by
  have hx : a.exemptable = false := by simp [Absence.exemptable, h]
  simp [continuous, exemptChoices, yearsOk, absentDays, hx, military_not_counted _ _ h,
    sixMonthsDays]

/-- One absence of at most 12 consecutive months for an important reason does not affect
    continuity, even though it is longer than six months. -/
theorem continuous_important (a : Absence) (h : a.reason = .important)
    (hw : a.withinTwelveMonths = true) (start : Date) (n : Nat) :
    continuous [a] start n = true := by
  have hx : a.exemptable = true := by simp [Absence.exemptable, h, hw]
  have hc : a.counted (some a) = false := by simp [Absence.counted, h, hx]
  simp only [continuous, exemptChoices, List.filter_cons, hx, ite_true, List.filter_nil,
    List.map_cons, List.map_nil, List.any_cons, Bool.or_eq_true]
  right; left
  simp [yearsOk, absentDays, hc, sixMonthsDays]

end EuLaw.Citizenship.Continuity
