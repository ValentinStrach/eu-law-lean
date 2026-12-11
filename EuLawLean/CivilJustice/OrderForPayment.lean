import EuLawLean.CivilJustice.Jurisdiction
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 1896/2006: European order for payment procedure

Regulation (EC) No 1896/2006 of the European Parliament and of the Council of 12 December 2006
creating a European order for payment procedure (OJ L 399, 30.12.2006, p. 1).

ELI: <http://data.europa.eu/eli/reg/2006/1896/oj>. Version used: consolidated text
02006R1896-20250501 (CELEX 32006R1896), retrieved from CELLAR on 11 December 2026, the latest
consolidated version. Amendments checked: Commission Regulation 936/2012 and Delegated Regulation
2017/1260 (annexes, standard forms), Council Regulation 517/2013 (Croatian accession),
Regulation 2015/2421 (Arts. 7(4), 17, 25, 30 and 31: choice between the European Small Claims
Procedure and national procedure after opposition, court fees, delegated acts) and Regulation
2023/2844 (Arts. 7(5), 7(6), 13, 16(4) and 16(5): electronic submission, signature and
service). All are included in the consolidated
version. The standard forms of the annexes are not modelled.

The Member State type is `BrusselsIa.Country`. Under Art. 2(3) "Member State" means every Member
State except Denmark, so Denmark is treated as a third State throughout (also in Art. 3). The
United Kingdom is a third State today.

## Checked figures and rules

* Art. 2(1): civil and commercial matters in cross-border cases; not revenue, customs or
  administrative matters or acta iure imperii.
* Art. 2(2): exclusions: (a) matrimonial property, wills and succession; (b) bankruptcy and
  analogous proceedings; (c) social security; (d) non-contractual claims, unless (i) agreed
  between the parties or admitted, or (ii) liquidated debts from joint ownership of property.
* Art. 2(3): "Member State" excludes Denmark.
* Art. 3(1) and 3(3): a case is cross-border if at least one party is domiciled or habitually
  resident in a Member State other than that of the court seised, at the time the application
  is submitted.
* Art. 4: pecuniary claims for a specific amount that have fallen due when the application is
  submitted.
* Art. 6(1): jurisdiction under Union law, in particular Brussels I (now Brussels Ia); 6(2):
  consumer defendant on a consumer contract: only the courts of the Member State of his domicile.
* Art. 7: contents of the application (Boolean input), Appendix of Art. 7(4) (choice of the
  procedure after opposition, refusal of a transfer).
* Art. 8 and Art. 11(1): examination and rejection grounds (a) to (d); Art. 11(2): no appeal;
  Art. 11(3): new application possible.
* Art. 9: completion or rectification when Art. 7 is not met and the claim is not clearly
  unfounded or inadmissible.
* Art. 10: proposal for a partial order when the requirements are met for only part of the claim.
* Art. 12(1): issue normally within 30 days of lodging, not counting the time taken by the
  claimant to complete, rectify or modify.
* Art. 12(3)(b) and Art. 16(2): statement of opposition sent within 30 days of service.
* Art. 16(3): no reasons required.
* Art. 17(1) and (2): after a timely opposition the proceedings continue under the European Small
  Claims Procedure (if requested and applicable) or national procedure, unless the claimant
  explicitly asked for termination; default: national procedure.
* Art. 18(1): declaration of enforceability once the opposition period plus an appropriate time
  for the statement to arrive has passed without a statement of opposition.
* Art. 19: recognition and enforcement in the other Member States without exequatur.
* Art. 20: review after expiry of the opposition period (grounds of 20(1)(a), 20(1)(b) with
  prompt action, 20(2)); review justified: order null and void; otherwise it stays in force.
* Art. 22: refusal of enforcement for an irreconcilable earlier decision ((a) to (c) cumulative)
  or to the extent of payment; 22(3): no review of substance.
* Art. 23: stay or limitation of enforcement only where review was applied for.
* Art. 24: legal representation not mandatory for the application or the opposition.
* Art. 33: applicable from 12 December 2008.

## Assumptions

* Domicile (Art. 3(2), Arts. 62 and 63 of Brussels Ia) and habitual residence are given as one
  State each, as they stood when the application was submitted (Art. 3(3)).
