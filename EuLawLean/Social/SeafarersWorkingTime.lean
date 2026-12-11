import EuLawLean.Time.Calendar
import EuLawLean.Social.WorkingTime

/-!
# Directive 1999/63/EC: working time of seafarers (ECSA and FST Agreement)

Source: Council Directive 1999/63/EC of 21 June 1999 concerning the Agreement on the
organisation of working time of seafarers concluded by the European Community Shipowners'
Association (ECSA) and the Federation of Transport Workers' Unions in the European Union (FST),
OJ L 167, 2.7.1999, p. 33, ELI <http://data.europa.eu/eli/dir/1999/63/oj>, CELEX 31999L0063.
Version used: the consolidated text 01999L0063-20090520, retrieved from CELLAR on 11 December 2026
(<http://publications.europa.eu/resource/celex/01999L0063-20090520>), which incorporates the
corrigendum C1 (on Clause 5(1)(b)(ii)) and Council Directive 2009/13/EC of 16 February 2009 (M1,
OJ L 124, 20.5.2009, p. 30), which replaced Clauses 1(3), 2(c) and (d), 6(1) to (3), 13 and 16. CELLAR records no later amending
act. The consolidated text dates M1 at its publication; the date from which Directive 2009/13
applies was not checked against its text and is not modelled. Pending proposals were not
checked against their text; none is modelled.

The Directive has four Articles; its substance is the Agreement in the Annex, cited here as
"Annex, Clause N".

Checked figures and rules:
* Art. 1: the Directive puts into effect the Agreement of 30 September 1998 set out in the Annex.
* Art. 2(1): Member States may maintain or introduce more favourable provisions. Art. 2(2):
  implementation is no ground for reducing the general level of protection, but other
  arrangements respecting the minimum requirements remain open (`changeLawful`).
* Art. 3(1): transposition by 30 June 2002, by legislation or by an agreement of management and
  labour, the Member State remaining able to guarantee the results. Art. 3(2): reference to the
  Directive.
* Art. 4: the Directive is addressed to the Member States.
* Annex, Clause 1(1): seafarers on every seagoing ship, public or private, registered in a Member
  State and ordinarily engaged in commercial maritime operations; a ship on two registers is
  deemed registered in the State whose flag it flies. Clause 1(2), (3): doubts settled by the
  competent authority.
* Annex, Clause 2: (a) hours of work, time during which the seafarer is required to do work on
  account of the ship; (b) hours of rest, time outside hours of work, not including short breaks;
  (c) seafarer, any person employed or engaged or working in any capacity on board.
* Annex, Clause 3: either a maximum number of hours of work or a minimum number of hours of rest
  is fixed, within the limits of Clause 5.
* Annex, Clause 4: normal working hours standard of an eight-hour day, one day of rest per week
  and rest on public holidays.
* Annex, Clause 5(1): (a) maximum hours of work of 14 hours in any 24-hour period and 72 hours in
  any seven-day period; or (b) minimum hours of rest of 10 hours in any 24-hour period and 77
  hours in any seven-day period. Clause 5(2): rest may be divided into no more than two periods,
  one of at least six hours; the interval between consecutive periods of rest does not exceed 14
  hours. Clause 5(3), (4): drills minimise the disturbance of rest; compensatory rest when rest is
  disturbed by call-outs. Clause 5(6): exceptions by authorised or registered collective
  agreement. Clause 5(7), (8): table of shipboard working arrangements, in a standardised format
  in the working language or languages of the ship and in English.
* Annex, Clause 6(1): night work of seafarers under 18 is prohibited; night covers at least nine
  hours starting no later than midnight and ending no earlier than 5 a.m. Clause 6(2): exceptions
  for effective training or the specific nature of the duty. Clause 6(3): work likely to
  jeopardise health or safety is prohibited under 18.
* Annex, Clause 7: the master may require any hours of work necessary for the immediate safety of
  the ship, persons on board or cargo, or to assist ships or persons in distress, and may suspend
  the schedule until the normal situation is restored; then an adequate period of rest.
* Annex, Clause 8: records of daily hours of work or rest, a copy endorsed by the master (or an
  authorised person) and the seafarer; Clause 9: examination and endorsement at intervals.
* Annex, Clause 10: manning; Clause 11: no person under 16 works on a ship; Clause 12: duties of
  shipowner and master; Clause 14: information on night workers; Clause 15: health and safety.
* Annex, Clause 13: medical certificate; valid for at most two years, one year under 18 (Clause
  13(9)(a)); colour vision at most six years (Clause 13(9)(b)); urgent permission without a valid
  certificate for at most three months, with an expired certificate of recent date (Clause
  13(10)); expiry during a voyage, in force until the next port of call, at most three months
  (Clause 13(11)).
* Annex, Clause 16: paid annual leave of at least 2.5 calendar days per month of employment, pro
  rata for incomplete months; no allowance in lieu except on termination.

Relation to Directive 2003/88/EC (`EuLaw.Social.WorkingTime`): its Art. 1(3), read on CELLAR in
this run, provides that it does not apply to seafarers as defined in Directive 1999/63/EC,
without prejudice to its Art. 2(8). The comparison theorems below set the two side by side.

No judgment of the Court of Justice is relied on. The only judgment CELLAR links to the act,
C-410/03 Commission v Italy, concerns Directive 1999/95/EC; its paragraph 4 quotes Clause 4 as
"no less favourable", which supports the reading of the consolidated text's "on less
favourable" below.

## Model

A record of a seafarer's time is a list of slots of `slotMinutes` minutes (default 60), from
00:00 of day 0. Each slot is work, emergency work under Clause 7, a short break or rest.

## Assumptions

* "Any 24-hour period" and "any seven-day period" (Clause 5(1)): every window of 24 hours (resp.
  seven days) that starts at a slot boundary and lies inside the record. Since every period
  starts and ends on a slot boundary, the hours of work or rest in a window are piecewise linear
  in its start, so their extremes are reached at slot boundaries and these windows are exhaustive.
  Records shorter than the window are not assessed for it.
* Clause 2(b): short breaks are neither hours of work nor hours of rest; what counts as a short
  break is an input.
* Clause 5(2) applies under both regimes of Clause 5(1) (its text is not tied to point (b)). It is
  read as: (i) in every 24-hour window at most two rest periods begin; (ii) every 24-hour window
  overlaps a rest period at least six hours long (whole length); (iii) every run of non-rest time
  between two rest periods lasts at most 14 hours. A rest period is a maximal run of rest slots.
  Truncating rest periods at the window edges would reject the 4-on/8-off and 6-on/6-off watches;
  this reading accepts them. Runs cut by the start or end of the record are taken at their visible
  length, and the leading and trailing non-rest runs of the record are not assessed under (iii).
* Clause 7: a window (or an interval under Clause 5(2)(iii)) that contains emergency work is not
  assessed against Clause 5, since the master may suspend the schedule until the normal situation
  is restored. Emergency work at night is not a Clause 6 infringement (Clause 7(1): "any hours of
  work necessary"). The adequacy of the rest afterwards (Clause 7(3)) is an input.
* Clause 4: the consolidated text reads "on a basis on less favourable"; read as "no less
  favourable" (as quoted in C-410/03, paragraph 4).
* Clause 6(1): a national night is given by its start, in minutes from midnight at the start of
  the evening's calendar day (1440 is midnight), and its length.
* Clause 13(9): a certificate issued on day D for N months is valid on the days before
  `D.addMonths N`. Shorter periods required by the duties or by STCW are an input.
* Clause 16: employment runs from `start` (included) to `finish` (excluded); full months are
  counted from `start` with `Date.addMonths`, and the incomplete month is pro rata over the length
  of the month-long period that follows the last full month. The minimum is compared exactly, in
  half-days, without rounding.
-/

namespace EuLaw.Social.SeafarersWorkingTime

open EuLaw.Time

/-! ## The Directive (Arts. 1 to 4) -/

/-- Art. 3(1): date by which the Directive is to be transposed, 30 June 2002. -/
def transpositionDeadline : Date := ⟨2002, 6, 30⟩

/-- Art. 3(1): the two ways of transposing the Directive. -/
inductive Transposition where
  /-- Laws, regulations and administrative provisions. -/
  | legislation
  /-- Measures introduced by management and labour by agreement. -/
  | agreement
  deriving DecidableEq, Repr

/-- Art. 3(1) and (2): the Directive is transposed in time if the measures are in force by
30 June 2002, refer to the Directive, and, where they are an agreement of management and labour,
the Member State is in a position to guarantee the results at any time. -/
def transposedInTime (inForce : Date) (how : Transposition) (referencesDirective : Bool)
    (canGuaranteeResults : Bool) : Bool :=
  decide (inForce ≤ transpositionDeadline) && referencesDirective &&
    (how == .legislation || canGuaranteeResults)

/-- Art. 4: the Directive is addressed to the Member States (it binds them, not shipowners
directly). Art. 1: it puts into effect the Agreement in the Annex. -/
def addressedToMemberStates : Bool := true

/-- Art. 2(2): implementing the Directive is never a ground for reducing the general level of
protection of workers. -/
def justifiesReduction : Bool := false

/-! ## Scope (Annex, Clauses 1 and 2) -/

/-- Annex, Clause 1(1): the facts about a ship that decide whether the Agreement applies. -/
structure Ship where
  /-- Seagoing (Clause 1(2): in case of doubt, decided by the competent authority). -/
  seagoing : Bool
  /-- Ordinarily engaged in commercial maritime operations. -/
  commercial : Bool
  /-- On the register of a Member State. -/
  registeredInMemberState : Bool
  /-- On the register of two States. -/
  dualRegister : Bool := false
  /-- The flag flown is that of a Member State. -/
  flagOfMemberState : Bool := false
  deriving DecidableEq, Repr

/-- Annex, Clause 1(1): a ship on two registers is deemed registered in its flag State. -/
def Ship.registered (s : Ship) : Bool :=
  if s.dualRegister then s.flagOfMemberState else s.registeredInMemberState

/-- Annex, Clause 1(1): the Agreement applies to seafarers on board every seagoing ship,
whether publicly or privately owned, registered in a Member State and ordinarily engaged in
commercial maritime operations. -/
def Ship.covered (s : Ship) : Bool := s.seagoing && s.commercial && s.registered

/-- Annex, Clause 2(c): any person employed or engaged or working in any capacity on board a
covered ship is a seafarer (Clause 1(3): doubts settled by the competent authority). -/
def isSeafarer (s : Ship) (worksOnBoard : Bool) : Bool := s.covered && worksOnBoard

/-! ## Records of time (Annex, Clauses 2, 7 and 8) -/

/-- Annex, Clause 2: what a seafarer is doing during one slot of the record. -/
inductive Activity where
  /-- Clause 2(a): hours of work. -/
  | work
  /-- Clause 7(1): hours of work required by the master in an emergency. -/
  | emergency
  /-- Clause 2(b): a short break, neither hours of work nor hours of rest. -/
  | shortBreak
  /-- Clause 2(b): hours of rest. -/
  | rest
  deriving DecidableEq, Repr

/-- Annex, Clause 2(a): hours of work (emergency work included). -/
def Activity.isWork : Activity → Bool
  | .work => true
  | .emergency => true
  | _ => false

/-- Annex, Clause 2(b): hours of rest. -/
def Activity.isRest : Activity → Bool
  | .rest => true
  | _ => false

/-- Annex, Clause 8(2): the interval at which time is recorded, in minutes. -/
structure Grid where
  slotMinutes : Nat := 60
  deriving DecidableEq, Repr

/-- Helper for Annex, Clause 5(1): slots in 24 hours. -/
def Grid.perDay (g : Grid) : Nat := WorkingTime.day / g.slotMinutes

/-- Helper for Annex, Clause 5(1): slots in seven days. -/
def Grid.perWeek (g : Grid) : Nat := 7 * g.perDay

/-- Helper for Annex, Clause 8(2): the slot length divides the day exactly. -/
def Grid.exact (g : Grid) : Bool := g.slotMinutes * g.perDay == WorkingTime.day

/-- Helper for Annex, Clause 5: the number of elements satisfying `p`. -/
def count {α : Type} (p : α → Bool) : List α → Nat
  | [] => 0
  | a :: as => (if p a then 1 else 0) + count p as

/-- Helper for Annex, Clause 5(1) ("any 24 hour period"): every window of `n` consecutive slots. -/
def windows {α : Type} (n : Nat) : List α → List (List α)
  | [] => []
  | a :: as => if n ≤ (a :: as).length then (a :: as).take n :: windows n as else []

/-- Annex, Clause 7(2): a window containing emergency work is not assessed. -/
def exempt (w : List Activity) : Bool := w.any (· == .emergency)

/-- Helper for Annex, Clause 5(1): every window of `n` slots is exempt or satisfies `ok`. -/
def everyWindow (n : Nat) (r : List Activity) (ok : List Activity → Bool) : Bool :=
  (windows n r).all (fun w => exempt w || ok w)

/-! ## Limits on hours of work or rest (Annex, Clauses 3 and 5) -/

/-- Annex, Clause 3: the Member State fixes either maximum hours of work or minimum hours of
rest. -/
inductive Regime where
  /-- Clause 5(1)(a). -/
  | maxWork
  /-- Clause 5(1)(b). -/
  | minRest
  deriving DecidableEq, Repr

/-- Annex, Clause 5(1): limits in minutes. -/
structure Limits where
  /-- Clause 5(1)(a)(i). -/
  maxWorkDay : Nat
  /-- Clause 5(1)(a)(ii). -/
  maxWorkWeek : Nat
  /-- Clause 5(1)(b)(i). -/
  minRestDay : Nat
  /-- Clause 5(1)(b)(ii). -/
  minRestWeek : Nat
  deriving DecidableEq, Repr

/-- Annex, Clause 5(1): 14 hours of work in any 24 hours and 72 in any seven days, or 10 hours of
rest in any 24 hours and 77 in any seven days. -/
def clause5 : Limits := ⟨840, 4320, 600, 4620⟩

/-- Art. 2(1) and Annex, Clause 5(1): national limits at least as protective as `base`. -/
def Limits.atLeastAsProtective (l base : Limits) : Bool :=
  l.maxWorkDay ≤ base.maxWorkDay && l.maxWorkWeek ≤ base.maxWorkWeek &&
    base.minRestDay ≤ l.minRestDay && base.minRestWeek ≤ l.minRestWeek

/-- Annex, Clause 5(6): limits are lawful if they respect Clause 5(1), or if a collective
agreement authorised or registered under national law permits an exception. -/
def limitsLawful (l : Limits) (collectiveAgreementException : Bool) : Bool :=
  collectiveAgreementException || l.atLeastAsProtective clause5

/-- Art. 2: whether a change of national limits from `before` to `after` is lawful. Art. 2(1):
    more favourable provisions may always be maintained or introduced. Art. 2(2), first
    sentence: implementing the Directive is never a ground for lowering the general level of
    protection. Art. 2(2), second sentence: Member States and management and labour may still,
    for other reasons, adopt different arrangements, provided the minimum requirements of the
    Directive (here the Clause 5(1) limits) are respected. -/
def changeLawful (before after : Limits) (groundIsImplementation : Bool) : Bool :=
  after.atLeastAsProtective clause5 &&
    (!groundIsImplementation || after.atLeastAsProtective before)

/-- Art. 2(1): a change that is at least as protective as a level already meeting Clause 5(1)
    is always lawful, whatever its ground. -/
theorem more_favourable_lawful (before after : Limits) (g : Bool)
    (hb : before.atLeastAsProtective clause5 = true)
    (ha : after.atLeastAsProtective before = true) : changeLawful before after g = true := by
  have h1 : after.atLeastAsProtective clause5 = true := by
    simp only [Limits.atLeastAsProtective, clause5, Bool.and_eq_true, decide_eq_true_eq] at hb ha ⊢
    obtain ⟨⟨⟨b1, b2⟩, b3⟩, b4⟩ := hb
    obtain ⟨⟨⟨a1, a2⟩, a3⟩, a4⟩ := ha
    have := of_decide_eq_true b1; have := of_decide_eq_true b2
    have := of_decide_eq_true b3; have := of_decide_eq_true b4
    exact ⟨⟨⟨decide_eq_true (by omega), decide_eq_true (by omega)⟩, decide_eq_true (by omega)⟩,
      decide_eq_true (by omega)⟩
  simp [changeLawful, h1, ha]

/-- Art. 2(2), first sentence: a reduction grounded on the implementation of the Directive is
    never lawful. -/
theorem no_reduction_by_implementation (before after : Limits)
    (h : after.atLeastAsProtective before = false) : changeLawful before after true = false := by
  simp [changeLawful, h]

/-- Art. 2(2), second sentence: the minimum requirements bind whatever the ground. -/
theorem minima_always_bind (before after : Limits) (g : Bool)
    (h : after.atLeastAsProtective clause5 = false) : changeLawful before after g = false := by
  simp [changeLawful, h]

/-- Art. 2(2), second sentence, non-vacuity: a reduction for another reason that stays within
    Clause 5(1) is lawful (from 12 to 14 hours of work a day, other limits unchanged). -/
theorem other_ground_reduction_ok :
    changeLawful ⟨720, 4320, 600, 4620⟩ ⟨840, 4320, 600, 4620⟩ false = true := by decide

/-- Annex, Clause 5(1)(a): hours of work within the maxima in every 24-hour and seven-day
window. -/
def maxWorkOk (g : Grid) (l : Limits) (r : List Activity) : Bool :=
  everyWindow g.perDay r (fun w => decide (count Activity.isWork w * g.slotMinutes ≤ l.maxWorkDay)) &&
  everyWindow g.perWeek r (fun w => decide (count Activity.isWork w * g.slotMinutes ≤ l.maxWorkWeek))

/-- Annex, Clause 5(1)(b): hours of rest at least the minima in every 24-hour and seven-day
window. -/
def minRestOk (g : Grid) (l : Limits) (r : List Activity) : Bool :=
  everyWindow g.perDay r (fun w => decide (l.minRestDay ≤ count Activity.isRest w * g.slotMinutes)) &&
  everyWindow g.perWeek r (fun w => decide (l.minRestWeek ≤ count Activity.isRest w * g.slotMinutes))

/-- Annex, Clause 5(1): the limit of the regime chosen under Clause 3. -/
def clause5_1Ok (g : Grid) (l : Limits) : Regime → List Activity → Bool
  | .maxWork, r => maxWorkOk g l r
  | .minRest, r => minRestOk g l r

/-- Annex, Clause 5(2): six hours, the minimum length of one of the rest periods. -/
def minLongRest : Nat := 360

/-- Annex, Clause 5(2): 14 hours, the maximum interval between consecutive rest periods. -/
def maxInterval : Nat := 840

/-- Annex, Clause 5(2): at most two rest periods. -/
def maxRestPeriods : Nat := 2

/-- Helper for Annex, Clause 5(2): a maximal run of rest (or of non-rest) slots. -/
structure Run where
  rest : Bool
  len : Nat
  emergency : Bool
  deriving DecidableEq, Repr

/-- Helper for Annex, Clause 5(2): the record as maximal runs of rest and non-rest time. -/
def runs : List Activity → List Run
  | [] => []
  | a :: as =>
    match runs as with
    | r :: more =>
      if a.isRest == r.rest then ⟨r.rest, r.len + 1, r.emergency || a == .emergency⟩ :: more
      else ⟨a.isRest, 1, a == .emergency⟩ :: r :: more
    | [] => [⟨a.isRest, 1, a == .emergency⟩]

/-- Annex, Clause 5(2): every non-rest run between two rest periods lasts at most 14 hours,
unless it contains emergency work (Clause 7(2)). -/
def intervalsOk (g : Grid) : List Run → Bool
  | [] => true
  | r1 :: tl =>
    (match tl with
      | r2 :: r3 :: _ =>
        !(r1.rest && !r2.rest && r3.rest) || r2.emergency ||
          decide (r2.len * g.slotMinutes ≤ maxInterval)
      | _ => true) && intervalsOk g tl

/-- Helper for Annex, Clause 5(2): one slot with whether a rest period begins there and whether
it belongs to a rest period of at least six hours. -/
structure Slot where
  act : Activity
  restStart : Bool
  longRest : Bool
  deriving DecidableEq, Repr

/-- Helper for Annex, Clause 5(2): marks the slots where a rest period begins. -/
def startMarks : Bool → List Activity → List Bool
  | _, [] => []
  | prevRest, a :: as => (a.isRest && !prevRest) :: startMarks a.isRest as

/-- Helper for Annex, Clause 5(2): marks the slots inside a rest period of at least six hours. -/
def longMarks (g : Grid) (rs : List Run) : List Bool :=
  rs.flatMap (fun r => List.replicate r.len (r.rest && decide (minLongRest ≤ r.len * g.slotMinutes)))

/-- Helper for Annex, Clause 5(2): the annotated record. -/
def annotate (g : Grid) (r : List Activity) : List Slot :=
  (r.zip ((startMarks false r).zip (longMarks g (runs r)))).map (fun x => ⟨x.1, x.2.1, x.2.2⟩)

/-- Annex, Clause 5(2), points (i) and (ii) of the reading in the Assumptions: in every 24-hour
window, at most two rest periods begin and some rest period of six hours or more overlaps it. -/
def divisionOk (g : Grid) (r : List Activity) : Bool :=
  (windows g.perDay (annotate g r)).all (fun w =>
    w.any (fun s => s.act == .emergency) ||
      (decide (count Slot.restStart w ≤ maxRestPeriods) && w.any Slot.longRest))

/-- Annex, Clause 5(2): division of rest and interval between rest periods. -/
def clause5_2Ok (g : Grid) (r : List Activity) : Bool :=
  divisionOk g r && intervalsOk g (runs r)

/-- Annex, Clauses 3 and 5(1), (2): the record complies with the regime and limits chosen. -/
def compliant (g : Grid) (l : Limits) (reg : Regime) (r : List Activity) : Bool :=
  clause5_1Ok g l reg r && clause5_2Ok g r

/-- Annex, Clauses 5(3) to (5): protection of rest against drills and call-outs (inputs). -/
structure RestProtection where
  /-- Clause 5(3): drills minimise disturbance of rest and do not induce fatigue. -/
  drillsMinimiseDisturbance : Bool
  /-- Clause 5(4): rest disturbed by call-outs while on call. -/
  restDisturbedByCallOuts : Bool
  /-- Clause 5(4): an adequate compensatory rest period is given. -/
  compensatoryRest : Bool
  deriving DecidableEq, Repr

/-- Annex, Clause 5(3), (4): drills minimise disturbance and disturbed rest is compensated. -/
def RestProtection.ok (p : RestProtection) : Bool :=
  p.drillsMinimiseDisturbance && (!p.restDisturbedByCallOuts || p.compensatoryRest)

/-- Annex, Clause 5(7), (8): the table of shipboard working arrangements. -/
structure ArrangementsTable where
  postedAccessibly : Bool
  /-- Clause 5(7)(a). -/
  scheduleAtSeaAndInPort : Bool
  /-- Clause 5(7)(b). -/
  limitsShown : Bool
  /-- Clause 5(8). -/
  standardisedFormat : Bool
  workingLanguage : Bool
  english : Bool
  deriving DecidableEq, Repr

/-- Annex, Clause 5(7), (8): the table is posted for every position, with the required content
and in the required languages. -/
def ArrangementsTable.ok (t : ArrangementsTable) : Bool :=
  t.postedAccessibly && t.scheduleAtSeaAndInPort && t.limitsShown && t.standardisedFormat &&
    t.workingLanguage && t.english

/-! ## Normal hours (Annex, Clause 4) -/

/-- Annex, Clause 4: the normal standard of an eight-hour day, in minutes. -/
def normalDay : Nat := 480

/-- Annex, Clause 4: one day of rest per week in the normal standard. -/
def normalRestDaysPerWeek : Nat := 1

/-- Annex, Clause 4: a collective agreement on normal hours is on a basis no less favourable than
the standard (an eight-hour day, a weekly rest day, rest on public holidays). -/
def normalHoursAgreementOk (dayMinutes restDaysPerWeek : Nat) (restOnPublicHolidays : Bool) :
    Bool :=
  decide (dayMinutes ≤ normalDay) && decide (normalRestDaysPerWeek ≤ restDaysPerWeek) &&
    restOnPublicHolidays

/-! ## Young seafarers (Annex, Clauses 6 and 11) -/

/-- Annex, Clause 11: minimum age for working on a ship. -/
def minimumAge : Nat := 16

/-- Annex, Clause 11: no person under 16 works on a ship. -/
def mayWorkOnShip (age : Nat) : Bool := decide (minimumAge ≤ age)

/-- Annex, Clause 6(1): a national definition of night, from `start` (minutes from midnight at
the start of the evening's calendar day, 1440 being midnight) for `length` minutes. -/
structure Night where
  start : Nat
  length : Nat
  deriving DecidableEq, Repr

/-- Annex, Clause 6(1): night covers at least nine hours, starting no later than midnight and
ending no earlier than 5 a.m. -/
def Night.valid (n : Night) : Bool :=
  decide (540 ≤ n.length) && decide (n.start ≤ 1440) && decide (1740 ≤ n.start + n.length)

/-- Annex, Clause 6(1): whether minute `m` of a day (0 to 1439) falls in the night. -/
def Night.contains (n : Night) (m : Nat) : Bool :=
  decide ((m + 1440 - n.start % 1440) % 1440 < n.length)

/-- Annex, Clause 6(1): whether slot `i` of the record overlaps the night (a slot is shorter than
a night, so it overlaps it iff its first or last minute is in it). -/
def slotInNight (g : Grid) (n : Night) (i : Nat) : Bool :=
  n.contains ((i * g.slotMinutes) % 1440) ||
    n.contains ((i * g.slotMinutes + g.slotMinutes - 1) % 1440)

/-- Annex, Clause 6(1): whether the record contains (non-emergency) work at night, from slot `i`. -/
def nightWork (g : Grid) (n : Night) : Nat → List Activity → Bool
  | _, [] => false
  | i, a :: as => (a == .work && slotInNight g n i) || nightWork g n (i + 1) as

/-- Annex, Clause 6(2): exceptions to the night work prohibition, granted by the competent
authority. -/
inductive NightException where
  /-- Clause 6(2)(a): effective training under established programmes would be impaired. -/
  | training
  /-- Clause 6(2)(b): the specific nature of the duty or a recognised training programme requires
  night duties, and the authority found, after consulting shipowners' and seafarers'
  organisations, that the work will not be detrimental to health or well-being. -/
  | specificDuty (consulted notDetrimental : Bool)
  deriving DecidableEq, Repr

/-- Annex, Clause 6(2): whether the exception is validly made. -/
def NightException.valid : NightException → Bool
  | .training => true
  | .specificDuty c d => c && d

/-- Annex, Clause 6(1), (2): night work of seafarers under 18 is prohibited, save a valid
exception. -/
def clause6Ok (g : Grid) (age : Nat) (n : Night) (exc : Option NightException)
    (r : List Activity) : Bool :=
  decide (18 ≤ age) || (match exc with | some e => e.valid | none => false) || !nightWork g n 0 r

/-- Annex, Clause 6(3): work likely to jeopardise health or safety (as determined nationally) is
prohibited under 18. -/
def hazardousWorkAllowed (age : Nat) (likelyToJeopardise : Bool) : Bool :=
  decide (18 ≤ age) || !likelyToJeopardise

/-! ## Emergencies (Annex, Clause 7) -/

/-- Annex, Clause 7(1): purposes for which the master may require any hours of work. -/
inductive EmergencyPurpose where
  | safetyOfShip
  | safetyOfPersonsOnBoard
  | safetyOfCargo
  | assistanceToDistress
  deriving DecidableEq, Repr

/-- Annex, Clause 7(1), (2): the master may require work as `emergency` only for an immediate
purpose of Clause 7(1), until the normal situation is restored. -/
def emergencyWorkAllowed (purpose : Option EmergencyPurpose) (normalSituationRestored : Bool) :
    Bool :=
  purpose.isSome && !normalSituationRestored

/-- Annex, Clause 7(3): a seafarer who worked in a scheduled rest period receives an adequate
period of rest as soon as practicable. -/
def clause7_3Ok (workedInScheduledRest adequateRestProvided : Bool) : Bool :=
  !workedInScheduledRest || adequateRestProvided

/-! ## Records (Annex, Clauses 8 and 9) -/

/-- Annex, Clause 8(1): hours of work and of rest, in minutes, on calendar day `d` of the record. -/
def dailyHours (g : Grid) (r : List Activity) (d : Nat) : Nat × Nat :=
  let w := (r.drop (d * g.perDay)).take g.perDay
  (count Activity.isWork w * g.slotMinutes, count Activity.isRest w * g.slotMinutes)

/-- Annex, Clauses 8 and 9: the record keeping duties. -/
structure RecordKeeping where
  /-- Clause 8(1): daily hours of work or rest are recorded. -/
  dailyRecords : Bool
  /-- Clause 8(1): the seafarer receives a copy. -/
  copyToSeafarer : Bool
  /-- Clause 8(1): endorsed by the master or a person authorised by the master. -/
  endorsedByMaster : Bool
  /-- Clause 8(1): endorsed by the seafarer. -/
  endorsedBySeafarer : Bool
  /-- Clause 8(2): format set taking into account international guidelines, in the languages of
  Clause 5(8). -/
  formatOk : Bool
  /-- Clause 8(3): national provisions and collective agreements kept on board. -/
  provisionsOnBoard : Bool
  /-- Clause 9: records examined and endorsed at appropriate intervals. -/
  examinedAtIntervals : Bool
  deriving DecidableEq, Repr

/-- Annex, Clauses 8 and 9: all record keeping duties are met. -/
def RecordKeeping.ok (k : RecordKeeping) : Bool :=
  k.dailyRecords && k.copyToSeafarer && k.endorsedByMaster && k.endorsedBySeafarer &&
    k.formatOk && k.provisionsOnBoard && k.examinedAtIntervals

/-- Annex, Clause 10(2): where records or other evidence show an infringement, measures (if
necessary revising the manning) are taken to avoid future infringements. -/
def remedialMeasuresRequired (infringementShown : Bool) : Bool := infringementShown

/-! ## Medical certificates (Annex, Clause 13) -/

/-- Annex, Clause 13(9)(a): maximum validity of a medical certificate in months: two years, one
year under 18. -/
def certificateMonths (under18 : Bool) : Nat := if under18 then 12 else 24

/-- Annex, Clause 13(9)(b): maximum validity of a colour vision certification, six years. -/
def colourVisionMonths : Nat := 72

/-- Annex, Clause 13(10)(a), (11): three months. -/
def graceMonths : Nat := 3

/-- Annex, Clause 13(9): validity in months, possibly shortened by the duties or by STCW. -/
def validityMonths (under18 : Bool) (shorter : Option Nat) : Nat :=
  match shorter with
  | some k => min k (certificateMonths under18)
  | none => certificateMonths under18

/-- Annex, Clause 13(9): the first day on which the certificate is no longer valid. -/
def certificateExpiry (issued : Date) (under18 : Bool) (shorter : Option Nat) : Date :=
  issued.addMonths (validityMonths under18 shorter)

/-- Annex, Clause 13(1), (9): the certificate is valid on `on`. -/
def certificateValid (issued on : Date) (under18 : Bool) (shorter : Option Nat) : Bool :=
  decide (issued ≤ on) && decide (on < certificateExpiry issued under18 shorter)

/-- Annex, Clause 13(10): an urgent permission to work without a valid certificate until the
next port lasts at most three months and needs an expired certificate of recent date. -/
def urgentPermissionOk (from_ upTo : Date) (expiredCertificateOfRecentDate : Bool) : Bool :=
  expiredCertificateOfRecentDate && decide (upTo ≤ from_.addMonths graceMonths)

/-- Annex, Clause 13(11): a certificate expiring during a voyage stays in force until the next
port of call with a qualified practitioner, but at most three months. -/
def voyageExtensionEnd (expiry nextPort : Date) : Date :=
  if nextPort ≤ expiry.addMonths graceMonths then nextPort else expiry.addMonths graceMonths

/-- Annex, Clause 13(12): certificates for international voyages are at least in English. -/
def certificateLanguageOk (internationalVoyages inEnglish : Bool) : Bool :=
  !internationalVoyages || inEnglish

/-! ## Paid annual leave (Annex, Clause 16) -/

/-- Annex, Clause 16: 2.5 calendar days per month, that is 5 half-days. -/
def halfDaysPerMonth : Nat := 5

/-- Annex, Clause 16: the leave granted (in half-days) reaches the minimum for `fullMonths`
complete months plus `extraDays` of an incomplete month of `monthDays` days, pro rata. -/
def leaveSufficient (grantedHalfDays fullMonths extraDays monthDays : Nat) : Bool :=
  decide (0 < monthDays) &&
    decide (halfDaysPerMonth * (fullMonths * monthDays + extraDays) ≤ grantedHalfDays * monthDays)

/-- Helper for Annex, Clause 16: the number of full months from `start` up to `finish`. -/
def fullMonthsFrom (start finish : Date) : Nat → Nat → Nat
  | 0, k => k
  | fuel + 1, k =>
    if (start.addMonths (k + 1)).toDays ≤ finish.toDays then fullMonthsFrom start finish fuel (k + 1)
    else k

/-- Annex, Clause 16: full months of employment, days of the incomplete month, and the length of
that month-long period. -/
def employment (start finish : Date) : Nat × Nat × Nat :=
  let k := fullMonthsFrom start finish ((finish.year - start.year + 1) * 12) 0
  let a := (start.addMonths k).toDays
  (k, finish.toDays - a, (start.addMonths (k + 1)).toDays - a)

/-- Annex, Clause 16: the leave granted for employment from `start` to `finish` (excluded) is at
least the minimum. -/
def leaveOk (start finish : Date) (grantedHalfDays : Nat) : Bool :=
  let e := employment start finish
  leaveSufficient grantedHalfDays e.1 e.2.1 e.2.2

/-- Annex, Clause 16, third sentence: the minimum leave may be replaced by an allowance in lieu
only on termination; the same rule as Art. 7(2) of Directive 2003/88/EC. -/
def allowanceInLieuAllowed (terminated : Bool) : Bool :=
  WorkingTime.allowanceInLieuAllowed terminated

/-! ## Properties -/

/-- Helper for Annex, Clause 5(1): every window has `n` slots. -/
theorem length_of_mem_windows {α : Type} {n : Nat} {l : List α} {w : List α}
    (h : w ∈ windows n l) : w.length = n := by
  induction l with
  | nil => simp [windows] at h
  | cons a as ih =>
    by_cases hn : n ≤ (a :: as).length
    · simp only [windows, hn, ↓reduceIte, List.mem_cons] at h
      rcases h with h | h
      · subst h
        simp only [List.length_take]
        omega
      · exact ih h
    · simp only [windows, hn, ↓reduceIte] at h
      simp at h

/-- Helper for Annex, Clause 5(1): a window only contains slots of the record. -/
theorem mem_of_mem_windows {α : Type} {n : Nat} {l : List α} {w : List α} {a : α}
    (h : w ∈ windows n l) (ha : a ∈ w) : a ∈ l := by
  induction l with
  | nil => simp [windows] at h
  | cons b bs ih =>
    by_cases hn : n ≤ (b :: bs).length
    · simp only [windows, hn, ↓reduceIte, List.mem_cons] at h
      rcases h with h | h
      · subst h
        exact List.mem_of_mem_take ha
      · exact List.mem_cons_of_mem _ (ih h)
    · simp only [windows, hn, ↓reduceIte] at h
      simp at h

/-- Helper for Annex, Clause 2: without short breaks, every slot is work or rest. -/
theorem count_work_add_rest (l : List Activity) (h : ∀ a ∈ l, a ≠ .shortBreak) :
    count Activity.isWork l + count Activity.isRest l = l.length := by
  induction l with
  | nil => rfl
  | cons a as ih =>
    have ha : a ≠ .shortBreak := h a (by simp)
    have hs := ih (fun b hb => h b (by simp [hb]))
    cases a <;> simp_all [count, Activity.isWork, Activity.isRest] <;> omega

/-- Helper for Annex, Clause 5(1): a weaker test on each window gives a weaker test overall. -/
theorem everyWindow_mono {n : Nat} {r : List Activity} {ok ok' : List Activity → Bool}
    (himp : ∀ w ∈ windows n r, ok w = true → ok' w = true)
    (h : everyWindow n r ok = true) : everyWindow n r ok' = true := by
  unfold everyWindow at *
  rw [List.all_eq_true] at *
  intro w hw
  have hw' := h w hw
  simp only [Bool.or_eq_true] at hw' ⊢
  rcases hw' with he | ho
  · exact Or.inl he
  · exact Or.inr (himp w hw ho)

/-- Annex, Clause 5(1): without short breaks, the maximum-hours regime implies the minimum-rest
regime whenever the maxima and minima add up to no more than the period (14 + 10 = 24 hours and
72 + 77 ≤ 168 hours for the figures of Clause 5(1)). -/
theorem maxWork_implies_minRest (g : Grid) (l : Limits) (r : List Activity)
    (hg : g.slotMinutes * g.perDay = WorkingTime.day)
    (hd : l.maxWorkDay + l.minRestDay ≤ WorkingTime.day)
    (hw : l.maxWorkWeek + l.minRestWeek ≤ 7 * WorkingTime.day)
    (hb : ∀ a ∈ r, a ≠ .shortBreak) (h : clause5_1Ok g l .maxWork r = true) :
    clause5_1Ok g l .minRest r = true := by
  simp only [clause5_1Ok, maxWorkOk, minRestOk, Bool.and_eq_true] at h ⊢
  obtain ⟨h1, h2⟩ := h
  constructor
  · refine everyWindow_mono ?_ h1
    intro w hw' hok
    have hlen := length_of_mem_windows hw'
    have hc := count_work_add_rest w (fun a ha => hb a (mem_of_mem_windows hw' ha))
    have hm : (count Activity.isWork w + count Activity.isRest w) * g.slotMinutes =
        WorkingTime.day := by
      rw [hc, hlen, Nat.mul_comm]; exact hg
    rw [Nat.add_mul] at hm
    simp only [decide_eq_true_eq] at hok ⊢
    omega
  · refine everyWindow_mono ?_ h2
    intro w hw' hok
    have hlen := length_of_mem_windows hw'
    have hc := count_work_add_rest w (fun a ha => hb a (mem_of_mem_windows hw' ha))
    have hm : (count Activity.isWork w + count Activity.isRest w) * g.slotMinutes =
        7 * WorkingTime.day := by
      rw [hc, hlen, Grid.perWeek, Nat.mul_assoc, Nat.mul_comm g.perDay, hg]
    rw [Nat.add_mul] at hm
    simp only [decide_eq_true_eq] at hok ⊢
    omega

/-- Annex, Clause 5(1): the figures of Clause 5(1) satisfy the hypotheses of
`maxWork_implies_minRest`. -/
theorem clause5_sums : clause5.maxWorkDay + clause5.minRestDay ≤ WorkingTime.day ∧
    clause5.maxWorkWeek + clause5.minRestWeek ≤ 7 * WorkingTime.day := by decide

/-- Art. 2(1): a record that respects stricter national limits respects Clause 5(1). -/
theorem stricter_limits_suffice (g : Grid) (l base : Limits) (reg : Regime) (r : List Activity)
    (hl : l.atLeastAsProtective base = true) (h : clause5_1Ok g l reg r = true) :
    clause5_1Ok g base reg r = true := by
  simp only [Limits.atLeastAsProtective, Bool.and_eq_true, decide_eq_true_eq] at hl
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hl
  cases reg <;>
    simp only [clause5_1Ok, maxWorkOk, minRestOk, Bool.and_eq_true] at h ⊢ <;>
    obtain ⟨ha, hb⟩ := h <;>
    exact ⟨everyWindow_mono (fun w _ hw => by simp only [decide_eq_true_eq] at hw ⊢; omega) ha,
      everyWindow_mono (fun w _ hw => by simp only [decide_eq_true_eq] at hw ⊢; omega) hb⟩

/-- Annex, Clause 5(6): limits respecting Clause 5(1) are lawful without any exception. -/
theorem clause5_lawful : limitsLawful clause5 false = true := by decide

/-- Helper for Annex, Clause 5: `k` copies of a daily pattern. -/
def repeatDays (k : Nat) (day : List Activity) : List Activity :=
  match k with
  | 0 => []
  | k + 1 => day ++ repeatDays k day

/-- Helper for Annex, Clause 5: `n` slots of the same activity. -/
def slots (a : Activity) (n : Nat) : List Activity := List.replicate n a

/-- Annex, Clause 5(1): seven days of 13 hours of work then 11 hours of rest. -/
def watch13on11off : List Activity := repeatDays 7 (slots .work 13 ++ slots .rest 11)

/-- Annex, Clause 5(1): the minimum-rest regime does not imply the maximum-hours regime. Seven
days of 13 hours of work and 11 of rest give 77 hours of rest (the minimum) but 91 hours of work
(above 72); Clause 5(2) is also met. -/
theorem minRest_not_implies_maxWork :
    compliant {} clause5 .minRest watch13on11off = true ∧
      compliant {} clause5 .maxWork watch13on11off = false := by
  set_option maxRecDepth 100000 in decide

/-- Annex, Clauses 2(b) and 5(1): two days, on a 30-minute grid, each of 6 hours of rest, 7.5
hours of work with a half-hour short break, 3 hours of rest and again 7.5 hours of work with a
half-hour short break: 14 hours of work, 1 hour of short breaks and 9 hours of rest a day. -/
def longDayWithBreaks : List Activity :=
  repeatDays 2 (slots .rest 12 ++ slots .work 8 ++ slots .shortBreak 1 ++ slots .work 6 ++
    slots .rest 6 ++ slots .work 8 ++ slots .shortBreak 1 ++ slots .work 6)

/-- Annex, Clauses 2(b) and 5(1): with short breaks, the maximum-hours regime does not imply the
minimum-rest regime either: 14 hours of work leave only 9 hours of rest. -/
theorem maxWork_not_implies_minRest :
    compliant ⟨30⟩ clause5 .maxWork longDayWithBreaks = true ∧
      compliant ⟨30⟩ clause5 .minRest longDayWithBreaks = false := by
  set_option maxRecDepth 100000 in decide

/-- Annex, Clause 5(1): the two regimes are not equivalent. -/
theorem regimes_not_equivalent :
    ∃ g r, compliant g clause5 .minRest r ≠ compliant g clause5 .maxWork r :=
  ⟨{}, watch13on11off, by rw [minRest_not_implies_maxWork.1, minRest_not_implies_maxWork.2]; decide⟩

/-- Annex, Clause 5: a 4-on/8-off watch for seven days meets both regimes (non-vacuity). -/
def watch4on8off : List Activity :=
  repeatDays 14 (slots .work 4 ++ slots .rest 8)

/-- Annex, Clause 5: the 4-on/8-off watch complies under either regime. -/
theorem watch4on8off_compliant :
    compliant {} clause5 .maxWork watch4on8off = true ∧
      compliant {} clause5 .minRest watch4on8off = true := by
  set_option maxRecDepth 100000 in decide

/-- Annex, Clause 7(2): a record of emergency work only is never an infringement of Clause 5. -/
theorem emergency_overrides :
    compliant {} clause5 .maxWork (slots .emergency 168) = true ∧
      compliant {} clause5 .minRest (slots .emergency 168) = true := by
  set_option maxRecDepth 100000 in decide

/-- Annex, Clause 6(1): every valid national night covers midnight to 5 a.m. -/
theorem night_covers_core (n : Night) (h : n.valid = true) (m : Nat) (hm : m < 300) :
    n.contains m = true := by
  simp only [Night.valid, Night.contains, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- Annex, Clause 6(1): a night of nine hours from 9 p.m. or from 8 p.m. (ending at 5 a.m.
exactly) is valid; from 7 p.m. it ends too early, and from 1 a.m. it starts too late. -/
theorem night_examples : (Night.valid ⟨1260, 540⟩ = true) ∧ (Night.valid ⟨1200, 540⟩ = true) ∧
    (Night.valid ⟨1140, 540⟩ = false) ∧ (Night.valid ⟨1500, 540⟩ = false) := by decide

/-- Annex, Clause 6(1): a seafarer of 18 or over is never caught by the night work
prohibition. -/
theorem adults_unaffected (g : Grid) (age : Nat) (h : 18 ≤ age) (n : Night)
    (e : Option NightException) (r : List Activity) : clause6Ok g age n e r = true := by
  simp [clause6Ok, h]

/-- Annex, Clause 11: 15-year-olds may not work on a ship, 16-year-olds may. -/
theorem minimum_age : mayWorkOnShip 15 = false ∧ mayWorkOnShip 16 = true := by decide

/-- Annex, Clause 16: more leave granted stays sufficient. -/
theorem leaveSufficient_mono {g g' m e d : Nat} (hg : g ≤ g')
    (h : leaveSufficient g m e d = true) : leaveSufficient g' m e d = true := by
  simp only [leaveSufficient, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, Nat.le_trans h.2 (Nat.mul_le_mul_right d hg)⟩

/-- Annex, Clause 16 and Art. 7 of Directive 2003/88/EC: twelve months give 30 calendar days
(60 half-days), more than the four weeks (28 calendar days) of Directive 2003/88. -/
theorem year_of_leave : halfDaysPerMonth * 12 = 2 * 30 ∧
    WorkingTime.minimumLeaveDays 7 < 30 := by decide

/-- Annex, Clause 16: no allowance in lieu while employment continues. -/
theorem no_allowance_while_employed : allowanceInLieuAllowed false = false := rfl

/-- Annex, Clause 5(1) and Art. 3 of Directive 2003/88/EC: the seafarers' minimum daily rest
(10 hours) is shorter than the 11 hours of Directive 2003/88, and the seafarers' weekly maximum of
72 hours (an absolute cap) exceeds its 48-hour average. -/
theorem compared_with_2003_88 : clause5.minRestDay < WorkingTime.dailyRest ∧
    WorkingTime.weeklyMax < clause5.maxWorkWeek := by decide

/-- Annex, Clause 13(9)(a): a certificate of a seafarer under 18 issued on 1 March 2026 lapses on
1 March 2027; an adult's on 1 March 2028. -/
theorem certificate_examples :
    certificateExpiry ⟨2026, 3, 1⟩ true none = ⟨2027, 3, 1⟩ ∧
      certificateExpiry ⟨2026, 3, 1⟩ false none = ⟨2028, 3, 1⟩ := by decide

/-- Art. 3(1): transposition in force on 1 July 2002 is late. -/
theorem late_transposition :
    transposedInTime ⟨2002, 7, 1⟩ .legislation true false = false := by decide

end EuLaw.Social.SeafarersWorkingTime
