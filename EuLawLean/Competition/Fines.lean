import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 1/2003: fines, periodic penalty payments and limitation periods

Sources, retrieved from CELLAR on 10 December 2026:
* Council Regulation (EC) No 1/2003, OJ L 1, 4.1.2003, p. 1, latest consolidated version
  02003R0001-20090701, <https://eur-lex.europa.eu/eli/reg/2003/1/2009-07-01/eng>.
  Amended by Regulations 411/2004, 1419/2006, 169/2009, 246/2009 and 487/2009 (transport scope
  and repeal provisions only); Arts. 23 to 26 are unamended. No amendment was adopted in 2024 to
  2026; on the pending revision, see `EuLaw.Competition.Antitrust`.
* Guidelines on the method of setting fines imposed pursuant to Article 23(2)(a) of Regulation
  No 1/2003, OJ C 210, 1.9.2006, p. 2 (2006/C 210/02), CELEX 52006XC0901(01), unamended.
* Commission Notice on Immunity from fines and reduction of fines in cartel cases, OJ C 298,
  8.12.2006, p. 17 (2006/C 298/11), CELEX 52006XC1208(04), as amended by 2015/C 256/01 (access to
  file and corporate statements only; points 8 and 26 unchanged).
* Commission Notice on the conduct of settlement procedures in cartel cases, OJ C 167, 2.7.2008,
  p. 1, CELEX 52008XC0702(01), as amended by 2015/C 256/02 (points 22, 27, 29 only; point 32
  unchanged).

## Art. 23 (fines)

* Art. 23(1): up to 1 % of the total turnover in the preceding business year for procedural
  infringements (incorrect or misleading information, Arts. 17 and 18; incomplete books or
  refusal of inspections, Art. 20; answers to questions, Art. 20(2)(e); broken seals).
* Art. 23(2): fines for infringing Art. 101 or 102 TFEU, contravening interim measures (Art. 8)
  or breaching binding commitments (Art. 9); for each undertaking and association, at most 10 %
  of its total turnover in the preceding business year; where the infringement of an association
  relates to the activities of its members, at most 10 % of the sum of the total turnover of each
  member active on the market affected.
* Art. 23(3): regard is had to gravity and duration.
* Art. 23(4): an insolvent association fined by reference to its members' turnover must call for
  contributions; failing that within the time-limit fixed, the Commission may require payment
  directly from undertakings whose representatives were members of the decision-making bodies
  concerned, and then, where necessary for full payment, from any member active on the market.
  Not from undertakings which show that they did not implement the infringing decision and
  either were not aware of it or actively distanced themselves before the investigation started.
  Each undertaking's liability does not exceed 10 % of its total turnover in the preceding
  business year.
* Art. 24(1): periodic penalty payments of at most 5 % of the average daily turnover in the
  preceding business year, per day. Art. 24(2): the definitive amount may be fixed lower.

## Art. 25 (limitation periods for the imposition of penalties)

* Art. 25(1): three years for infringements concerning requests for information or inspections;
  five years for all other infringements.
* Art. 25(2): time runs from the day of the infringement or, for continuing or repeated
  infringements, from the day it ceases.
* Art. 25(3) and (4): any action of the Commission or a national competition authority for the
  investigation interrupts the period, from the day it is notified to at least one participant,
  for all participants.
* Art. 25(5): each interruption starts time running afresh, but the period expires at the latest
  when a period equal to twice the limitation period has elapsed without a fine, extended by any
  suspension under Art. 25(6).
* Art. 25(6): suspended while the Commission decision is the subject of proceedings before the
  Court of Justice.

Correction to the brief: the absolute limit is twice the limitation period, so 10 years for
substantive infringements but 6 years for procedural ones; the brief's "10-year absolute cap"
holds for substantive infringements only.

## Fining Guidelines 2006

* Point 13: value of sales, normally in the last full business year of participation.
* Points 19, 21: basic amount: a proportion of the value of sales, up to 30 %, multiplied by
  the number of years. Point 23: hardcore cartels (horizontal price-fixing, market-sharing,
  output limitation) generally at the higher end of the scale.
* Point 24: periods of less than six months count as half a year; periods longer than six months
  but shorter than one year count as a full year.
* Point 25: for hardcore cartels, an additional amount (the "entry fee") of 15 % to 25 % of the
  value of sales, irrespective of duration; it may also be applied to other infringements.
* Point 28: aggravating circumstances, including repeat infringements: "increased by up to
  100 % for each such infringement established"; obstruction; leader or instigator.
