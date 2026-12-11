import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fixed-term work: Directive 1999/70/EC

## Legal status at 11 December 2026

Council Directive 1999/70/EC of 28 June 1999 concerning the framework agreement on fixed-term
work concluded by ETUC, UNICE and CEEP, OJ L 175, 10.7.1999, p. 43, corrected by the
corrigendum OJ L 244, 16.9.1999, p. 64, ELI <http://data.europa.eu/eli/dir/1999/70/oj>.

The only consolidated version CELLAR lists, `01999L0070-19990710`, incorporates the corrigendum
and no amending act; it was retrieved from CELLAR on 11 December 2026 and is the text modelled.

The Directive has four articles. Art. 1 puts into effect the framework agreement of
18 March 1999 annexed to it; the operative rules are the clauses of that Annex, which CELLAR
does not number as articles. They are modelled here as the content of Art. 1 and cited as
"Clause N" of the framework agreement (the Annex).

## As modelled

* Art. 1 and Clause 2(1): the agreement applies to fixed-term workers with an employment
  contract or relationship as defined in each Member State. Clause 2(2): the option to exclude
  (a) initial vocational training relationships and apprenticeship schemes and (b) contracts
  concluded within a specific public or publicly supported training, integration and
  vocational retraining programme.
* Clause 3(1): a fixed-term worker has a contract entered into directly with the employer whose
  end is determined by objective conditions (a specific date, the completion of a specific
  task, a specific event); workers placed by a temporary-work agency are outside the agreement
  (fourth paragraph of the preamble of the agreement). Clause 3(2): the comparable permanent
  worker, in the same establishment, otherwise the applicable collective agreement, otherwise
  national law, collective agreements or practice.
* Clause 4(1): no less favourable treatment in employment conditions solely because of the
  fixed term, unless justified on objective grounds. Clause 4(2): pro rata temporis. Clause
  4(4): period-of-service qualifications the same unless objective grounds justify a
  difference.
* Clause 5(1): at least one of the measures (a) objective reasons for renewal, (b) a maximum
  total duration, (c) a maximum number of renewals, unless equivalent legal measures exist.
  Clause 5(2)(a): when contracts are "successive" (a national definition by the gap between
  contracts); Clause 5(2)(b): conversion into a contract of indefinite duration. A national
  regime is a value of `Regime`; `abusive` checks a sequence of contracts against it.
* Clause 6(1): information on vacancies (individually or by a general announcement); Clause
  6(2): training access, an obligation of means only ("as far as possible").
* Clause 7(1): fixed-term workers count towards the thresholds for workers' representative
  bodies; Clause 7(3): information of representative bodies, as far as possible.
* Clause 8(1): more favourable provisions allowed; Clause 8(3): non-regression.
* Art. 2: transposition by 10 July 2001 (date as corrected), with at most one more year in case
  of special difficulties or implementation by a collective agreement, after consultation of
  management and labour. Art. 3: entry into force on the day of publication.

Case law (judgments read from CELLAR):
* C-212/04 Adeneler, ECLI:EU:C:2006:443: an objective reason under Clause 5(1)(a) requires
  precise and concrete circumstances characterising the activity; a general and abstract
  authorisation by statute is not one (paras 69 to 75, operative part 1). A national rule under
  which only contracts separated by no more than 20 working days are "successive" is precluded
  (paras 84 to 89, operative part 2). Absent another effective measure, a ban on converting
  abusive successive contracts into contracts of indefinite duration is precluded (operative
  part 3).
* C-268/06 Impact, ECLI:EU:C:2008:223: Clause 4(1) is unconditional and sufficiently precise
  (directly effective), Clause 5(1) is not (operative part 2); employment conditions in
  Clause 4 include pay and occupational pensions depending on the employment relationship, but
  not pensions under a statutory social security scheme (operative part 5).

Not modelled: Clause 1 (purpose), Clause 4(3) and 7(2) (arrangements left to Member States),
Clause 8(2), (4) to (6).

## Assumptions

