import EuLawLean.Time.Reg1182_71
import EuLawLean.Banking.SSM
import EuLawLean.Competition.Fines

/-!
# Powers of the ECB to impose sanctions: Council Regulation (EC) No 2532/98

Council Regulation (EC) No 2532/98 of 23 November 1998 concerning the powers of the European
Central Bank to impose sanctions, OJ L 318, 27.11.1998, p. 4,
ELI <http://data.europa.eu/eli/reg/1998/2532/oj>.

Version used: consolidated text 01998R2532-20150204, retrieved from CELLAR on 11 December 2026.
It includes the only amending act recorded by CELLAR, Council Regulation (EU) 2015/159 of
27 January 2015 (M1, OJ L 27, 3.2.2015, p. 1); the consolidated text marks as M1 points 6
and 7 of Art. 1 (periodic penalty payments, including those linked to Art. 18(7) of Regulation
(EU) No 1024/2013, the SSMR), Art. 1a, Art. 2(4), Art. 3(10) and Arts. 4a, 4b and 4c. CELLAR
records no later amendment. Pending proposals were not checked against their text; none is
modelled.

Since 2015 the Regulation has two regimes: the general one (Arts. 2 to 4),
for breaches of ECB regulations and decisions in the ESCB's central banking tasks, and the
supervisory one (Arts. 4a to 4c), for breaches of ECB regulations and decisions adopted in the
exercise of its supervisory tasks (Art. 18(7) SSMR).

## Units

Amounts are natural numbers of euro cents; EUR 500 000 is `50000000`. Day numbers are those of
`EuLaw.Time.Calendar`. As a Council act, the Regulation's periods follow Regulation 1182/71
(`EuLaw.Time.Reg1182_71.periodEnd`), with the ECB's public holidays as the list `hol`.

## Checked figures and rules

* Art. 1: definitions; an undertaking is a natural or legal person, private or public, in a
  participating Member State, subject to obligations arising from ECB regulations or decisions,
  except public persons exercising public powers, including branches in a participating Member
  State of head offices outside; periodic penalty payments count complete days of continued
  infringement (point 6).
* Art. 1a: scope; the supervisory rules derogate from Arts. 2 to 4 to the extent of
  Arts. 4a to 4c; publication of supervisory sanction decisions, appealed or not, without
  undue delay after notification, by name unless (a) financial stability or an ongoing
  criminal investigation is jeopardised or (b) the damage to the undertaking is
  disproportionate, then anonymised or, if the circumstances are likely to cease within a
  reasonable time, postponed; status and outcome of appeals; kept online at least five years.
* Art. 2(1): fines up to EUR 500 000; periodic penalty payments up to EUR 10 000 per day of
  infringement, for at most six months following notification of the decision under
  Art. 3(1), unless specific Council Regulations provide otherwise (and Art. 6(1)).
* Art. 2(2), (3): proportionality; the six circumstances (a) to (f).
* Art. 2(4): a sanction does not exempt from performing the duty, unless the decision says so.
* Art. 3(1): initiation by the ECB (own initiative or NCB motion) or the NCB of the
  jurisdiction (own initiative or ECB motion); Art. 3(2): four investigative powers;
  Art. 3(3): no fewer than thirty days for the defence; Art. 3(4), (5): reasoned Executive
  Board decision, notified with the right of review; Art. 3(6): review by the Governing
  Council requested within thirty days of receipt; Art. 3(7): Governing Council decision, or
  judicial review if no decision within two months of the request; Art. 3(8): no enforcement
  before the decision is final; Art. 3(9): proceeds to the ECB; Art. 3(10): exclusivity of the
  procedure for exclusively ESCB tasks; Art. 3(11): costs borne by an infringer.
* Art. 4(1): the right to initiate expires one year after the infringement first became known
  to the ECB or the NCB and in any case five years after it occurred (or, if continued, was
  terminated); Art. 4(2): the right to impose a sanction expires one year after the decision to
  initiate; Art. 4(3): the right to start enforcement expires six months after the decision
  became enforceable.
* Art. 4a(1): supervisory fines up to twice the profits gained or losses avoided, where
  determinable, or 10 % of total annual turnover; periodic penalty payments up to 5 % of
  average daily turnover per day, for at most six months from the date stipulated in the
  decision; Art. 4a(2): turnover of the preceding business year, consolidated turnover of the
  parent for a subsidiary; average daily turnover is annual turnover divided by 365.
* Art. 4b: supervisory procedure: written statement of findings and objections before the
  draft decision, reasonable time limit for written submissions (late ones need not be taken
  into account), optional oral hearing not in public, access to the file except confidential
  information; complete draft decision of the Supervisory Board under Art. 26(8) SSMR
  (`EuLaw.Banking.SSM.deemedAdopted`); review by the Administrative Board of Review under
  Art. 24 SSMR (`EuLaw.Banking.SSM.reviewRequestDeadline`).
* Art. 4c(1), (2): five years from the infringement or its cessation, interrupted by any
  notified investigative act, at most ten years; Art. 4c(3): extension for review before the
  Administrative Board of Review or the Court of Justice, or parallel criminal proceedings;
  Art. 4c(4), (5): enforcement within five years of the decision, interrupted by enforcement
  acts, suspended until the payment deadline and while enforcement is suspended.
* Art. 5: unlimited jurisdiction of the Court of Justice (not modelled beyond this note).
* Art. 6(1): other Council Regulations prevail; Art. 6(2): ECB implementing regulations.
* Art. 7: entry into force on the day of publication (27 November 1998); Art. 6(2) applies from
  then, the rest from 1 January 1999.

## Reuse