* Jurisdiction under Art. 6(1) (the Brussels Ia rules) is a Boolean input; only Art. 6(2) is
  computed. Whether the claim "appears to be founded" (Art. 8) and is "clearly unfounded"
  (Art. 11(1)(b)) are findings of the court, given as inputs, together with the amount for which
  the requirements are met (Art. 10).
* The deadlines of Arts. 12(1) and 16(2) are computed under Regulation 1182/71 with the public
  holidays of the Member State of origin, given as a list. The 30 days of Art. 12(1) are extended
  by the number of days the claimant took to complete, rectify or modify; that period is only
  "normally" binding, so it is a target date, not a condition.
* "Sent within 30 days" (Art. 16(2)) is checked on the date of sending. The "appropriate period"
  of Art. 18(1) for a statement to arrive is a number of days fixed by the court, an input.
* Whether the European Small Claims Procedure is applicable (Art. 17(1)(a)) is an input: its
  scope is set by Regulation 861/2007 (see `SmallClaims.eopContinuation`).
* An opposition sent out of time has no effect under Art. 17; the order becomes enforceable and
  the defendant may seek review under Art. 20.
-/

namespace EuLaw.CivilJustice.OrderForPayment

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.CivilJustice.BrusselsIa (Country)

/-! ## Territorial scope and application in time -/

/-- Art. 2(3): a Member State for the purposes of the Regulation (every Member State except
    Denmark). -/
def bound (c : Country) : Bool := c.isMS && c != .DK

/-- Art. 33, second paragraph: the Regulation applies from 12 December 2008. -/
def applicationDate : Date := ⟨2008, 12, 12⟩

/-- Art. 33: whether the Regulation applies on a given day (Arts. 28 to 31 applied earlier, from
    12 June 2008; they concern information by the Member States, the annexes and delegated acts,
    and are not modelled). -/
def applies (d : Date) : Bool := decide (applicationDate ≤ d)

/-! ## Material scope (Art. 2) -/

/-- Art. 2(1) and 2(2): the subject matter of the claim. -/
inductive Matter where
  /-- Art. 2(1): civil and commercial matters, contractual claims. -/
  | civilCommercial
  /-- Art. 2(1): revenue, customs or administrative matters. -/
  | revenueCustomsAdministrative
  /-- Art. 2(1): liability of the State for acta iure imperii. -/
  | actaIureImperii
  /-- Art. 2(2)(a): rights in property arising out of a matrimonial relationship. -/
  | matrimonialProperty
  /-- Art. 2(2)(a): wills and succession. -/
  | willsSuccession
  /-- Art. 2(2)(b): bankruptcy, winding-up, judicial arrangements, compositions. -/
  | insolvency
  /-- Art. 2(2)(c): social security. -/
  | socialSecurity
  /-- Art. 2(2)(d): claims arising from non-contractual obligations. -/
  | nonContractual
  deriving DecidableEq, Repr

/-- Arts. 2 and 4: the claim pursued. Amounts in cents. -/
structure Claim where
  /-- Art. 2: subject matter. -/
  matter : Matter := .civilCommercial
  /-- Art. 2(2)(d)(i): the non-contractual claim was agreed between the parties or admitted. -/
  agreedOrAdmitted : Bool := false
  /-- Art. 2(2)(d)(ii): liquidated debt arising from joint ownership of property. -/
  jointOwnership : Bool := false
  /-- Art. 4: a pecuniary claim. -/
  pecuniary : Bool := true
  /-- Art. 4 and Art. 7(2)(b): the specific amount claimed, in cents. -/
  amount : Nat
  /-- Art. 4: the claim had fallen due when the application was submitted. -/
  dueAtApplication : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2(1) and 2(2): whether the claim falls within the material scope. -/
def Claim.inScope (c : Claim) : Bool :=
  match c.matter with
  | .civilCommercial => true
  | .nonContractual => c.agreedOrAdmitted || c.jointOwnership
  | _ => false

/-- Art. 4: a pecuniary claim for a specific amount, due at the time of the application. -/
def Claim.eligible (c : Claim) : Bool :=
  c.pecuniary && c.amount > 0 && c.dueAtApplication