* Evaluative facts are inputs: whether a person has an employment relationship under national
  law, whether a difference in treatment is "solely because" of the fixed term and whether
  objective grounds justify it, whether pro rata temporis is appropriate, whether national law
  has equivalent legal measures, and whether a renewal rests on concrete circumstances or only
  on a general statutory authorisation.
* Clause 4(1) is checked one employment condition at a time, as an amount (in cents, days or
  any unit). The comparator's entitlement is reduced pro rata temporis by days worked in the
  reference period, rounded down. A fixed-term worker receiving at least that amount is not
  treated less favourably.
* Clause 4(4): a shorter qualifying period for fixed-term workers is a more favourable provision
  (Clause 8(1)) and complies; a longer one needs objective grounds.
* Clause 5: all contracts in a sequence are with the same employer and in the same or similar
  work. Two contracts are successive when the next starts after the previous one ends and the
  gap (the days strictly between them) is no longer than the national maximum; with no national
  maximum all contracts in the sequence are successive. Working days are Monday to Friday;
  public holidays are not modelled.
* Clause 5(1): the measures a Member State adopts apply cumulatively: under (a) every renewal
  must rest on an objective reason, under (b) the summed duration of the contracts of a chain of
  successive contracts may not exceed the maximum, under (c) the number of renewals in a chain
  may not exceed the maximum. The first contract of a chain is not a renewal. A new chain starts
  after a gap longer than the national maximum.
* Adeneler: a definition of "successive" is taken as precluded when its maximum gap is at most
  20 working days, or at most 28 calendar days (four weeks, which hold 20 working days). The
  Court did not say which longer gap is acceptable; nothing else is inferred.
* Clause 8(3): a reduction of the general level of protection is unlawful only when its ground
  is the implementation of the agreement; reductions on other grounds are outside the clause.
-/

namespace EuLaw.Social.FixedTermWork

open EuLaw.Time

/-! ## Scope and definitions (Art. 1, Clauses 2 and 3) -/

/-- Clause 3(1): the objective conditions that determine the end of a fixed-term contract. -/
inductive EndCondition where
  /-- Reaching a specific date. -/
  | specificDate
  /-- Completing a specific task. -/
  | specificTask
  /-- The occurrence of a specific event. -/
  | specificEvent
  deriving DecidableEq, Repr

/-- Clause 2(2): the exclusions a Member State (after consulting the social partners) or the
    social partners may adopt. Defaults: none. -/
structure Options where
  /-- Clause 2(2)(a): initial vocational training relationships and apprenticeship schemes. -/
  excludeInitialTraining : Bool := false
  /-- Clause 2(2)(b): contracts within a specific public or publicly supported training,
      integration and vocational retraining programme. -/
  excludePublicProgrammes : Bool := false
  deriving DecidableEq, Repr

/-- Clause 2 and Clause 3(1): a worker and the facts of the contract relevant to scope. -/
structure Worker where
  /-- Clause 2(1): employment contract or relationship as defined in national law, collective
      agreements or practice. -/
  hasEmploymentRelationship : Bool := true
  /-- Clause 3(1): what determines the end; `none` for a contract of indefinite duration. -/
  end_ : Option EndCondition := some .specificDate
  /-- Clause 3(1): the contract is entered into directly between employer and worker (not a
      placement by a temporary-work agency, preamble of the agreement, fourth paragraph). -/
  direct : Bool := true
  /-- Clause 2(2)(a): initial vocational training or apprenticeship. -/
  initialTraining : Bool := false
  /-- Clause 2(2)(b): public or publicly supported training, integration or retraining
      programme. -/
  publicProgramme : Bool := false
  deriving DecidableEq, Repr

/-- Clause 3(1): a fixed-term worker. -/
def Worker.isFixedTerm (w : Worker) : Bool :=
  w.hasEmploymentRelationship && w.direct && w.end_.isSome

/-- Clause 2: the agreement applies, after any exclusion under Clause 2(2). -/
def Worker.inScope (o : Options) (w : Worker) : Bool :=
  w.isFixedTerm && !(o.excludeInitialTraining && w.initialTraining)
    && !(o.excludePublicProgrammes && w.publicProgramme)

