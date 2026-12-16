import EuLawLean.Time.Calendar

/-!
# The standard clause on the exercise of the delegation (Art. 290 TFEU)

Most Union acts adopted since 2011 contain an article "Exercise of the delegation" built on
the Common Understanding on delegated acts (OJ L 123, 12.5.2016, p. 1, and its 2011
predecessor). The clause has the same five elements everywhere:

* the delegation is conferred for a fixed or indeterminate period from a start date;
* for a fixed period, the Commission reports a number of months before its end, and the
  period is tacitly extended for identical periods unless the European Parliament or the
  Council opposes the extension a number of months before the end of each period;
* the Parliament or the Council may revoke the delegation at any time, with effect on the day
  following publication of the decision or on a later date it specifies, without affecting
  delegated acts already in force;
* the Commission notifies each delegated act simultaneously to both institutions;
* a delegated act enters into force only if neither institution objects within an objection
  period (two or three months in most acts) from notification, extendable once by the same
  length at their initiative, or if both have informed the Commission earlier that they will
  not object.

This module models the clause once, with its parameters, so that each act's module only gives
its own figures. Dates use `EuLaw.Time`.
-/

namespace EuLaw.Institutions.DelegationClause

open EuLaw.Time

/-- The parameters of one delegation clause. `periodYears = none` is a delegation for an
    indeterminate period. -/
structure Terms where
  start : Date
  periodYears : Option Nat
  reportMonthsBefore : Nat
  oppositionMonthsBefore : Nat
  objectionMonths : Nat
  extensionMonths : Nat
  deriving Repr, DecidableEq

/-- The end of the first period of a fixed-term delegation. -/
def Terms.firstEnd (t : Terms) : Option Date :=
  t.periodYears.map (fun y => t.start.addMonths (12 * y))

/-- The date by which the Commission reports, a number of months before the first end. -/
def Terms.reportBy (t : Terms) : Option Date :=
  t.periodYears.map (fun y => t.start.addMonths (12 * y - t.reportMonthsBefore))

/-- The last date for opposing the tacit extension of the first period. -/
def Terms.oppositionBy (t : Terms) : Option Date :=
  t.periodYears.map (fun y => t.start.addMonths (12 * y - t.oppositionMonthsBefore))

/-- The date a number of months before a given date (same day, capped at the month's
    length), used for clauses whose period ends on a fixed date. -/
def monthsBefore (d : Date) (n : Nat) : Date :=
  let idx := d.year * 12 + (d.month - 1) - n
  let y := idx / 12
  let m := idx % 12 + 1
  ⟨y, m, min d.day (daysInMonth y m)⟩

/-- Nine months before 31 December 2027 is 31 March 2027; three months before is
    30 September 2027 (capped at 30 days). -/
theorem monthsBefore_examples :
    monthsBefore ⟨2027, 12, 31⟩ 9 = ⟨2027, 3, 31⟩ ∧
      monthsBefore ⟨2027, 12, 31⟩ 3 = ⟨2027, 9, 30⟩ := by decide

/-- Tacit extension: the period is extended unless the Parliament or the Council opposed in
    time. -/
def extended (parliamentOpposed councilOpposed : Bool) : Bool :=
  !(parliamentOpposed || councilOpposed)

/-- Either institution alone can prevent the tacit extension. -/
theorem one_opposition_suffices (b : Bool) :
    extended true b = false ∧ extended b true = false := by
  cases b <;> decide

/-- Without opposition the period is extended. -/
theorem no_opposition_extends : extended false false = true := rfl

/-- Revocation takes effect on the day following publication of the decision, or on the later
    date it specifies. -/
def revocationEffect (published : Date) (later : Option Date) : Date :=
  match later with
  | some d => if published.addDays 1 ≤ d then d else published.addDays 1
  | none => published.addDays 1

/-- Revocation never takes effect on the day of publication itself. -/
theorem revocation_after_publication (p : Date) (l : Option Date) :
    p.addDays 1 ≤ revocationEffect p l := by
  unfold revocationEffect
  cases l with
  | none => exact Nat.le_refl _
  | some d =>
    simp only
    split
    · assumption
    · exact Nat.le_refl _

/-- Revocation does not affect delegated acts already in force. -/
def stillValidAfterRevocation (inForceBeforeRevocation : Bool) : Bool := inForceBeforeRevocation

/-- The objection period, extended once at the initiative of either institution. -/
def objectionMonthsTotal (t : Terms) (extendedByInstitution : Bool) : Nat :=
  if extendedByInstitution then t.objectionMonths + t.extensionMonths else t.objectionMonths

/-- The end of the objection period counted from notification. -/
def objectionEnd (t : Terms) (notified : Date) (extendedByInstitution : Bool) : Date :=
  notified.addMonths (objectionMonthsTotal t extendedByInstitution)

/-- A delegated act enters into force only if no objection was expressed, and either the
    objection period has expired or both institutions have said they will not object. -/
def entersIntoForce (t : Terms) (notified today : Date) (extendedByInstitution objection
    parliamentNoObjection councilNoObjection : Bool) : Bool :=
  !objection &&
    (decide (objectionEnd t notified extendedByInstitution < today) ||
      (parliamentNoObjection && councilNoObjection))

/-- An objection by either institution always blocks the delegated act. -/
theorem objection_blocks (t : Terms) (n d : Date) (e p c : Bool) :
    entersIntoForce t n d e true p c = false := by
  simp [entersIntoForce]

/-- One institution's early statement of no objection is not enough on its own. -/
theorem one_early_statement_insufficient (t : Terms) (n d : Date) (e : Bool)
    (h : ¬ objectionEnd t n e < d) : entersIntoForce t n d e false true false = false := by
  simp [entersIntoForce, h]

/-- The extension lengthens the objection period. -/
theorem extension_lengthens (t : Terms) :
    objectionMonthsTotal t false ≤ objectionMonthsTotal t true := by
  simp [objectionMonthsTotal]

/-- Simultaneous notification: the Commission notifies both institutions on the same day. -/
def notificationSimultaneous (toParliament toCouncil : Date) : Bool := toParliament == toCouncil

end EuLaw.Institutions.DelegationClause