* Point 29: mitigating circumstances (termination as soon as the Commission intervened, not for
  secret cartels; negligence; substantially limited involvement; cooperation outside the
  Leniency Notice; conduct authorised or encouraged by public authorities).
* Points 30, 31: specific increase for deterrence.
* Points 32, 33: the final amount does not exceed the Art. 23(2) maximum.
* Point 34: the Leniency Notice is applied after the legal maximum (Section E follows D).
* Point 35 (inability to pay), 36 (symbolic fines) and 37 (departures) are not modelled.

## Leniency Notice 2006

* Point 8: immunity for the first undertaking to submit evidence enabling a targeted inspection
  (8(a)) or a finding of infringement (8(b)); point 13: not for an undertaking that coerced
  others.
* Point 26: reductions for undertakings providing significant added value: first 30 to 50 %,
  second 20 to 30 %, subsequent up to 20 %.

## Settlement Notice 2008

* Point 32: the fine is reduced by 10 % after the 10 % cap has been applied; any specific
  increase for deterrence does not exceed a multiplication by two.
* Point 33: for leniency applicants, the settlement reduction is added to the leniency reward.

## Arithmetic and assumptions

* Amounts are natural numbers of euros; every division rounds down (in favour of the
  undertaking) and each computed amount uses a single division.
* Duration (point 24) is given in whole months, a started month counting as a full month; this
  gives the point 24 result exactly ("less than six months" and "longer than six months" both
  survive rounding up). Exactly six months is read as half a year (point 24 leaves the case
  open). Recent Commission decisions often use a pro rata multiplier per month or day instead
  (more favourable to the undertaking); `monthsMultiplier` represents that practice.
* Aggravating and mitigating percentages are added and subtracted on the basic amount (Commission
  practice); the deterrence multiplier is a percentage (100: none).
* Art. 23(2) third subparagraph is read as replacing the association's own cap where the
  infringement relates to the members' activities.
* Art. 25 periods in years end on the same date as the starting event under Reg 1182/71
  Art. 3(2)(c) (`Period.lastDay`); the Art. 3(4) extension to a working day is not applied.
  Interruptions are given in chronological order; an interruption notified after the running
  period has expired has no effect. A suspension (Art. 25(6)) is given as a number of days and
  added to the final expiry day, which assumes it arises while the period runs (as is the case
  for court proceedings against a fining decision before its re-adoption).
* Art. 26 (enforcement limitation, five years) is not modelled; nor are fines on natural persons
  (national law) and Directive (EU) 2019/1 (ECN+), whose Art. 15 sets a national maximum of at
  least 10 % of total worldwide turnover.
-/

namespace EuLaw.Competition.Antitrust.Fines

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 23: legal maxima -/

/-- Art. 23(1) or Art. 23(2). -/
inductive Kind where
  /-- Art. 23(1): procedural infringements (information requests, inspections). -/
  | procedural
  /-- Art. 23(2): Arts. 101 and 102 TFEU, interim measures, commitments. -/
  | substantive
  deriving DecidableEq, Repr

/-- The cap in percent of total turnover in the preceding business year. -/
def Kind.percent : Kind → Nat
  | .procedural => 1
  | .substantive => 10

/-- A member of an association of undertakings, for Art. 23(2) and 23(4). -/
structure Member where
  /-- Total turnover in the preceding business year, in euros. -/
  turnover : Nat
  /-- Active on the market affected by the infringement. -/
  activeOnMarket : Bool
  /-- Its representatives were members of the decision-making bodies concerned. -/
  onDecisionBody : Bool
  /-- It implemented the infringing decision of the association. -/
  implemented : Bool
  /-- It was aware of the infringing decision. -/
  aware : Bool
  /-- It actively distanced itself before the Commission started investigating. -/
  distancedBeforeInvestigation : Bool
  deriving DecidableEq, Repr

/-- Art. 23(4) fourth subparagraph: the member has shown that it did not implement the decision
    and either was not aware of it or distanced itself in time. -/
def Member.exempt (m : Member) : Bool :=
  !m.implemented && (!m.aware || m.distancedBeforeInvestigation)

/-- Who is fined. -/
inductive Addressee where
  /-- An undertaking with the given total turnover in the preceding business year. -/
  | undertaking (turnover : Nat)
  /-- An association with its own turnover; `relatesToMembers` if the infringement relates to
      the activities of its members (Art. 23(2) third subparagraph). -/
  | association (ownTurnover : Nat) (relatesToMembers : Bool) (members : List Member)
  deriving Repr

