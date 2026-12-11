import EuLawLean.Time.Calendar
import EuLawLean.Social.OccupationalSafety

/-!
# Directive 91/383/EEC: safety and health of fixed-duration and temporary workers

Source: Council Directive 91/383/EEC of 25 June 1991 supplementing the measures to encourage
improvements in the safety and health at work of workers with a fixed-duration employment
relationship or a temporary employment relationship, OJ L 206, 29.7.1991, p. 19,
ELI <http://data.europa.eu/eli/dir/1991/383/oj>, CELEX 31991L0383. Version used: the consolidated
text 01991L0383-20070628 (<https://eur-lex.europa.eu/eli/dir/1991/383/2007-06-28/eng>), retrieved
from CELLAR on 11 December 2026
(<http://publications.europa.eu/resource/celex/01991L0383-20070628>). It incorporates Directive
2007/30/EC (M1, OJ L 165, 27.6.2007, p. 21), which deleted Art. 10(3) and inserted Art. 10a
(implementation report). CELLAR records no later amending act.
Pending proposals were not checked against their text; none is modelled.

Checked figures and rules:
* Art. 1(1): employment relationships under a fixed-duration contract concluded directly between
  employer and worker, the end being established by objective conditions "such as" reaching a
  specific date, completing a specific task or the occurrence of a specific event.
* Art. 1(2): temporary employment relationships between a temporary employment business (the
  employer) and a worker assigned to work for and under the control of a user undertaking and/or
  establishment.
* Art. 2(1): the same level of protection as other workers in the user undertaking and/or
  establishment. Art. 2(2): the Art. 1 relationship does not justify different treatment in
  working conditions inasmuch as safety and health are involved, especially access to personal
  protective equipment. Art. 2(3): Directive 89/391/EEC and its individual directives apply in
  full, without prejudice to more binding or more specific provisions of this Directive.
* Art. 3: before taking up any activity, the worker is informed by the undertaking and/or
  establishment making use of his services of the risks he faces; the information covers any
  special occupational qualifications or skills or special medical surveillance required, and
  states clearly any increased specific risks (all as defined in national legislation).
* Art. 4: in the cases of Art. 3, sufficient training appropriate to the job, account being
  taken of the worker's qualifications and experience (without prejudice to Art. 12 of
  89/391).
* Art. 5(1): Member State option to prohibit using Art. 1 workers for particularly dangerous
  work defined nationally, in particular work requiring special medical surveillance.
  Art. 5(2): otherwise, appropriate special medical surveillance for such work. Art. 5(3):
  option to extend it beyond the end of the employment relationship.
* Art. 6: the designated workers, services or persons (Art. 7 of 89/391) are informed of the
  assignment of Art. 1 workers, to the extent necessary.
* Art. 7: before workers under Art. 1(2) are supplied, the user specifies to the temporary
  employment business, inter alia, the occupational qualifications required and the specific
  features of the job; the business brings these facts to the workers' attention; Member States
  may require the details in a contract of assignment.
* Art. 8: without prejudice to the responsibility of the temporary employment business under
  national law, the user is responsible, for the duration of the assignment, for the conditions
  governing performance of the work, limited to those connected with safety, hygiene and health.
* Art. 9: without prejudice to more favourable national or Community provisions.
* Art. 10(1): transposition by 31 December 1992, with a reference to the Directive; Art. 10(2):
  texts forwarded to the Commission. Art. 10a: report every five years as a chapter of the
  single report of Art. 17a(1) to (3) of 89/391. Art. 11: addressed to the Member States.

Case law of the Court of Justice (operative parts read on CELLAR in this run):
* C-649/22 (22 February 2024), on Directive 2008/104: in its grounds (paras. 51 to 53) the Court
  reads Arts. 1(2), 2(1), 2(2) and 8 of this Directive: safety and health are "working
  conditions" within its meaning, and the temporary agency worker must, in that regard, be
  treated for the duration of the assignment like workers employed directly by the user.
* C-290/12 Della Rocca (11 April 2013): Directive 1999/70 does not apply to the relationship
  between a temporary worker and a temporary employment business or the user; the Court
  contrasts (para. 41) Art. 1(2) of this Directive, which expressly covers that relationship.
  Hence a fixed-term contract with an agency falls under Art. 1(2) here.

## Assumptions
* Art. 1: "concluded directly" in Art. 1(1) is read as excluding triangular relationships: a
  worker employed by a temporary employment business is classified under Art. 1(2) whatever the
  duration of his contract, and only while he is assigned to a user under its control. An
  agency worker between assignments is outside this Directive (89/391 still applies).
* Art. 2: protection levels are compared on one ordinal scale (`Nat`); "the same level" is a
  floor, more favourable treatment being allowed (Art. 9). Art. 2(2) catches only less
  favourable treatment in safety and health conditions without an objective ground other than
  the Art. 1 relationship.
* Arts. 3 and 7: with day granularity, information or specification given on the day of the
  start or supply is "before" it. Art. 7(2) has no stated time: the business must pass the facts
  on after receiving them and by the day of supply.
* Art. 5: the option of Art. 5(1) is read per kind of work: for work requiring special medical
  surveillance that the Member State has not prohibited, Art. 5(2) applies.
* Art. 8: national law decides the responsibility of the temporary employment business; it is an
  input, and both parties may be responsible at once.
-/

namespace EuLaw.Social.TemporaryWorkersOSH

open EuLaw.Time

/-! ## Art. 1: scope -/

/-- Art. 1(1): objective conditions establishing the end of a fixed-duration contract. The list
    is illustrative ("such as"), hence `otherObjective`. -/
inductive EndCondition where
  /-- Art. 1(1): reaching a specific date. -/
  | specificDate
  /-- Art. 1(1): completing a specific task. -/
  | specificTask
  /-- Art. 1(1): the occurrence of a specific event. -/
  | specificEvent
  /-- Art. 1(1): another objective condition. -/
  | otherObjective
  deriving DecidableEq, Repr

/-- The employment relationship of a worker (Art. 1). -/
structure Relationship where
  /-- Art. 1(2): the employer is a temporary employment business. -/
  agencyEmployer : Bool := false
  /-- Art. 1(1): the objective condition ending the contract; `none` for a contract of
      indefinite duration. -/
  endCondition : Option EndCondition := none
  /-- Art. 1(2): the worker is assigned to work for and under the control of a user undertaking
      and/or establishment. -/
  assignedUnderUserControl : Bool := false
  deriving DecidableEq, Repr

/-- The two categories of Art. 1. -/
inductive Category where
  /-- Art. 1(1): fixed-duration employment relationship. -/
  | fixedDuration
  /-- Art. 1(2): temporary employment relationship. -/
  | temporaryEmployment
  deriving DecidableEq, Repr

/-- Art. 1: the category of a relationship, if it is within the Directive (see Assumptions). -/
def Relationship.category (r : Relationship) : Option Category :=
  if r.agencyEmployer then
    (if r.assignedUnderUserControl then some .temporaryEmployment else none)
  else if r.endCondition.isSome then some .fixedDuration else none

/-- Art. 1: the relationship is within the Directive. -/
def Relationship.inScope (r : Relationship) : Bool := r.category.isSome

/-- Art. 1(2) and Section III (Arts. 7 and 8): a temporary employment relationship. -/
def Relationship.isTemporaryEmployment (r : Relationship) : Bool :=
  r.category == some .temporaryEmployment

/-- Art. 1: characterisation of the scope. -/
theorem inScope_iff (r : Relationship) :
    r.inScope = true ↔
      (r.agencyEmployer = true ∧ r.assignedUnderUserControl = true) ∨
        (r.agencyEmployer = false ∧ r.endCondition.isSome = true) := by
  cases ha : r.agencyEmployer <;> cases hb : r.assignedUnderUserControl <;>
    cases hc : r.endCondition <;>
    simp [Relationship.inScope, Relationship.category, ha, hb, hc]

/-- Art. 1: a contract of indefinite duration concluded directly with the employer is outside
    the Directive. -/
theorem permanent_direct_out (b : Bool) :
    ({ agencyEmployer := false, endCondition := none, assignedUnderUserControl := b } :
      Relationship).inScope = false := by
  cases b <;> decide

/-- Art. 1(2), read with C-290/12: an agency worker on assignment is covered whatever the
    duration of his contract with the agency, always as a temporary employment relationship. -/
theorem agency_any_duration (e : Option EndCondition) :
    ({ agencyEmployer := true, endCondition := e, assignedUnderUserControl := true } :
      Relationship).category = some .temporaryEmployment := rfl

/-- Art. 1(2): an agency worker who is not assigned to a user is outside the Directive. -/
theorem idle_agency_worker_out (e : Option EndCondition) :
    ({ agencyEmployer := true, endCondition := e, assignedUnderUserControl := false } :
      Relationship).inScope = false := rfl

/-- Art. 1: the two categories are exclusive: a fixed-duration relationship is never a temporary
    employment relationship. -/
theorem categories_exclusive (r : Relationship) (h : r.category = some .fixedDuration) :
    r.isTemporaryEmployment = false := by
  simp [Relationship.isTemporaryEmployment, h]

/-! ## Art. 2: object -/

/-- Art. 2(1): the Art. 1 worker's level of protection is at least that of other workers in the
    user undertaking and/or establishment (ordinal scale; see Assumptions). -/
def sameLevel (workerLevel comparatorLevel : Nat) : Bool := comparatorLevel ≤ workerLevel

/-- Art. 2(2): areas of working conditions. -/
inductive ConditionArea where
  /-- Art. 2(2): access to personal protective equipment. -/
  | personalProtectiveEquipment
  /-- Art. 2(2): any other condition involving the protection of safety and health. -/
  | otherSafetyHealth
  /-- A condition not involving safety and health (pay, for instance: see Directives 1999/70
      and 2008/104). -/
  | notSafetyHealth
  deriving DecidableEq, Repr

/-- Art. 2(2): the condition involves the protection of safety and health at work. -/
def ConditionArea.involvesSafetyHealth : ConditionArea → Bool
  | .notSafetyHealth => false
  | _ => true

/-- A difference in treatment between an Art. 1 worker and the other workers (Art. 2(2)). -/
structure Difference where
  /-- Art. 2(2): the area of the working condition. -/
  area : ConditionArea
  /-- Art. 2(2): the Art. 1 worker is treated less favourably. -/
  lessFavourable : Bool
  /-- Art. 2(2): an objective ground other than the Art. 1 relationship (for instance a
      different job with different risks) explains the difference. -/
  otherObjectiveGround : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(2): the difference is not justified: less favourable treatment in a safety and
    health matter resting only on the Art. 1 relationship. -/
def Difference.prohibited (d : Difference) : Bool :=
  d.area.involvesSafetyHealth && d.lessFavourable && !d.otherObjectiveGround

/-- Art. 2(2): refusing personal protective equipment because of the Art. 1 relationship is
    prohibited. -/
theorem ppe_refusal_prohibited :
    ({ area := .personalProtectiveEquipment, lessFavourable := true } : Difference).prohibited =
      true := rfl

/-- Art. 2(2): a difference outside safety and health is never caught by Art. 2(2). -/
theorem outside_safety_health (d : Difference) (h : d.area = .notSafetyHealth) :
    d.prohibited = false := by
  simp [Difference.prohibited, h, ConditionArea.involvesSafetyHealth]

/-- Art. 2(2): more favourable treatment is never prohibited (consistent with Art. 9). -/
theorem favourable_not_prohibited (d : Difference) (h : d.lessFavourable = false) :
    d.prohibited = false := by
  simp [Difference.prohibited, h]

/-- Art. 2(3): Directive 89/391, its individual directives and this Directive apply together:
    the required level is the highest of the three (ordinal scale), reusing
    `OccupationalSafety.requiredLevel` (Art. 16(3) of 89/391). -/
def applicableLevel (frameworkLevel individualLevel thisDirectiveLevel : Nat) : Nat :=
  max (OccupationalSafety.requiredLevel frameworkLevel individualLevel) thisDirectiveLevel

/-- Art. 2(3): 89/391 applies in full: this Directive never lowers the framework level. -/
theorem framework_in_full (f i s : Nat) : f ≤ applicableLevel f i s := by
  simp only [applicableLevel, OccupationalSafety.requiredLevel]
  omega

/-- Art. 2(3): the more binding provisions of this Directive prevail. -/
theorem more_binding_prevails (f i s : Nat) : s ≤ applicableLevel f i s :=
  Nat.le_max_right _ _

/-! ## Art. 3: information before taking up activity -/

/-- The job, with its features as defined in national legislation (Art. 3(2)). -/
structure Job where
  /-- Art. 3(2), first indent: special occupational qualifications or skills required. -/
  specialQualifications : Bool := false
  /-- Art. 3(2), first indent, and Art. 5(2): special medical surveillance required. -/
  specialSurveillance : Bool := false
  /-- Art. 3(2), second indent: increased specific risks. -/
  increasedSpecificRisks : Bool := false
  deriving DecidableEq, Repr

/-- The information given to the worker (Art. 3). -/
structure Information where
  /-- Art. 3(1): day on which it is given (`none`: never). -/
  givenOn : Option Date
  /-- Art. 3(1): given by the undertaking and/or establishment making use of his services. -/
  byUser : Bool := true
  /-- Art. 3(1): covers the risks which he faces. -/
  risksFaced : Bool := true
  /-- Art. 3(2), first indent: covers the special qualifications or skills. -/
  qualifications : Bool := false
  /-- Art. 3(2), first indent: covers the special medical surveillance. -/
  surveillance : Bool := false
  /-- Art. 3(2), second indent: states clearly the increased specific risks. -/
  increasedRisks : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1): the information is given no later than the day the activity starts. -/