/-! ## Parties, cross-border case and jurisdiction (Arts. 3 and 6) -/

/-- Art. 3: a party, with domicile and habitual residence at the time of the application. -/
structure Party where
  /-- Art. 3(2): domicile under Arts. 59 and 60 of Regulation 44/2001, read as Arts. 62 and 63
      of Brussels Ia (Art. 80 of Regulation 1215/2012). -/
  domicile : Country
  /-- Art. 3(1): habitual residence. -/
  habitualResidence : Country := domicile
  /-- Art. 6(2): a natural person acting outside his trade or profession. -/
  consumer : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1): the party is domiciled or habitually resident in a Member State other than the
    Member State of the court seised. -/
def Party.otherMemberState (p : Party) (court : Country) : Bool :=
  (bound p.domicile && p.domicile != court) ||
    (bound p.habitualResidence && p.habitualResidence != court)

/-- Art. 7: an application for a European order for payment. -/
structure Application where
  /-- Arts. 2 and 4: the claim. -/
  claim : Claim
  /-- Art. 3(1): the claimant. -/
  claimant : Party
  /-- Art. 3(1) and Art. 6(2): the defendant. -/
  defendant : Party
  /-- Art. 5(1) and (4): the Member State of the court seised (Member State of origin). -/
  court : Country
  /-- Art. 3(3) and Art. 12(1): the day the application is lodged. -/
  lodged : Date
  /-- Art. 6(2): the claim relates to a contract the defendant concluded as a consumer. -/
  consumerContract : Bool := false
  /-- Art. 6(1): jurisdiction under Brussels Ia (finding, input). -/
  brusselsJurisdiction : Bool := true
  /-- Art. 7(2), (3) and (6): the application states every required particular and is signed. -/
  formComplete : Bool := true
  /-- Art. 8: the claim appears to be founded (finding). -/
  appearsFounded : Bool := true
  /-- Art. 10(1): amount for which the requirements are met, in cents. -/
  foundedAmount : Nat := claim.amount
  /-- Art. 7(4), second subparagraph: the claimant opposes any transfer to civil proceedings. -/
  opposesTransfer : Bool := false
  /-- Art. 7(4), first subparagraph: the claimant requested the European Small Claims
      Procedure. -/
  requestsSmallClaims : Bool := false
  deriving Repr

/-- Art. 3(1) and 3(3): the case is cross-border. -/
def Application.crossBorder (a : Application) : Bool :=
  a.claimant.otherMemberState a.court || a.defendant.otherMemberState a.court

/-- Art. 6(2): the defendant is a consumer sued on a consumer contract. -/
def Application.consumerDefendant (a : Application) : Bool :=
  a.consumerContract && a.defendant.consumer

/-- Art. 6: jurisdiction of the court seised. For a consumer defendant only the courts of the
    Member State of his domicile; otherwise Brussels Ia (input). -/
def Application.jurisdiction (a : Application) : Bool :=
  if a.consumerDefendant then a.court == a.defendant.domicile else a.brusselsJurisdiction

/-- Art. 8 and Art. 11(1)(a): the requirements of Arts. 2, 3, 4 and 6 (Art. 7 is checked
    separately, because Art. 9 allows its defects to be cured). -/
def Application.admissible (a : Application) : Bool :=
  bound a.court && applies a.lodged && a.claim.inScope && a.crossBorder && a.claim.eligible &&
    a.jurisdiction

/-! ## Examination (Arts. 8 to 12) -/

/-- Arts. 9 to 12: the outcome of the examination of the application. -/
inductive Examination where
  /-- Art. 12(1): issue of the order for the full amount. -/
  | issue
  /-- Art. 9(1): request to complete or rectify (form B). -/
  | rectify
  /-- Art. 10(1): proposal of an order for the part of the claim that is founded (form C). -/
  | proposePart (amount : Nat)
  /-- Art. 11(1)(a) and (b): rejection (form D), without appeal (Art. 11(2)). -/
  | reject
  deriving DecidableEq, Repr

/-- Arts. 8 to 12: examination of the application. -/
def examine (a : Application) : Examination :=
  if !a.admissible then .reject
  else if !a.appearsFounded || a.foundedAmount == 0 then .reject
  else if !a.formComplete then .rectify
  else if a.foundedAmount < a.claim.amount then .proposePart a.foundedAmount
  else .issue