/-- Sum of the total turnover of the members active on the affected market. -/
def activeMembersTurnover (ms : List Member) : Nat :=
  ms.foldr (fun m acc => (if m.activeOnMarket then m.turnover else 0) + acc) 0

/-- Art. 23(1) and (2): the legal maximum of the fine. -/
def legalMaximum (k : Kind) : Addressee → Nat
  | .undertaking t => t * k.percent / 100
  | .association own rel ms =>
      if k = .substantive ∧ rel = true then activeMembersTurnover ms * 10 / 100
      else own * k.percent / 100

/-! ## Art. 23(4): payment by members of an insolvent association -/

/-- The successive stages of Art. 23(4). -/
inductive Stage where
  /-- Second subparagraph: undertakings represented in the decision-making bodies. -/
  | decisionBody
  /-- Third subparagraph: any member active on the affected market. -/
  | market
  deriving DecidableEq, Repr

/-- Art. 23(4), first subparagraph: an insolvent association must call for contributions
    if its fine was fixed by reference to members' turnover. -/
def mustCallForContributions (membersTurnoverUsed insolvent : Bool) : Bool :=
  membersTurnoverUsed && insolvent

/-- Art. 23(4), first and second subparagraphs: basic conditions for direct payment,
    assuming the Commission's time limit has elapsed. -/
def directPaymentAvailable (membersTurnoverUsed insolvent contributionsPaid : Bool) : Bool :=
  mustCallForContributions membersTurnoverUsed insolvent && !contributionsPaid

/-- Art. 23(4): whether payment may be required from a member at a given stage. -/
def mayBeRequired (s : Stage) (m : Member) : Bool :=
  !m.exempt && match s with
    | .decisionBody => m.onDecisionBody
    | .market => m.activeOnMarket

/-- Art. 23(4) last subparagraph: a member's liability cap. -/
def memberLiabilityCap (m : Member) : Nat := m.turnover * 10 / 100

/-- Art. 23(4): facts immediately before a proposed additional demand on one member
    for one association fine. All sums are in euros. The prior demand is an established
    demand under the second subparagraph, not merely a call for contributions by the
    association. On the same day the input records only steps already taken. -/
structure Recovery where
  membersTurnoverUsed : Bool
  insolvent : Bool
  contributionDeadline : Option Date
  contributionsPaidInTime : Bool
  demandDate : Date
  priorDecisionBodyDemand : Option Date := none
  necessaryForFullPayment : Bool := false
  fine : Nat
  /-- Amount already recovered on this fine from all sources. -/
  paid : Nat := 0
  /-- This member's existing liability on this fine, including amounts already paid.
      A repeated request for the same debt is not an additional demand. -/
  priorMemberLiability : Nat := 0
  deriving Repr

/-- Art. 23(4), second and third subparagraphs: the Commission's contribution deadline
    must have expired. For recovery on the market limb a demand on the first limb must
    already have been made, and recovery of the balance must be necessary. -/
def Recovery.stageAvailable (r : Recovery) (s : Stage) : Bool :=
  directPaymentAvailable r.membersTurnoverUsed r.insolvent r.contributionsPaidInTime &&
    r.contributionDeadline.any fun limit =>
      decide (limit < r.demandDate) && match s with
      | .decisionBody => true
      | .market => r.necessaryForFullPayment &&
          r.priorDecisionBodyDemand.any (fun d => decide (limit < d ∧ d ≤ r.demandDate))

/-- Art. 23(4): a new payment demand must respect both the outstanding balance and the
    member's remaining share of the 10% limit across both stages. -/
def demandLawful (s : Stage) (m : Member) (amount : Nat) (r : Recovery) : Bool :=
  r.stageAvailable s && mayBeRequired s m && decide (0 < amount) &&
    decide (r.paid + amount ≤ r.fine) &&
    decide (r.priorMemberLiability + amount ≤ memberLiabilityCap m)

/-! ## Art. 24: periodic penalty payments -/

/-- Art. 24(1): maximum per day, 5 % of average daily turnover (turnover divided by the days of
    the preceding business year). -/
def dailyPenaltyCap (turnover daysInBusinessYear : Nat) : Nat :=
  turnover * 5 / (100 * daysInBusinessYear)

/-- Art. 24(1): maximum for `days` days of non-compliance. -/
def periodicPenaltyCap (turnover daysInBusinessYear days : Nat) : Nat :=
  days * dailyPenaltyCap turnover daysInBusinessYear