* Art. 4a(1)(a) uses the same formula as Art. 18(1) SSMR in `EuLaw.Banking.SSM.Breach.maxFine`
  (`supervisoryFineCap_eq_ssm`).
* Art. 4c(1) to (3) has the structure of Art. 25 of Regulation 1/2003 for substantive
  infringements (five years, interruption, absolute limit twice the period, suspension or
  extension on top), so it is computed by `EuLaw.Competition.Antitrust.Fines.Limitation` with
  kind `substantive`, and its theorems are inherited.

## Assumptions

* Art. 4a(1)(a): the two caps are alternatives and the higher one binds (as in
  `EuLaw.Banking.SSM`); profits that cannot be determined count as 0.
* Art. 4a(1)(b), (2)(b): the average daily turnover and the 5 % are each rounded down to the
  cent.
* Art. 2(1) "unless otherwise provided for in specific Council Regulations" and Art. 6(1) are
  one input, an optional specific cap; Art. 4a has no such proviso and takes none.
* Arts. 1(6), 2(1)(b), 4a(1)(b): the number of days that can be charged is the number of complete
  days of continued infringement, capped by the number of days in the six months following
  the starting day (notification of the decision in the general regime, the date stipulated
  in the decision in the supervisory one).
* Art. 3(3): "no fewer than thirty days" is a period under Regulation 1182/71 from the
  notification of the decision to initiate; the time limit set must not end earlier.
* Art. 3(8): the decision is final on the day after the thirty-day period ends without a timely
  request, or on the day the Governing Council notifies its decision, or on the day after the
  two months expire without one, whichever comes first; a request lodged after the thirty days
  is treated as no request. The day of notification stands for the day of the Governing
  Council decision.
* Art. 4 periods and the Art. 4c expiry are extended to the next working day under Art. 3(4) of
  Regulation 1182/71; for Art. 4c the extension is applied to the final expiry only.
* In the supervisory field Art. 4c displaces all of Art. 4: Art. 4b(1) removes the decision to
  initiate of Art. 3(1), so the one-year limits of Art. 4(1), (2) have no anchor.
* Art. 4c(2): as in Art. 25(3) of Regulation 1/2003, an interruption counts only if notified
  while the period is still running.
* Art. 4c(5)(a): the suspension until the payment deadline is modelled by letting the
  enforcement period run from the later of the decision and the payment deadline; the interval
  for Art. 4c(5)(b) is an input number of days added at the end.
* Art. 1a(3): publication by name and anonymised publication are exclusive; postponement is an
  alternative to anonymisation only when the circumstances are likely to cease soon.
* Qualitative standards (proportionality, good faith, "reasonable" time limit, "undue delay",
  "disproportionate damage") are Boolean inputs.

## Case law

No judgment is linked to the act by CELLAR, and none is cited.

Not modelled: Art. 5 (unlimited jurisdiction), Art. 6(2) (the ECB Regulation 2157/1999 adopted
under it was not read), the content requirements of the notifications beyond Booleans, and
the procedures of Arts. 24 and 26(8) SSMR beyond the reused deadlines.
-/

namespace EuLaw.Economy.ECBSanctions

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: definitions and Art. 1a: scope -/

/-- Art. 1(3): the facts that make a person an undertaking. -/
structure Person where
  /-- Art. 1(3): a public person acting in the exercise of its public powers. -/
  publicPowers : Bool
  /-- Art. 1(1), (3): located in a participating Member State (a branch or other permanent
      establishment there of a head office outside counts). -/
  inParticipatingState : Bool
  /-- Art. 1(3): the subject of obligations arising from ECB regulations or decisions. -/
  subjectToECBObligations : Bool
  deriving DecidableEq, Repr

/-- Art. 1(3): the person is an undertaking, so sanctions may be imposed on it (Art. 1a(1)). -/
def Person.isUndertaking (p : Person) : Bool :=
  !p.publicPowers && p.inParticipatingState && p.subjectToECBObligations

/-- Art. 1(3): public persons exercising public powers are never undertakings. -/
theorem publicPowers_not_undertaking (p : Person) (h : p.publicPowers = true) :
    p.isUndertaking = false := by
  simp [Person.isUndertaking, h]

/-- Art. 1a(1), (2): the general regime (Arts. 2 to 4) or the supervisory regime (Arts. 4a to
    4c, for ECB regulations and decisions adopted in the exercise of its supervisory tasks). -/
inductive Regime where
  | general
  | supervisory
  deriving DecidableEq, Repr

/-- Art. 1a(2), Arts. 4a(1), 4b(1), 4c(1): the regime follows the task under which the ECB
    regulation or decision breached was adopted. -/
def regimeOf (supervisoryTask : Bool) : Regime :=
  if supervisoryTask then .supervisory else .general

/-! ## Art. 2(1) and Art. 4a: upper limits -/

/-- Art. 2(1)(a): EUR 500 000, in cents. -/
def generalFineCap : Nat := 50000000

/-- Art. 2(1)(b): EUR 10 000 per day of infringement, in cents. -/
def generalDailyCap : Nat := 1000000

/-- Arts. 2(1)(b) and 4a(1)(b): periodic penalty payments for at most six months. -/
def maxPenaltyMonths : Nat := 6

/-- Art. 4a(2)(a): the turnover data of the undertaking (cents). -/
structure Turnover where
  /-- Art. 4a(2)(a): the undertaking's annual turnover in the preceding business year, or
      from its most recent annual accounts. -/
  own : Nat
  /-- Art. 4a(2)(a): for a subsidiary, the parent's consolidated annual turnover. -/
  consolidated : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 4a(2)(a): the relevant total annual turnover. -/
def Turnover.relevant (t : Turnover) : Nat := t.consolidated.getD t.own

