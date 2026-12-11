import EuLawLean.Competition.Fines

/-!
# Regulation (EEC) No 2988/74: limitation periods in transport and competition

## Sources

* Council Regulation (EEC) No 2988/74 of 26 November 1974 concerning limitation periods in
  proceedings and the enforcement of sanctions under the rules of the European Economic
  Community relating to transport and competition, OJ L 319, 29.11.1974, p. 1, CELEX
  31974R2988, ELI <http://data.europa.eu/eli/reg/1974/2988/oj>.
* Latest consolidated version 01974R2988-20040501, retrieved from CELLAR on 11 December 2026,
  <http://publications.europa.eu/resource/celex/01974R2988-20040501>. Only amending act:
  Council Regulation (EC) No 1/2003 (OJ L 1, 4.1.2003, p. 1), whose Art. 37 inserted Art. 7a,
  applicable from 1 May 2004 (Art. 45 of Reg 1/2003). Arts. 1 to 7 and 8 are unamended since
  1974. CELLAR records no later consolidated version and no later amending act.
* Time limits are computed with Regulation (EEC, Euratom) No 1182/71 (`EuLaw.Time.Reg1182_71`).

## Legal status on 11 December 2026

The Regulation is in force. Art. 7a takes measures under Regulation 1/2003 out of its scope:
for those measures, limitation is governed by Arts. 25 and 26 of Regulation 1/2003, which
reproduce Arts. 1 to 6 of this Regulation (proved below for Art. 25: `expiry_eq_reg1_2003`). The Regulation keeps governing the other EU transport and competition
rules under which the Commission imposes fines or penalties, such as Regulation No 11 of 1960
on discrimination in transport rates and conditions (cited in its recitals; still in force).

## Modelled

* Art. 1: three years for infringements concerning applications or notifications, requests
  for information or investigations; five years otherwise; start on the day of the
  infringement or, if continuing or repeated, on the day it ceases.
* Art. 2: interruption by any investigative action, effective from its notification to at
  least one participating undertaking, for all participants; fresh start; absolute limit of
  twice the period, extended by suspension.
* Art. 3: suspension while the decision is the subject of proceedings before the Court.
* Art. 4: five years for enforcement, from the day the decision becomes final.
* Art. 5: interruption of enforcement limitation by a decision varying the amount or refusing
  variation, or by an enforcement action; fresh start, and no absolute limit.
* Art. 6: suspension while time to pay is allowed or enforcement is suspended by the Court.
* Art. 7: application to infringements committed before entry into force.
* Art. 7a: exclusion of measures under Regulation 1/2003.
* Art. 8: entry into force on 1 January 1975.

## Assumptions

* Periods in years end, under Arts. 3(1) and 3(2)(c) of Reg 1182/71, on the same date of the
  year of expiry (`Period.years`). As in `EuLaw.Competition.Antitrust.Fines`, the Art. 3(4)
  roll-over to the next working day is not applied.
* Interruptions are given in chronological order. An interruption counts only if it falls
  while the period is still running (Art. 2(3), Art. 5(2): a period that has expired cannot be
  interrupted).
* Suspension is counted in days: a suspension interval runs from its first day (lodging of the
  action, grant of time to pay) to its last day, exclusive. Intervals do not overlap.
* In proceedings (Art. 3) suspension can only follow a Commission decision, so it is added to
  the final limit, as in `EuLaw.Competition.Antitrust.Fines`. In enforcement (Art. 6) the
  suspension days count where they fall: days between the running start and an interruption
  extend the window in which that interruption counts; days after the last effective
  interruption extend the final limit; days before it are spent, since the interruption starts
  a full period afresh. Suspension intervals are taken to lie within the running period.
* Which rules other than Regulation 1/2003 still fall under the Regulation is an input
  (`Regime`); Regulation No 11 is the case named in the recitals. Whether the Commission's
  fines under Art. 14 of the Merger Regulation 139/2004, which has no limitation rule of its
  own, fall under it is not settled by the text and is left open (`Regime.other`).
-/

namespace EuLaw.Competition.Reg2988_74

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Competition.Antitrust