/-- Art. 10(2) and (3) and Art. 11(1)(c), (d): the claimant's reply to a request under Art. 9 or a
    proposal under Art. 10. -/
inductive Reply where
  /-- The claimant replied in time and accepted (Art. 10(2)) or completed (Art. 9). -/
  | accepted
  /-- The claimant refused the proposal (Art. 10(3)). -/
  | refused
  /-- No reply within the time limit set by the court (Art. 9(2)). -/
  | late
  deriving DecidableEq, Repr

/-- Art. 10(2), Art. 10(3) and Art. 11(1)(d): outcome of a proposal for a partial order: the
    amount of the order, or `none` for rejection of the whole application. -/
def afterProposal (proposed : Nat) : Reply → Option Nat
  | .accepted => some proposed
  | .refused | .late => none

/-- Art. 9 and Art. 11(1)(c): outcome of a request to complete or rectify: the application goes
    on to examination under Art. 8 if the claimant completed it in time, otherwise it is
    rejected (`false`). -/
def afterRectification : Reply → Bool
  | .accepted => true
  | .refused | .late => false

/-- Art. 11(3): a rejection does not prevent a new application or national proceedings. -/
def newApplicationAllowedAfterRejection : Bool := true

/-- Art. 11(2): no appeal lies against the rejection of the application. -/
def appealAgainstRejection : Bool := false

/-- Art. 12(1): the day by which the order should normally be issued: 30 days from lodging,
    not counting the days the claimant took to complete, rectify or modify the application, with
    the rules of Regulation 1182/71. -/
def issueTarget (hol : List Date) (lodged : Date) (claimantDays : Nat) : Nat :=
  periodEnd hol lodged (.days (30 + claimantDays))

/-! ## Opposition (Arts. 16 and 17) -/

/-- Art. 12(3)(b) and Art. 16(2): last day for sending the statement of opposition, 30 days
    from service, under Regulation 1182/71 with the holidays of the Member State of origin. -/
def oppositionDeadline (hol : List Date) (service : Date) : Nat :=
  periodEnd hol service (.days 30)

/-- Art. 16(2): a statement of opposition sent on `sent` is in time. -/
def oppositionInTime (hol : List Date) (service sent : Date) : Bool :=
  decide (sent.toDays ≤ oppositionDeadline hol service)

/-- Art. 17(1): procedure after the order. -/
inductive Continuation where
  /-- Art. 18: no timely opposition; the order is to be declared enforceable. -/
  | enforceable
  /-- Art. 17(1): the claimant explicitly requested termination in case of opposition. -/
  | terminated
  /-- Art. 17(1)(a): European Small Claims Procedure, Regulation 861/2007. -/
  | smallClaims
  /-- Art. 17(1)(b) and 17(2): appropriate national civil procedure. -/
  | nationalProcedure
  deriving DecidableEq, Repr

/-- Art. 17(1) and (2): effect of a statement of opposition sent on `sent` (if any).
    `smallClaimsApplicable` says whether the claim falls within Regulation 861/2007. -/
def continuation (hol : List Date) (a : Application) (service : Date) (sent : Option Date)
    (smallClaimsApplicable : Bool) : Continuation :=
  match sent with
  | some s =>
    if oppositionInTime hol service s then
      if a.opposesTransfer then .terminated
      else if a.requestsSmallClaims && smallClaimsApplicable then .smallClaims
      else .nationalProcedure
    else .enforceable
  | none => .enforceable

/-! ## Enforceability, recognition and enforcement (Arts. 18 to 23) -/

/-- Art. 18(1): the court may declare the order enforceable on day `d` if no statement of
    opposition was sent in time and the opposition period plus `transit` days (the appropriate
    period for a statement to arrive) have passed. -/
def declarableEnforceable (hol : List Date) (service : Date) (transit : Nat) (sent : Option Date)
    (d : Date) : Bool :=
  decide (oppositionDeadline hol service + transit < d.toDays) &&
    match sent with
    | some s => !oppositionInTime hol service s
    | none => true

