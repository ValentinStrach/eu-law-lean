import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Part-time work: Directive 97/81/EC

## Legal status at 11 December 2026

Council Directive 97/81/EC of 15 December 1997 concerning the Framework Agreement on part-time
work concluded by UNICE, CEEP and the ETUC, OJ L 14, 20.1.1998, p. 9, ELI
<http://data.europa.eu/eli/dir/1997/81/oj>, extended to the United Kingdom by Council Directive
98/23/EC of 7 April 1998 (OJ L 131, 5.5.1998, p. 10).

The latest consolidated version CELLAR lists, `01997L0081-19980525`, incorporates Directive
98/23/EC (marked M1, which inserts Art. 2(1a)); it was retrieved from CELLAR on 11 December 2026
and is the text modelled. The Directive is in force and has not been amended since.

The Directive has four articles. Art. 1 puts into effect the framework agreement of 6 June 1997
annexed to it; the operative rules are the clauses of that Annex, which CELLAR does not number as
articles. They are modelled here as the content of Art. 1 and cited as "Clause N" of the
framework agreement (the Annex), in the same way as in `FixedTermWork`.

## As modelled

* Art. 1 and Clause 2(1): the agreement applies to part-time workers with an employment contract
  or relationship as defined in each Member State. Clause 2(2): the option to exclude wholly or
  partly part-time workers who work on a casual basis, for objective reasons, after consulting
  the social partners; such exclusions should be reviewed periodically.
* Clause 3(1): a part-time worker is an employee whose normal hours of work, calculated weekly
  or on average over a period of employment of up to one year, are less than those of a
  comparable full-time worker. Clause 3(2): the comparable full-time worker, in the same
  establishment, otherwise by reference to the applicable collective agreement, otherwise
  national law, collective agreements or practice.
* Clause 4(1): no less favourable treatment in employment conditions solely because of part-time
  work, unless justified on objective grounds. Clause 4(2): pro rata temporis where
  appropriate. Clause 4(4): qualifications of period of service, time worked or earnings need
  objective reasons and should be reviewed periodically. Statutory social security is for the
  Member States (third paragraph of the preamble of the agreement) and is outside the clause.
* Clause 5(2): refusal to transfer between full-time and part-time work is not in itself a valid
  reason for termination, without prejudice to termination for other reasons such as the
  operational requirements of the establishment. Clause 5(3): employers should, as far as
  possible, consider requests to transfer and the information and access measures listed.
* Clause 6(1): more favourable provisions allowed. Clause 6(2): implementation is no valid
  ground for reducing the general level of protection.
* Art. 2(1) and (1a): transposition by 20 January 2000, with at most one more year; for the
  United Kingdom 7 April 2000 (history only, the United Kingdom has left the Union). Art. 3:
  entry into force on the day of publication.

No case of the Court of Justice is cited: none was read from CELLAR in this run.

Not modelled: Clause 1 (purpose), Clause 4(3) (arrangements left to Member States), Clause 5(1)
(obstacles to part-time work: a duty to identify and review, with no testable content), Clause
6(3) to (6), Art. 2(2) (communication of national provisions).

## Assumptions

* Evaluative facts are inputs: whether a person is an employee under national law, whether work
  is casual, whether there are objective reasons, whether a difference in treatment is "solely"
  because of part-time work, whether pro rata temporis is appropriate, whether a comparable
  full-time worker has the same type of contract and similar work, and whether national law
  permits a termination for another reason.
* Hours are whole minutes per week. Averaging under Clause 3(1) is a list of weekly hours over
  at most 52 weeks; a longer list is not a valid basis. The average is rounded down.
* Clause 4(1) is checked one employment condition at a time, as an amount in cents, days or any
  unit. The comparator's entitlement is reduced pro rata temporis by the ratio of the
  part-time worker's hours to the full-time worker's hours, rounded down. A part-time worker
  receiving at least that amount is not treated less favourably.
* Clause 4(4): the Member State may impose a qualification only where justified by objective
  reasons; whether the qualification is met is a comparison of the worker's value with the
  threshold. The periodic review is a "should": it is reported by `Qualification.reviewOverdue`
  and does not make a qualification unlawful.
* Clause 5(2): the grounds of a termination are a list; the refusal to transfer never counts as
  a valid ground, and the termination is permitted if at least one other ground is valid under
  national law, which is an input.
