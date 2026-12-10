import EuLawLean.AirPassenger.Basic
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2026/2202: reimbursement and rerouting

"Art. n" means Article n of Regulation (EC) No 261/2004 as amended by Regulation (EU) 2026/2202
(Art. 8 is replaced by Art. 1, point 10, of the amending act; Arts. 4, 5, 6 and 6b by points 5
to 8).

* Art. 8(1): on a disruption, the carrier offers, without undue delay, a choice between
  (a) reimbursement of the full ticket price and intermediation fees, automatically within seven
  calendar days from the passenger's choice; (b) rerouting at the earliest opportunity;
  (c) rerouting at a later date at the passenger's convenience.
  Second subparagraph: if the airport managing body activates its contingency plan (Art. 10a), the
  seven-day deadline may be extended to 30 calendar days.
* When the choice is owed: denied boarding (Art. 4(4)) and cancellation (Art. 5(2)) always;
  delay, when the delay at departure reaches five hours, reimbursement is offered (Art. 6(3));
  missed connection: rerouting (Art. 6b(1)), plus reimbursement if the carrier cannot reroute
  within five hours of the scheduled departure of the missed connecting flight (Art. 6b(2)).
* Art. 4(4): on denied boarding, reimbursement within seven calendar days *of the denied boarding*
  (derogation from Art. 8(1)(a)).
* Art. 8(3): if the carrier has not offered rerouting under comparable transport conditions
  within three hours of the passenger's choice to continue the journey, the passenger may arrange
  their own rerouting (for a cancellation, from the scheduled time of departure). The carrier
  reimburses necessary, reasonable and appropriate expenses up to 400 % of the full ticket price
  and intermediation fees, within 14 calendar days of the request (extendable to 30 if the
  contingency plan is activated).
* Art. 8(5): the passenger may switch to reimbursement or later rerouting until they accept the
  earliest rerouting offered or decide to reroute themselves.