/-- Art. 19: an order enforceable in the Member State of origin is recognised and enforced in the
    Member State `c` without exequatur and without any possibility of opposing recognition. -/
def recognisedWithoutExequatur (enforceableInOrigin : Bool) (c : Country) : Bool :=
  enforceableInOrigin && bound c

/-- Art. 20(1) and (2): grounds for review in exceptional cases. -/
structure ReviewGrounds where
  /-- Art. 20(1)(a)(i): service by a method of Art. 14 (without proof of receipt). -/
  servedUnderArt14 : Bool := false
  /-- Art. 20(1)(a)(ii): service not in sufficient time to arrange the defence, without fault. -/
  serviceTooLate : Bool := false
  /-- Art. 20(1)(b): force majeure or extraordinary circumstances, without fault. -/
  forceMajeure : Bool := false
  /-- Art. 20(1), last part: the defendant acts promptly. -/
  actsPromptly : Bool := false
  /-- Art. 20(2): order clearly wrongly issued, or other exceptional circumstances. -/
  clearlyWrong : Bool := false
  deriving DecidableEq, Repr

/-- Art. 20(1) and (2): whether a review is justified. -/
def ReviewGrounds.justified (g : ReviewGrounds) : Bool :=
  ((g.servedUnderArt14 && g.serviceTooLate) || g.forceMajeure) && g.actsPromptly || g.clearlyWrong

/-- Art. 20(1) and (2): a review may be applied for only after the expiry of the opposition
    period of Art. 16(2). -/
def reviewAvailable (hol : List Date) (service d : Date) : Bool :=
  decide (oppositionDeadline hol service < d.toDays)

/-- Art. 20(3): the order remains in force unless the review is justified, in which case it is
    null and void. -/
def inForceAfterReview (g : ReviewGrounds) : Bool := !g.justified

/-- Art. 22(1): an earlier irreconcilable decision. -/
structure EarlierDecision where
  /-- Art. 22(1)(a): same cause of action between the same parties. -/
  sameCauseAndParties : Bool
  /-- Art. 22(1)(b): it fulfils the conditions for recognition in the Member State of
      enforcement. -/
  recognisable : Bool
  /-- Art. 22(1)(c): the irreconcilability could not have been raised in the Member State of
      origin. -/
  couldNotBeRaised : Bool
  deriving DecidableEq, Repr

/-- Art. 22(1): refusal of enforcement for irreconcilability, conditions (a) to (c) cumulative. -/
def EarlierDecision.refuses (e : EarlierDecision) : Bool :=
  e.sameCauseAndParties && e.recognisable && e.couldNotBeRaised

/-- Art. 22(1) and (2): amount still enforceable, in cents, on application by the defendant: zero
    if an earlier decision bars enforcement, otherwise the amount of the order less what the
    defendant has paid. -/
def enforceableAmount (orderAmount paid : Nat) (earlier : Option EarlierDecision) : Nat :=
  match earlier with
  | some e => if e.refuses then 0 else orderAmount - paid
  | none => orderAmount - paid

/-- Art. 23: measures available to the court of the Member State of enforcement. -/
inductive StayMeasure where
  /-- Art. 23(a): limit enforcement to protective measures. -/
  | protectiveOnly
  /-- Art. 23(b): enforcement conditional on security. -/
  | security
  /-- Art. 23(c): stay, under exceptional circumstances. -/
  | stay
  deriving DecidableEq, Repr

/-- Art. 23: a measure may be ordered only where the defendant applied for review under
    Art. 20; a stay (point (c)) requires exceptional circumstances. -/
def stayAvailable (reviewApplied exceptional : Bool) : StayMeasure → Bool
  | .protectiveOnly | .security => reviewApplied
  | .stay => reviewApplied && exceptional

/-- Art. 24: the steps for which representation by a lawyer is addressed. -/
inductive Step where
  /-- Art. 24(a): the claimant's application. -/
  | application
  /-- Art. 24(b): the defendant's statement of opposition. -/
  | opposition
  deriving DecidableEq, Repr

/-- Art. 24: representation by a lawyer or other legal professional is not mandatory. -/
def representationMandatory : Step → Bool
  | .application | .opposition => false

