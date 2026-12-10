import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments

/-!
# Regulation (EU) 2016/1036: procedural time limits and duration of measures

Source: consolidated text 02016R1036-20200811, checked on 10 December 2026.

* Art. 5(1) third subparagraph: a complaint is deemed lodged on the first working day following
  its delivery to the Commission by registered mail or the issuing of an acknowledgement of
  receipt.
* Art. 5(9): initiation within 45 days of the date on which the complaint was lodged.
* Art. 7(1) (as replaced by 2018/825): provisional duties no earlier than 60 days from initiation
  and normally not later than seven months, but in any event not later than eight months, from
  initiation.
* Art. 19a(1) (as replaced by Delegated Regulation 2020/1173): pre-disclosure four weeks before
  the imposition of provisional duties; three working days to comment on the accuracy of the
  calculations. Art. 19a(2): where no provisional duties are intended, parties are informed four
  weeks before the expiry of the Art. 7(1) deadline. Correction to the brief: four weeks is right
  for investigations initiated after 2020/1173 entered into force (it applies to investigations
  whose notice of initiation was published after that date, Art. 4 of 2020/1173); the 2018/825
  text was three weeks, and the third subparagraph of Art. 7(1) still reads "three weeks"
  because 2020/1173 replaced Art. 19a only. The four-week rule of Art. 19a is modelled.
* Art. 7(6): provisional duties for six months, extendable by three, or for nine months (the
  longer periods only if exporters representing a significant percentage of the trade request
  or do not object).
* Art. 6(9): the investigation is concluded within 14 months of initiation (whenever possible
  one year). The brief's "definitive measures 14 months" is confirmed.
* Art. 11(2): a definitive measure expires five years from its imposition or from the
  conclusion of the most recent review covering both dumping and injury, unless an expiry review
  finds that expiry would be likely to lead to continuation or recurrence; the measure remains in
  force pending the review. Union producers may lodge a request no later than three months
  before the end of the five-year period.
* Art. 11(5): expiry reviews are concluded within 15 months of initiation (normally 12); if not,
  the measure expires.

Time limits are computed with Regulation 1182/71 (`EuLaw.Time.Reg1182_71`), as the Court
applies it to acts of the institutions: periods for action by the Commission end on a working
day (Art. 3(4)), given a list of Commission holidays.

Assumptions:
* Durations of measures (five years, the provisional periods) are not time limits for an action
  but periods of application; their last day is the 1182/71 Art. 3(2)(c) anniversary of the day
  of imposition (entry into force), without the Art. 3(4) extension.
* "Three months before the end of the five-year period" is counted back with `addMonths` from
  the day of imposition (57 months), without Art. 3(4).
* The 60-day floor: the earliest day is the 60th day after initiation.
-/

namespace EuLaw.Trade.Timeline

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Initiation (Art. 5) -/

/-- Art. 5(1): the complaint is deemed lodged on the first working day following delivery. -/
def lodgedDay (hol : List Date) (delivery : Date) : Nat := nextWorkingDay hol (delivery.toDays + 1)

/-- Art. 5(9): last day for initiation, 45 days from the day of lodging. -/
def initiationDeadline (hol : List Date) (delivery : Date) : Nat :=
  periodEnd hol (Date.ofDays (lodgedDay hol delivery)) (.days 45)

/-! ## Provisional duties (Art. 7, 19a) -/

/-- Art. 7(1): earliest day for provisional duties. -/
def provisionalEarliest (init : Date) : Nat := init.toDays + 60

/-- Art. 7(1): normal latest day (seven months). -/
def provisionalNormalLatest (hol : List Date) (init : Date) : Nat := periodEnd hol init (.months 7)

/-- Art. 7(1): absolute latest day (eight months). -/
def provisionalLatest (hol : List Date) (init : Date) : Nat := periodEnd hol init (.months 8)

/-- Art. 7(1): provisional duties imposed on day `d` are within the time window. -/
def provisionalTimely (hol : List Date) (init : Date) (d : Nat) : Bool :=
  decide (provisionalEarliest init ≤ d) && decide (d ≤ provisionalLatest hol init)

/-- Art. 19a(1): pre-disclosure is made four weeks before the imposition. -/
def preDisclosureDay (imposition : Nat) : Nat := imposition - 28

/-- Art. 19a(1): end of the three working days for comments, counted from the day of
    pre-disclosure. -/