/-! ## Arts. 7, 7a and 8: scope in time and exclusion -/

/-- Art. 8: entry into force on 1 January 1975. -/
def entryIntoForce : Date := ⟨1975, 1, 1⟩

/-- The rules under which the Commission acts. -/
inductive Regime where
  /-- Regulation No 11 (1960), discrimination in transport rates and conditions. -/
  | reg11
  /-- Measures taken before 1 May 2004 under the implementing regulations of the competition
      rules that Regulation 1/2003 replaced, such as Regulation No 17. -/
  | pre2004
  /-- Regulation 1/2003 (Arts. 101 and 102 TFEU, including transport). -/
  | reg1_2003
  /-- Any other EU transport or competition rule under which the Commission imposes fines or
      penalties. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 7a and Art. 8: does the Regulation govern a measure taken under `r` on day `d`?
    Not before 1 January 1975; never for measures under Regulation 1/2003. -/
def applies (r : Regime) (d : Date) : Bool :=
  decide (entryIntoForce ≤ d) && r != .reg1_2003

/-- Art. 7: the date of the infringement is irrelevant, so infringements committed before
    1 January 1975 are covered too. The infringement date is accepted and ignored. -/
def appliesToInfringement (r : Regime) (_committed : Date) (measure : Date) : Bool :=
  applies r measure

/-- Art. 7a: measures under Regulation 1/2003 are never governed by this Regulation. -/
theorem excludes_reg1_2003 (d : Date) : applies .reg1_2003 d = false := by
  simp [applies]