/-! ## Theorems -/

/-- Art. 2(3): Denmark is not a Member State for the Regulation. -/
theorem denmark_not_bound : bound .DK = false := rfl

/-- Art. 6(2): if the defendant is a consumer sued on a consumer contract, only the courts of the
    Member State of his domicile have jurisdiction. -/
theorem consumer_only_domicile (a : Application) (hc : a.consumerDefendant = true)
    (hj : a.jurisdiction = true) : a.court = a.defendant.domicile := by
  unfold Application.jurisdiction at hj
  simp only [hc, ite_true] at hj
  exact beq_iff_eq.mp hj

/-- Art. 6(2) with Art. 12: an order issued against a consumer defendant comes from the Member
    State of his domicile. -/
theorem issue_consumer_domicile (a : Application) (hc : a.consumerDefendant = true)
    (hi : examine a = .issue) : a.court = a.defendant.domicile := by
  apply consumer_only_domicile a hc
  unfold examine at hi
  by_cases h : a.admissible = true
  · unfold Application.admissible at h
    simp only [Bool.and_eq_true] at h
    exact h.2
  · simp [h] at hi

/-- Arts. 8, 11 and 12: an order is issued only on an admissible application (Arts. 2, 3, 4 and
    6), in particular only in a cross-border case. -/
theorem issue_admissible (a : Application) (hi : examine a = .issue) :
    a.admissible = true ∧ a.formComplete = true := by
  unfold examine at hi
  by_cases h1 : a.admissible = true <;> by_cases h2 : a.formComplete = true <;> simp_all <;>
    split at hi <;> simp_all

/-- Art. 3(1): an issued order concerns a cross-border case. -/
theorem issue_crossBorder (a : Application) (hi : examine a = .issue) : a.crossBorder = true := by
  have h := (issue_admissible a hi).1
  unfold Application.admissible at h
  simp only [Bool.and_eq_true] at h
  exact h.1.1.2