def preDisclosureCommentEnd (hol : List Date) (imposition : Nat) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol (preDisclosureDay imposition) 3

/-- Art. 19a(2): notice of non-imposition, four weeks before the eight-month deadline. -/
def nonImpositionNotice (hol : List Date) (init : Date) : Nat := provisionalLatest hol init - 28

/-- Art. 7(6): duration of provisional duties. -/
inductive ProvisionalTerm where
  | sixMonths
  | sixPlusThree
  | nineMonths
  deriving DecidableEq, Repr

/-- Months of application. -/
def ProvisionalTerm.months : ProvisionalTerm → Nat
  | .sixMonths => 6
  | .sixPlusThree => 9
  | .nineMonths => 9

/-- Art. 7(6): the longer terms need the exporters' request or non-objection. -/
def ProvisionalTerm.allowed (exportersAgree : Bool) : ProvisionalTerm → Bool
  | .sixMonths => true
  | _ => exportersAgree

/-- Last day of application of provisional duties imposed on `imp`. -/
def provisionalLastDay (imp : Date) (t : ProvisionalTerm) : Nat := Period.lastDay imp (.months t.months)

/-! ## Definitive measures (Art. 6(9), 11) -/

/-- Art. 6(9): last day to conclude the investigation (14 months). -/
def definitiveDeadline (hol : List Date) (init : Date) : Nat := periodEnd hol init (.months 14)

/-- Art. 11(2): last day of the five-year period of a measure imposed (or last reviewed) on
    `imp`. -/
def expiryDay (imp : Date) : Nat := Period.lastDay imp (.years 5)

/-- Art. 11(2) fourth subparagraph: last day for Union producers' expiry review request. -/
def reviewRequestDeadline (imp : Date) : Nat := (imp.addMonths 57).toDays

/-- Art. 11(5): last day to conclude an expiry review initiated on `init` (15 months). -/
def reviewDeadline (hol : List Date) (init : Date) : Nat := periodEnd hol init (.months 15)

/-- An expiry review: initiation day, review deadline, conclusion day if concluded, and whether
    the measure was maintained. Days are day numbers. -/
structure ExpiryReview where
  initiated : Nat
  deadline : Nat
  concluded : Option Nat
  maintained : Bool
  /-- New expiry day when maintained (five years from the conclusion, `expiryDay`). -/
  renewedExpiry : Nat
  deriving DecidableEq, Repr

/-- Art. 11(2), (5): whether a measure whose five-year period ends on day `e` is in force on day
    `d`. Pending a review initiated by `e`, it stays in force until the conclusion, but not past
    the review deadline; if maintained in time, it runs to the renewed expiry. -/
def inForce (e : Nat) (r : Option ExpiryReview) (d : Nat) : Bool :=
  decide (d ≤ e) ||
  match r with
  | none => false
  | some r =>
    decide (r.initiated ≤ e) &&
    match r.concluded with
    | none => decide (d ≤ r.deadline)
    | some c =>
      if c ≤ r.deadline then decide (d ≤ c) || (r.maintained && decide (d ≤ r.renewedExpiry))
      else decide (d ≤ r.deadline)

/-! ## Theorems -/

/-- Art. 7(1) and 19a(1): for provisional duties within the window, pre-disclosure comes at
    least 32 days after initiation. -/
theorem preDisclosure_after_initiation (hol : List Date) (init : Date) (d : Nat)
    (h : provisionalTimely hol init d = true) : init.toDays + 32 ≤ preDisclosureDay d := by
  have h1 : init.toDays + 60 ≤ d := by
    simp only [provisionalTimely, provisionalEarliest, Bool.and_eq_true, decide_eq_true_eq] at h
    exact of_decide_eq_true h.1
  show init.toDays + 32 ≤ d - 28
  omega

/-- Art. 7(1): the eight-month limit is never earlier than the seven-month day count. -/
theorem provisionalLatest_ge_lastDay (hol : List Date) (init : Date) :
    Period.lastDay init (.months 8) ≤ provisionalLatest hol init :=
  lastDay_le_periodEnd hol init _

/-- Art. 11(2): a measure is in force throughout its five-year period. -/
theorem inForce_of_le (e : Nat) (r : Option ExpiryReview) (d : Nat) (h : d ≤ e) :
    inForce e r d = true := by
  simp [inForce, h]