/-- Art. 24(2): the definitive amount never exceeds the amount under the original decision. -/
def definitiveLawful (original definitive : Nat) : Bool := decide (definitive ≤ original)

/-! ## Fining Guidelines: basic amount -/

/-- Point 24: duration in half-years, from the duration in whole months (rounded up). -/
def halfYears (months : Nat) : Nat :=
  2 * (months / 12) + (if months % 12 = 0 then 0 else if months % 12 ≤ 6 then 1 else 2)

/-- Pro rata practice: the multiplier in twelfths of a year is the number of months. -/
def monthsMultiplier (months : Nat) : Nat := months

/-- Inputs of the basic amount (Section 1 of the Guidelines). -/
structure BasicInput where
  /-- Point 13: value of sales in euros. -/
  valueOfSales : Nat
  /-- Points 19 to 23: gravity, in percent of the value of sales. -/
  gravity : Nat
  /-- Point 24: duration of participation in whole months, a started month counting. -/
  months : Nat
  /-- Point 25: additional amount (entry fee), in percent of the value of sales. -/
  entryFee : Nat
  /-- Point 23: horizontal price-fixing, market-sharing or output limitation. -/
  hardcore : Bool
  deriving DecidableEq, Repr

/-- Points 21 and 25: gravity up to 30 %; entry fee of 15 to 25 % for hardcore cartels and at
    most 25 % otherwise. -/
def BasicInput.Valid (b : BasicInput) : Prop :=
  b.gravity ≤ 30 ∧ b.entryFee ≤ 25 ∧ (b.hardcore = true → 15 ≤ b.entryFee)

instance (b : BasicInput) : Decidable b.Valid := inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- Points 19 to 25: value of sales × gravity × years (in half-years) + entry fee. -/
def basicAmount (b : BasicInput) : Nat :=
  (b.valueOfSales * b.gravity * halfYears b.months + 2 * (b.valueOfSales * b.entryFee)) / 200

/-- The same with the pro rata multiplier (months as twelfths). -/
def basicAmountProRata (b : BasicInput) : Nat :=
  (b.valueOfSales * b.gravity * monthsMultiplier b.months + 12 * (b.valueOfSales * b.entryFee))
    / 1200

/-! ## Fining Guidelines: adjustments -/

/-- Point 28: aggravating circumstances, with the increase in percent of the basic amount. -/
inductive Aggravating where
  /-- One prior finding of infringement (by the Commission or an NCA): up to 100 %. -/
  | recidivism (pct : Nat)
  | obstruction (pct : Nat)
  | leader (pct : Nat)
  deriving DecidableEq, Repr

def Aggravating.pct : Aggravating → Nat
  | .recidivism p | .obstruction p | .leader p => p

/-- Point 28: up to 100 % for each prior infringement established. -/
def Aggravating.Valid : Aggravating → Prop
  | .recidivism p => p ≤ 100
  | _ => True

instance (x : Aggravating) : Decidable x.Valid := by
  cases x <;> unfold Aggravating.Valid <;> infer_instance

/-- Point 29: mitigating circumstances, with the reduction in percent of the basic amount. -/
inductive Mitigating where
  /-- Termination as soon as the Commission intervened (not for secret cartels). -/
  | termination (pct : Nat)
  | negligence (pct : Nat)
  | limitedInvolvement (pct : Nat)
  /-- Effective cooperation outside the Leniency Notice. -/
  | cooperation (pct : Nat)
  /-- Conduct authorised or encouraged by public authorities or legislation. -/
  | authorised (pct : Nat)
  deriving DecidableEq, Repr

def Mitigating.pct : Mitigating → Nat
  | .termination p | .negligence p | .limitedInvolvement p | .cooperation p | .authorised p => p

def Mitigating.isTermination : Mitigating → Bool
  | .termination _ => true
  | _ => false

/-- Section 2 adjustments. -/
structure Adjustments where
  aggravating : List Aggravating := []
  mitigating : List Mitigating := []
  /-- Points 30, 31: deterrence multiplier in percent (100: no increase). -/
  deterrence : Nat := 100
  deriving Repr

def Adjustments.aggPct (a : Adjustments) : Nat := (a.aggravating.map Aggravating.pct).sum
def Adjustments.mitPct (a : Adjustments) : Nat := (a.mitigating.map Mitigating.pct).sum

/-- Point 28 caps for recidivism; point 29 excludes termination for secret cartels; the
    deterrence multiplier never reduces the fine. -/