/-- Clause 3(2): the reference for the comparison. -/
inductive Comparator where
  /-- A permanent worker in the same establishment, same or similar work, due regard to
      qualifications and skills (first subparagraph). -/
  | sameEstablishment
  /-- The applicable collective agreement (second subparagraph). -/
  | collectiveAgreement
  /-- National law, collective agreements or practice (second subparagraph). -/
  | nationalLaw
  deriving DecidableEq, Repr

/-- Clause 3(2): which comparator applies. -/
def comparator (permanentInEstablishment collectiveAgreementApplies : Bool) : Comparator :=
  if permanentInEstablishment then .sameEstablishment
  else if collectiveAgreementApplies then .collectiveAgreement
  else .nationalLaw

/-! ## Non-discrimination (Clause 4) -/

/-- Kinds of conditions; Impact (C-268/06, operative part 5) fixes which are employment
    conditions under Clause 4. -/
inductive ConditionKind where
  | pay
  /-- A pension depending on the employment relationship. -/
  | occupationalPension
  /-- A pension under a statutory social security scheme. -/
  | statutorySocialSecurityPension
  | other
  deriving DecidableEq, Repr

/-- Clause 4(1) as read in Impact: employment conditions include pay and occupational pensions,
    not statutory social security pensions. -/
def ConditionKind.isEmploymentCondition : ConditionKind → Bool
  | .statutorySocialSecurityPension => false
  | _ => true

/-- One employment condition compared under Clause 4. -/
structure Condition where
  kind : ConditionKind := .pay
  /-- What the fixed-term worker receives. -/
  fixedTerm : Nat
  /-- What the comparable permanent worker receives for the whole reference period. -/
  permanent : Nat
  /-- Clause 4(2): pro rata temporis is appropriate for this condition. -/
  proRata : Bool := false
  /-- Days the fixed-term worker works in the reference period. -/
  daysWorked : Nat := 0
  /-- Days of the reference period. -/
  referenceDays : Nat := 1
  /-- Clause 4(1): the difference is due solely to the fixed-term contract. -/
  solelyFixedTerm : Bool := true
  /-- Clause 4(1): different treatment is justified on objective grounds. -/
  objectiveGrounds : Bool := false
  deriving DecidableEq, Repr

/-- Clause 4(1) and (2): what the fixed-term worker is entitled to, the comparator's amount,
    pro rata temporis where appropriate (rounded down). -/
def Condition.entitlement (c : Condition) : Nat :=
  if c.proRata then c.permanent * c.daysWorked / c.referenceDays else c.permanent

/-- Clause 4(1): the condition complies with the principle of non-discrimination. -/
def Condition.complies (c : Condition) : Bool :=
  !c.kind.isEmploymentCondition || !c.solelyFixedTerm || c.objectiveGrounds
    || decide (c.entitlement ≤ c.fixedTerm)

/-- Clause 4(4): a period-of-service qualification, in months. -/
structure ServiceQualification where
  permanentMonths : Nat
  fixedTermMonths : Nat
  objectiveGrounds : Bool := false
  deriving DecidableEq, Repr

/-- Clause 4(4), with Clause 8(1) for a shorter qualifying period. -/
def ServiceQualification.complies (q : ServiceQualification) : Bool :=
  decide (q.fixedTermMonths ≤ q.permanentMonths) || q.objectiveGrounds

/-- The clauses whose direct effect Impact decided (C-268/06): Clauses 4(1) and 5(1). -/
inductive Clause where
  | clause4_1
  | clause5_1
  deriving DecidableEq, Repr

/-- Impact (C-268/06, operative part 2): Clause 4(1) can be relied on before national courts,
    Clause 5(1) cannot. -/
def Clause.directlyEffective : Clause → Bool
  | .clause4_1 => true
  | .clause5_1 => false

/-! ## Successive contracts (Clause 5) -/

/-- The justification of a contract or of its renewal (Clause 5(1)(a)). -/
inductive Reason where
  /-- No reason given. -/
  | none
  /-- Only a general and abstract authorisation by statute or secondary legislation. -/
  | generalStatute
  /-- Precise and concrete circumstances characterising the activity (Adeneler, para 69). -/
  | concreteCircumstances
  deriving DecidableEq, Repr