/-- Art. 4a(2)(b): the average daily turnover, annual turnover divided by 365. -/
def Turnover.averageDaily (t : Turnover) : Nat := t.relevant / 365

/-- Art. 4a(1)(a): the higher of twice the profits gained or losses avoided (where
    determinable) and 10 % of total annual turnover. -/
def supervisoryFineCap (profits : Option Nat) (t : Turnover) : Nat :=
  max (2 * profits.getD 0) (t.relevant / 10)

/-- Art. 4a(1)(b): 5 % of the average daily turnover per day of infringement. -/
def supervisoryDailyCap (t : Turnover) : Nat := t.averageDaily * 5 / 100

/-- Arts. 2(1), 4a(1): the facts that fix the upper limits of a case. -/
structure Case where
  /-- Art. 1a(2): the regime. -/
  regime : Regime
  /-- Arts. 2(1), 6(1): a fine cap set by a specific Council Regulation, if any. -/
  specificFineCap : Option Nat := none
  /-- Arts. 2(1), 6(1): a daily cap set by a specific Council Regulation, if any. -/
  specificDailyCap : Option Nat := none
  /-- Art. 4a(1)(a): profits gained or losses avoided, where they can be determined. -/
  profits : Option Nat := none
  /-- Art. 4a(2): turnover. -/
  turnover : Turnover := ⟨0, none⟩
  deriving DecidableEq, Repr

/-- Arts. 2(1)(a), 4a(1)(a): the upper limit of a fine. -/
def Case.fineCap (c : Case) : Nat :=
  match c.regime with
  | .general => c.specificFineCap.getD generalFineCap
  | .supervisory => supervisoryFineCap c.profits c.turnover

/-- Arts. 2(1)(b), 4a(1)(b): the upper limit of a periodic penalty payment per day. -/
def Case.dailyCap (c : Case) : Nat :=
  match c.regime with
  | .general => c.specificDailyCap.getD generalDailyCap
  | .supervisory => supervisoryDailyCap c.turnover

/-- Arts. 2(1)(b), 4a(1)(b): number of days in the six months following `start` (the
    notification of the decision under Art. 3(1), or the date stipulated in the decision). -/
def penaltyWindow (start : Date) : Nat :=
  (Period.months maxPenaltyMonths).lastDay start - start.toDays

/-- Arts. 1(6), 2(1)(b), 4a(1)(b): days that can be charged: complete days of continued
    infringement, within the six-month window. -/
def penaltyDays (start : Date) (completeDays : Nat) : Nat :=
  min completeDays (penaltyWindow start)

/-- Arts. 2(1)(b), 4a(1)(b): the highest total of periodic penalty payments. -/
def Case.maxPenalty (c : Case) (start : Date) (completeDays : Nat) : Nat :=
  c.dailyCap * penaltyDays start completeDays

/-- Arts. 2(1)(a), 4a(1)(a): a fine is within the limit. -/
def Case.fineWithinLimit (c : Case) (fine : Nat) : Bool := decide (fine ≤ c.fineCap)

/-- Arts. 2(1)(b), 4a(1)(b): a daily rate and a number of charged days are within the limits. -/
def Case.penaltyWithinLimit (c : Case) (start : Date) (completeDays dailyRate charged : Nat) :
    Bool :=
  decide (dailyRate ≤ c.dailyCap) && decide (charged ≤ penaltyDays start completeDays)

/-! ## Art. 2(2) to (4): proportionality and circumstances -/

/-- Art. 2(3): the circumstances the ECB takes into consideration where relevant. -/
inductive Circumstance where
  /-- Art. 2(3)(a): good faith, openness, diligence and cooperation, or wilful deceit. -/
  | conduct
  /-- Art. 2(3)(b): seriousness of the effects. -/
  | seriousness
  /-- Art. 2(3)(c): repetition, frequency or duration. -/
  | repetition
  /-- Art. 2(3)(d): profits obtained by reason of the infringement. -/
  | profits
  /-- Art. 2(3)(e): economic size of the undertaking. -/
  | size
  /-- Art. 2(3)(f): prior sanctions by other authorities on the same facts. -/
  | priorSanctions
  deriving DecidableEq, Repr

/-- Art. 2(3): the list (a) to (f). -/
def Circumstance.all : List Circumstance :=
  [.conduct, .seriousness, .repetition, .profits, .size, .priorSanctions]

/-- Art. 2(3): the list is complete. -/
theorem Circumstance.mem_all (c : Circumstance) : c ∈ Circumstance.all := by
  cases c <;> simp [Circumstance.all]

/-- Art. 2(2), (3): an assessment of the sanction. -/
structure Assessment where
  /-- Art. 2(2): the sanction is proportionate. -/
  proportionate : Bool
  /-- Art. 2(3): the circumstances relevant in the case. -/
  relevant : List Circumstance
  /-- Art. 2(3): the circumstances the decision took into consideration. -/
  considered : List Circumstance
  deriving DecidableEq, Repr

/-- Art. 2(2), (3): proportionate, and every relevant circumstance taken into consideration. -/
def Assessment.sound (a : Assessment) : Bool :=
  a.proportionate && a.relevant.all (fun r => a.considered.contains r)

/-- Arts. 2 and 4a: a fine within the limit, on a sound assessment. -/
def fineLawful (c : Case) (a : Assessment) (fine : Nat) : Bool :=
  c.fineWithinLimit fine && a.sound

/-- Art. 2(4): after a sanction for failure to perform a duty, the duty remains, unless the
    decision under Art. 3(4) or 4b explicitly states the contrary. -/
def dutyRemains (failureToPerform explicitlyExempted : Bool) : Bool :=
  failureToPerform && !explicitlyExempted