def Adjustments.Valid (a : Adjustments) (hardcore : Bool) : Prop :=
  (∀ x ∈ a.aggravating, x.Valid) ∧
  (hardcore = true → ∀ x ∈ a.mitigating, x.isTermination = false) ∧
  100 ≤ a.deterrence

instance (a : Adjustments) (h : Bool) : Decidable (a.Valid h) := by
  unfold Adjustments.Valid; infer_instance

/-- Points 27 to 31: the adjusted amount, before the legal maximum. -/
def adjustedAmount (basic : Nat) (a : Adjustments) : Nat :=
  basic * ((100 + a.aggPct) - a.mitPct) * a.deterrence / 10000

/-! ## Leniency and settlement -/

/-- Point 26 of the Leniency Notice: position among undertakings providing significant added
    value. -/
inductive Position where
  | first | second | subsequent
  deriving DecidableEq, Repr

/-- The position of the `n`-th applicant (counting from 1). -/
def Position.ofRank (n : Nat) : Position :=
  if n ≤ 1 then .first else if n = 2 then .second else .subsequent

/-- Point 26: the reduction band, in percent (lower, upper). -/
def Position.band : Position → Nat × Nat
  | .first => (30, 50)
  | .second => (20, 30)
  | .subsequent => (0, 20)

/-- The leniency treatment of one undertaking. -/
inductive Leniency where
  | none
  /-- Points 8 to 22: immunity from fines. -/
  | immunity
  /-- Points 23 to 26: a reduction of `pct` percent for the `rank`-th applicant. -/
  | reduction (rank : Nat) (pct : Nat)
  deriving DecidableEq, Repr

def Leniency.pct : Leniency → Nat
  | .none => 0
  | .immunity => 100
  | .reduction _ p => p

/-- Point 26: the reduction lies within the band of the applicant's position. -/
def Leniency.Valid : Leniency → Prop
  | .reduction n p =>
      1 ≤ n ∧ (Position.ofRank n).band.1 ≤ p ∧ p ≤ (Position.ofRank n).band.2
  | _ => True

instance (l : Leniency) : Decidable l.Valid := by
  cases l <;> unfold Leniency.Valid <;> infer_instance

/-- Point 13: an undertaking that coerced others cannot get immunity. -/
def immunityAvailable (firstToQualify coercer : Bool) : Bool := firstToQualify && !coercer

/-- Settlement Notice points 32 and 33: the total reduction, leniency plus 10 % for settlement,
    at most 100 %. -/
def totalReduction (l : Leniency) (settled : Bool) : Nat :=
  min 100 (l.pct + if settled then 10 else 0)

/-! ## The whole calculation -/

/-- A fine case for one addressee. -/
structure FineCase where
  addressee : Addressee
  basic : BasicInput
  adjustments : Adjustments := {}
  leniency : Leniency := .none
  settled : Bool := false
  deriving Repr

/-- All inputs within the Guidelines and Notices; for a settlement, a deterrence multiplier of at
    most 2 (Settlement Notice point 32). -/
def FineCase.Valid (c : FineCase) : Prop :=
  c.basic.Valid ∧ c.adjustments.Valid c.basic.hardcore ∧ c.leniency.Valid ∧
  (c.settled = true → c.adjustments.deterrence ≤ 200)

instance (c : FineCase) : Decidable c.Valid := by
  unfold FineCase.Valid; infer_instance

/-- Point 32: the amount after the Art. 23(2) maximum. -/
def FineCase.capped (c : FineCase) : Nat :=
  min (adjustedAmount (basicAmount c.basic) c.adjustments) (legalMaximum .substantive c.addressee)

/-- The final fine: the capped amount less leniency and settlement reductions. -/
def FineCase.fine (c : FineCase) : Nat :=
  c.capped * (100 - totalReduction c.leniency c.settled) / 100

/-! ## Art. 25: limitation periods -/

/-- Art. 25(1)(a), (b). -/
def Kind.limitationYears : Kind → Nat
  | .procedural => 3
  | .substantive => 5

/-- The facts relevant to limitation. -/
structure Limitation where
  kind : Kind
  /-- Art. 25(2): the day of the infringement, or of its cessation if continuing or repeated. -/
  start : Date
  /-- Art. 25(3): days of notification of interrupting actions, in chronological order. -/
  interruptions : List Date := []
  /-- Art. 25(6): days during which limitation is suspended. -/
  suspensionDays : Nat := 0
  deriving Repr