def Information.inTime (i : Information) (start : Date) : Bool :=
  match i.givenOn with
  | some d => decide (d ≤ start)
  | none => false

/-- Art. 3(2): the content required by the features of the job is present. -/
def Information.contentOk (j : Job) (i : Information) : Bool :=
  i.risksFaced && (!j.specialQualifications || i.qualifications) &&
    (!j.specialSurveillance || i.surveillance) && (!j.increasedSpecificRisks || i.increasedRisks)

/-- Art. 3: compliant information for a worker starting on `start`. -/
def Information.complies (j : Job) (start : Date) (i : Information) : Bool :=
  i.inTime start && i.byUser && i.contentOk j

/-- Art. 3(1): information given after the activity has started never complies. -/
theorem late_information (j : Job) (start d : Date) (i : Information) (hg : i.givenOn = some d)
    (hl : start < d) : i.complies j start = false := by
  have hn : ¬ d.toDays ≤ start.toDays := by
    have : start.toDays < d.toDays := hl
    omega
  have : i.inTime start = false := by
    simp only [Information.inTime, hg]
    exact decide_eq_false hn
  simp [Information.complies, this]

/-- Art. 3(1): compliance survives a later start (deadline monotone). -/
theorem complies_later_start (j : Job) {s₁ s₂ : Date} (h : s₁ ≤ s₂) (i : Information)
    (hc : i.complies j s₁ = true) : i.complies j s₂ = true := by
  simp only [Information.complies, Bool.and_eq_true] at hc ⊢
  refine ⟨⟨?_, hc.1.2⟩, hc.2⟩
  have h1 := hc.1.1
  unfold Information.inTime at h1 ⊢
  cases hg : i.givenOn with
  | none => simp [hg] at h1
  | some d =>
    simp only [hg, decide_eq_true_eq] at h1 ⊢
    have a : d.toDays ≤ s₁.toDays := h1
    have b : s₁.toDays ≤ s₂.toDays := h
    exact Nat.le_trans a b

