import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# Freedom of movement for workers: Regulation (EU) No 492/2011

## Legal status at 11 December 2026

* Regulation (EU) No 492/2011 of the European Parliament and of the Council of 5 April 2011 on
  freedom of movement for workers within the Union (codification), OJ L 141, 27.5.2011, p. 1,
  ELI <http://data.europa.eu/eli/reg/2011/492/oj>.
* Text used: the consolidated version 02011R0492-20210801 retrieved from CELLAR. It incorporates
  Regulation (EU) 2016/589 (EURES), which deleted Chapter II (Arts. 11 to 20; Art. 13 remains as
  an empty heading) and replaced it by the EURES network of that Regulation, and Regulation (EU)
  2019/1149 (European Labour Authority), which deleted Chapter III Section 2 (the Technical
  Committee, Arts. 29 to 34) and Art. 38, and adapted Arts. 26, 35 and 39. The articles in force
  are therefore Arts. 1 to 10, 21 to 28, 35 to 37 and 39 to 42.

## As modelled

* Chapter I Section 1, eligibility for employment: Art. 1 (right to take up and pursue employment
  irrespective of residence, same priority as nationals), Art. 2 (exchange of applications and
  offers, contracts), Art. 3 (national provisions and practices that do not apply, the three
  examples of Art. 3(2), the linguistic exception), Art. 4 (no quotas; Union workers count as
  national workers), Art. 5 (equal help from employment offices), Art. 6 (recruitment criteria,
  vocational test).
* Section 2, employment and equality of treatment: Art. 7(1) to (3) (conditions of employment and
  work, remuneration, dismissal, reinstatement, social and tax advantages, vocational schools and
  retraining) with the direct and indirect discrimination test, Art. 7(4) (clauses null and
  void), Art. 8 (trade union rights, with the exclusion from public law bodies and offices),
  Art. 9 (housing, housing lists and the family presumption).
* Section 3, Art. 10: admission of workers' children to general education, apprenticeship and
  vocational training.
* Art. 42: entry into force on the twentieth day following publication.

Not modelled: Chapter II (deleted by Regulation 2016/589, now in force as the EURES Regulation),
Chapter III (the Advisory Committee, Arts. 21 to 28, 35 and 39: institutional rules with no
case-by-case content), Art. 36 (savings for the Euratom Treaty, Art. 48 TFEU measures and
agreements with non-European countries), Art. 37 (communication of agreements to the
Commission) and Art. 41 (repeal of Regulation (EEC) No 1612/68).

## Case law

* Case C-237/94 O'Flynn (23 May 1996), paras. 19 and 20: a provision of national law, even if
  applicable irrespective of nationality, is indirectly discriminatory, and hence contrary to
  equality of treatment under Art. 7(2), if it is intrinsically liable to affect migrant workers
  more than national workers and there is a consequent risk of a particular disadvantage for
  them, unless it is objectively justified, independently of the nationality of the workers, and
  proportionate to the legitimate aim. `Rule.indirectlyDiscriminatory`.
* Case C-379/87 Groener (28 November 1989), paras. 19 to 24: a linguistic requirement is
  "required by reason of the nature of the post" (Art. 3(1), second subparagraph) when the post is
  of such a nature, the requirement is part of a policy for the promotion of the national language
  that is also the first official language, it is not disproportionate and is applied without
  discrimination; it may not require that the knowledge was acquired within the national
  territory. `LinguisticRequirement.requiredByNatureOfPost`. Groener was decided under Regulation
  (EEC) No 1612/68, whose Art. 3(1) is now Art. 3(1) of this Regulation (correlation table in
  Annex II).

## Assumptions

* Whether a rule disadvantages migrant workers, whether a justification is objective and
  proportionate, whether a post is of a nature to justify a linguistic requirement and whether a
  criterion is discriminatory are facts supplied as inputs; the model checks their legal
  consequences.
* The Regulation applies to nationals of the Member States (Art. 1(1)); a worker is a national of
  another Member State when the nationality is that of a Member State other than the State of
  employment. Who is a "worker" is not defined by the Regulation and is an input.
* Art. 7(1): "may not be treated differently by reason of nationality" is read as a prohibition of
  less favourable treatment: a rule that is more favourable to the migrant worker does not
  disadvantage him. Direct discrimination by nationality cannot be justified under Art. 7, and
  the model allows no justification for it (the public service exception of Art. 45(4) TFEU is
  outside this Regulation).