* Clause 5(3) and Clause 2(2) (periodic review) use "should" and "as far as possible": they are
  obligations of means. A failure to consider is reported only where consideration was possible.
* Clause 6(2): a reduction of the general level of protection is unlawful only when its ground
  is the implementation of the agreement.
* Art. 2(1), second subparagraph: the extra year is available only for special difficulties or
  implementation by a collective agreement; consultation of the social partners is not stated
  in the article and is not required here. Art. 2(1a): the extra year is applied to the United
  Kingdom date as well; the text replaces only the date of 20 January 2000.
-/

namespace EuLaw.Social.PartTimeWork

open EuLaw.Time

/-! ## Scope and definitions (Art. 1, Clauses 2 and 3) -/

/-- How the normal hours of work are calculated under Clause 3(1). -/
inductive HoursBasis where
  /-- Weekly basis, in minutes. -/
  | weekly (minutes : Nat)
  /-- Average over a period of employment of up to one year: the hours of each week. -/
  | average (weeks : List Nat)
  deriving DecidableEq, Repr

/-- Clause 3(1): the normal weekly hours in minutes. An average counts only for a period of
    employment of up to one year (52 weeks) and at least one week. -/
def HoursBasis.value : HoursBasis → Option Nat
  | .weekly m => some m
  | .average ws =>
    if ws.length = 0 ∨ 52 < ws.length then none else some (ws.foldl (· + ·) 0 / ws.length)

/-- Clause 2(2): how far a Member State or the social partners exclude casual part-time workers. -/
inductive Extent where
  | wholly
  | partly
  deriving DecidableEq, Repr

/-- Clause 2(2): an exclusion of part-time workers who work on a casual basis. Default: none. -/
structure Options where
  /-- Clause 2(2): the extent of the exclusion; `none` for no exclusion. -/
  exclusion : Option Extent := none
  /-- Clause 2(2): the exclusion is for objective reasons. -/
  objectiveReasons : Bool := false
  /-- Clause 2(2): made after consulting the social partners (or by them at the appropriate
      level). -/
  consulted : Bool := false
  /-- Clause 2(2): the exclusion is reviewed periodically (a "should"). -/
  reviewed : Bool := true
  deriving DecidableEq, Repr

/-- Clause 2(2): an exclusion is validly adopted only for objective reasons and after
    consultation. -/
def Options.valid (o : Options) : Bool :=
  o.exclusion.isSome && o.objectiveReasons && o.consulted

/-- Clause 2(2), last sentence: exclusions should be reviewed periodically. A valid exclusion
    that has not been reviewed is reported, not invalidated. -/
def Options.reviewOverdue (o : Options) : Bool := o.valid && !o.reviewed

/-- Clause 2 and Clause 3(1): an employee and the facts relevant to scope. -/
structure Worker where
  /-- Clause 2(1): employment contract or relationship as defined in national law, collective
      agreements or practice. -/
  hasEmploymentRelationship : Bool := true
  /-- Clause 3(1): the normal hours of work. -/
  hours : HoursBasis
  /-- Clause 2(2): the worker works on a casual basis. -/
  casual : Bool := false
  deriving DecidableEq, Repr

/-- Clause 3(1): a part-time worker has normal hours below those of the comparable full-time
    worker (given in minutes per week). -/
def Worker.isPartTime (w : Worker) (fullTimeMinutes : Nat) : Bool :=
  w.hasEmploymentRelationship &&
    match w.hours.value with
    | none => false
    | some h => decide (h < fullTimeMinutes)

/-- Clause 2: the agreement applies to a part-time worker, unless the casual worker is wholly
    excluded under a valid Clause 2(2) exclusion. A partial exclusion leaves the worker in
    scope (the part excluded is not modelled). -/
def Worker.inScope (o : Options) (fullTimeMinutes : Nat) (w : Worker) : Bool :=
  w.isPartTime fullTimeMinutes && !(o.valid && w.casual && o.exclusion == some .wholly)

/-- Clause 3(2): the reference for the comparable full-time worker. -/
inductive Comparator where
  /-- A full-time worker in the same establishment (first subparagraph). -/
  | sameEstablishment
  /-- The applicable collective agreement (second subparagraph). -/
  | collectiveAgreement
  /-- National law, collective agreements or practice (second subparagraph). -/
  | nationalLaw
  deriving DecidableEq, Repr

/-- Clause 3(2): which comparator applies: the same establishment first, otherwise the
    applicable collective agreement, otherwise national law, collective agreements or
    practice. -/