/-- Clause 5(1)(a) as read in Adeneler (operative part 1). -/
def Reason.isObjective : Reason → Bool
  | .concreteCircumstances => true
  | _ => false

/-- How the national definition of "successive" measures the gap (Clause 5(2)(a)). -/
inductive GapUnit where
  | calendarDays
  /-- Monday to Friday. -/
  | workingDays
  deriving DecidableEq, Repr

/-- A national regime implementing Clause 5. Defaults: no measure. -/
structure Regime where
  /-- Clause 5(1)(a): renewals require objective reasons. -/
  objectiveReasons : Bool := false
  /-- National law accepts a general statutory authorisation as the reason. -/
  generalStatuteSuffices : Bool := false
  /-- Clause 5(1)(b): maximum total duration of successive contracts, in days. -/
  maxTotalDays : Option Nat := none
  /-- Clause 5(1)(c): maximum number of renewals. -/
  maxRenewals : Option Nat := none
  /-- Clause 5(1): equivalent legal measures to prevent abuse exist. -/
  equivalentMeasures : Bool := false
  /-- Clause 5(2)(a): maximum gap between successive contracts; `none` for no limit. -/
  maxGap : Option Nat := none
  gapUnit : GapUnit := .calendarDays
  /-- Clause 5(2)(b): abusive successive contracts are converted into a contract of indefinite
      duration. -/
  converts : Bool := false
  /-- Another effective measure to prevent and punish abuse (Adeneler, operative part 3). -/
  otherEffectiveSanction : Bool := false
  deriving DecidableEq, Repr

/-- Clause 5: a fixed-term contract with the same employer. -/
structure Contract where
  start : Date
  lastDay : Date
  reason : Reason := .none
  deriving DecidableEq, Repr

/-- Clause 5(1)(b): duration of a contract in days, both ends included. -/
def Contract.days (c : Contract) : Nat := c.lastDay.toDays + 1 - c.start.toDays

/-- Helper for Clause 5(2)(a): whether day number `n` is Monday to Friday. -/
def isWorkingDay (n : Nat) : Bool := n % 7 < 5

/-- Clause 5(2)(a): the gap between a contract ending on `e` and one starting on `s`, the days strictly between
    them, in the given unit. -/
def gap (u : GapUnit) (e s : Date) : Nat :=
  let n := s.toDays - e.toDays - 1
  match u with
  | .calendarDays => n
  | .workingDays => ((List.range n).filter fun i => isWorkingDay (e.toDays + 1 + i)).length

/-- Clause 5(2)(a): a contract starting on `s` is successive to one ending on `e`. -/
def Regime.successive (r : Regime) (e s : Date) : Bool :=
  decide (e < s) && match r.maxGap with
    | none => true
    | some g => decide (gap r.gapUnit e s ≤ g)

/-- Clause 5(1)(a) under the national regime: the reason it accepts for a renewal. -/
def Regime.acceptsReason (r : Regime) (x : Reason) : Bool :=
  x.isObjective || (r.generalStatuteSuffices && x == .generalStatute)

/-- Clause 5(2)(a): the current chain of successive contracts. -/
structure Chain where
  /-- Last day of the previous contract, if any. -/
  prevEnd : Option Date := none
  /-- Contracts in the chain. -/
  contracts : Nat := 0
  /-- Summed duration of the contracts in the chain, in days. -/
  totalDays : Nat := 0
  deriving DecidableEq, Repr

/-- Clause 5(2)(a): adds a contract; it extends the chain if successive, otherwise starts a new one. -/
def Chain.add (r : Regime) (ch : Chain) (c : Contract) : Chain :=
  let ext := match ch.prevEnd with
    | some e => r.successive e c.start
    | none => false
  if ext then { prevEnd := some c.lastDay, contracts := ch.contracts + 1,
                totalDays := ch.totalDays + c.days }
  else { prevEnd := some c.lastDay, contracts := 1, totalDays := c.days }