/-! ## Art. 3: the general procedure -/

/-- Art. 3(1): the ECB or the national central bank. -/
inductive Body where
  | ecb
  | ncb
  deriving DecidableEq, Repr

/-- Art. 3(1): the decision to initiate is taken by the ECB (own initiative or a motion of the
    NCB) or by the NCB (own initiative or a motion of the ECB); the NCB involved must be that of
    the Member State in whose jurisdiction the alleged infringement occurred. -/
def mayInitiate (decider : Body) (motionBy : Option Body) (ncbOfJurisdiction : Bool) : Bool :=
  match decider, motionBy with
  | .ecb, none => true
  | .ecb, some .ncb => ncbOfJurisdiction
  | .ncb, none => ncbOfJurisdiction
  | .ncb, some .ecb => ncbOfJurisdiction
  | _, _ => false

/-- Art. 3(2): the powers in the infringement procedure. -/
inductive Power where
  /-- Art. 3(2)(a). -/
  | requireDocuments
  /-- Art. 3(2)(b). -/
  | examineBooks
  /-- Art. 3(2)(c). -/
  | takeCopies
  /-- Art. 3(2)(d). -/
  | obtainExplanations
  deriving DecidableEq, Repr

/-- Art. 3(2): the four powers. -/
def Power.all : List Power := [.requireDocuments, .examineBooks, .takeCopies, .obtainExplanations]

/-- Art. 3(1): the notification of the decision to initiate. -/
structure Notification where
  /-- Art. 3(1): it discloses the details of the allegations. -/
  allegations : Bool
  /-- Art. 3(1): it discloses the evidence. -/
  evidence : Bool
  /-- Art. 3(1): where it requires termination, it warns of periodic penalty payments. -/
  requiresTermination : Bool := false
  /-- Art. 3(1): warning that periodic penalty payments may be imposed. -/
  warnsOfPenalties : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1): the notification discloses allegations and evidence, and gives the warning
    where termination is required. -/
def Notification.complete (n : Notification) : Bool :=
  n.allegations && n.evidence && (!n.requiresTermination || n.warnsOfPenalties)

/-- Art. 3(3): at least thirty days for the defence. -/
def minDefenceDays : Nat := 30

/-- Art. 3(3): the time limit for the defence (day number) is lawful if it does not end before
    a thirty-day period from notification. -/
def defenceLimitLawful (hol : List Date) (notified : Date) (limit : Nat) : Bool :=
  decide (periodEnd hol notified (.days minDefenceDays) ≤ limit)

/-- Art. 3(6): last day to request review by the Governing Council: thirty days from receipt
    of the notification of the Executive Board decision. -/
def reviewRequestDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days 30)

/-- Art. 3(7): last day of the two months for the Governing Council decision. -/
def councilDecisionDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 2)

/-- Arts. 3(5) to (8): the review stage. -/
structure Review where
  /-- Art. 3(6): receipt of the notification of the Executive Board decision. -/
  received : Date
  /-- Art. 3(6): the day of the request for review, if any. -/
  request : Option Date := none
  /-- Art. 3(7), (8)(b): the day the Governing Council notifies its decision, if any. -/
  councilNotified : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 3(6): a request counts only if made within the thirty days. -/
def Review.timelyRequest (hol : List Date) (r : Review) : Option Date :=
  match r.request with
  | some d => if d.toDays ≤ reviewRequestDeadline hol r.received then some d else none
  | none => none

/-- Art. 3(8): the first day on which the decision is final, so the sanction may be enforced. -/
def Review.finalFrom (hol : List Date) (r : Review) : Nat :=
  match r.timelyRequest hol with
  | none => reviewRequestDeadline hol r.received + 1
  | some q =>
    match r.councilNotified with
    | some g => min g.toDays (councilDecisionDeadline hol q + 1)
    | none => councilDecisionDeadline hol q + 1

/-- Art. 3(8): no enforcement before the decision is final. -/
def Review.mayEnforce (hol : List Date) (r : Review) (day : Nat) : Bool :=
  decide (r.finalFrom hol ≤ day)

/-- Art. 3(7): after two months without a Governing Council decision, the undertaking may seek
    judicial review of the Executive Board decision. -/
def Review.judicialReviewOfBoardDecision (hol : List Date) (r : Review) (day : Nat) : Bool :=
  match r.timelyRequest hol with
  | some q =>
    match r.councilNotified with
    | some g => decide (councilDecisionDeadline hol q < day ∧ councilDecisionDeadline hol q < g.toDays)
    | none => decide (councilDecisionDeadline hol q < day)
  | none => false

/-- Art. 3(10): a separate national procedure is possible only if the infringement does not
    relate exclusively to an ESCB or ECB task, criminal law and national prudential competences
    under Regulation 1024/2013 being reserved. -/
def nationalProcedureAllowed (exclusivelyESCBTask criminalOrPrudential : Bool) : Bool :=
  !exclusivelyESCBTask || criminalOrPrudential

/-- Art. 3(11): an undertaking found to have committed an infringement bears the costs. -/
def bearsCosts (infringementFound : Bool) : Bool := infringementFound

/-! ## Art. 4: general time limits -/

/-- Art. 4(1): last day to decide to initiate: one year after the infringement first became
    known to the ECB or the NCB, and in any case five years after it occurred or, if
    continued, ended. -/
def initiationDeadline (hol : List Date) (known ended : Date) : Nat :=
  min (periodEnd hol known (.years 1)) (periodEnd hol ended (.years 5))

/-- Art. 4(2): last day to decide on the sanction: one year after the decision to initiate. -/
def sanctionDeadline (hol : List Date) (initiated : Date) : Nat :=
  periodEnd hol initiated (.years 1)