/-- Art. 3(2): for a job with no special feature, informing of the risks faced is enough. -/
theorem plain_job_content (i : Information) (h : i.risksFaced = true) : i.contentOk {} = true := by
  simp [Information.contentOk, h]

/-! ## Art. 4: training -/

/-- The training of an Art. 1 worker (Art. 4), with the session rules of Art. 12 of 89/391 that
    apply through Art. 2(3). -/
structure TrainingFacts where
  /-- Art. 4: sufficient training. -/
  sufficient : Bool
  /-- Art. 4: appropriate to the particular characteristics of the job. -/
  appropriateToJob : Bool
  /-- Art. 4: account taken of the worker's qualifications and experience. -/
  accountsForExperience : Bool
  /-- Art. 4, without prejudice to Art. 12 of 89/391 (cost, working hours). -/
  session : OccupationalSafety.Training := {}
  deriving DecidableEq, Repr

/-- Art. 4 read with Art. 2(3) and Art. 12(4) of 89/391. -/
def TrainingFacts.complies (t : TrainingFacts) : Bool :=
  t.sufficient && t.appropriateToJob && t.accountsForExperience && t.session.compliant

/-- Art. 4 with Art. 2(3): training charged to the worker never complies, however good. -/
theorem charged_training_fails (c : Nat) (hc : 0 < c) :
    ({ sufficient := true, appropriateToJob := true, accountsForExperience := true,
       session := { costToTraineeCents := c } } : TrainingFacts).complies = false := by
  have : (c == 0) = false := by
    cases c with
    | zero => omega
    | succ n => rfl
  simp [TrainingFacts.complies, OccupationalSafety.Training.compliant, this]