/-- Clause 5(1): the chain `ch`, just extended by `c`, breaches an adopted measure. -/
def Regime.breach (r : Regime) (ch : Chain) (c : Contract) : Bool :=
  (r.objectiveReasons && decide (2 ≤ ch.contracts) && !r.acceptsReason c.reason)
    || (match r.maxTotalDays with
        | none => false
        | some m => decide (m < ch.totalDays))
    || (match r.maxRenewals with
        | none => false
        | some n => decide (n + 1 < ch.contracts))

/-- Helper for Clause 5(1): walks the contracts in order. -/
def Regime.abusiveFrom (r : Regime) : Chain → List Contract → Bool
  | _, [] => false
  | ch, c :: cs =>
    let ch' := ch.add r c
    r.breach ch' c || r.abusiveFrom ch' cs

/-- Clause 5: the sequence of contracts (in order of conclusion) breaches the national regime. -/
def Regime.abusive (r : Regime) (cs : List Contract) : Bool := r.abusiveFrom {} cs

/-- Clause 5(2)(b): the sequence becomes a contract of indefinite duration. -/
def Regime.convertsToIndefinite (r : Regime) (cs : List Contract) : Bool :=
  r.converts && r.abusive cs

/-- Clause 5(2)(a) as read in C-212/04 Adeneler (operative part 2): the national definition of "successive" is too restrictive. -/
def Regime.successionPrecluded (r : Regime) : Bool :=
  match r.maxGap, r.gapUnit with
  | some g, .workingDays => decide (g ≤ 20)
  | some g, .calendarDays => decide (g ≤ 28)
  | none, _ => false

/-- Clause 5(1): at least one measure is adopted, or equivalent legal measures exist; the
    objective-reasons measure counts only if a general statutory authorisation does not suffice
    (Adeneler, operative part 1). -/
def Regime.hasMeasure (r : Regime) : Bool :=
  r.equivalentMeasures || (r.objectiveReasons && !r.generalStatuteSuffices)
    || r.maxTotalDays.isSome || r.maxRenewals.isSome

/-- Clause 5(2)(b) as read in C-212/04 Adeneler (operative part 3): abuse is sanctioned by conversion or another effective
    measure. -/
def Regime.sanctioned (r : Regime) : Bool := r.converts || r.otherEffectiveSanction

/-- Clause 5 as read in Adeneler: the regime complies. -/
def Regime.complies (r : Regime) : Bool :=
  r.hasMeasure && !r.successionPrecluded && r.sanctioned

/-! ## Information, consultation, implementation (Clauses 6 to 8) -/

/-- Clause 6(1): how the employer informs fixed-term workers of a vacancy. -/
inductive VacancyNotice where
  | none
  | individual
  /-- A general announcement at a suitable place in the undertaking or establishment. -/
  | generalAnnouncement
  deriving DecidableEq, Repr

/-- Clause 6(1): the employer informs fixed-term workers of a vacancy. -/
def VacancyNotice.complies : VacancyNotice → Bool
  | .none => false
  | _ => true

/-- Clause 6(2): access to training, an obligation of means: complied with if access is
    facilitated or not possible. -/
def trainingComplies (facilitated possible : Bool) : Bool := facilitated || !possible

/-- Clause 7(1): the headcount for the threshold of workers' representative bodies includes
    fixed-term workers. -/
def headcount (permanent fixedTerm : Nat) : Nat := permanent + fixedTerm

/-- Clause 7(1): the threshold for a representative body is reached. -/
def thresholdReached (threshold permanent fixedTerm : Nat) : Bool :=
  decide (threshold ≤ headcount permanent fixedTerm)

/-- Clause 7(3): information of existing representative bodies, as far as possible. -/
def informationComplies (provided possible : Bool) : Bool := provided || !possible

/-- Clause 8(3): grounds for a change in the national level of protection. -/
inductive ChangeGround where
  | implementationOfAgreement
  | other
  deriving DecidableEq, Repr

/-- Clause 8(1) and (3): a change of the general level of protection (an index, higher is more
    protective). Raising it is always allowed; lowering it is not on the ground of implementing
    the agreement. -/
def changeComplies (before after : Nat) (g : ChangeGround) : Bool :=
  decide (before ≤ after) || g != .implementationOfAgreement