/-- Art. 4(3): last day to start enforcement: six months after the decision became enforceable
    under Art. 3(8). -/
def enforcementStartDeadline (hol : List Date) (enforceable : Nat) : Nat :=
  periodEnd hol (Date.ofDays enforceable) (.months 6)

/-! ## Art. 4b: the supervisory procedure -/

/-- Art. 4b(3), (4): the steps of the supervisory procedure (day numbers). -/
structure SupervisoryProcedure where
  /-- Art. 4b(3): notification of the findings and objections. -/
  findingsNotified : Nat
  /-- Art. 4b(3): it informs of the right to make written submissions and sets a time limit. -/
  informsOfRights : Bool
  /-- Art. 4b(3): the time limit for written submissions. -/
  submissionLimit : Nat
  /-- Art. 4b(3): the time limit is reasonable. -/
  limitReasonable : Bool
  /-- Art. 4b(3): access to the file was given (confidential information excepted). -/
  fileAccess : Bool
  /-- Art. 4b(3), (4): the draft decision submitted to the Supervisory Board. -/
  draftToSupervisoryBoard : Nat
  /-- Art. 4b(4), Art. 26(8) SSMR: the complete draft decision transmitted to the Governing
      Council. -/
  draftToGoverningCouncil : Nat
  /-- Art. 26(8) SSMR: the day of an objection by the Governing Council, if any. -/
  councilObjection : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 4b(3): rights of defence: notification before the draft decision, information on the
    right to make submissions, a reasonable time limit after the notification, access to the
    file. -/
def SupervisoryProcedure.defenceRespected (p : SupervisoryProcedure) : Bool :=
  decide (p.findingsNotified < p.draftToSupervisoryBoard) && p.informsOfRights &&
    p.limitReasonable && decide (p.findingsNotified < p.submissionLimit) && p.fileAccess

/-- Art. 4b(3): the ECB must take into account written submissions made within its time limit
    (and need not consider later ones). -/
def mustConsiderSubmission (limit submitted : Nat) : Bool := decide (submitted ≤ limit)

/-- Art. 4b(3): access to the file does not extend to confidential information. -/
def fileAccessTo (confidential : Bool) : Bool := !confidential

/-- Art. 4b(3): oral hearings are not held in public. -/
def hearingPublic : Bool := false

/-- Art. 4b(4) with Art. 26(8) SSMR: the draft decision is adopted unless the Governing Council
    objects within ten working days. -/
def SupervisoryProcedure.adopted (hol : List Date) (p : SupervisoryProcedure) : Bool :=
  EuLaw.Banking.SSM.deemedAdopted hol p.draftToGoverningCouncil p.councilObjection

/-- Art. 4b(5) with Art. 24(6) SSMR: last day to request review by the Administrative Board of
    Review. -/
def aborRequestDeadline (hol : List Date) (notified : Date) : Nat :=
  EuLaw.Banking.SSM.reviewRequestDeadline hol notified

/-! ## Art. 4c: supervisory time limits -/

/-- Art. 4c(1) to (3): facts relevant to the limitation of the right to impose a supervisory
    sanction. -/
structure SupervisoryLimitation where
  /-- Art. 4c(1): the day the infringement occurred or, if continued, ceased. -/
  start : Date
  /-- Art. 4c(2): days of notification of interrupting acts, in chronological order. -/
  interruptions : List Date := []
  /-- Art. 4c(3): days of review before the Administrative Board of Review or the Court of
      Justice, or of pending criminal proceedings on the same facts. -/
  extensionDays : Nat := 0
  deriving Repr

/-- Art. 4c(1) to (3) as Art. 25 of Regulation 1/2003 for substantive infringements (five years,
    absolute limit of twice that, extension on top). -/
def SupervisoryLimitation.toFines (l : SupervisoryLimitation) :
    EuLaw.Competition.Antitrust.Fines.Limitation :=
  { kind := .substantive, start := l.start, interruptions := l.interruptions,
    suspensionDays := l.extensionDays }

/-- Helper for Art. 4c(1), (2): the reused kind has the five-year period of Art. 4c(1), so the
    absolute limit is the ten years of Art. 4c(2). -/
theorem substantive_five_years :
    EuLaw.Competition.Antitrust.Fines.Kind.substantive.limitationYears = 5 := rfl

/-- Art. 4c(1) to (3): the last day on which a supervisory sanction may be imposed, extended to
    a working day (Art. 3(4) of Regulation 1182/71). -/
def SupervisoryLimitation.expiry (hol : List Date) (l : SupervisoryLimitation) : Nat :=
  nextWorkingDay hol l.toFines.expiry

/-- Art. 4c: a decision adopted on `d` comes too late. -/
def SupervisoryLimitation.timeBarred (hol : List Date) (l : SupervisoryLimitation) (d : Date) :
    Bool :=
  decide (l.expiry hol < d.toDays)

/-- Art. 4c(4), (5): facts relevant to the limitation of enforcement. -/
structure Enforcement where
  /-- Art. 4c(4): the day the sanction decision was taken. -/
  decision : Date
  /-- Art. 4c(5)(a): the deadline for payment. -/
  paymentDeadline : Date
  /-- Art. 4c(4): days of enforcement acts, in chronological order. -/
  interruptions : List Date := []
  /-- Art. 4c(5)(b): days during which enforcement is suspended by the Governing Council or the
      Court of Justice. -/
  suspensionDays : Nat := 0
  deriving Repr

/-- Art. 4c(5)(a): the period runs from the later of the decision and the payment deadline. -/
def Enforcement.runsFrom (e : Enforcement) : Date :=
  if e.decision ≤ e.paymentDeadline then e.paymentDeadline else e.decision