/-- Art. 10(1): a proposal is for less than the amount claimed. -/
theorem proposePart_lt (a : Application) (n : Nat) (h : examine a = .proposePart n) :
    n < a.claim.amount ∧ 0 < n := by
  unfold examine at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · simp at h
      · split at h
        · rename_i h1 h2 h3 h4
          simp only [Examination.proposePart.injEq] at h
          subst h
          simp only [Bool.or_eq_true, Bool.not_eq_true', beq_iff_eq, not_or] at h2
          omega
        · simp at h

/-- Art. 16(2) with Regulation 1182/71: the opposition period ends at least 30 days after service. -/
theorem oppositionDeadline_after_service (hol : List Date) (service : Date) :
    service.toDays + 30 ≤ oppositionDeadline hol service :=
  days_le_periodEnd hol service 30

/-- Art. 16(2): a later service never shortens the opposition period. -/
theorem oppositionDeadline_mono (hol : List Date) {s₁ s₂ : Date} (h : s₁ ≤ s₂) :
    oppositionDeadline hol s₁ ≤ oppositionDeadline hol s₂ :=
  periodEnd_days_mono h hol 30

/-- Art. 16(2): an opposition sent within 30 calendar days of service is always in time. -/
theorem oppositionInTime_of_within (hol : List Date) (service sent : Date)
    (h : sent.toDays ≤ service.toDays + 30) : oppositionInTime hol service sent = true := by
  have := oppositionDeadline_after_service hol service
  unfold oppositionInTime
  exact decide_eq_true (by omega)

/-- Art. 18(1): an order can be declared enforceable only after the opposition period has
    expired, and in fact more than 30 days after service. -/
theorem enforceable_after_period (hol : List Date) (service : Date) (transit : Nat)
    (sent : Option Date) (d : Date) (h : declarableEnforceable hol service transit sent d = true) :
    oppositionDeadline hol service < d.toDays ∧ service.toDays + 30 < d.toDays := by
  unfold declarableEnforceable at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  have := oppositionDeadline_after_service hol service
  omega

/-- Arts. 17(1) and 18(1): a timely opposition prevents the declaration of enforceability. -/
theorem timely_opposition_blocks (hol : List Date) (service s : Date) (transit : Nat) (d : Date)
    (h : oppositionInTime hol service s = true) :
    declarableEnforceable hol service transit (some s) d = false := by
  unfold declarableEnforceable
  simp [h]

/-- Art. 17(1): after a timely opposition the case never becomes enforceable under Art. 18; it is
    terminated only if the claimant so requested. -/
theorem timely_opposition_continuation (hol : List Date) (a : Application) (service s : Date)
    (sc : Bool) (h : oppositionInTime hol service s = true) :
    continuation hol a service (some s) sc ≠ .enforceable ∧
      (continuation hol a service (some s) sc = .terminated ↔ a.opposesTransfer = true) := by
  unfold continuation
  simp only [h, ite_true]
  by_cases ho : a.opposesTransfer = true
  · simp [ho]
  · have ho' : a.opposesTransfer = false := by simpa using ho
    simp only [ho', Bool.false_eq_true, ite_false]
    constructor
    · split <;> simp
    · split <;> simp

/-- Art. 17(2): without a request for the Small Claims Procedure, a timely opposition leads to the
    national procedure unless the claimant refused any transfer. -/
theorem default_national (hol : List Date) (a : Application) (service s : Date) (sc : Bool)
    (h : oppositionInTime hol service s = true) (ht : a.opposesTransfer = false)
    (hr : a.requestsSmallClaims = false) :
    continuation hol a service (some s) sc = .nationalProcedure := by
  simp [continuation, h, ht, hr]

/-- Arts. 18(1) and 20: whenever the order can be declared enforceable, the period of
    Art. 16(2) has expired, so the review of Art. 20 is open. -/
theorem enforceable_implies_reviewAvailable (hol : List Date) (service : Date) (transit : Nat)
    (sent : Option Date) (d : Date) (h : declarableEnforceable hol service transit sent d = true) :
    reviewAvailable hol service d = true := by
  have := (enforceable_after_period hol service transit sent d h).1
  unfold reviewAvailable
  exact decide_eq_true this

/-- Art. 22: the enforceable amount never exceeds the amount of the order. -/
theorem enforceableAmount_le (o p : Nat) (e : Option EarlierDecision) :
    enforceableAmount o p e ≤ o := by
  unfold enforceableAmount
  cases e with
  | none => simp only; omega
  | some e => simp only; split <;> omega

/-- Art. 22(2): more payment never increases the enforceable amount. -/
theorem enforceableAmount_antitone (o : Nat) {p q : Nat} (h : p ≤ q) (e : Option EarlierDecision) :
    enforceableAmount o q e ≤ enforceableAmount o p e := by
  unfold enforceableAmount
  cases e with
  | none => simp only; omega
  | some e => simp only; split <;> omega

/-- Art. 24: representation is never mandatory for the application or the opposition. -/
theorem no_mandatory_representation (s : Step) : representationMandatory s = false := by
  cases s <;> rfl

/-! ## Counterexample and non-vacuity -/

/-- Art. 2(3) with Art. 3(1): counterexample to "a case with a party domiciled outside the forum
    State is cross-border": a claimant domiciled in Denmark suing a German defendant before a
    German court is not a cross-border case, because Denmark is not a Member State. -/
def danishClaimant : Application where
  claim := { amount := 500000 }
  claimant := { domicile := .DK }
  defendant := { domicile := .DE }
  court := .DE
  lodged := ⟨2026, 3, 2⟩

/-- Art. 3(1): the Danish case is not cross-border and is rejected (Art. 11(1)(a)). -/
theorem danish_not_crossBorder :
    danishClaimant.crossBorder = false ∧ examine danishClaimant = .reject := by decide

/-- Non-vacuity witness for Arts. 2 to 12: a French supplier claims EUR 5 000 from a Belgian
    company before a Belgian court; the order is issued. -/
def frenchSupplier : Application where
  claim := { amount := 500000 }
  claimant := { domicile := .FR }
  defendant := { domicile := .BE }
  court := .BE
  lodged := ⟨2026, 3, 2⟩

/-- Non-vacuity for Art. 12(1): the witness application leads to the issue of an order. -/
theorem frenchSupplier_issue : examine frenchSupplier = .issue := by decide

end EuLaw.CivilJustice.OrderForPayment