def comparator (fullTimeInEstablishment collectiveAgreementApplies : Bool) : Comparator :=
  if fullTimeInEstablishment then .sameEstablishment
  else if collectiveAgreementApplies then .collectiveAgreement
  else .nationalLaw

/-! ## Non-discrimination (Clause 4) -/

/-- Clause 4(1): kinds of conditions; the preamble of the agreement (third paragraph) leaves statutory social
    security to the Member States. -/
inductive ConditionKind where
  | pay
  /-- A pension or other benefit depending on the employment relationship. -/
  | occupationalPension
  /-- A benefit under a statutory social security scheme. -/
  | statutorySocialSecurity
  | other
  deriving DecidableEq, Repr

/-- Clause 4(1) with the preamble (third paragraph): employment conditions exclude statutory
    social security. -/
def ConditionKind.isEmploymentCondition : ConditionKind → Bool
  | .statutorySocialSecurity => false
  | _ => true

/-- One employment condition compared under Clause 4. -/
structure Condition where
  kind : ConditionKind := .pay
  /-- What the part-time worker receives. -/
  partTime : Nat
  /-- What the comparable full-time worker receives. -/
  fullTime : Nat
  /-- Clause 4(2): pro rata temporis is appropriate for this condition. -/
  proRata : Bool := false
  /-- Normal hours of the part-time worker, in minutes per week. -/
  partTimeMinutes : Nat := 0
  /-- Normal hours of the comparable full-time worker, in minutes per week. -/
  fullTimeMinutes : Nat := 1
  /-- Clause 4(1): the difference is due solely to part-time work. -/
  solelyPartTime : Bool := true
  /-- Clause 4(1): different treatment is justified on objective grounds. -/
  objectiveGrounds : Bool := false
  deriving DecidableEq, Repr

/-- Clause 4(1) and (2): what the part-time worker is entitled to, the comparator's amount,
    pro rata temporis where appropriate (rounded down). -/
def Condition.entitlement (c : Condition) : Nat :=
  if c.proRata then c.fullTime * c.partTimeMinutes / c.fullTimeMinutes else c.fullTime

/-- Clause 4(1): the condition complies with the principle of non-discrimination. -/
def Condition.complies (c : Condition) : Bool :=
  !c.kind.isEmploymentCondition || !c.solelyPartTime || c.objectiveGrounds
    || decide (c.entitlement ≤ c.partTime)

/-- Clause 4(4): what the qualification is measured in. -/
inductive QualificationKind where
  | periodOfService
  | timeWorked
  | earnings
  deriving DecidableEq, Repr

/-- Clause 4(4): a qualification for access to a particular condition of employment. -/
structure Qualification where
  kind : QualificationKind
  /-- The threshold, in months, hours or cents according to `kind`. -/
  threshold : Nat
  /-- Clause 4(4): justified by objective reasons. -/
  objectiveReasons : Bool := false
  /-- Clause 4(4), second sentence: reviewed periodically (a "should"). -/
  reviewed : Bool := true
  deriving DecidableEq, Repr

/-- Clause 4(4): a qualification is permitted only where justified by objective reasons. -/
def Qualification.permitted (q : Qualification) : Bool := q.objectiveReasons

/-- Clause 4(4): the worker's value reaches the threshold. -/
def Qualification.met (q : Qualification) (value : Nat) : Bool := decide (q.threshold ≤ value)

/-- Clause 4(4): access to the condition is lawfully granted or refused: a worker meeting the
    qualification has access; one not meeting it can be refused only if the qualification is
    permitted. -/
def Qualification.accessLawful (q : Qualification) (value : Nat) (granted : Bool) : Bool :=
  if q.met value then granted else granted || q.permitted

/-- Clause 4(4), second sentence: a permitted qualification that has not been reviewed
    periodically is reported (a "should", not a breach). -/
def Qualification.reviewOverdue (q : Qualification) : Bool := q.permitted && !q.reviewed

/-! ## Opportunities for part-time work (Clause 5) -/

/-- Clause 5(2): a ground of termination of employment. -/
inductive Ground where
  /-- The worker's refusal to transfer from full-time to part-time work or the reverse. -/
  | refusalToTransfer
  /-- The operational requirements of the establishment concerned. -/
  | operationalRequirements
  /-- Any other reason under national law, collective agreements or practice. -/
  | other
  deriving DecidableEq, Repr