/-- Art. 4c(4), (5): the last day on which the ECB may enforce: five years from the start, each
    enforcement act made in time restarting the period, plus suspension; no absolute limit. -/
def Enforcement.expiry (hol : List Date) (e : Enforcement) : Nat :=
  nextWorkingDay hol
    (EuLaw.Competition.Antitrust.Fines.ordinaryEnd .substantive
        (EuLaw.Competition.Antitrust.Fines.anchor .substantive e.runsFrom e.interruptions)
      + e.suspensionDays)

/-! ## Art. 1a(3): publication of supervisory sanctions -/

/-- Art. 1a(3): the ways a decision may be published. -/
inductive PublicationMode where
  | named
  | anonymised
  | postponed
  deriving DecidableEq, Repr

/-- Art. 1a(3): the circumstances that bar publication by name. -/
structure PublicationFacts where
  /-- Art. 1a(3)(a): stability of financial markets or an ongoing criminal investigation. -/
  jeopardises : Bool
  /-- Art. 1a(3)(b): disproportionate damage to the undertaking. -/
  disproportionateDamage : Bool
  /-- Art. 1a(3): the circumstances are likely to cease within a reasonable period. -/
  likelyToCease : Bool
  deriving DecidableEq, Repr

/-- Art. 1a(3): the publication duty covers supervisory sanction decisions only. -/
def mustPublish : Regime → Bool
  | .general => false
  | .supervisory => true

/-- Art. 1a(3): whether a mode of publication is allowed. -/
def modeAllowed (f : PublicationFacts) : PublicationMode → Bool
  | .named => !(f.jeopardises || f.disproportionateDamage)
  | .anonymised => f.jeopardises || f.disproportionateDamage
  | .postponed => (f.jeopardises || f.disproportionateDamage) && f.likelyToCease

/-- Art. 1a(3) last subparagraph: published information stays online at least five years. -/
def retentionLawful (published removed : Date) : Bool :=
  decide ((Period.years 5).lastDay published ≤ removed.toDays)

/-! ## Arts. 5 and 6: judicial review and relation to other acts -/

/-- Art. 5: the Court of Justice has unlimited jurisdiction (now Art. 261 TFEU) over final
    sanction decisions: it may cancel, reduce or increase the sanction. -/
inductive CourtOutcome where
  | upheld | cancelled | reduced | increased
  deriving DecidableEq, Repr

/-- Art. 5: unlimited jurisdiction allows every outcome, an increase included. -/
def courtMay : CourtOutcome → Bool := fun _ => true

/-- Art. 6(1): where another Council Regulation enabling the ECB to impose sanctions conflicts
    with this one, the other Regulation prevails. -/
def governingRule (conflictWithOtherCouncilRegulation : Bool) : String :=
  if conflictWithOtherCouncilRegulation then "other Council Regulation" else "Regulation 2532/98"

/-- Art. 6(2): within its limits the ECB may adopt regulations specifying the arrangements and
    guidelines harmonising the infringement procedure (applicable from entry into force, Art.
    7). -/
def ecbImplementingInstruments : List String := ["ECB regulations", "ECB guidelines"]

/-! ## Art. 7: dates -/

/-- Art. 7: publication in the Official Journal, 27 November 1998 (OJ L 318). -/
def publication : Date := ⟨1998, 11, 27⟩

/-- Art. 7: entry into force on the day of publication. -/
def entryIntoForce : Date := publication

/-- Art. 7: the remaining Articles apply from 1 January 1999. -/
def applicationDate : Date := ⟨1999, 1, 1⟩

/-- Art. 7: Art. 6(2) applies from entry into force, the other Articles from 1 January 1999. -/
def appliesFrom (isArt6_2 : Bool) : Date := if isArt6_2 then entryIntoForce else applicationDate

/-! ## Theorems: upper limits -/

/-- Art. 4a(1)(a) uses the formula of Art. 18(1) SSMR as modelled in `EuLaw.Banking.SSM`. -/
theorem supervisoryFineCap_eq_ssm (b : EuLaw.Banking.SSM.Breach) :
    supervisoryFineCap b.profits ⟨b.ownTurnover, b.parentTurnover⟩ = b.maxFine := rfl

/-- Art. 2(1)(a): absent a specific Council Regulation, a general fine never exceeds
    EUR 500 000. -/
theorem general_fineCap (c : Case) (hr : c.regime = .general) (hs : c.specificFineCap = none) :
    c.fineCap = 50000000 := by
  simp [Case.fineCap, hr, hs, generalFineCap]

/-- Art. 2(1)(b): absent a specific Council Regulation, EUR 10 000 per day. -/
theorem general_dailyCap (c : Case) (hr : c.regime = .general) (hs : c.specificDailyCap = none) :
    c.dailyCap = 1000000 := by
  simp [Case.dailyCap, hr, hs, generalDailyCap]

/-- Art. 4a(1)(a): 10 % of turnover is always available as a cap. -/
theorem turnover_le_supervisoryFineCap (p : Option Nat) (t : Turnover) :
    t.relevant / 10 ≤ supervisoryFineCap p t := Nat.le_max_right _ _

/-- Art. 4a(1)(a): twice the determinable profits are always available as a cap. -/
theorem profits_le_supervisoryFineCap (p : Nat) (t : Turnover) :
    2 * p ≤ supervisoryFineCap (some p) t := Nat.le_max_left _ _

/-- Art. 4a(1)(a): more profits never lower the cap. -/
theorem supervisoryFineCap_mono_profits (t : Turnover) {p q : Nat} (h : p ≤ q) :
    supervisoryFineCap (some p) t ≤ supervisoryFineCap (some q) t := by
  simp only [supervisoryFineCap, Option.getD_some]
  omega