Modelling choices and assumptions:
* Clock times are minutes on one common clock.
* Art. 8(3), second subparagraph ("In the case of a cancellation, the first subparagraph shall
  apply from the time of departure indicated on the passenger's ticket") is read as: for a
  cancellation the three hours run from the later of the choice and the scheduled departure.
* The contingency-plan extension of Art. 8(1) is read as not extending the seven days of Art. 4(4)
  (denied boarding), which is a separate derogation.
* Expenses passed to `selfRerouteReimbursement` are assumed already necessary, reasonable and
  appropriate; only the 400 % cap is modelled.
* Deadlines in calendar days are turned into dates with Regulation 1182/71 (Art. 3(3): calendar
  days count; Art. 3(4): a period ending on a weekend or holiday runs to the next working day).
  Whether Art. 3(4) applies to these private-law deadlines is an assumption; the raw number of
  days is also given.
-/

namespace EuLaw.AirPassenger.Reg2026_2202

/-- The three options of Art. 8(1), first subparagraph. -/
inductive Art8Option where
  /-- Point (a): reimbursement (with a return flight where relevant). -/
  | reimbursement
  /-- Point (b): rerouting at the earliest opportunity. -/
  | rerouteEarliest
  /-- Point (c): rerouting at a later date at the passenger's convenience. -/
  | rerouteLater
  deriving DecidableEq, Repr

/-- The disruption, with what decides the Art. 8 options. -/
inductive RerouteSituation where
  | deniedBoarding
  | cancellation
  /-- Delay at departure, in minutes. -/
  | delay (departureDelay : Minutes)
  /-- Missed connection: how long after the scheduled departure of the missed connecting flight
      the carrier can reroute the passenger. -/
  | missedConnection (rerouteAfter : Minutes)
  deriving DecidableEq, Repr

/-- Five hours: Art. 6(3) and Art. 6b(2). -/
def reimbursementThreshold : Minutes := hours 5

/-- Whether reimbursement under Art. 8(1)(a) must be offered. -/
def reimbursementOffered : RerouteSituation → Bool
  | .deniedBoarding => true
  | .cancellation => true
  | .delay d => d ≥ reimbursementThreshold
  | .missedConnection r => r > reimbursementThreshold

/-- Whether rerouting must be offered: always on denied boarding, cancellation and missed
    connection (Arts. 4(4), 5(2), 6b(1)); Art. 6 gives no rerouting right for a mere delay. -/
def reroutingOffered : RerouteSituation → Bool
  | .delay _ => false
  | _ => true

/-- The options the passenger must be offered. -/
def options (s : RerouteSituation) : List Art8Option :=
  match s with
  | .deniedBoarding | .cancellation =>
      [.reimbursement, .rerouteEarliest, .rerouteLater]
  | .delay _ => if reimbursementOffered s then [.reimbursement] else []
  | .missedConnection _ =>
      if reimbursementOffered s then [.reimbursement, .rerouteEarliest] else [.rerouteEarliest]

/-- Days for the carrier to reimburse the ticket: Art. 8(1), second subparagraph, and Art. 4(4).
    For denied boarding the period runs from the denied boarding, otherwise from the choice. -/
def reimbursementDays (s : RerouteSituation) (contingencyPlan : Bool) : Nat :=
  match s with
  | .deniedBoarding => 7
  | _ => if contingencyPlan then 30 else 7

/-- Art. 8(3): the self-rerouting cap, 400 % of the ticket price and intermediation fees. -/
def selfRerouteCap (ticketPrice : Euros) : Euros := 4 * ticketPrice

/-- Art. 8(3): what the carrier reimburses for a self-arranged rerouting. -/
def selfRerouteReimbursement (expenses ticketPrice : Euros) : Euros :=
  min expenses (selfRerouteCap ticketPrice)

/-- Art. 8(3): days to reimburse self-rerouting expenses, from the request. -/
def selfRerouteDays (contingencyPlan : Bool) : Nat := if contingencyPlan then 30 else 14

/-- Art. 8(3): the time limit for the carrier to offer rerouting. -/
def offerWindow : Minutes := hours 3

/-- The facts deciding whether the passenger may reroute themselves (Art. 8(3)). -/
structure SelfRerouteCase where
  cancellation : Bool
  /-- Scheduled departure, on the common clock. -/
  scheduledDeparture : Minutes
  /-- When the passenger told the carrier they want to continue the journey (Art. 8(1)(b)). -/
  choiceTime : Minutes
  /-- When the carrier offered rerouting under comparable transport conditions, if it did. -/
  offerTime : Option Minutes
  deriving DecidableEq, Repr

/-- When the three hours of Art. 8(3) start running. -/
def SelfRerouteCase.clockStart (c : SelfRerouteCase) : Minutes :=
  if c.cancellation then max c.choiceTime c.scheduledDeparture else c.choiceTime

/-- The carrier offered rerouting in time. -/
def SelfRerouteCase.offeredInTime (c : SelfRerouteCase) : Bool :=
  match c.offerTime with
  | none => false
  | some t => t ≤ c.clockStart + offerWindow

/-- Art. 8(3): at time `now`, the passenger may arrange their own rerouting. -/
def maySelfReroute (c : SelfRerouteCase) (now : Minutes) : Bool :=
  !c.offeredInTime && now ≥ c.clockStart + offerWindow

/-- Art. 8(5): the passenger may still switch to reimbursement or later rerouting. -/
def maySwitch (acceptedEarliest selfRerouted : Bool) : Bool := !acceptedEarliest && !selfRerouted

open EuLaw.Time in
/-- The last day for reimbursement, as a date (Regulation 1182/71, see the module note). -/
def reimbursementDeadline (hol : List Date) (event : Date) (s : RerouteSituation)
    (contingencyPlan : Bool) : Date :=
  Reg1182_71.periodEndDate hol event (.days (reimbursementDays s contingencyPlan))

open EuLaw.Time in
/-- The last day for reimbursing self-rerouting expenses, as a date. -/
def selfRerouteDeadline (hol : List Date) (request : Date) (contingencyPlan : Bool) : Date :=
  Reg1182_71.periodEndDate hol request (.days (selfRerouteDays contingencyPlan))

/-! ## Theorems -/

/-- Art. 8(3): the carrier never reimburses more than 400 % of the ticket price. -/
theorem selfReroute_le_cap (e p : Euros) : selfRerouteReimbursement e p ≤ 4 * p :=
  Nat.min_le_right _ _

/-- ... nor more than what the passenger spent. -/
theorem selfReroute_le_expenses (e p : Euros) : selfRerouteReimbursement e p ≤ e :=
  Nat.min_le_left _ _

/-- Below the cap, every euro spent is reimbursed. -/
theorem selfReroute_full_below_cap (e p : Euros) (h : e ≤ 4 * p) :
    selfRerouteReimbursement e p = e :=
  Nat.min_eq_left h

/-- Spending more never gets less back. -/
theorem selfReroute_mono {e₁ e₂ : Euros} (p : Euros) (h : e₁ ≤ e₂) :
    selfRerouteReimbursement e₁ p ≤ selfRerouteReimbursement e₂ p := by
  unfold selfRerouteReimbursement selfRerouteCap Euros at *
  omega

/-- A longer delay at departure never removes the reimbursement option. -/
theorem reimbursement_delay_mono {d₁ d₂ : Minutes} (h : d₁ ≤ d₂)
    (h1 : reimbursementOffered (.delay d₁) = true) :
    reimbursementOffered (.delay d₂) = true := by
  simp only [reimbursementOffered, decide_eq_true_eq] at *
  exact Nat.le_trans h1 h

/-- The contingency plan never shortens a deadline, and never makes it exceed 30 days. -/
theorem contingency_never_shortens (s : RerouteSituation) :
    reimbursementDays s false ≤ reimbursementDays s true ∧ reimbursementDays s true ≤ 30 := by
  cases s <;> simp [reimbursementDays]

/-- If the carrier offered a comparable rerouting within three hours, self-rerouting is never
    open. -/
theorem no_selfReroute_if_offered (c : SelfRerouteCase) (t : Minutes) (now : Minutes)
    (ho : c.offerTime = some t) (ht : t ≤ c.clockStart + offerWindow) :
    maySelfReroute c now = false := by
  simp [maySelfReroute, SelfRerouteCase.offeredInTime, ho, ht]

/-- Without any offer, self-rerouting opens exactly three hours after the clock starts. -/
theorem selfReroute_opens (c : SelfRerouteCase) (ho : c.offerTime = none) (now : Minutes) :
    maySelfReroute c now = decide (c.clockStart + offerWindow ≤ now) := by
  simp [maySelfReroute, SelfRerouteCase.offeredInTime, ho]

/-- Self-rerouting is never open before three hours have passed since the choice. -/
theorem selfReroute_not_before_three_hours (c : SelfRerouteCase) (now : Minutes)
    (h : now < c.choiceTime + hours 3) : maySelfReroute c now = false := by
  simp only [maySelfReroute, SelfRerouteCase.clockStart, offerWindow, hours,
    Bool.and_eq_false_iff] at *
  right
  unfold Minutes at *
  split <;> simp <;> omega

/-- On denied boarding and cancellation, all three options are offered. -/
theorem full_choice (s : RerouteSituation) (h : s = .deniedBoarding ∨ s = .cancellation) :
    options s = [.reimbursement, .rerouteEarliest, .rerouteLater] := by
  rcases h with h | h <;> subst h <;> rfl

end EuLaw.AirPassenger.Reg2026_2202