* Art. 4(2): "subject to Directive 2005/36/EC" is read as: a national of another Member State
  counts as a national worker only if the recognition of professional qualifications, where it
  is relevant, is in order (an input).
* Art. 5: "the same assistance" is compared on an ordinal scale and read as equality of the
  scale.
* Art. 6(1): the severity of a criterion is measured on an ordinal scale (higher is more
  demanding); a criterion is discriminatory when it is more demanding for the migrant.
* Art. 8, first paragraph, second sentence: the exclusion of the worker from the management of
  bodies governed by public law and from public law offices is a faculty of the host State, not
  a duty.
* Art. 10: a child resides in the host State when its place of residence is in its territory
  (input); the parent's employment may be present or past.
-/

namespace EuLaw.Social.FreeMovementWorkers

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-! ## Persons -/

/-- A nationality: that of a Member State, or of a third country (outside the scope of the
    Regulation, Art. 1(1)). -/
inductive Nationality where
  /-- A national of the given Member State. -/
  | memberState (s : MemberState)
  /-- A national of a third country. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- A worker, as seen from the Member State of employment (the host State), Art. 1(1). -/
structure Worker where
  /-- The nationality of the worker. -/
  nationality : Nationality
  /-- The Member State in whose territory the activity is or would be pursued. -/
  host : MemberState
  deriving DecidableEq, Repr

/-- The worker is a national of the host State, Art. 1(2). -/
def Worker.isHostNational (w : Worker) : Bool :=
  decide (w.nationality = Nationality.memberState w.host)

/-- The worker is a national of a Member State other than the host State: the person protected by
    the Regulation, Art. 1(1). -/
def Worker.isOtherMemberStateNational (w : Worker) : Bool :=
  match w.nationality with
  | .memberState s => decide (s ≠ w.host)
  | .thirdCountry => false

/-! ## Art. 1 and Art. 2: right to take up employment -/

/-- Art. 1(1): any national of a Member State has the right to take up and pursue employment in
    another Member State irrespective of his place of residence. The residence is an argument
    and does not change the answer. -/
def hasRightToEmployment (w : Worker) (_residence : MemberState) : Bool :=
  w.isOtherMemberStateNational

/-- Art. 1(2): the priority class for available employment: host State nationals and nationals of
    other Member States share the first class (0); third-country nationals are outside it (1). -/
def priorityClass (w : Worker) : Nat :=
  if w.isHostNational || w.isOtherMemberStateNational then 0 else 1