/-- Day number of the last day of the ordinary period running from `d`. -/
def ordinaryEnd (k : Kind) (d : Date) : Nat := (Period.years k.limitationYears).lastDay d

/-- Art. 25(5): last day of the absolute period, twice the limitation period, before
    suspension. -/
def absoluteEnd (k : Kind) (start : Date) : Nat :=
  (Period.years (2 * k.limitationYears)).lastDay start

/-- Art. 25(3), (5): the day from which the running period counts: the last interruption made
    while the period was still running. -/
def anchor (k : Kind) : Date → List Date → Date
  | a, [] => a
  | a, i :: is =>
      if a ≤ i ∧ i.toDays ≤ ordinaryEnd k a then anchor k i is else anchor k a is

/-- Day number of the last day on which a fine may still be imposed. -/
def Limitation.expiry (l : Limitation) : Nat :=
  min (ordinaryEnd l.kind (anchor l.kind l.start l.interruptions)) (absoluteEnd l.kind l.start)
    + l.suspensionDays

/-- A decision adopted on `d` comes too late. -/
def Limitation.timeBarred (l : Limitation) (d : Date) : Bool := decide (l.expiry < d.toDays)

/-! ## Theorems: legal maximum -/

/-- Art. 23(2) and point 32: the final fine never exceeds the legal maximum. -/
theorem fine_le_legalMaximum (c : FineCase) :
    c.fine ≤ legalMaximum .substantive c.addressee := by
  unfold FineCase.fine
  have h1 : c.capped * (100 - totalReduction c.leniency c.settled) / 100 ≤ c.capped := by
    apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm 100]
    exact Nat.mul_le_mul_left _ (Nat.sub_le _ _)
  exact Nat.le_trans h1 (Nat.min_le_right _ _)

/-- Art. 23(2): an undertaking's fine never exceeds 10 % of its total turnover. -/
theorem fine_le_ten_percent (c : FineCase) (t : Nat) (h : c.addressee = .undertaking t) :
    c.fine ≤ t * 10 / 100 := by
  have := fine_le_legalMaximum c
  rw [h] at this
  exact this

/-- The final fine never exceeds the amount computed before leniency and settlement. -/
theorem fine_le_capped (c : FineCase) : c.fine ≤ c.capped := by
  unfold FineCase.fine
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm 100]
  exact Nat.mul_le_mul_left _ (Nat.sub_le _ _)

/-- Point 8 of the Leniency Notice: immunity means no fine. -/
theorem fine_immunity (c : FineCase) (h : c.leniency = .immunity) : c.fine = 0 := by
  unfold FineCase.fine totalReduction
  rw [h]
  simp [Leniency.pct]

/-- A larger total reduction never gives a larger fine. -/
theorem fine_antitone_reduction (x r s : Nat) (h : r ≤ s) :
    x * (100 - s) / 100 ≤ x * (100 - r) / 100 :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))

/-- Art. 23(1): the procedural maximum is at most the substantive maximum. -/
theorem procedural_le_substantive (t : Nat) :
    legalMaximum .procedural (.undertaking t) ≤ legalMaximum .substantive (.undertaking t) :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ (by decide))

/-- Art. 23(4): a member that has shown non-implementation and unawareness or distancing is
    never required to pay. -/
theorem exempt_not_required (s : Stage) (m : Member) (h : m.exempt = true) :
    mayBeRequired s m = false := by
  simp [mayBeRequired, h]

/-- Art. 23(4), third subparagraph: the market stage cannot replace the first demand. -/
theorem market_requires_prior_demand (m : Member) (a : Nat) (r : Recovery)
    (h : demandLawful .market m a r = true) :
    r.necessaryForFullPayment = true ∧ r.priorDecisionBodyDemand ≠ none := by
  cases hd : r.contributionDeadline <;> cases hp : r.priorDecisionBodyDemand <;>
    simp [demandLawful, Recovery.stageAvailable, hd, hp] at h ⊢
  grind