/-- Art. 4a(1), (2): a larger turnover never lowers the fine cap. -/
theorem supervisoryFineCap_mono_turnover (p : Option Nat) {t u : Turnover}
    (h : t.relevant ≤ u.relevant) : supervisoryFineCap p t ≤ supervisoryFineCap p u := by
  have : t.relevant / 10 ≤ u.relevant / 10 := Nat.div_le_div_right h
  simp only [supervisoryFineCap]
  omega

/-- Art. 4a(1)(b), (2)(b): a larger turnover never lowers the daily cap. -/
theorem supervisoryDailyCap_mono {t u : Turnover} (h : t.relevant ≤ u.relevant) :
    supervisoryDailyCap t ≤ supervisoryDailyCap u := by
  have h1 : t.averageDaily ≤ u.averageDaily := Nat.div_le_div_right h
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 5 h1)

/-- Art. 4a(1)(b): the daily cap is at most 5 % of the average daily turnover. -/
theorem supervisoryDailyCap_le (t : Turnover) : 100 * supervisoryDailyCap t ≤ 5 * t.averageDaily := by
  unfold supervisoryDailyCap
  have := Nat.div_mul_le_self (t.averageDaily * 5) 100
  rw [Nat.mul_comm 5]
  omega

/-- Art. 4a(2)(a): for a subsidiary the parent's consolidated turnover replaces its own. -/
theorem relevant_consolidated (own c : Nat) : (Turnover.mk own (some c)).relevant = c := rfl

/-- Arts. 2(1)(b), 4a(1)(b): charged days never exceed the six-month window. -/
theorem penaltyDays_le_window (start : Date) (n : Nat) : penaltyDays start n ≤ penaltyWindow start :=
  Nat.min_le_right _ _

/-- Arts. 1(6), 2(1)(b): only days of continued infringement are charged. -/
theorem penaltyDays_le (start : Date) (n : Nat) : penaltyDays start n ≤ n := Nat.min_le_left _ _

/-- Arts. 2(1)(b), 4a(1)(b): the total never exceeds the daily cap times the window. -/
theorem maxPenalty_le (c : Case) (start : Date) (n : Nat) :
    c.maxPenalty start n ≤ c.dailyCap * penaltyWindow start :=
  Nat.mul_le_mul_left _ (penaltyDays_le_window start n)

/-- Arts. 2(1)(b), 4a(1)(b): a longer infringement never lowers the total. -/
theorem maxPenalty_mono (c : Case) (start : Date) {m n : Nat} (h : m ≤ n) :
    c.maxPenalty start m ≤ c.maxPenalty start n := by
  unfold Case.maxPenalty penaltyDays
  apply Nat.mul_le_mul_left
  omega

/-- Arts. 2(1)(a), 4a(1)(a), counterexample: the supervisory limit can be lower than the general
    one; for a bank with a
    turnover of EUR 10 000 and no determinable profits the cap is EUR 1 000, not EUR 500 000. -/
theorem supervisory_cap_can_be_lower :
    supervisoryFineCap none ⟨1000000, none⟩ < generalFineCap := by decide

/-- Arts. 2 and 4a: the cap itself is a lawful amount (non-vacuity). -/
theorem fineCap_within (c : Case) : c.fineWithinLimit c.fineCap = true := by
  simp [Case.fineWithinLimit]

/-! ## Theorems: procedure -/

/-- Art. 3(3): the defence limit leaves at least thirty calendar days. -/
theorem defenceLimit_thirty (hol : List Date) (n : Date) (limit : Nat)
    (h : defenceLimitLawful hol n limit = true) : n.toDays + 30 ≤ limit := by
  unfold defenceLimitLawful minDefenceDays at h
  have := days_le_periodEnd hol n 30
  simp only [decide_eq_true_eq] at h
  omega

/-- Art. 3(8)(a): without a timely request, no enforcement before the thirty days have
    elapsed. -/
theorem final_after_thirty (hol : List Date) (r : Review) (h : r.timelyRequest hol = none) :
    r.received.toDays + 30 < r.finalFrom hol := by
  have := days_le_periodEnd hol r.received 30
  simp only [Review.finalFrom, h, reviewRequestDeadline]
  omega

/-- Art. 3(8)(b): silence of the Governing Council cannot delay finality beyond the two
    months. -/
theorem final_by_two_months (hol : List Date) (r : Review) (q : Date)
    (h : r.timelyRequest hol = some q) : r.finalFrom hol ≤ councilDecisionDeadline hol q + 1 := by
  simp only [Review.finalFrom, h]
  split
  · exact Nat.min_le_right _ _
  · exact Nat.le_refl _

/-- Art. 3(6): a request lodged after the thirty days changes nothing. -/
theorem late_request_ignored (hol : List Date) (r : Review) (d : Date)
    (h : reviewRequestDeadline hol r.received < d.toDays) :
    ({ r with request := some d } : Review).finalFrom hol =
      ({ r with request := none } : Review).finalFrom hol := by
  have : ¬ d.toDays ≤ reviewRequestDeadline hol r.received := by omega
  simp [Review.finalFrom, Review.timelyRequest, this]

/-- Art. 3(8): enforcement is monotone in time: once allowed, it stays allowed. -/
theorem mayEnforce_mono (hol : List Date) (r : Review) {a b : Nat} (h : a ≤ b)
    (ha : r.mayEnforce hol a = true) : r.mayEnforce hol b = true := by
  simp only [Review.mayEnforce, decide_eq_true_eq] at *
  omega

/-- Art. 3(1): the ECB may always initiate on its own initiative. -/
theorem ecb_own_initiative (j : Bool) : mayInitiate .ecb none j = true := rfl