/-! ## Dates (Arts. 2 and 3) -/

/-- Art. 3: publication in the Official Journal, OJ L 175, 10.7.1999. -/
def published : Date := ⟨1999, 7, 10⟩

/-- Art. 3: entry into force on the day of publication. -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 2, first paragraph (as corrected): transposition deadline. -/
def transposition : Date := ⟨2001, 7, 10⟩

/-- Art. 2, second paragraph: the deadline with the extra year, available after consulting
    management and labour, for special difficulties or implementation by collective agreement. -/
def transpositionDeadline (specialDifficultiesOrAgreement consulted : Bool) : Date :=
  if specialDifficultiesOrAgreement && consulted then transposition.addMonths 12 else transposition

#guard inForce == ⟨1999, 7, 10⟩
#guard transpositionDeadline true true == ⟨2002, 7, 10⟩

/-! ## Theorems -/

/-- Clause 2(2): without exclusions, every fixed-term worker is in scope. -/
theorem inScope_no_options (w : Worker) : w.inScope {} = w.isFixedTerm := by
  simp [Worker.inScope]

/-- Clause 3(1): a contract of indefinite duration is never in scope. -/
theorem not_inScope_indefinite (o : Options) (w : Worker) (h : w.end_ = none) :
    w.inScope o = false := by
  simp [Worker.inScope, Worker.isFixedTerm, h]

/-- Clause 4(2): the pro rata entitlement never exceeds the comparator's amount when the days
    worked are within the reference period. -/
theorem entitlement_le (c : Condition) (h : c.daysWorked ≤ c.referenceDays) :
    c.entitlement ≤ c.permanent := by
  unfold Condition.entitlement
  split
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm c.referenceDays]
    exact Nat.mul_le_mul_left _ h
  · exact Nat.le_refl _

/-- Clause 4(1): receiving at least what the comparable permanent worker receives always
    complies. -/
theorem complies_of_equal (c : Condition) (h : c.permanent ≤ c.fixedTerm)
    (hd : c.daysWorked ≤ c.referenceDays) : c.complies = true := by
  have := entitlement_le c hd
  simp [Condition.complies]
  omega

/-- Clause 4(1): without objective grounds, any amount below the comparator's breaches the
    clause (no pro rata). -/
theorem breach_of_less (c : Condition) (hk : c.kind.isEmploymentCondition = true)
    (hs : c.solelyFixedTerm = true) (ho : c.objectiveGrounds = false) (hp : c.proRata = false)
    (h : c.fixedTerm < c.permanent) : c.complies = false := by
  simp [Condition.complies, Condition.entitlement, hk, hs, ho, hp]
  omega

/-- Clause 4, C-268/06 Impact: a statutory social security pension is outside Clause 4, whatever the amounts. -/
theorem statutory_pension_outside (c : Condition)
    (h : c.kind = .statutorySocialSecurityPension) : c.complies = true := by
  simp [Condition.complies, h, ConditionKind.isEmploymentCondition]

/-- Clause 4(4): the same qualifying period always complies. -/
theorem service_same_complies (m : Nat) (g : Bool) :
    ({ permanentMonths := m, fixedTermMonths := m, objectiveGrounds := g } :
      ServiceQualification).complies = true := by
  simp [ServiceQualification.complies]

/-- Clause 4(4): a longer qualifying period for fixed-term workers needs objective grounds. -/
theorem service_longer_breach (q : ServiceQualification) (h : q.permanentMonths < q.fixedTermMonths)
    (ho : q.objectiveGrounds = false) : q.complies = false := by
  simp [ServiceQualification.complies, ho]
  omega

/-- Clause 5(1): a regime with none of the three measures and no equivalent legal measures
    never complies. -/
theorem no_measure_never_complies (r : Regime) (he : r.equivalentMeasures = false)
    (ha : r.objectiveReasons = false) (hb : r.maxTotalDays = none) (hc : r.maxRenewals = none) :
    r.complies = false := by
  simp [Regime.complies, Regime.hasMeasure, he, ha, hb, hc]