/-- Clause 5(2): whether a ground is valid, given whether national law, collective agreements
    and practice accept it as a reason for termination. The refusal to transfer is never valid
    in itself. -/
def Ground.valid (national : Ground → Bool) : Ground → Bool
  | .refusalToTransfer => false
  | g => national g

/-- Clause 5(2): a termination on the given grounds is permitted if at least one ground is
    valid; the refusal to transfer does not prejudice termination for other reasons. -/
def terminationPermitted (national : Ground → Bool) (grounds : List Ground) : Bool :=
  grounds.any (Ground.valid national)

/-- Clause 5(3)(a) and (b): the kinds of request by a worker to change working time. -/
inductive TransferRequest where
  /-- Full-time to part-time work that becomes available in the establishment. -/
  | toPartTime
  /-- Part-time to full-time work, or an increase of working time, should the opportunity arise. -/
  | toFullTime
  deriving DecidableEq, Repr

/-- Clause 5(3): employers should, as far as possible, give consideration to requests: an
    obligation of means, met if the request was considered or consideration was not possible. -/
def considerationComplies (considered possible : Bool) : Bool := considered || !possible

/-! ## Implementation (Clause 6) -/

/-- Clause 6(2): grounds for a change in the national level of protection. -/
inductive ChangeGround where
  | implementationOfAgreement
  | other
  deriving DecidableEq, Repr

/-- Clause 6(1) and (2): a change of the general level of protection (an index, higher is more
    protective). Raising it is always allowed; lowering it is not on the ground of implementing
    the agreement. -/
def changeComplies (before after : Nat) (g : ChangeGround) : Bool :=
  decide (before ≤ after) || g != .implementationOfAgreement

/-! ## Dates (Arts. 2 and 3) -/

/-- Art. 3: publication in the Official Journal, OJ L 14, 20.1.1998. -/
def published : Date := ⟨1998, 1, 20⟩

/-- Art. 3: entry into force on the day of publication. -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 2(1), first subparagraph: transposition deadline. -/
def transposition : Date := ⟨2000, 1, 20⟩

/-- Art. 2(1a), inserted by Directive 98/23/EC: the date for the United Kingdom, in force as
    history only. -/
def transpositionUK : Date := ⟨2000, 4, 7⟩

/-- Art. 2(1) and (1a): the deadline, with the extra year (second subparagraph) where there are
    special difficulties or implementation by a collective agreement; `unitedKingdom` selects
    the date of Art. 2(1a). -/
def transpositionDeadline (unitedKingdom specialDifficultiesOrAgreement : Bool) : Date :=
  let d := if unitedKingdom then transpositionUK else transposition
  if specialDifficultiesOrAgreement then d.addMonths 12 else d

#guard inForce == ⟨1998, 1, 20⟩
#guard transpositionDeadline false true == ⟨2001, 1, 20⟩
#guard transpositionDeadline true false == ⟨2000, 4, 7⟩

/-! ## Theorems -/

/-- Clause 2(2): without any exclusion, every part-time worker is in scope. -/
theorem inScope_no_options (fullTime : Nat) (w : Worker) :
    w.inScope {} fullTime = w.isPartTime fullTime := by
  simp [Worker.inScope, Options.valid]

/-- Clause 3(1): a worker whose hours are not below the full-time hours is never in scope. -/
theorem not_inScope_full_time (o : Options) (fullTime h : Nat) (w : Worker)
    (hw : w.hours = .weekly h) (hh : fullTime ≤ h) : w.inScope o fullTime = false := by
  simp [Worker.inScope, Worker.isPartTime, hw, HoursBasis.value]
  intro _
  omega

/-- Clause 2(2): an exclusion adopted without objective reasons or without consultation leaves
    the casual worker in scope. -/
theorem invalid_exclusion_in_scope (o : Options) (fullTime : Nat) (w : Worker)
    (h : o.valid = false) : w.inScope o fullTime = w.isPartTime fullTime := by
  simp [Worker.inScope, h]

/-- Clause 3(1): an average over more than 52 weeks is not a valid basis, so such a worker is
    not a part-time worker. -/
theorem average_over_year_invalid (fullTime : Nat) (w : Worker) (ws : List Nat)
    (hw : w.hours = .average ws) (hl : 52 < ws.length) : w.isPartTime fullTime = false := by
  simp [Worker.isPartTime, hw, HoursBasis.value, hl]