/-! ## Art. 5: particularly dangerous work and special medical surveillance -/

/-- The national choices left by the Directive (Arts. 5 and 7). -/
structure NationalChoices where
  /-- Art. 5(1): the Member State uses the option to prohibit particularly dangerous work. -/
  prohibitsDangerousWork : Bool := false
  /-- Art. 5(3): days for which special surveillance continues after the end of the employment
      relationship (`none`: option not used). -/
  surveillanceAfterEnd : Option Nat := none
  /-- Art. 7, second subparagraph: the details must appear in a contract of assignment. -/
  contractOfAssignmentRequired : Bool := false
  deriving DecidableEq, Repr

/-- The work for which the Art. 1 worker would be used (Art. 5). -/
structure Work where
  /-- Art. 5(1): defined in national legislation as particularly dangerous and covered by the
      prohibition. -/
  listedDangerous : Bool := false
  /-- Art. 5(1), (2): requires special medical surveillance as defined in national
      legislation. -/
  requiresSpecialSurveillance : Bool := false
  deriving DecidableEq, Repr

/-- The three outcomes of Art. 5. -/
inductive Art5Outcome where
  /-- Art. 5(1): the worker may not be used for the work. -/
  | prohibited
  /-- Art. 5(2): appropriate special medical surveillance must be provided. -/
  | surveillanceRequired
  /-- Art. 5: no special rule (the general rules of 89/391, Art. 14, still apply). -/
  | noSpecialRule
  deriving DecidableEq, Repr