/-- Art. 8: nothing is governed before 1 January 1975. -/
theorem not_before_entry (r : Regime) {d : Date} (h : d < entryIntoForce) :
    applies r d = false := by
  have h' : ¬ entryIntoForce ≤ d := fun hle => by
    have a : entryIntoForce.toDays ≤ d.toDays := hle
    have b : d.toDays < entryIntoForce.toDays := h
    omega
  unfold applies
  rw [decide_eq_false h']
  rfl

/-- Art. 7: an infringement committed before entry into force is governed as soon as the
    measure itself falls within the Regulation. -/
theorem old_infringements_covered (r : Regime) (committed measure : Date)
    (h : applies r measure = true) : appliesToInfringement r committed measure = true := h

/-! ## Periods and interruptions -/

/-- Day number of the last day of a period of `n` years running from `d` (Reg 1182/71,
    Art. 3(2)(c)). -/
def yearsEnd (n : Nat) (d : Date) : Nat := (Period.years n).lastDay d

/-- A suspension interval: from its first day, inclusive, to its last day, exclusive. -/
structure Interval where
  start : Date
  stop : Date
  deriving Repr

/-- Number of days in an interval. -/
def Interval.days (i : Interval) : Nat := i.stop.toDays - i.start.toDays

/-- Total days of a list of non-overlapping intervals. -/
def totalDays : List Interval → Nat
  | [] => 0
  | i :: is => i.days + totalDays is

/-- Days of an interval between day numbers `lo` (inclusive) and `hi` (exclusive). -/
def Interval.between (i : Interval) (lo hi : Nat) : Nat :=
  min i.stop.toDays hi - max i.start.toDays lo

/-- Days of an interval from day number `lo` on. -/
def Interval.from (i : Interval) (lo : Nat) : Nat := i.stop.toDays - max i.start.toDays lo

/-- Suspended days between `lo` and `hi`. -/
def suspendedBetween : List Interval → Nat → Nat → Nat
  | [], _, _ => 0
  | i :: is, lo, hi => i.between lo hi + suspendedBetween is lo hi

/-- Suspended days from `lo` on. -/
def suspendedFrom : List Interval → Nat → Nat
  | [], _ => 0
  | i :: is, lo => i.from lo + suspendedFrom is lo

/-- Arts. 2(3) and 5(2): the day from which the running period counts. Each interruption
    starts time running afresh, provided it falls while the period of `n` years, extended by
    the days suspended under `s` since the running start, is still running. -/
def anchor (n : Nat) (s : List Interval) : Date → List Date → Date
  | a, [] => a
  | a, i :: is =>
      if a ≤ i ∧ i.toDays ≤ yearsEnd n a + suspendedBetween s a.toDays i.toDays then
        anchor n s i is
      else anchor n s a is

/-! ## Art. 1: limitation periods in proceedings -/

/-- Art. 1(1): the infringed provision. -/
inductive Kind where
  /-- Art. 1(1)(a): applications or notifications of undertakings or associations. -/
  | applicationsOrNotifications
  /-- Art. 1(1)(a): requests for information. -/
  | requestsForInformation
  /-- Art. 1(1)(a): the carrying out of investigations. -/
  | investigations
  /-- Art. 1(1)(b): all other infringements. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(1)(a), (b): three or five years. -/
def Kind.years : Kind → Nat
  | .other => 5
  | _ => 3

/-- The corresponding category of Art. 25(1) of Regulation 1/2003. -/
def Kind.toReg1 : Kind → Fines.Kind
  | .other => .substantive
  | _ => .procedural

/-- Art. 1(2): the infringement. -/
structure Infringement where
  kind : Kind
  /-- The day on which the infringement is committed. -/
  committed : Date
  /-- For a continuing or repeated infringement, the day on which it ceases. -/
  ceased : Option Date := none
  deriving Repr

/-- Art. 1(2): the day time begins to run. -/
def Infringement.start (i : Infringement) : Date := i.ceased.getD i.committed

/-! ## Art. 2: interruption in proceedings -/

/-- Art. 2(1), second subparagraph: actions which interrupt the period. The list is not
    exhaustive ("in particular"): any action for the preliminary investigation or proceedings
    interrupts it. -/
inductive Action where
  /-- (a) written request for information, or decision requiring the information. -/
  | requestForInformation
  /-- (b) written authorisation to investigate, or decision ordering an investigation. -/
  | investigationAuthorisation
  /-- (c) commencement of proceedings by the Commission. -/
  | commencement
  /-- (d) notification of the statement of objections. -/
  | statementOfObjections
  /-- Any other action of the Commission, or of a Member State at its request, for the
      preliminary investigation or proceedings. -/
  | otherInvestigativeAction
  deriving DecidableEq, Repr

/-- An interrupting action and the days on which it was notified to participating
    undertakings. -/
structure Interruption where
  action : Action
  /-- Days of notification to undertakings or associations that participated in the
      infringement. -/
  notified : List Date
  deriving Repr

/-- Earliest of a list of dates (none for the empty list). -/
def earliest : List Date → Option Date
  | [] => none
  | d :: ds =>
      match earliest ds with
      | none => some d
      | some e => if d ≤ e then some d else some e

/-- Art. 2(1): the interruption takes effect on the day the action is notified to at least
    one participating undertaking; an action never notified to any participant has no
    effect. -/
def Interruption.effective (x : Interruption) : Option Date := earliest x.notified

/-- The facts of a limitation question in proceedings. -/
structure Proceedings where
  infringement : Infringement
  /-- Art. 2: interrupting actions, in chronological order of effect. -/
  interruptions : List Interruption := []
  /-- Art. 3: periods during which the Commission decision is before the Court of Justice. -/
  courtProceedings : List Interval := []
  deriving Repr

/-- Art. 2(1): effective interruption days. -/
def Proceedings.interruptionDates (p : Proceedings) : List Date :=
  p.interruptions.filterMap Interruption.effective

/-- Art. 3: days of suspension. -/
def Proceedings.suspensionDays (p : Proceedings) : Nat := totalDays p.courtProceedings

/-- Art. 2(3): last day of the absolute period, twice the limitation period, before
    suspension. -/
def Proceedings.absoluteEnd (p : Proceedings) : Nat :=
  yearsEnd (2 * p.infringement.kind.years) p.infringement.start

/-- Arts. 1 to 3: day number of the last day on which a fine or penalty may be imposed. -/
def Proceedings.expiry (p : Proceedings) : Nat :=
  min (yearsEnd p.infringement.kind.years
        (anchor p.infringement.kind.years [] p.infringement.start p.interruptionDates))
      p.absoluteEnd
    + p.suspensionDays

/-- A fine or penalty imposed on day `d` comes too late. -/
def Proceedings.timeBarred (p : Proceedings) (d : Date) : Bool := decide (p.expiry < d.toDays)

/-- Art. 2(2): the interruption applies for all participants; the limit for an undertaking
    does not depend on which participant was notified. -/
def Proceedings.expiryFor (p : Proceedings) (_undertaking : String) : Nat := p.expiry

/-! ## Arts. 4 to 6: limitation for the enforcement of sanctions -/

/-- Art. 5(1): what interrupts the enforcement period. -/
inductive EnforcementStep where
  /-- (a) notification of a decision varying the original amount. -/
  | variation
  /-- (a) notification of a decision refusing an application for variation. -/
  | refusalOfVariation
  /-- (b) any action of the Commission, or of a Member State at its request, to enforce
      payment. -/
  | enforcementAction
  deriving DecidableEq, Repr

/-- The facts of a limitation question in enforcement. -/
structure Enforcement where
  /-- Art. 4(2): the day the decision imposing the fine or penalty becomes final. -/
  final : Date
  /-- Art. 5: interrupting steps and their dates, in chronological order. -/
  steps : List (EnforcementStep × Date) := []
  /-- Art. 6(a): periods for which time to pay is allowed. -/
  timeToPay : List Interval := []
  /-- Art. 6(b): periods during which enforcement is suspended by the Court of Justice. -/
  courtSuspension : List Interval := []
  deriving Repr

/-- Art. 4(1): five years. -/
def enforcementYears : Nat := 5

/-- Art. 6: the periods of suspension. -/
def Enforcement.suspension (e : Enforcement) : List Interval := e.timeToPay ++ e.courtSuspension

/-- Art. 6: total days of suspension. -/
def Enforcement.suspensionDays (e : Enforcement) : Nat := totalDays e.suspension

/-- Arts. 5 and 6: the day from which the running period counts. -/
def Enforcement.anchor (e : Enforcement) : Date :=
  Reg2988_74.anchor enforcementYears e.suspension e.final (e.steps.map Prod.snd)

/-- Arts. 4 to 6: day number of the last day on which the decision may still be enforced.
    No absolute limit: Art. 5(2) has no equivalent of the second sentence of Art. 2(3). -/
def Enforcement.expiry (e : Enforcement) : Nat :=
  yearsEnd enforcementYears e.anchor + suspendedFrom e.suspension e.anchor.toDays

/-- Enforcement on day `d` comes too late. -/
def Enforcement.timeBarred (e : Enforcement) (d : Date) : Bool := decide (e.expiry < d.toDays)

/-! ## Theorems: Art. 1 -/

/-- Art. 1(1): the limitation period is three or five years. -/
theorem years_three_or_five (k : Kind) : k.years = 3 ∨ k.years = 5 := by
  cases k <;> simp [Kind.years]

/-- Art. 1(1)(a): applications and notifications get the short period, unlike Art. 25(1)(a)
    of Regulation 1/2003, which no longer has a notification system. -/
theorem notifications_three_years : Kind.applicationsOrNotifications.years = 3 := rfl

/-- Art. 1(2): a continuing infringement never starts the period before the day it ceases. -/
theorem start_of_continuing (i : Infringement) (c : Date) (h : i.ceased = some c) :
    i.start = c := by
  simp [Infringement.start, h]

/-! ## Theorems: Arts. 2 and 3 -/

/-- The period of a kind is the period of the matching category of Art. 25(1) of
    Regulation 1/2003. -/
theorem years_eq_reg1 (k : Kind) : k.years = k.toReg1.limitationYears := by
  cases k <;> rfl

/-- The anchor of this Regulation with no slack is the anchor of Art. 25 of Regulation
    1/2003. -/
theorem anchor_eq_reg1 (k : Fines.Kind) (is : List Date) :
    ∀ a, anchor k.limitationYears [] a is = Fines.anchor k a is := by
  induction is with
  | nil => intro a; rfl
  | cons i is ih =>
    intro a
    simp only [anchor, Fines.anchor, yearsEnd, Fines.ordinaryEnd, suspendedBetween, Nat.add_zero,
      ih]
    by_cases hc : a ≤ i ∧ i.toDays ≤ (Period.years k.limitationYears).lastDay a <;> simp [hc]

/-- The facts of a proceedings question, read as an Art. 25 question of Regulation 1/2003. -/
def Proceedings.toReg1 (p : Proceedings) : Fines.Limitation where
  kind := p.infringement.kind.toReg1
  start := p.infringement.start
  interruptions := p.interruptionDates
  suspensionDays := p.suspensionDays

/-- Arts. 1 to 3 of this Regulation and Art. 25 of Regulation 1/2003 give the same last day
    on the same facts: Regulation 1/2003 carried the rule over for Arts. 101 and 102 TFEU when
    Art. 7a took those measures out of this Regulation. -/
theorem expiry_eq_reg1_2003 (p : Proceedings) : p.expiry = p.toReg1.expiry := by
  unfold Proceedings.expiry Proceedings.absoluteEnd Fines.Limitation.expiry Proceedings.toReg1
  simp only
  rw [years_eq_reg1, anchor_eq_reg1]
  rfl

/-- Art. 2(3): whatever the interruptions, the period expires at the latest at twice the
    limitation period, extended by the suspension of Art. 3. -/
theorem expiry_le_absolute (p : Proceedings) :
    p.expiry ≤ p.absoluteEnd + p.suspensionDays := by
  unfold Proceedings.expiry
  have := Nat.min_le_right
    (yearsEnd p.infringement.kind.years
      (anchor p.infringement.kind.years [] p.infringement.start p.interruptionDates))
    p.absoluteEnd
  omega

/-- Art. 2(3): for infringements under Art. 1(1)(b), ten years plus suspension at most. -/
theorem ten_year_limit (p : Proceedings) (hk : p.infringement.kind = .other) :
    p.expiry ≤ yearsEnd 10 p.infringement.start + p.suspensionDays := by
  have := expiry_le_absolute p
  simp only [Proceedings.absoluteEnd, hk, Kind.years] at this
  exact this

/-- Art. 2(3): for infringements under Art. 1(1)(a), six years plus suspension at most. -/
theorem six_year_limit (p : Proceedings) (hk : p.infringement.kind ≠ .other) :
    p.expiry ≤ yearsEnd 6 p.infringement.start + p.suspensionDays := by
  have := expiry_le_absolute p
  have hy : p.infringement.kind.years = 3 := by
    cases h : p.infringement.kind <;> simp_all [Kind.years]
  simp only [Proceedings.absoluteEnd, hy] at this
  exact this

/-- Once time-barred, a fine stays time-barred. -/
theorem timeBarred_mono (p : Proceedings) {d e : Date} (h : d ≤ e)
    (hd : p.timeBarred d = true) : p.timeBarred e = true := by
  have h' : d.toDays ≤ e.toDays := h
  simp only [Proceedings.timeBarred, decide_eq_true_eq] at *
  omega

/-- Art. 2(1): an action notified to no participating undertaking does not interrupt the
    period. -/
theorem unnotified_no_effect (p : Proceedings) (a : Action) :
    ({ p with interruptions := p.interruptions ++ [⟨a, []⟩] } : Proceedings).expiry =
      p.expiry := by
  have h : List.filterMap Interruption.effective [⟨a, []⟩] = [] := rfl
  simp [Proceedings.expiry, Proceedings.interruptionDates, Proceedings.absoluteEnd,
    Proceedings.suspensionDays, h]

/-- Art. 2(2): every participant faces the same limit. -/
theorem same_for_all_participants (p : Proceedings) (u v : String) :
    p.expiryFor u = p.expiryFor v := rfl

/-- Art. 3: proceedings before the Court never shorten the period. -/
theorem court_extends (p : Proceedings) (i : Interval) :
    p.expiry ≤ ({ p with courtProceedings := i :: p.courtProceedings } : Proceedings).expiry := by
  simp only [Proceedings.expiry, Proceedings.suspensionDays, totalDays, Proceedings.absoluteEnd,
    Proceedings.interruptionDates]
  omega

/-- Arts. 2(3) and 3: interruptions never shorten the period. -/
theorem interruptions_extend (p : Proceedings) (hs : p.infringement.start.Valid)
    (hi : ∀ i ∈ p.interruptionDates, i.Valid) :
    ({ p with interruptions := [] } : Proceedings).expiry ≤ p.expiry := by
  have h := Fines.interruptions_extend p.toReg1 hs hi
  rw [expiry_eq_reg1_2003, expiry_eq_reg1_2003]
  exact h

/-! ## Theorems: Arts. 4 to 6 -/

/-- The anchor is one of the dates, valid, and never before the start. -/
theorem anchor_spec (n : Nat) (s : List Interval) (is : List Date) :
    ∀ a : Date, a.Valid → (∀ i ∈ is, i.Valid) →
      (anchor n s a is).Valid ∧ a.toDays ≤ (anchor n s a is).toDays := by
  induction is with
  | nil => intro a ha _; exact ⟨ha, Nat.le_refl _⟩
  | cons i is ih =>
    intro a ha hall
    have hi : i.Valid := hall i (List.mem_cons_self ..)
    have hrest : ∀ x ∈ is, x.Valid := fun x hx => hall x (List.mem_cons_of_mem _ hx)
    simp only [anchor]
    split
    · next hc =>
      have ⟨h1, h2⟩ := ih i hi hrest
      exact ⟨h1, Nat.le_trans hc.1 h2⟩
    · exact ih a ha hrest

/-- Art. 4: the decision can always be enforced for at least five years after it becomes
    final. -/
theorem enforcement_at_least_five_years (e : Enforcement) (hf : e.final.Valid)
    (hs : ∀ x ∈ e.steps, x.2.Valid) :
    yearsEnd enforcementYears e.final ≤ e.expiry := by
  have hall : ∀ i ∈ e.steps.map Prod.snd, i.Valid := by
    intro i hi
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hi
    exact hs x hx
  have ⟨hv, hle⟩ := anchor_spec enforcementYears e.suspension _ e.final hf hall
  have hm := lastDay_mono hf hv hle (Period.years enforcementYears)
  unfold Enforcement.expiry Enforcement.anchor yearsEnd
  omega

/-- Art. 6: suspension never shortens the enforcement period, absent interruptions. -/
theorem enforcement_suspension_extends (e : Enforcement) (i : Interval) (h : e.steps = []) :
    e.expiry ≤ ({ e with timeToPay := i :: e.timeToPay } : Enforcement).expiry := by
  simp only [Enforcement.expiry, Enforcement.anchor, Enforcement.suspension, h, List.map, anchor,
    List.cons_append, suspendedFrom]
  omega

/-- Once enforcement is time-barred, it stays so. -/
theorem enforcement_timeBarred_mono (e : Enforcement) {d f : Date} (h : d ≤ f)
    (hd : e.timeBarred d = true) : e.timeBarred f = true := by
  have h' : d.toDays ≤ f.toDays := h
  simp only [Enforcement.timeBarred, decide_eq_true_eq] at *
  omega

/-- A decision that became final on 1 June 2015 and is pursued by an enforcement action every
    four years. -/
def chainedEnforcement : Enforcement :=
  { final := ⟨2015, 6, 1⟩,
    steps := [(.enforcementAction, ⟨2019, 5, 1⟩), (.enforcementAction, ⟨2023, 4, 1⟩),
              (.enforcementAction, ⟨2027, 3, 1⟩)] }

/-- Art. 5(2), counterexample: unlike proceedings (Art. 2(3)), enforcement has no absolute
    limit. Chained enforcement actions keep the decision enforceable more than twice the
    five-year period after it became final. -/
theorem enforcement_no_absolute_limit :
    yearsEnd (2 * enforcementYears) chainedEnforcement.final + chainedEnforcement.suspensionDays
      < chainedEnforcement.expiry := by
  decide

end EuLaw.Competition.Reg2988_74