/-- Clause 5(1)(a), C-212/04 Adeneler: an objective-reasons measure satisfied by a general statutory authorisation is
    no measure at all. -/
theorem general_statute_never_complies (r : Regime) (he : r.equivalentMeasures = false)
    (hg : r.generalStatuteSuffices = true) (hb : r.maxTotalDays = none)
    (hc : r.maxRenewals = none) : r.complies = false := by
  simp [Regime.complies, Regime.hasMeasure, he, hg, hb, hc]

/-- Clause 5(2)(a), C-212/04 Adeneler (operative part 2): a 20 working-day definition of "successive" never complies,
    whatever measures accompany it. -/
theorem twenty_working_days_never_complies (r : Regime) (hg : r.maxGap = some 20)
    (hu : r.gapUnit = .workingDays) : r.complies = false := by
  simp [Regime.complies, Regime.successionPrecluded, hg, hu]

/-- Helper for Clause 5(1)(c): adding a contract adds at most one contract to the chain. -/
theorem Chain.add_contracts_le (r : Regime) (ch : Chain) (c : Contract) :
    (ch.add r c).contracts ≤ ch.contracts + 1 := by
  unfold Chain.add
  cases ch.prevEnd with
  | none => simp
  | some e => by_cases h : r.successive e c.start <;> simp [h]

/-- The renewals-only regime: no objective reasons, no maximum duration. -/
private theorem breach_renewals_only (r : Regime) (n : Nat) (ha : r.objectiveReasons = false)
    (hb : r.maxTotalDays = none) (hc : r.maxRenewals = some n) (ch : Chain) (c : Contract) :
    r.breach ch c = decide (n + 1 < ch.contracts) := by
  simp [Regime.breach, ha, hb, hc]

private theorem abusiveFrom_within_renewals (r : Regime) (n : Nat)
    (ha : r.objectiveReasons = false) (hb : r.maxTotalDays = none)
    (hc : r.maxRenewals = some n) :
    ∀ (cs : List Contract) (ch : Chain), ch.contracts + cs.length ≤ n + 1 →
      r.abusiveFrom ch cs = false := by
  intro cs
  induction cs with
  | nil => intro ch _; rfl
  | cons c cs ih =>
    intro ch h
    have h1 := Chain.add_contracts_le r ch c
    simp only [List.length_cons] at h
    simp only [Regime.abusiveFrom, breach_renewals_only r n ha hb hc, Bool.or_eq_false_iff,
      decide_eq_false_iff_not]
    exact ⟨by omega, ih _ (by omega)⟩

/-- Clause 5(1)(c): under a maximum of `n` renewals as the only measure, a sequence of at most
    `n + 1` contracts (at most `n` renewals) is never abusive, whatever the gaps and reasons. -/
theorem within_renewal_limit_not_abusive (r : Regime) (n : Nat)
    (ha : r.objectiveReasons = false) (hb : r.maxTotalDays = none)
    (hc : r.maxRenewals = some n) (cs : List Contract) (h : cs.length ≤ n + 1) :
    r.abusive cs = false :=
  abusiveFrom_within_renewals r n ha hb hc cs {} (by simpa using h)

private theorem abusiveFrom_reasons_only (r : Regime)
    (hb : r.maxTotalDays = none) (hc : r.maxRenewals = none) :
    ∀ (cs : List Contract) (ch : Chain), (∀ c ∈ cs, c.reason = .concreteCircumstances) →
      r.abusiveFrom ch cs = false := by
  intro cs
  induction cs with
  | nil => intro ch _; rfl
  | cons c cs ih =>
    intro ch h
    have hcr := h c (List.mem_cons_self ..)
    simp only [Regime.abusiveFrom, Bool.or_eq_false_iff]
    refine ⟨?_, ih _ (fun d hd => h d (List.mem_cons_of_mem _ hd))⟩
    simp [Regime.breach, Regime.acceptsReason, Reason.isObjective, hb, hc, hcr]

/-- Counterexample to "every measure caps renewals": with objective reasons as the only
    measure, the regime has a Clause 5(1) measure, yet any number of renewals, each on concrete
    circumstances, is not abusive. -/