/-- Art. 5(1), (2): the rule for an Art. 1 worker and a given work (see Assumptions). -/
def art5 (n : NationalChoices) (w : Work) : Art5Outcome :=
  if n.prohibitsDangerousWork && w.listedDangerous then .prohibited
  else if w.requiresSpecialSurveillance then .surveillanceRequired
  else .noSpecialRule

/-- Art. 5(2): without the Art. 5(1) option, work requiring special surveillance always comes
    with it. -/
theorem no_option_surveillance (n : NationalChoices) (w : Work)
    (hn : n.prohibitsDangerousWork = false) (hw : w.requiresSpecialSurveillance = true) :
    art5 n w = .surveillanceRequired := by
  simp [art5, hn, hw]

/-- Art. 5(1): only a Member State that uses the option prohibits anything. -/
theorem prohibition_needs_option (n : NationalChoices) (w : Work)
    (hn : n.prohibitsDangerousWork = false) : art5 n w ≠ .prohibited := by
  unfold art5
  simp only [hn, Bool.false_and]
  split <;> (try split) <;> simp_all

/-- Art. 5: work requiring special surveillance is never left without a special rule: it is
    either prohibited or under surveillance. -/
theorem surveillance_work_protected (n : NationalChoices) (w : Work)
    (hw : w.requiresSpecialSurveillance = true) : art5 n w ≠ .noSpecialRule := by
  unfold art5
  split <;> simp_all