/-- Art. 23(4): no additional demand may exceed the balance of the fine. -/
theorem demand_within_balance (s : Stage) (m : Member) (a : Nat) (r : Recovery)
    (h : demandLawful s m a r = true) : r.paid + a ≤ r.fine := by
  simp only [demandLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-- Art. 23(4), final subparagraph: a second demand cannot reset the individual cap. -/
theorem cumulative_liability_le_ten_percent (s : Stage) (m : Member) (a : Nat) (r : Recovery)
    (h : demandLawful s m a r = true) : r.priorMemberLiability + a ≤ memberLiabilityCap m := by
  simp only [demandLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 23(4): a lawful demand never exceeds 10 % of the member's turnover. -/
theorem demand_le_ten_percent (s : Stage) (m : Member) (a : Nat) (r : Recovery)
    (h : demandLawful s m a r = true) : a ≤ m.turnover * 10 / 100 := by
  exact Nat.le_trans (Nat.le_add_left _ _) (cumulative_liability_le_ten_percent s m a r h)

/-- Art. 24(2): fixing the definitive amount at the original amount is always lawful. -/
theorem definitive_original (x : Nat) : definitiveLawful x x = true := by
  simp [definitiveLawful]

/-! ## Theorems: Guidelines -/

/-- Point 24 rounds the duration up to the next half-year: never less than the actual duration,
    and less than six months more. -/
theorem halfYears_bounds (months : Nat) :
    months ≤ 6 * halfYears months ∧ 6 * halfYears months ≤ months + 5 := by
  unfold halfYears
  split <;> (try split) <;> omega

/-- The pro rata practice never gives a larger multiplier than point 24. -/
theorem proRata_le_halfYears (months : Nat) :
    monthsMultiplier months ≤ 6 * halfYears months :=
  (halfYears_bounds months).1

/-- The point 24 multiplier never decreases with duration. -/
theorem halfYears_mono {a b : Nat} (h : a ≤ b) : halfYears a ≤ halfYears b := by
  unfold halfYears
  split <;> split <;> (try split) <;> (try split) <;> omega

/-- The pro rata basic amount never exceeds the point 24 basic amount. -/
theorem basicAmountProRata_le (b : BasicInput) : basicAmountProRata b ≤ basicAmount b := by
  unfold basicAmountProRata basicAmount
  have h := Nat.mul_le_mul_left (b.valueOfSales * b.gravity) (proRata_le_halfYears b.months)
  rw [Nat.mul_left_comm] at h
  generalize b.valueOfSales * b.gravity * monthsMultiplier b.months = A at *
  generalize b.valueOfSales * b.gravity * halfYears b.months = B at *
  generalize b.valueOfSales * b.entryFee = Y
  have h2 : A + 12 * Y ≤ 6 * (B + 2 * Y) := by omega
  calc (A + 12 * Y) / 1200 ≤ 6 * (B + 2 * Y) / 1200 := Nat.div_le_div_right h2
    _ = (B + 2 * Y) / 200 := by
      rw [show (1200 : Nat) = 6 * 200 by rfl, Nat.mul_div_mul_left _ _ (by decide)]

/-- Point 25: the entry fee alone already gives at least 15 % of the value of sales for a
    hardcore cartel, whatever the duration. -/
theorem basicAmount_ge_entryFee (b : BasicInput) (hv : b.Valid) (hh : b.hardcore = true) :
    b.valueOfSales * 15 / 100 ≤ basicAmount b := by
  unfold basicAmount
  have he := Nat.mul_le_mul_left b.valueOfSales (hv.2.2 hh)
  generalize b.valueOfSales * b.gravity * halfYears b.months = B
  generalize b.valueOfSales * b.entryFee = Y at *
  calc b.valueOfSales * 15 / 100 = 2 * (b.valueOfSales * 15) / 200 := by
        rw [show (200 : Nat) = 2 * 100 by rfl, Nat.mul_div_mul_left _ _ (by decide)]
    _ ≤ (B + 2 * Y) / 200 := Nat.div_le_div_right (by omega)

/-! ## Theorems: leniency ordering -/

/-- Point 26: an earlier applicant's band never lies below a later applicant's band: the lower
    bound of the earlier band is at least the upper bound of the later one. -/
theorem band_ordered {i j : Nat} (h : i < j) :
    (Position.ofRank j).band.2 ≤ (Position.ofRank i).band.1 ∨
    Position.ofRank i = Position.ofRank j := by
  unfold Position.ofRank
  split <;> split <;> (try split) <;> (try split) <;> simp_all [Position.band] <;> omega

/-- Point 26: with valid reductions, an earlier applicant never gets a smaller reduction than a
    later applicant in a different band. -/
theorem earlier_reduction_ge {i j p q : Nat} (h : i < j)
    (hi : (Leniency.reduction i p).Valid) (hj : (Leniency.reduction j q).Valid)
    (hb : Position.ofRank i ≠ Position.ofRank j) : q ≤ p := by
  rcases band_ordered h with h' | h'
  · exact Nat.le_trans hj.2.2 (Nat.le_trans h' hi.2.1)
  · exact absurd h' hb

/-- Immunity is at least every valid reduction. -/
theorem reduction_le_immunity (l : Leniency) (hl : l.Valid) : l.pct ≤ Leniency.immunity.pct := by
  cases l with
  | none => decide
  | immunity => decide
  | reduction n p =>
    have := hl.2.2
    simp only [Leniency.pct]
    unfold Position.ofRank at this
    split at this <;> (try split at this) <;> simp [Position.band] at this <;> omega

/-! ## Theorems: limitation -/

/-- Limitation is monotone: once a fine is time-barred, it stays so. -/
theorem timeBarred_mono (l : Limitation) {d e : Date} (h : d ≤ e)
    (hd : l.timeBarred d = true) : l.timeBarred e = true := by
  have h' : d.toDays ≤ e.toDays := h
  simp only [Limitation.timeBarred, decide_eq_true_eq] at *
  omega

/-- Art. 25(5): whatever the interruptions, the period expires at the latest at the absolute
    limit, extended by the suspension. -/
theorem expiry_le_absolute (l : Limitation) :
    l.expiry ≤ absoluteEnd l.kind l.start + l.suspensionDays := by
  unfold Limitation.expiry
  have := Nat.min_le_right (ordinaryEnd l.kind (anchor l.kind l.start l.interruptions))
    (absoluteEnd l.kind l.start)
  omega

/-- Art. 25(5): for infringements of Arts. 101 and 102, ten years from the start (plus any
    suspension) is the absolute limit. -/
theorem ten_year_limit (l : Limitation) (hk : l.kind = .substantive) :
    l.expiry ≤ (Period.years 10).lastDay l.start + l.suspensionDays := by
  have := expiry_le_absolute l
  rw [hk] at this
  exact this

/-- Art. 25(5): for procedural infringements the absolute limit is six years. -/
theorem six_year_limit (l : Limitation) (hk : l.kind = .procedural) :
    l.expiry ≤ (Period.years 6).lastDay l.start + l.suspensionDays := by
  have := expiry_le_absolute l
  rw [hk] at this
  exact this

/-- A decision after the absolute limit is time-barred, whatever the interruptions. -/
theorem timeBarred_after_absolute (l : Limitation) (d : Date)
    (h : absoluteEnd l.kind l.start + l.suspensionDays < d.toDays) : l.timeBarred d = true := by
  have := expiry_le_absolute l
  simp only [Limitation.timeBarred, decide_eq_true_eq]
  omega

/-- The anchor is one of the dates, valid, and never before the start. -/
theorem anchor_spec (k : Kind) (is : List Date) :
    ∀ a : Date, a.Valid → (∀ i ∈ is, i.Valid) →
      (anchor k a is).Valid ∧ a.toDays ≤ (anchor k a is).toDays := by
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

/-- Art. 25(3), (5): interruptions never shorten the limitation period. -/
theorem interruptions_extend (l : Limitation) (hs : l.start.Valid)
    (hi : ∀ i ∈ l.interruptions, i.Valid) :
    ({ l with interruptions := [] } : Limitation).expiry ≤ l.expiry := by
  have ⟨hv, hle⟩ := anchor_spec l.kind l.interruptions l.start hs hi
  have hm := lastDay_mono hs hv hle (Period.years l.kind.limitationYears)
  unfold Limitation.expiry
  simp only [anchor]
  unfold ordinaryEnd
  omega

/-- Art. 25(6): a suspension never shortens the limitation period. -/
theorem suspension_extends (l : Limitation) (n : Nat) :
    l.expiry ≤ ({ l with suspensionDays := l.suspensionDays + n } : Limitation).expiry := by
  unfold Limitation.expiry
  simp only
  omega

/-- Art. 25(2): a later start (later cessation) never gives an earlier expiry, absent
    interruptions. -/
theorem expiry_mono_start (k : Kind) {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b)
    (s : Nat) :
    ({ kind := k, start := a, suspensionDays := s } : Limitation).expiry ≤
      ({ kind := k, start := b, suspensionDays := s } : Limitation).expiry := by
  unfold Limitation.expiry
  simp only [anchor]
  unfold ordinaryEnd absoluteEnd
  have h1 := lastDay_mono ha hb h (Period.years k.limitationYears)
  have h2 := lastDay_mono ha hb h (Period.years (2 * k.limitationYears))
  omega

end EuLaw.Competition.Antitrust.Fines