/-- Clause 3(2): the collective agreement is the comparator only where there is no full-time
    worker in the same establishment. -/
theorem collective_agreement_fallback (b : Bool) :
    comparator false b = (if b then .collectiveAgreement else .nationalLaw) := by
  cases b <;> rfl

/-- Clause 3(2): a full-time worker in the same establishment always takes precedence. -/
theorem same_establishment_first (b : Bool) : comparator true b = .sameEstablishment := by
  rfl

/-- Clause 3(2): national law is the comparator only if there is neither a full-time worker in
    the establishment nor an applicable collective agreement. -/
theorem national_law_last (a b : Bool) :
    comparator a b = .nationalLaw ↔ (a = false ∧ b = false) := by
  cases a <;> cases b <;> simp [comparator]

/-- Clause 4(2): the pro rata entitlement never exceeds the comparator's amount when the
    part-time hours do not exceed the full-time hours. -/
theorem entitlement_le (c : Condition) (h : c.partTimeMinutes ≤ c.fullTimeMinutes) :
    c.entitlement ≤ c.fullTime := by
  unfold Condition.entitlement
  split
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm c.fullTimeMinutes]
    exact Nat.mul_le_mul_left _ h
  · exact Nat.le_refl _

/-- Clause 4(2): the pro rata entitlement grows with the hours worked. -/
theorem entitlement_mono (c : Condition) (m : Nat) (h : c.partTimeMinutes ≤ m) :
    c.entitlement ≤ { c with partTimeMinutes := m }.entitlement := by
  unfold Condition.entitlement
  simp only
  split
  · exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
  · exact Nat.le_refl _

/-- Clause 4(1): receiving at least what the comparable full-time worker receives always
    complies. -/
theorem complies_of_equal (c : Condition) (h : c.fullTime ≤ c.partTime)
    (hd : c.partTimeMinutes ≤ c.fullTimeMinutes) : c.complies = true := by
  have := entitlement_le c hd
  simp [Condition.complies]
  omega

/-- Clause 4(1): without objective grounds and without pro rata, any amount below the
    comparator's breaches the clause. -/
theorem breach_of_less (c : Condition) (hk : c.kind.isEmploymentCondition = true)
    (hs : c.solelyPartTime = true) (ho : c.objectiveGrounds = false) (hp : c.proRata = false)
    (h : c.partTime < c.fullTime) : c.complies = false := by
  simp [Condition.complies, Condition.entitlement, hk, hs, ho, hp]
  omega

/-- Clause 4(1) with the preamble: statutory social security is outside the clause, whatever
    the amounts. -/
theorem statutory_social_security_outside (c : Condition)
    (h : c.kind = .statutorySocialSecurity) : c.complies = true := by
  simp [Condition.complies, h, ConditionKind.isEmploymentCondition]

/-- Clause 4(1): objective grounds always justify a difference. -/
theorem objective_grounds_comply (c : Condition) (h : c.objectiveGrounds = true) :
    c.complies = true := by
  simp [Condition.complies, h]

/-- Clause 4(4): without objective reasons, refusing access to a worker below the threshold is
    unlawful; granting it is lawful. -/
theorem refusal_unlawful_without_reasons (q : Qualification) (value : Nat)
    (hv : q.met value = false) (ho : q.objectiveReasons = false) :
    q.accessLawful value false = false ∧ q.accessLawful value true = true := by
  simp [Qualification.accessLawful, hv, Qualification.permitted, ho]

/-- Clause 4(4): with objective reasons, refusing access below the threshold is lawful. -/
theorem refusal_lawful_with_reasons (q : Qualification) (value : Nat)
    (hv : q.met value = false) (ho : q.objectiveReasons = true) :
    q.accessLawful value false = true := by
  simp [Qualification.accessLawful, hv, Qualification.permitted, ho]

/-- Clause 4(4): a worker meeting the qualification is lawfully granted access and unlawfully
    refused it. -/
theorem met_must_be_granted (q : Qualification) (value : Nat) (hv : q.met value = true) :
    q.accessLawful value true = true ∧ q.accessLawful value false = false := by
  simp [Qualification.accessLawful, hv]

/-- Clause 5(2): the refusal to transfer is never a valid ground. -/
theorem refusal_never_valid (national : Ground → Bool) :
    Ground.valid national .refusalToTransfer = false := rfl