/-- Art. 11(2): without an expiry review, a measure lapses after five years. -/
theorem not_inForce_without_review (e d : Nat) (h : e < d) : inForce e none d = false := by
  simp [inForce]; omega

/-- Art. 11(2): pending a review initiated within the five years, the measure remains in force,
    up to the review deadline. -/
theorem inForce_pending (e d : Nat) (r : ExpiryReview) (hi : r.initiated ≤ e)
    (hc : r.concluded = none) (hd : d ≤ r.deadline) : inForce e (some r) d = true := by
  simp [inForce, hi, hc, hd]

/-- Art. 11(5): a measure that is not maintained never survives the review deadline: the review
    cannot keep it alive beyond 15 months. -/
theorem not_inForce_after_deadline (e d : Nat) (r : ExpiryReview) (he : e < d)
    (hd : r.deadline < d) (hm : r.maintained = false) : inForce e (some r) d = false := by
  simp only [inForce]
  cases hc : r.concluded with
  | none => simp; omega
  | some c =>
    simp only [hm]
    split <;> simp <;> omega

/-- A review initiated after the five-year period cannot revive the measure. -/
theorem late_review_useless (e d : Nat) (r : ExpiryReview) (hi : e < r.initiated) (he : e < d) :
    inForce e (some r) d = false := by
  simp [inForce]; omega

/-- Art. 7(6): a provisional duty never applies for more than nine months. -/
theorem provisional_months_le (t : ProvisionalTerm) : t.months ≤ 9 := by cases t <;> decide

/-! ## Examples -/

-- Commission holidays used in the examples (invented subset).
private def hol : List Date := [⟨2025, 12, 25⟩, ⟨2025, 12, 26⟩, ⟨2026, 1, 1⟩, ⟨2026, 4, 3⟩,
  ⟨2026, 4, 6⟩, ⟨2026, 5, 1⟩]

-- Complaint delivered Friday 3 October 2025: lodged Monday 6 October 2025.
#guard Date.ofDays (lodgedDay hol ⟨2025, 10, 3⟩) == ⟨2025, 10, 6⟩
-- Initiation by Thursday 20 November 2025.
#guard Date.ofDays (initiationDeadline hol ⟨2025, 10, 3⟩) == ⟨2025, 11, 20⟩
-- Initiated 20 November 2025: provisional duties from 19 January 2026, normally by 20 June
-- 2026 (Saturday, moved to Monday 22 June), at the latest by Monday 20 July 2026.
#guard Date.ofDays (provisionalEarliest ⟨2025, 11, 20⟩) == ⟨2026, 1, 19⟩
#guard Date.ofDays (provisionalNormalLatest hol ⟨2025, 11, 20⟩) == ⟨2026, 6, 22⟩
#guard Date.ofDays (provisionalLatest hol ⟨2025, 11, 20⟩) == ⟨2026, 7, 20⟩
-- Investigation concluded by 20 January 2027.
#guard Date.ofDays (definitiveDeadline hol ⟨2025, 11, 20⟩) == ⟨2027, 1, 20⟩
-- Provisional duties on Friday 10 July 2026: pre-disclosure Friday 12 June, comments until
-- Wednesday 17 June.
#guard Date.ofDays (preDisclosureDay (Date.toDays ⟨2026, 7, 10⟩)) == ⟨2026, 6, 12⟩
#guard Date.ofDays (preDisclosureCommentEnd hol (Date.toDays ⟨2026, 7, 10⟩)) == ⟨2026, 6, 17⟩
#guard provisionalTimely hol ⟨2025, 11, 20⟩ (Date.toDays ⟨2026, 7, 10⟩)
#guard !provisionalTimely hol ⟨2025, 11, 20⟩ (Date.toDays ⟨2026, 1, 10⟩)
-- Provisional duties of 6 months from 11 July 2026 run until 11 January 2027.
#guard Date.ofDays (provisionalLastDay ⟨2026, 7, 11⟩ .sixMonths) == ⟨2027, 1, 11⟩
-- Definitive measure from 12 January 2027: five years to 12 January 2032; review requests by
-- 12 October 2031.
#guard Date.ofDays (expiryDay ⟨2027, 1, 12⟩) == ⟨2032, 1, 12⟩
#guard Date.ofDays (reviewRequestDeadline ⟨2027, 1, 12⟩) == ⟨2031, 10, 12⟩

end EuLaw.Trade.Timeline