/-- Art. 5(3): the last day of surveillance, after the end of the relationship on `lastDay`. -/
def windowEnd (lastDay : Date) : Option Nat → Date
  | none => lastDay
  | some k => lastDay.addDays k

/-- Art. 5(2), (3): day `d` falls within the surveillance period of a relationship running from
    `start` to `lastDay`. -/
def inWindow (start lastDay : Date) (after : Option Nat) (d : Date) : Bool :=
  decide (start ≤ d) && decide (d ≤ windowEnd lastDay after)

/-- Art. 5(3): the extension never ends before the relationship. -/
theorem lastDay_le_windowEnd (lastDay : Date) (after : Option Nat) :
    lastDay ≤ windowEnd lastDay after := by
  cases after with
  | none => exact Nat.le_refl _
  | some k =>
    show lastDay.toDays ≤ (Date.ofDays (lastDay.toDays + k)).toDays
    rw [(Date.ofDays_spec _).2]
    omega

/-- Art. 5(3): using the option only widens the surveillance period. -/
theorem extension_widens (start lastDay d : Date) (k : Nat)
    (h : inWindow start lastDay none d = true) : inWindow start lastDay (some k) d = true := by
  simp only [inWindow, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  refine ⟨h.1, ?_⟩
  have a : d.toDays ≤ (windowEnd lastDay none).toDays := h.2
  have b : lastDay.toDays ≤ (windowEnd lastDay (some k)).toDays :=
    lastDay_le_windowEnd lastDay (some k)
  show d.toDays ≤ (windowEnd lastDay (some k)).toDays
  exact Nat.le_trans a b

/-- Art. 5(2), (3): special medical surveillance is due on day `d`. -/
def surveillanceDue (n : NationalChoices) (w : Work) (start lastDay d : Date) : Bool :=
  art5 n w == .surveillanceRequired && inWindow start lastDay n.surveillanceAfterEnd d

/-- Art. 5(1), (2): prohibited work never gives rise to special surveillance of the worker
    (he may not be used for it). -/
theorem prohibited_no_surveillance (n : NationalChoices) (w : Work) (s l d : Date)
    (h : art5 n w = .prohibited) : surveillanceDue n w s l d = false := by
  simp [surveillanceDue, h]

/-! ## Art. 6: protection and prevention services -/

/-- Art. 6: where Art. 1 workers are assigned, the designated workers, services or persons are
    informed of it to the extent necessary (a Boolean input). -/
def art6Complies (art1WorkersAssigned servicesInformed : Bool) : Bool :=
  !art1WorkersAssigned || servicesInformed

/-! ## Art. 7: information in temporary employment relationships -/

/-- A supply of a worker by a temporary employment business to a user (Art. 7). -/
structure Supply where
  /-- Art. 7(1): day on which the worker is supplied. -/
  supplyDate : Date
  /-- Art. 7(1): day on which the user specified the details to the business. -/
  specifiedOn : Option Date
  /-- Art. 7(1): the occupational qualifications required are specified. -/
  qualificationsSpecified : Bool := true
  /-- Art. 7(1): the specific features of the job are specified. -/
  featuresSpecified : Bool := true
  /-- Art. 7, second subparagraph: the details appear in a contract of assignment. -/
  inContractOfAssignment : Bool := false
  /-- Art. 7(2): day on which the business brought the facts to the workers' attention. -/
  passedOnOn : Option Date
  deriving DecidableEq, Repr

/-- Art. 7(1) and second subparagraph: the user's duty. -/
def Supply.userComplies (n : NationalChoices) (s : Supply) : Bool :=
  (match s.specifiedOn with
   | some d => decide (d ≤ s.supplyDate)
   | none => false) &&
    s.qualificationsSpecified && s.featuresSpecified &&
    (!n.contractOfAssignmentRequired || s.inContractOfAssignment)

/-- Art. 7(2): the business passes the facts on after receiving them and by the day of supply
    (see Assumptions). -/
def Supply.businessComplies (s : Supply) : Bool :=
  match s.specifiedOn, s.passedOnOn with
  | some a, some b => decide (a ≤ b) && decide (b ≤ s.supplyDate)
  | _, _ => false

/-- Art. 7: both duties are met. -/
def Supply.complies (n : NationalChoices) (s : Supply) : Bool :=
  s.userComplies n && s.businessComplies

/-- Art. 7: the steps are in order: specification, then passing on, then supply. -/
theorem art7_steps_ordered (s : Supply) (h : s.businessComplies = true) :
    ∃ a b, s.specifiedOn = some a ∧ s.passedOnOn = some b ∧ a ≤ b ∧ b ≤ s.supplyDate := by
  unfold Supply.businessComplies at h
  cases ha : s.specifiedOn with
  | none => simp [ha] at h
  | some a =>
    cases hb : s.passedOnOn with
    | none => simp [ha, hb] at h
    | some b =>
      simp only [ha, hb, Bool.and_eq_true, decide_eq_true_eq] at h
      exact ⟨a, b, rfl, rfl, h.1, h.2⟩

/-- Art. 7, second subparagraph: where a contract of assignment is required, details given
    outside it do not comply. -/
theorem contract_required (n : NationalChoices) (s : Supply)
    (hn : n.contractOfAssignmentRequired = true) (hs : s.inContractOfAssignment = false) :
    s.userComplies n = false := by
  simp [Supply.userComplies, hn, hs]

/-- Art. 7: Section III applies only to temporary employment relationships. -/
def sectionIIIApplies (r : Relationship) : Bool := r.isTemporaryEmployment

/-! ## Art. 8: responsibility of the user -/

/-- Matters of the conditions governing performance of the work (Art. 8). -/
inductive Matter where
  /-- Art. 8(2): safety. -/
  | safety
  /-- Art. 8(2): hygiene. -/
  | hygiene
  /-- Art. 8(2): health at work. -/
  | health
  /-- Pay: outside Art. 8(2). -/
  | pay
  /-- Any other condition: outside Art. 8(2). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 8(2): the matter is connected with safety, hygiene and health at work. -/
def Matter.withinArt8 : Matter → Bool
  | .safety | .hygiene | .health => true
  | .pay | .other => false

/-- The duration of an assignment (Art. 8(1)), from `start` to `lastDay` inclusive. -/
structure Assignment where
  /-- Art. 8(1): first day of the assignment. -/
  start : Date
  /-- Art. 8(1): last day of the assignment. -/
  lastDay : Date
  deriving DecidableEq, Repr

/-- Art. 8(1): day `d` is within the duration of the assignment. -/
def Assignment.during (a : Assignment) (d : Date) : Bool :=
  decide (a.start ≤ d) && decide (d ≤ a.lastDay)

/-- Art. 8(1), (2): the user is responsible for the matter on day `d`. -/
def userResponsible (a : Assignment) (m : Matter) (d : Date) : Bool :=
  m.withinArt8 && a.during d

/-- The parties that may bear responsibility (Art. 8(1)). -/
inductive Party where
  /-- Art. 8(1): the user undertaking and/or establishment. -/
  | user
  /-- Art. 8(1): the temporary employment business, as laid down in national legislation. -/
  | business
  deriving DecidableEq, Repr

/-- Art. 8(1): the responsible parties, given the business's responsibility under national law
    (an input). -/
def responsibleParties (businessUnderNationalLaw : Matter → Date → Bool) (a : Assignment)
    (m : Matter) (d : Date) : List Party :=
  (if userResponsible a m d then [.user] else []) ++
    (if businessUnderNationalLaw m d then [.business] else [])

/-- Art. 8(2): the user is never responsible under Art. 8 for pay. -/
theorem user_not_for_pay (a : Assignment) (d : Date) : userResponsible a .pay d = false := by
  simp [userResponsible, Matter.withinArt8]

/-- Art. 8(1): the user's responsibility ends with the assignment. -/
theorem user_not_after (a : Assignment) (m : Matter) (d : Date) (h : a.lastDay < d) :
    userResponsible a m d = false := by
  have hn : ¬ d.toDays ≤ a.lastDay.toDays := by
    have : a.lastDay.toDays < d.toDays := h
    omega
  simp only [userResponsible, Assignment.during]
  have : decide (d ≤ a.lastDay) = false := decide_eq_false hn
  simp [this]

/-- Art. 8(1): "without prejudice": the business's national responsibility is untouched. -/
theorem business_preserved (f : Matter → Date → Bool) (a : Assignment) (m : Matter) (d : Date)
    (h : f m d = true) : Party.business ∈ responsibleParties f a m d := by
  simp [responsibleParties, h]

/-- Art. 8 with C-649/22 (para. 53): during the assignment the user answers for safety. -/
theorem user_for_safety (f : Matter → Date → Bool) (a : Assignment) (d : Date)
    (h : a.during d = true) : Party.user ∈ responsibleParties f a .safety d := by
  simp [responsibleParties, userResponsible, Matter.withinArt8, h]

/-! ## Art. 9: more favourable provisions -/

/-- Art. 9: national or Community provisions at `level` are allowed if at least as favourable as
    the Directive's `floor`: there is no ceiling. -/
def art9Permits (floor level : Nat) : Bool := floor ≤ level

/-- Art. 9: any more favourable level is permitted. -/
theorem no_ceiling (floor k : Nat) : art9Permits floor (floor + k) = true := by
  simp [art9Permits]

/-! ## Arts. 10, 10a and 11: final provisions -/

/-- Art. 10: adoption of the Directive (25 June 1991), the starting point of the transposition
    period. -/
def adopted : Date := ⟨1991, 6, 25⟩

/-- Art. 10: publication in OJ L 206, 29.7.1991. -/
def published : Date := ⟨1991, 7, 29⟩

/-- Art. 10(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨1992, 12, 31⟩

/-- Art. 10(1): the deadline coincides with that of Directive 89/391 (its Art. 18(1)). -/
theorem same_deadline_as_framework :
    transpositionDeadline = OccupationalSafety.transpositionDeadline := rfl

/-- Arts. 10 and 10a: adoption, publication and transposition are in order. -/
theorem dates_ordered : adopted < published ∧ published < transpositionDeadline := by decide

/-- Art. 10(1), (2): a national measure complies with the formal requirements if adopted by the
    deadline, referring to the Directive, and communicated to the Commission. -/
def nationalMeasureOk (inForceOn : Date) (refersToDirective communicated : Bool) : Bool :=
  decide (inForceOn ≤ transpositionDeadline) && refersToDirective && communicated

/-- Art. 10a: the implementation report for the `k`-th five-year period (from 0, the first
    covering 2007 to 2012) is a chapter of the single report of Art. 17a of 89/391, due on the
    same date. -/
def reportDeadline (k : Nat) : Date := OccupationalSafety.reportDeadline k

/-- Art. 10a with Art. 17a(3) of 89/391: the report is due on 31 December of the year after the
    end of each period: 2013, 2018, 2023, 2028, ... -/
theorem reportDeadline_eq (k : Nat) : reportDeadline k = ⟨2013 + 5 * k, 12, 31⟩ :=
  OccupationalSafety.reportDeadline_eq k

/-- Art. 11: the addressees of the Directive. -/
inductive Addressee where
  /-- Art. 11: the Member States. -/
  | memberStates
  deriving DecidableEq, Repr

/-- Art. 11: the Directive is addressed to the Member States only. -/
def addressees : List Addressee := [.memberStates]

end EuLaw.Social.TemporaryWorkersOSH