/-- Art. 1(1): the right does not depend on the place of residence. -/
theorem right_independent_of_residence (w : Worker) (r r' : MemberState) :
    hasRightToEmployment w r = hasRightToEmployment w r' := rfl

/-- Art. 1(2): a national of another Member State has the same priority as a national of the
    host State. -/
theorem same_priority (w w' : Worker) (h : w.isOtherMemberStateNational = true)
    (h' : w'.isHostNational = true) : priorityClass w = priorityClass w' := by
  simp [priorityClass, h, h']

/-- Art. 2: applications and offers of employment may be exchanged and contracts of employment
    concluded and performed in accordance with the provisions in force, without any
    discrimination resulting therefrom. -/
def exchangeAllowed (inAccordanceWithProvisions : Bool) (discriminationResulting : Bool) : Bool :=
  inAccordanceWithProvisions && !discriminationResulting

/-! ## Art. 3: provisions and practices that do not apply -/

/-- The examples of Art. 3(2) of provisions or practices that fall within Art. 3(1). -/
inductive MeasureKind where
  /-- Art. 3(2)(a): a special recruitment procedure for foreign nationals. -/
  | specialRecruitment
  /-- Art. 3(2)(b): limits on the advertising of vacancies, or conditions not applicable to
      employers of the host State. -/
  | restrictedAdvertising
  /-- Art. 3(2)(c): registration with employment offices as a condition of eligibility, or an
      impediment to recruiting persons who do not reside in the State. -/
  | registrationForNonResidents
  /-- Any other provision or practice. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(2): whether the kind is one of the three examples. -/
def MeasureKind.isListedInArt3_2 : MeasureKind → Bool
  | .other => false
  | _ => true

/-- A linguistic condition as in Art. 3(1), second subparagraph, with the criteria of Case
    C-379/87 Groener (paras. 19 to 24). -/
structure LinguisticRequirement where
  /-- The nature of the post is such as to justify a requirement of linguistic knowledge. -/
  postNatureJustifies : Bool
  /-- The requirement is part of a policy for the promotion of the national language that is also
      the first official language. -/
  partOfLanguagePolicy : Bool
  /-- The level required is not disproportionate to the aim. -/
  proportionate : Bool
  /-- The requirement is applied without discrimination against nationals of other Member
      States. -/
  appliedWithoutDiscrimination : Bool
  /-- The requirement demands that the knowledge was acquired within the national territory. -/
  acquiredInTerritoryRequired : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1), second subparagraph, as read in Case C-379/87 Groener, paras. 19 to 24: the
    linguistic condition is "required by reason of the nature of the post to be filled". -/
def LinguisticRequirement.requiredByNatureOfPost (l : LinguisticRequirement) : Bool :=
  l.postNatureJustifies && l.partOfLanguagePolicy && l.proportionate &&
    l.appliedWithoutDiscrimination && !l.acquiredInTerritoryRequired

/-- A provision laid down by law, regulation or administrative action, or an administrative
    practice, of a Member State, Art. 3(1). -/
structure Measure where
  /-- The kind, Art. 3(2). -/
  kind : MeasureKind := .other
  /-- Art. 3(1)(a): it limits applications, offers or the right of foreign nationals to take up
      and pursue employment, or subjects these to conditions not applicable to nationals. -/
  limitsForeignNationals : Bool := false
  /-- Art. 3(1)(b): though applicable irrespective of nationality, its exclusive or principal
      aim or effect is to keep nationals of other Member States away from the employment. -/
  keepsOtherNationalsAway : Bool := false
  /-- A condition relating to linguistic knowledge, if it is one. -/
  linguistic : Option LinguisticRequirement := none
  deriving DecidableEq, Repr

/-- Art. 3(1), first subparagraph, points (a) and (b), with the examples of Art. 3(2) "included in
    particular": the measure is of the kind the Regulation sets aside. -/
def Measure.isCaught (m : Measure) : Bool :=
  m.limitsForeignNationals || m.keepsOtherNationalsAway || m.kind.isListedInArt3_2

/-- Art. 3(1), second subparagraph: the first subparagraph does not apply to conditions relating
    to linguistic knowledge required by reason of the nature of the post. -/
def Measure.linguisticException (m : Measure) : Bool :=
  match m.linguistic with
  | some l => l.requiredByNatureOfPost
  | none => false

/-- Art. 3(1): the provision or practice shall not apply (to nationals of other Member States). -/
def Measure.doesNotApply (m : Measure) : Bool :=
  m.isCaught && !m.linguisticException

/-- Art. 3(2): each of the three listed provisions or practices does not apply, unless it is a
    linguistic condition required by the nature of the post. -/
theorem listed_measure_does_not_apply (m : Measure) (h : m.kind.isListedInArt3_2 = true)
    (hl : m.linguisticException = false) : m.doesNotApply = true := by
  simp [Measure.doesNotApply, Measure.isCaught, h, hl]

/-- Art. 3(1)(a): a condition not applicable to own nationals does not apply, unless the
    linguistic exception holds. -/
theorem foreigner_limit_does_not_apply (m : Measure) (h : m.limitsForeignNationals = true)
    (hl : m.linguisticException = false) : m.doesNotApply = true := by
  simp [Measure.doesNotApply, Measure.isCaught, h, hl]

/-- Art. 3(1), second subparagraph: a linguistic requirement that is required by the nature of the
    post is never set aside, whatever its other features. -/
theorem linguistic_exception_applies (m : Measure) (h : m.linguisticException = true) :
    m.doesNotApply = false := by
  simp [Measure.doesNotApply, h]

/-- Case C-379/87 Groener, para. 23: a requirement that the linguistic knowledge was acquired in
    the national territory is not required by the nature of the post. -/
theorem territorial_acquisition_not_excepted (l : LinguisticRequirement)
    (h : l.acquiredInTerritoryRequired = true) : l.requiredByNatureOfPost = false := by
  simp [LinguisticRequirement.requiredByNatureOfPost, h]

/-- Case C-379/87 Groener, para. 21: a disproportionate linguistic requirement is not required by
    the nature of the post, so the measure stays caught by Art. 3(1)(b) if it keeps other
    nationals away. -/
theorem disproportionate_language_caught (l : LinguisticRequirement)
    (hp : l.proportionate = false) :
    ({ keepsOtherNationalsAway := true, linguistic := some l } : Measure).doesNotApply = true := by
  simp [Measure.doesNotApply, Measure.isCaught, Measure.linguisticException,
    LinguisticRequirement.requiredByNatureOfPost, hp, MeasureKind.isListedInArt3_2]

/-! ## Art. 4: quotas and the counting of nationals -/

/-- Art. 4(1): a provision restricting by number or percentage the employment of foreign
    nationals in an undertaking, branch of activity, region or nationally. -/
structure Quota where
  /-- The provision restricts the employment of foreign nationals by number or percentage. -/
  restrictsForeignNationals : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1): the quota applies to the worker only if it is not a national of another Member
    State; it never applies to nationals of the other Member States. -/
def Quota.appliesTo (q : Quota) (w : Worker) : Bool :=
  !(q.restrictsForeignNationals && w.isOtherMemberStateNational)

/-- Art. 4(1): a nationality quota never applies to nationals of the other Member States. -/
theorem quota_never_applies_to_union_workers (q : Quota) (w : Worker)
    (hq : q.restrictsForeignNationals = true) (hw : w.isOtherMemberStateNational = true) :
    q.appliesTo w = false := by
  simp [Quota.appliesTo, hq, hw]

/-- Art. 4(1) with Art. 3(1)(a): a quota is also a limit on foreign nationals within Art. 3(1). -/
def Quota.asMeasure (q : Quota) : Measure :=
  { limitsForeignNationals := q.restrictsForeignNationals }

/-- Art. 4(1) and Art. 3(1)(a): a quota on foreign nationals does not apply as a measure. -/
theorem quota_measure_does_not_apply (q : Quota) (h : q.restrictsForeignNationals = true) :
    q.asMeasure.doesNotApply = true := by
  simp [Quota.asMeasure, Measure.doesNotApply, Measure.isCaught, Measure.linguisticException,
    MeasureKind.isListedInArt3_2, h]

/-- Art. 4(2): a worker counts as a national worker when granting a benefit to undertakings is
    subject to a minimum percentage of national workers: host State nationals do, and so do
    nationals of other Member States (subject to Directive 2005/36/EC, an input). -/
def countsAsNationalWorker (w : Worker) (qualificationsInOrder : Bool) : Bool :=
  w.isHostNational || (w.isOtherMemberStateNational && qualificationsInOrder)

/-- Art. 4(2): the number of workers who count as national workers. -/
def nationalWorkerCount (ws : List (Worker × Bool)) : Nat :=
  (ws.filter fun p => countsAsNationalWorker p.1 p.2).length

/-- Art. 4(2): the minimum percentage of national workers is met (exact test
    `minimum * total <= 100 * national`). -/
def meetsMinimumPercentage (ws : List (Worker × Bool)) (minPercent : Nat) : Bool :=
  decide (minPercent * ws.length ≤ 100 * nationalWorkerCount ws)

/-- Art. 4(2): a national of another Member State counts as a national worker (qualifications in
    order). -/
theorem other_state_national_counts (w : Worker) (h : w.isOtherMemberStateNational = true) :
    countsAsNationalWorker w true = true := by
  simp [countsAsNationalWorker, h]

/-! ## Art. 5 and Art. 6: employment offices and recruitment -/

/-- Art. 5: a national of a Member State seeking employment receives the same assistance from the
    employment offices as the nationals of the State; the assistance is compared on an ordinal
    scale. -/
def sameAssistance (nationalLevel foreignLevel : Nat) : Bool :=
  decide (foreignLevel = nationalLevel)

/-- Art. 5: less assistance for the foreign worker is never compliant. -/
theorem less_assistance_not_compliant (n f : Nat) (h : f < n) : sameAssistance n f = false := by
  simp [sameAssistance]; omega

/-- The kind of a recruitment criterion, Art. 6(1). -/
inductive CriterionKind where
  /-- A medical criterion. -/
  | medical
  /-- A vocational criterion. -/
  | vocational
  /-- Any other criterion. -/
  | other
  deriving DecidableEq, Repr

/-- A criterion for the engagement and recruitment of a worker, Art. 6(1). -/
structure Criterion where
  /-- The kind of criterion. -/
  kind : CriterionKind
  /-- How demanding the criterion is for a national of the host State (ordinal). -/
  nationalLevel : Nat
  /-- How demanding the criterion is for a national of another Member State (ordinal). -/
  migrantLevel : Nat
  deriving DecidableEq, Repr

/-- Art. 6(1): the criterion is discriminatory on grounds of nationality by comparison with that
    applied to nationals who wish to pursue the same activity. -/
def Criterion.isDiscriminatory (c : Criterion) : Bool :=
  decide (c.nationalLevel < c.migrantLevel)

/-- Art. 6(1): the engagement and recruitment may not depend on a discriminatory criterion. -/
def Criterion.lawful (c : Criterion) : Bool := !c.isDiscriminatory

/-- Art. 6(2): a national holding an offer in his name from an employer in another Member State may
    have to undergo a vocational test if the employer expressly requests it when making the
    offer. -/
def vocationalTestPermitted (offerInHisName : Bool) (employerExpresslyRequested : Bool) : Bool :=
  offerInHisName && employerExpresslyRequested

/-- Art. 6(2): without an express request of the employer, no vocational test may be imposed. -/
theorem no_test_without_request (o : Bool) : vocationalTestPermitted o false = false := by
  simp [vocationalTestPermitted]

/-! ## Art. 7: equality of treatment in employment -/

/-- The matters covered by Art. 7(1) to (3). -/
inductive Domain where
  /-- Art. 7(1): remuneration. -/
  | remuneration
  /-- Art. 7(1): dismissal. -/
  | dismissal
  /-- Art. 7(1): reinstatement or re-employment on unemployment. -/
  | reinstatement
  /-- Art. 7(1): other conditions of employment and work. -/
  | otherConditions
  /-- Art. 7(2): social advantages. -/
  | socialAdvantage
  /-- Art. 7(2): tax advantages. -/
  | taxAdvantage
  /-- Art. 7(3): training in vocational schools and retraining centres. -/
  | vocationalTraining
  deriving DecidableEq, Repr

/-- The criterion on which a rule turns, Art. 7. -/
inductive Ground where
  /-- Nationality: direct discrimination. -/
  | nationality
  /-- Residence, or another criterion that is neutral on its face. -/
  | residence
  /-- A criterion unconnected with where the worker comes from. -/
  | other
  deriving DecidableEq, Repr

/-- A justification of a rule that is neutral on its face, Case C-237/94 O'Flynn, para. 19. -/
structure Justification where
  /-- Based on objective considerations independent of the nationality of the workers. -/
  objective : Bool
  /-- Proportionate to the legitimate aim pursued by the national law. -/
  proportionate : Bool
  deriving DecidableEq, Repr

/-- Case C-237/94 O'Flynn, para. 19: a justification is accepted when it is objective and
    proportionate. -/
def Justification.holds (j : Justification) : Bool := j.objective && j.proportionate

/-- A rule on the matters of Art. 7(1) to (3). -/
structure Rule where
  /-- The matter regulated. -/
  domain : Domain
  /-- The criterion on which the rule turns. -/
  ground : Ground
  /-- The rule is intrinsically liable to affect migrant workers more than national workers, with
      a consequent risk of a particular disadvantage (Case C-237/94 O'Flynn, para. 20). -/
  disadvantagesMigrants : Bool
  /-- The justification relied on, if any. -/
  justification : Option Justification := none
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2): the rule differs by reason of nationality. -/
def Rule.directlyDiscriminatory (r : Rule) : Bool := decide (r.ground = Ground.nationality)

/-- Case C-237/94 O'Flynn, paras. 19 and 20: the rule, though applicable irrespective of
    nationality, is indirectly discriminatory: it risks a particular disadvantage for migrant
    workers and is not objectively justified and proportionate. -/
def Rule.indirectlyDiscriminatory (r : Rule) : Bool :=
  decide (r.ground ≠ Ground.nationality) && r.disadvantagesMigrants &&
    !(match r.justification with | some j => j.holds | none => false)

/-- Art. 7(1) to (3): the rule complies with equality of treatment. -/
def Rule.compliesWithArt7 (r : Rule) : Bool :=
  !r.directlyDiscriminatory && !r.indirectlyDiscriminatory

/-- Art. 7(1) to (3): a rule turning on nationality never complies, whatever the matter and
    whatever the justification offered. -/
theorem nationality_rule_never_complies (r : Rule) (h : r.ground = Ground.nationality) :
    r.compliesWithArt7 = false := by
  simp [Rule.compliesWithArt7, Rule.directlyDiscriminatory, h]

/-- Case C-237/94 O'Flynn, paras. 19 and 20 (Art. 7(2)): a residence requirement that
    disadvantages migrant workers and has no justification is indirectly discriminatory. -/
theorem unjustified_residence_rule_fails (d : Domain) :
    ({ domain := d, ground := .residence, disadvantagesMigrants := true } : Rule).compliesWithArt7
      = false := by
  simp [Rule.compliesWithArt7, Rule.directlyDiscriminatory, Rule.indirectlyDiscriminatory]

/-- Case C-237/94 O'Flynn, para. 19 (Art. 7(2)): the same residence requirement is allowed when
    it is objectively justified and proportionate. -/
theorem justified_residence_rule_complies (d : Domain) (j : Justification) (h : j.holds = true) :
    ({ domain := d, ground := .residence, disadvantagesMigrants := true,
       justification := some j } : Rule).compliesWithArt7 = true := by
  simp [Rule.compliesWithArt7, Rule.directlyDiscriminatory, Rule.indirectlyDiscriminatory, h]

/-- Case C-237/94 O'Flynn, para. 20 (Art. 7(2)): a rule that does not disadvantage migrant
    workers needs no justification. -/
theorem harmless_neutral_rule_complies (d : Domain) :
    ({ domain := d, ground := .other, disadvantagesMigrants := false } : Rule).compliesWithArt7
      = true := by
  simp [Rule.compliesWithArt7, Rule.directlyDiscriminatory, Rule.indirectlyDiscriminatory]

/-- Case C-237/94 O'Flynn, para. 19 (Art. 7(2)): a justification that is objective but
    disproportionate does not hold; both conditions are needed. -/
theorem disproportionate_justification_fails (j : Justification) (h : j.proportionate = false) :
    j.holds = false := by
  simp [Justification.holds, h]

/-- Art. 7(1) to (3): the matters are all treated by the same test: whether a rule complies does
    not depend on its domain. -/
theorem compliance_independent_of_domain (r : Rule) (d : Domain) :
    ({ r with domain := d } : Rule).compliesWithArt7 = r.compliesWithArt7 := rfl

/-! ## Art. 7(4): clauses of agreements -/

/-- What a clause of an agreement or other collective regulation concerns, Art. 7(4). -/
inductive ClauseSubject where
  /-- Eligibility for employment. -/
  | eligibility
  /-- Remuneration. -/
  | remuneration
  /-- Other conditions of work. -/
  | conditionsOfWork
  /-- Dismissal. -/
  | dismissal
  /-- Any other matter. -/
  | otherMatter
  deriving DecidableEq, Repr

/-- A clause of a collective or individual agreement or of another collective regulation,
    Art. 7(4). -/
structure Clause where
  /-- The subject of the clause. -/
  subject : ClauseSubject
  /-- The rule the clause lays down or authorises. -/
  rule : Rule
  deriving DecidableEq, Repr

/-- Art. 7(4): the clause is null and void in so far as it lays down or authorises discriminatory
    conditions for workers who are nationals of other Member States, on one of the listed
    subjects. -/
def Clause.isVoid (c : Clause) : Bool :=
  decide (c.subject ≠ ClauseSubject.otherMatter) && !c.rule.compliesWithArt7

/-- Art. 7(4): a clause on remuneration, conditions of work, dismissal or eligibility that turns on
    nationality is null and void. -/
theorem nationality_clause_void (c : Clause) (hs : c.subject ≠ ClauseSubject.otherMatter)
    (h : c.rule.ground = Ground.nationality) : c.isVoid = true := by
  simp [Clause.isVoid, hs, nationality_rule_never_complies c.rule h]

/-- Art. 7(4): a clause that complies with Art. 7 is not void. -/
theorem compliant_clause_valid (c : Clause) (h : c.rule.compliesWithArt7 = true) :
    c.isVoid = false := by
  simp [Clause.isVoid, h]

/-! ## Art. 8: trade union rights -/

/-- The rights of Art. 8, first paragraph. -/
inductive UnionRight where
  /-- Membership of trade unions. -/
  | membership
  /-- Exercise of the rights attaching to membership, including the right to vote. -/
  | exerciseAndVote
  /-- Eligibility for administration or management posts of a trade union. -/
  | unionAdministration
  /-- Eligibility for workers' representative bodies in the undertaking. -/
  | workersRepresentativeBodies
  /-- Taking part in the management of bodies governed by public law. -/
  | publicLawBodyManagement
  /-- Holding an office governed by public law. -/
  | publicLawOffice
  deriving DecidableEq, Repr

/-- Art. 8, first paragraph, second sentence: the host State may exclude the worker from the
    management of public law bodies and from public law offices. -/
def UnionRight.mayBeExcluded : UnionRight → Bool
  | .publicLawBodyManagement => true
  | .publicLawOffice => true
  | _ => false

/-- Art. 8: the worker enjoys the right when national workers do and the right may not be
    excluded (first paragraph), or when national law grants it to workers from other Member
    States (second paragraph, more extensive rights unaffected). -/
def migrantHasRight (r : UnionRight) (nationalsHaveIt : Bool) (nationalLawGrantsMigrants : Bool) :
    Bool :=
  (nationalsHaveIt && !r.mayBeExcluded) || nationalLawGrantsMigrants

/-- Art. 8, first paragraph, first and third sentences: trade union membership, exercise of rights,
    union posts and workers' representative bodies may not be refused to the migrant worker where
    national workers have them. -/
theorem union_rights_equal (r : UnionRight) (h : r.mayBeExcluded = false) :
    migrantHasRight r true false = true := by
  simp [migrantHasRight, h]

/-- Art. 8, first paragraph, second sentence: a public law office may be withheld. -/
theorem public_office_may_be_withheld : migrantHasRight .publicLawOffice true false = false := by
  decide

/-! ## Art. 9: housing -/

/-- Art. 9(2), first subparagraph: the worker may put his name down on the housing lists of the
    region in which he is employed, where such lists exist. -/
def mayPutNameOnHousingList (listsExist : Bool) (employedInRegion : Bool) : Bool :=
  listsExist && employedInRegion

/-- Art. 9(2), second subparagraph: if the family has remained in the country of origin, it is
    considered as residing in the region where national workers benefit from a similar
    presumption. -/
def familyConsideredResident (familyRemainedAbroad : Bool)
    (nationalsBenefitFromPresumption : Bool) : Bool :=
  familyRemainedAbroad && nationalsBenefitFromPresumption

/-- Art. 9(1): the worker has the rights and benefits of national workers in housing, including
    ownership of the housing he needs: a housing rule that turns on nationality never complies,
    by Art. 7 and Art. 9(1). -/
theorem housing_rule_by_nationality_fails (r : Rule) (h : r.ground = Ground.nationality) :
    r.compliesWithArt7 = false := nationality_rule_never_complies r h

/-! ## Art. 10: children of workers -/

/-- The courses of Art. 10, first paragraph. -/
inductive Course where
  /-- General educational courses. -/
  | general
  /-- Apprenticeship courses. -/
  | apprenticeship
  /-- Vocational training courses. -/
  | vocational
  deriving DecidableEq, Repr

/-- Art. 10, first paragraph: the child of a national of a Member State who is or has been employed
    in another Member State must be admitted to the host State's general educational,
    apprenticeship and vocational training courses under the same conditions as nationals, if
    it resides in its territory. -/
def mustBeAdmitted (parent : Worker) (parentEmployedNowOrBefore : Bool) (childResidesInHost : Bool)
    (_course : Course) : Bool :=
  parent.isOtherMemberStateNational && parentEmployedNowOrBefore && childResidesInHost

/-- Art. 10, first paragraph: the right is the same for the three kinds of course. -/
theorem admission_same_for_all_courses (p : Worker) (e r : Bool) (c c' : Course) :
    mustBeAdmitted p e r c = mustBeAdmitted p e r c' := rfl

/-! ## Art. 42: entry into force -/

/-- Art. 42, first paragraph: publication in the Official Journal, OJ L 141, 27 May 2011. -/
def publicationDate : Date := ⟨2011, 5, 27⟩

/-- Art. 42, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publicationDate none

/-- Art. 42, first paragraph: the Regulation entered into force on 16 June 2011. -/
theorem entry_into_force_2011 : entryIntoForceDate = ⟨2011, 6, 16⟩ := by decide

end EuLaw.Social.FreeMovementWorkers