/-- Art. 3(1): an NCB other than that of the jurisdiction may never initiate. -/
theorem other_ncb_cannot (m : Option Body) : mayInitiate .ncb m false = false := by
  cases m with
  | none => rfl
  | some b => cases b <;> rfl

/-- Art. 4(1): the right to initiate expires at the latest at the end of the five years. -/
theorem initiation_le_five_years (hol : List Date) (k e : Date) :
    initiationDeadline hol k e ≤ periodEnd hol e (.years 5) := Nat.min_le_right _ _

/-- Art. 4(1): later knowledge never shortens the period, within the five-year limit. -/
theorem initiation_mono_known (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) (e : Date) : initiationDeadline hol a e ≤ initiationDeadline hol b e := by
  have := periodEnd_mono ha hb h hol (.years 1)
  unfold initiationDeadline
  omega

/-- Art. 4(2): the sanction deadline is a year after initiation, so never before it. -/
theorem initiated_le_sanctionDeadline (hol : List Date) (d : Date) (hd : d.Valid) :
    d.toDays ≤ sanctionDeadline hol d := by
  have h1 := lastDay_le_periodEnd hol d (.years 1)
  have h2 := Date.toDays_le_addMonths hd (12 * 1)
  unfold sanctionDeadline
  simp only [Period.lastDay] at h1
  omega

/-! ## Theorems: supervisory limitation (Art. 4c) -/

/-- Art. 4c(2), (3): whatever the interruptions, the right expires at the latest ten years after
    the start, plus the extension of Art. 4c(3). -/
theorem expiry_le_ten_years (hol : List Date) (l : SupervisoryLimitation) :
    l.expiry hol ≤ nextWorkingDay hol ((Period.years 10).lastDay l.start + l.extensionDays) :=
  nextWorkingDay_mono hol
    (EuLaw.Competition.Antitrust.Fines.ten_year_limit l.toFines rfl)

/-- Art. 4c(2): interruptions never shorten the limitation period. -/
theorem interruptions_extend (hol : List Date) (l : SupervisoryLimitation) (hs : l.start.Valid)
    (hi : ∀ i ∈ l.interruptions, i.Valid) :
    ({ l with interruptions := [] } : SupervisoryLimitation).expiry hol ≤ l.expiry hol :=
  nextWorkingDay_mono hol (EuLaw.Competition.Antitrust.Fines.interruptions_extend l.toFines hs hi)

/-- Art. 4c(3): an extension never shortens the limitation period. -/
theorem extension_extends (hol : List Date) (l : SupervisoryLimitation) (n : Nat) :
    l.expiry hol ≤
      ({ l with extensionDays := l.extensionDays + n } : SupervisoryLimitation).expiry hol :=
  nextWorkingDay_mono hol (EuLaw.Competition.Antitrust.Fines.suspension_extends l.toFines n)

/-- Art. 4c: once time-barred, always time-barred. -/
theorem timeBarred_mono (hol : List Date) (l : SupervisoryLimitation) {d e : Date} (h : d ≤ e)
    (hd : l.timeBarred hol d = true) : l.timeBarred hol e = true := by
  have h' : d.toDays ≤ e.toDays := h
  simp only [SupervisoryLimitation.timeBarred, decide_eq_true_eq] at *
  omega

/-- Art. 4c(5)(a): the enforcement period never starts before the decision. -/
theorem runsFrom_ge_decision (e : Enforcement) : e.decision ≤ e.runsFrom := by
  unfold Enforcement.runsFrom
  split
  · assumption
  · exact Nat.le_refl _

/-- Art. 4c(5)(a): nor before the payment deadline. -/
theorem runsFrom_ge_payment (e : Enforcement) : e.paymentDeadline ≤ e.runsFrom := by
  unfold Enforcement.runsFrom
  split
  · exact Nat.le_refl _
  · next hc =>
    show e.paymentDeadline.toDays ≤ e.decision.toDays
    have : ¬ e.decision.toDays ≤ e.paymentDeadline.toDays := hc
    omega

/-- Art. 4c(5)(b): a suspension never shortens the enforcement period. -/
theorem enforcement_suspension_extends (hol : List Date) (e : Enforcement) (n : Nat) :
    e.expiry hol ≤ ({ e with suspensionDays := e.suspensionDays + n } : Enforcement).expiry hol := by
  simp only [Enforcement.expiry, Enforcement.runsFrom]
  apply nextWorkingDay_mono
  omega

/-! ## Theorems: publication (Art. 1a(3)) -/

/-- Art. 1a(3): publication by name and anonymised publication are exclusive. -/
theorem named_anonymised_exclusive (f : PublicationFacts) :
    ¬(modeAllowed f .named = true ∧ modeAllowed f .anonymised = true) := by
  cases h : (f.jeopardises || f.disproportionateDamage) <;> simp [modeAllowed, h]

/-- Art. 1a(3): some mode of publication is always available. -/
theorem some_mode_allowed (f : PublicationFacts) :
    modeAllowed f .named = true ∨ modeAllowed f .anonymised = true := by
  cases h : (f.jeopardises || f.disproportionateDamage) <;> simp [modeAllowed, h]

/-- Art. 1a(3): postponement only where anonymisation would also be allowed. -/
theorem postponed_implies_anonymised (f : PublicationFacts)
    (h : modeAllowed f .postponed = true) : modeAllowed f .anonymised = true := by
  simp only [modeAllowed, Bool.and_eq_true] at *
  exact h.1

/-- Art. 7: entry into force precedes application. -/
theorem entryIntoForce_le_application : entryIntoForce ≤ applicationDate := by decide

end EuLaw.Economy.ECBSanctions