theorem objective_reasons_alone_unlimited (r : Regime) (ha : r.objectiveReasons = true)
    (hg : r.generalStatuteSuffices = false)
    (hb : r.maxTotalDays = none) (hc : r.maxRenewals = none) (cs : List Contract)
    (h : ∀ c ∈ cs, c.reason = .concreteCircumstances) :
    r.hasMeasure = true ∧ r.abusive cs = false :=
  ⟨by simp [Regime.hasMeasure, ha, hg], abusiveFrom_reasons_only r hb hc cs {} h⟩

/-- Clause 5(1)(c) and 5(2): a regime with at most two renewals and successive contracts separated by at most 20
    calendar days. -/
def twoRenewals20 : Regime := { maxRenewals := some 2, maxGap := some 20, converts := true }

/-- Clause 5 example: four one-year contracts, each starting the day after the previous one ends. -/
def backToBack : List Contract :=
  [⟨⟨2022, 1, 1⟩, ⟨2022, 12, 31⟩, .none⟩, ⟨⟨2023, 1, 1⟩, ⟨2023, 12, 31⟩, .none⟩,
   ⟨⟨2024, 1, 1⟩, ⟨2024, 12, 31⟩, .none⟩, ⟨⟨2025, 1, 1⟩, ⟨2025, 12, 31⟩, .none⟩]

/-- Clause 5 example: four contracts, each separated from the previous one by a gap of 21 days or more. -/
def withGaps : List Contract :=
  [⟨⟨2022, 1, 1⟩, ⟨2022, 11, 30⟩, .none⟩, ⟨⟨2022, 12, 22⟩, ⟨2023, 11, 30⟩, .none⟩,
   ⟨⟨2023, 12, 22⟩, ⟨2024, 11, 30⟩, .none⟩, ⟨⟨2024, 12, 22⟩, ⟨2025, 11, 30⟩, .none⟩]

/-- Non-vacuity of `within_renewal_limit_not_abusive`: three renewals exceed the limit of two,
    and the sequence is converted into a contract of indefinite duration (Clause 5(2)(b)). -/
theorem backToBack_abusive : twoRenewals20.abusive backToBack = true ∧
    twoRenewals20.convertsToIndefinite backToBack = true := by decide

/-- Counterexample (Clause 5(2)(a)): a gap longer than the national maximum breaks succession,
    so the same number of renewals escapes the limit. This is the result Adeneler (paras 85 and
    88) found incompatible with the agreement for a gap of 20 working days. -/
theorem long_gap_breaks_succession : twoRenewals20.abusive withGaps = false := by decide

/-- Clause 5(2)(a): the 20 calendar-day definition is itself too restrictive under the reading of Adeneler. -/
theorem twoRenewals20_not_complies : twoRenewals20.complies = false := by decide

/-- Clause 5(2)(a): with a 60-day definition the gaps no longer help the employer. -/
theorem sixty_day_gap_abusive :
    ({ twoRenewals20 with maxGap := some 60 } : Regime).abusive withGaps = true := by decide

/-- Clause 7(1): adding fixed-term workers can only help reach a threshold. -/
theorem thresholdReached_mono (t p f f' : Nat) (h : f ≤ f')
    (hr : thresholdReached t p f = true) : thresholdReached t p f' = true := by
  unfold thresholdReached headcount at *
  have h1 : t ≤ p + f := of_decide_eq_true hr
  exact decide_eq_true (by omega)

/-- Clause 8(3): lowering protection on the ground of implementing the agreement never complies. -/
theorem regression_by_implementation (b a : Nat) (h : a < b) :
    changeComplies b a .implementationOfAgreement = false := by
  simp [changeComplies]
  omega

/-- Art. 2: the extra year applies only after consulting management and labour. -/
theorem extra_year_needs_consultation (s : Bool) :
    transpositionDeadline s false = transposition := by
  cases s <;> rfl

/-- Arts. 2 and 3: entry into force precedes both deadlines, which are in order. -/
theorem dates_ordered :
    inForce < transposition ∧ transposition < transpositionDeadline true true := by decide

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

end EuLaw.Social.FixedTermWork