/-- Clause 5(2): a termination whose only ground is the refusal to transfer is never
    permitted, whatever national law accepts. -/
theorem refusal_alone_never_permits (national : Ground → Bool) :
    terminationPermitted national [.refusalToTransfer] = false := by
  rfl

/-- Clause 5(2): the refusal does not prejudice termination for other reasons: adding it to
    the grounds changes nothing. -/
theorem refusal_does_not_change_permission (national : Ground → Bool) (gs : List Ground) :
    terminationPermitted national (.refusalToTransfer :: gs) = terminationPermitted national gs := by
  simp [terminationPermitted, Ground.valid]

/-- Clause 5(2): a termination for operational requirements that national law accepts is
    permitted even if the worker refused a transfer. -/
theorem operational_requirements_permit (national : Ground → Bool)
    (h : national .operationalRequirements = true) :
    terminationPermitted national [.refusalToTransfer, .operationalRequirements] = true := by
  simp [terminationPermitted, Ground.valid, h]

/-- Clause 5(3): where consideration is possible, it must have taken place. -/
theorem consideration_needed_when_possible (c : Bool) :
    considerationComplies c true = c := by
  cases c <;> rfl

/-- Clause 6(2): lowering protection on the ground of implementing the agreement never
    complies. -/
theorem regression_by_implementation (b a : Nat) (h : a < b) :
    changeComplies b a .implementationOfAgreement = false := by
  simp [changeComplies]
  omega

/-- Clause 6(1): raising the level of protection always complies, whatever the ground. -/
theorem more_favourable_complies (b a : Nat) (g : ChangeGround) (h : b ≤ a) :
    changeComplies b a g = true := by
  simp [changeComplies, h]

/-- Art. 2(1): the extra year only moves the deadline later. -/
theorem extra_year_later (uk : Bool) :
    transpositionDeadline uk false < transpositionDeadline uk true := by
  cases uk <;> decide

/-- Arts. 2 and 3: entry into force precedes the deadline, which precedes its extension, and
    the United Kingdom date of Art. 2(1a) is later than the general one. -/
theorem dates_ordered :
    inForce < transposition ∧ transposition < transpositionUK ∧
      transposition < transpositionDeadline false true := by decide

/-! ### Worked example and non-vacuity -/

/-- Clause 3(1) example: a part-time worker at 20 hours a week (1200 minutes) against 40 hours (2400 minutes). -/
def halfTimer : Worker := { hours := .weekly 1200 }

/-- Clause 4 example: a monthly pay of 1000 euro (100000 cents) for the full-time worker. -/
def payHalf : Condition :=
  { partTime := 50000, fullTime := 100000, proRata := true,
    partTimeMinutes := 1200, fullTimeMinutes := 2400 }

/-- Non-vacuity of the Clause 3 and 4 theorems: the half-time worker is a part-time worker in
    scope, and receiving half the pay pro rata temporis complies. -/
theorem halfTimer_example :
    halfTimer.isPartTime 2400 = true ∧ halfTimer.inScope {} 2400 = true ∧
      payHalf.entitlement = 50000 ∧ payHalf.complies = true := by decide

/-- Counterexample to "a lower amount always breaches Clause 4": half the pay for half the
    hours is lower than the full-time amount yet lawful, because of pro rata temporis (Clause
    4(2)); without pro rata the same amount breaches Clause 4(1). -/
theorem pro_rata_difference_lawful :
    payHalf.partTime < payHalf.fullTime ∧ payHalf.complies = true ∧
      ({ payHalf with proRata := false } : Condition).complies = false := by decide

/-! ## Art. 4: addressees -/

/-- Art. 4: who the Directive is addressed to. Under the third paragraph of Art. 288 TFEU a
    directive binds, as to the result to be achieved, each Member State to which it is addressed,
    leaving the choice of form and methods to the national authorities. -/
inductive Addressee where
  | memberState
  | employer
  | worker
  deriving DecidableEq, Repr

/-- Art. 4: the Directive is addressed to the Member States, and to no one else; the duties of
    employers and the rights of workers come from the national transposing measures. -/
def Addressee.bound : Addressee → Bool
  | .memberState => true
  | _ => false

/-- Art. 4: every Member State, and only the Member States, are addressees. -/
theorem bound_iff (a : Addressee) : a.bound = true ↔ a = .memberState := by
  cases a <;> simp [Addressee.bound]

end EuLaw.Social.PartTimeWork
