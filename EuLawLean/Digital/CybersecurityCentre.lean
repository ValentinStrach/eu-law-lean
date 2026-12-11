import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.GDPR.LawfulBasis

/-!
# Regulation (EU) 2021/887 establishing the European Cybersecurity Competence Centre and the Network of National Coordination Centres

Source: Regulation (EU) 2021/887 of the European Parliament and of the Council of 20 May 2021
establishing the European Cybersecurity Industrial, Technology and Research Competence Centre and
the Network of National Coordination Centres, OJ L 202, 8.6.2021, p. 1,
ELI <http://data.europa.eu/eli/reg/2021/887/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32021R0887>, text retrieved from
CELLAR on 11 December 2026.

## Version used and amendments checked

Version used: the original text `32021R0887`. CELLAR records no amending act and no corrigendum,
so Arts. 1 to 48 are all in force as adopted. CELLAR links no judgment of the Court of Justice
to the Regulation; none is cited. Pending proposals were not checked against their text; none is
modelled. The Commission guidelines of Art. 6(6), the rules of procedure of the Governing Board and
the work programmes were not read and are not modelled.

## Relation to other modules

* `EuLaw.GDPR.LawfulBasis.MemberState` (the 27 Member States) is reused for the Member States
  that are members of the Competence Centre (Art. 11(1)) and nominate national coordination
  centres (Art. 6).
* `EuLaw.Time.Reg1182_71.periodEndDate` computes the three-month periods of Art. 6(2), 6(3) and
  6(6) (Regulation 1182/71, Art. 3(2)(c), 3(4)); `Date.addMonths` gives the terms of office and
  the reporting periods of Art. 38.
* `EuLaw.Institutions.OfficialJournal.entryIntoForce` gives the date of entry into force (Art. 48).
* `EuLaw.Digital.NIS2` is not reused: Art. 6(5) refers to the authorities designated under
  Directive (EU) 2016/1148 (NIS1), and nothing here depends on the classification of entities
  under NIS2.

## Corrections to the brief

* Voting: decisions without consensus need "at least 75 % of the votes of all its members", the
  two Commission representatives counting as a single member (Art. 15(2)); this is confirmed.
  The Union does NOT hold 50 % of the voting rights: under Art. 15(4) the Commission has 26 % of
  the total votes for the decisions under points (b), (c), (d), (e), (f), (k), (l), (p), (q), (t),
  (u), (w), (x) and (y) of Art. 13(3) (recital 49); for other decisions each Member State and the
  Union have one vote (Art. 15(5)). Since 26 % exceeds 25 %, the Commission has a veto on the
  Art. 15(4) matters (`commission26_union_veto`). A share of exactly one half arises only for
  decisions under Art. 13(3)(g) on a Horizon Europe joint action, where votes are proportional to
  contributions (Art. 15(3)(b)) and the Union contribution matches that of the Member States
  (Art. 21(3)(b)): `matched_union_half`.
* Duration: 28 June 2021 to 31 December 2029 (Art. 47(1)), confirmed; 28 June 2021 is also the
  date of entry into force (Art. 48), `establishedFrom_eq_inForce`.

## Checked figures and rules

* Art. 1(1): the Competence Centre, the Network, the national coordination centres, the
  Community. Art. 2(5), (6): joint action and in-kind contribution.
* Art. 3(1): three elements of the mission, (a) to (c). Art. 4(2): three specific objectives;
  Art. 4(3): four means, (a) to (d).
* Art. 5(1) to (3): strategic tasks (a) to (h) and implementation tasks (a) to (g); Art. 5(2)(b)(i)
  six priorities. Art. 5(5): the Horizon Europe parts not co-funded by Member States may be
  entrusted, subject to a contribution agreement.
* Art. 6(1): one national coordination centre per Member State, by 29 December 2021, the deadline
  extended for the period during which the Commission is to issue its opinion. Art. 6(2): opinion
  within three months of the request. Art. 6(3): listing by the Governing Board no later than
  three months after the notification. Art. 6(4): a new entity may be nominated at any time.
  Art. 6(5): eligibility criteria. Art. 6(6): recognition of the capacity to manage funds within
  three months of the request; a positive opinion under Art. 6(2) is deemed a decision; guidelines
  by 29 August 2021; a rejected centre may resubmit at any time. Art. 6(7): the Network consists
  of all notified centres.
* Art. 7(1): ten tasks (a) to (j) of the national coordination centres; Art. 7(3): grant on the
  basis of an Art. 6(6) decision.
* Art. 8(3): registration only of entities established in the Member States, able to contribute,
  with expertise in at least one of six domains (a) to (f). Art. 8(4): registration at their
  request after assessment by the national coordination centre of the Member State of
  establishment; not limited in time; revocable if the criteria are no longer met, under
  Art. 136 of the Financial Regulation, or on justified security grounds (proportional and
  reasoned). Art. 8(6): Union bodies registered after the Competence Centre's own assessment,
  revocable only for the first two grounds.
* Art. 9: three tasks of the members of the Community.
* Art. 11: members (the Union, represented by the Commission, and the Member States) and three
  bodies.
* Art. 12(1): one representative per Member State and two of the Commission (29 seats);
  Art. 12(2): alternates; Art. 12(4): four-year renewable terms; Art. 12(7): ENISA permanent
  observer; Art. 12(8), Art. 14(3): the Executive Director has no vote.
* Art. 13(3): 26 points (a) to (z); Art. 13(4): ENISA input for points (a), (b), (c).
* Art. 14(1): Chairperson and Deputy elected for three years, extendable once; the term ends with
  board membership; the Chairperson votes. Art. 14(2): at least three ordinary meetings a year;
  extraordinary meetings at the request of the Commission, one third of all members, the
  Chairperson or the Executive Director.
* Art. 15(1): consensus first, vote otherwise. Art. 15(2): 75 % of the votes of all members;
  delegation to the alternate or, in the alternate's absence, to another member; no member
  represents more than one other member. Art. 15(3): joint actions; (a) under paragraph 2,
  (b) votes proportional to contributions. Art. 15(4): 26 % for the Commission on 14 points.
  Art. 15(5): one vote each otherwise, the Union vote cast jointly. Art. 15(6): the Chairperson
  votes.
* Art. 16(5) to (8): Executive Director's four-year term, one extension of at most four years, no
  new selection after an extension, removal on a proposal from the Commission or from at least
  50 % of the Member States.
* Art. 18(1): at most 20 members of the Strategic Advisory Group, from Community members other
  than Union bodies, not controlled by a third country or a third-country entity; Art. 18(4):
  two-year terms, renewable once. Art. 19(1): at least three meetings a year; Art. 19(3), (5):
  simple majority of its members.
* Art. 21(1), (3)(a): up to EUR 1 649 566 000 from the Digital Europe Programme, including up to
  EUR 32 000 000 for administrative costs; Art. 21(3)(b): the Horizon Europe amount equals the
  Member States' contributions but does not exceed the amount set in strategic planning.
  Art. 21(7): administrative costs only by financial contributions; in-kind contributions are
  eligible costs less the Union contribution. Art. 21(10): voting right on joint actions
  suspended until a default is remedied. Art. 21(11): proportionate reduction of the Union
  contribution. Art. 21(12): report by 31 January.
* Art. 22(3): five kinds of resources. Art. 23: commitments not above available resources.
  Art. 24: calendar financial year. Art. 25(3): statement of estimates by 31 January.
* Art. 38(2): implementation report prepared no later than 30 months after the Art. 46(4) date
  and submitted by 30 June 2024. Art. 38(8): final evaluation within six months of the
  winding-up and no later than two years after its triggering.
* Art. 47(1): 28 June 2021 to 31 December 2029; Art. 47(2): automatic winding-up unless
  extended; Art. 47(4): surplus distributed in proportion to financial contributions.
* Art. 48: entry into force on the twentieth day following publication (8 June 2021), i.e.
  28 June 2021.

## Assumptions

* Art. 15(4) gives the Commission 26 % and says nothing on the rest; the other 74 % is shared
  equally among the Member States entitled to vote (weights 26·n for the Union and 74 for each of
  the n Member States).
* Art. 15(3)(b) states no threshold; the 75 % majority of Art. 15(2) is applied to the
  contribution-weighted votes. Only Member States with a contribution have weight.
* Art. 21(10): a Member State whose voting right on joint actions is suspended is left out of both
  the votes cast and the total for decisions under points (f) and (g) of Art. 13(3).
* Art. 14(2): "one third of all its members" counts the 29 seats of Art. 12(1).
* Art. 6(1): the extension equals the length of the three-month opinion period of Art. 6(2) (as
  computed under Regulation 1182/71), and only a request made on or before the deadline extends it.
* Art. 6(5): "which performs public administrative functions" applies to both a public sector
  entity and a majority state-owned entity.
* Art. 2(5): a joint action needs at least one beneficiary established in a supporting Member State.
* Art. 38(8): "the winding-up" is the date on which the winding-up is completed.
* Qualitative criteria (expertise, capacity, ability to contribute) are Boolean inputs.

Not modelled: the detailed tasks of the Executive Director (Art. 17), the Strategic Advisory
Group's advice (Art. 20), cooperation (Art. 10), staff, privileges, security, transparency, access
to documents, liability and jurisdiction (Arts. 26 to 37, 39 to 45), initial actions (Art. 46).
-/

namespace EuLaw.Digital.CybersecurityCentre

open EuLaw.Time

/-- Art. 11(1): the Member States, members of the Competence Centre (reused from
    `GDPR.LawfulBasis`). -/
abbrev MemberState := EuLaw.GDPR.LawfulBasis.MemberState

/-! ## Timeline (Arts. 6, 47, 48) -/

/-- Art. 48: publication in the Official Journal (OJ L 202, 8.6.2021, p. 1). -/
def published : Date := ⟨2021, 6, 8⟩

/-- Art. 48: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 48: the Regulation entered into force on 28 June 2021. -/
theorem inForce_eq : inForce = ⟨2021, 6, 28⟩ := by decide

/-- Art. 47(1): first day of the period for which the Competence Centre is established. -/
def establishedFrom : Date := ⟨2021, 6, 28⟩

/-- Art. 47(1): last day of that period. -/
def establishedUntil : Date := ⟨2029, 12, 31⟩

/-- Arts. 47(1) and 48: the Competence Centre is established from the day of entry into force. -/
theorem establishedFrom_eq_inForce : establishedFrom = inForce := by decide

/-- Helper for Arts. 38 and 47: the earlier of two dates. -/
def earlier (a b : Date) : Date := if a ≤ b then a else b

/-- Helper for Arts. 38 and 47: the earlier date is not after the first. -/
theorem earlier_le_left (a b : Date) : earlier a b ≤ a := by
  unfold earlier
  split
  · exact Nat.le_refl _
  · rename_i h
    show b.toDays ≤ a.toDays
    have : ¬ a.toDays ≤ b.toDays := h
    omega

/-- Helper for Arts. 38 and 47: the earlier date is not after the second. -/
theorem earlier_le_right (a b : Date) : earlier a b ≤ b := by
  unfold earlier
  split
  · assumption
  · exact Nat.le_refl _

/-- Art. 47(1) and (2), Art. 38(4): end of the mandate; `extendedUntil` is a later end set by an
    act extending the mandate following the Art. 38(4) evaluation. An earlier date is ignored. -/
def mandateEnd (extendedUntil : Option Date) : Date :=
  match extendedUntil with
  | some e => if establishedUntil ≤ e then e else establishedUntil
  | none => establishedUntil

/-- Art. 47(1): an extension never shortens the mandate. -/
theorem establishedUntil_le_mandateEnd (ext : Option Date) : establishedUntil ≤ mandateEnd ext := by
  unfold mandateEnd
  cases ext with
  | none => exact Nat.le_refl _
  | some e =>
    dsimp only
    split
    · assumption
    · exact Nat.le_refl _

/-- Art. 47(1): the Competence Centre is established on day `d`. -/
def establishedOn (ext : Option Date) (d : Date) : Bool :=
  decide (establishedFrom ≤ d) && decide (d ≤ mandateEnd ext)

/-- Art. 47(2): unless the mandate is extended, the winding-up procedure is triggered
    automatically at the end of the period, so it is under way on any later day. -/
def windingUpTriggered (ext : Option Date) (d : Date) : Bool := decide (mandateEnd ext < d)

/-- Art. 47(1), (2): the Centre is never both in its mandate and being wound up. -/
theorem established_not_windingUp (ext : Option Date) (d : Date)
    (h : establishedOn ext d = true) : windingUpTriggered ext d = false := by
  unfold establishedOn at h
  unfold windingUpTriggered
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  have h2 : d.toDays ≤ (mandateEnd ext).toDays := h.2
  simp only [decide_eq_false_iff_not]
  intro hlt
  have : (mandateEnd ext).toDays < d.toDays := hlt
  omega

/-- Art. 38(8): the final evaluation is due within six months of the (completed) winding-up and
    in any event no later than two years after the winding-up procedure is triggered. -/
def finalEvaluationDue (triggered completed : Date) : Date :=
  earlier (completed.addMonths 6) (triggered.addMonths 24)

/-- Art. 38(8): the final evaluation is never due later than two years after the trigger. -/
theorem finalEvaluationDue_le (triggered completed : Date) :
    finalEvaluationDue triggered completed ≤ triggered.addMonths 24 :=
  earlier_le_right _ _

/-- Art. 38(2): the implementation report is prepared no later than 30 months after the date of
    Art. 46(4) (financial autonomy of the Competence Centre). -/
def implementationReportPreparationDue (autonomy : Date) : Date := autonomy.addMonths 30

/-- Art. 38(2): the implementation report is submitted by 30 June 2024. -/
def implementationReportSubmissionDue : Date := ⟨2024, 6, 30⟩

/-- Art. 6(1): deadline for nominating a national coordination centre. -/
def nominationDeadline : Date := ⟨2021, 12, 29⟩

/-- Art. 6(6), third subparagraph: deadline for the Commission's guidelines on the assessment. -/
def guidelinesDeadline : Date := ⟨2021, 8, 29⟩

/-- Art. 6(2): the Commission's opinion is due within three months of the Member State's request
    (Regulation 1182/71). -/
def opinionDue (hol : List Date) (request : Date) : Date :=
  Reg1182_71.periodEndDate hol request (.months 3)

/-- Art. 6(3): the Governing Board lists the entity no later than three months after the
    notification. -/
def listingDue (hol : List Date) (notification : Date) : Date :=
  Reg1182_71.periodEndDate hol notification (.months 3)

/-- Art. 6(6), first subparagraph: the Commission decides on the capacity to manage funds within
    three months of the request. -/
def recognitionDecisionDue (hol : List Date) (request : Date) : Date :=
  Reg1182_71.periodEndDate hol request (.months 3)

/-- Art. 6(1), second subparagraph: the nomination deadline extended by the period during which
    the Commission is to issue its opinion under Art. 6(2) (see the Assumptions). -/
def extendedNominationDeadline (hol : List Date) (request : Option Date) : Date :=
  match request with
  | none => nominationDeadline
  | some r =>
    if r ≤ nominationDeadline then
      nominationDeadline.addDays (Reg1182_71.periodEnd hol r (.months 3) - r.toDays)
    else nominationDeadline

/-- Art. 6(1): the extension never brings the deadline forward. -/
theorem nominationDeadline_le_extended (hol : List Date) (request : Option Date) :
    nominationDeadline ≤ extendedNominationDeadline hol request := by
  unfold extendedNominationDeadline
  cases request with
  | none => exact Nat.le_refl _
  | some r =>
    dsimp only
    split
    · show nominationDeadline.toDays ≤ (Date.ofDays (nominationDeadline.toDays + _)).toDays
      rw [(Date.ofDays_spec _).2]
      omega
    · exact Nat.le_refl _

/-- Art. 6(2): the opinion is due no earlier than the request (for a valid request date). -/
theorem request_le_opinionDue (hol : List Date) {r : Date} (hr : r.Valid) :
    r ≤ opinionDue hol r := by
  show r.toDays ≤ (Date.ofDays (Reg1182_71.periodEnd hol r (.months 3))).toDays
  rw [(Date.ofDays_spec _).2]
  have h1 := Reg1182_71.lastDay_le_periodEnd hol r (.months 3)
  have h2 := Date.toDays_le_addMonths hr 3
  simp only [Reg1182_71.Period.lastDay] at h1
  omega

/-! ## Mission, objectives and tasks (Arts. 3 to 5, 7, 9, 11) -/

/-- Art. 3(1): the three elements of the mission of the Competence Centre and the Network. -/
inductive MissionElement where
  /-- Art. 3(1)(a): leadership and strategic autonomy in cybersecurity. -/
  | leadershipAndAutonomy
  /-- Art. 3(1)(b): technological capacities for resilient network and information systems. -/
  | resilienceCapacities
  /-- Art. 3(1)(c): global competitiveness of the Union's cybersecurity industry. -/
  | competitiveness
  deriving DecidableEq, Repr

/-- Art. 3(1): all elements of the mission. -/
def MissionElement.all : List MissionElement :=
  [.leadershipAndAutonomy, .resilienceCapacities, .competitiveness]

/-- Art. 4(2): the specific objectives of the Competence Centre. -/
inductive SpecificObjective where
  /-- Art. 4(2)(a): enhancing capacities, knowledge and infrastructure, in particular for SMEs. -/
  | capacities
  /-- Art. 4(2)(b): resilience, best practices, security by design and certification. -/
  | resilienceAndSecurityByDesign
  /-- Art. 4(2)(c): a strong European cybersecurity ecosystem. -/
  | ecosystem
  deriving DecidableEq, Repr

/-- Art. 4(3): the means of implementing the specific objectives. -/
inductive Means where
  /-- Art. 4(3)(a): strategic recommendations and priorities. -/
  | strategicRecommendations
  /-- Art. 4(3)(b): implementing actions under Union funding programmes. -/
  | fundingActions
  /-- Art. 4(3)(c): fostering cooperation among national coordination centres and the Community. -/
  | cooperation
  /-- Art. 4(3)(d): acquiring and operating ICT infrastructure, where necessary. -/
  | ictInfrastructure
  deriving DecidableEq, Repr

/-- Art. 5(2)(a) to (h): the strategic tasks. -/
inductive StrategicTask where
  /-- Art. 5(2)(a): developing and monitoring the Agenda. -/
  | agenda
  /-- Art. 5(2)(b): priorities, support for industry and technical assistance. -/
  | prioritiesAndSupport
  /-- Art. 5(2)(c): synergies with Union bodies, in particular ENISA. -/
  | synergies
  /-- Art. 5(2)(d): coordinating the national coordination centres through the Network. -/
  | coordinatingNetwork
  /-- Art. 5(2)(e): expert advice to Member States at their request. -/
  | adviceToMemberStates
  /-- Art. 5(2)(f): facilitating collaboration among stakeholders. -/
  | collaboration
  /-- Art. 5(2)(g): attending conferences, fairs and forums. -/
  | conferences
  /-- Art. 5(2)(h): facilitating the use of research results. -/
  | researchResults
  deriving DecidableEq, Repr

/-- Art. 5(3)(a) to (g): the implementation tasks. -/
inductive ImplementationTask where
  /-- Art. 5(3)(a): coordinating and administrating the Network and the Community. -/
  | coordinatingCommunity
  /-- Art. 5(3)(b): establishing and implementing the annual work programme. -/
  | annualWorkProgramme
  /-- Art. 5(3)(c): supporting Specific Objective 4 of the Digital Europe Programme. -/
  | advancedDigitalSkills
  /-- Art. 5(3)(d): expert advice to the Commission on Horizon Europe work programmes. -/
  | adviceToCommission
  /-- Art. 5(3)(e): deployment and acquisition of ICT infrastructure. -/
  | ictInfrastructure
  /-- Art. 5(3)(f): raising awareness. -/
  | awareness
  /-- Art. 5(3)(g): civilian and defence synergies. -/
  | civilDefenceSynergies
  deriving DecidableEq, Repr

/-- Art. 5(1): the two kinds of tasks of the Competence Centre. -/
inductive Task where
  /-- Art. 5(1)(a), 5(2): a strategic task. -/
  | strategic (t : StrategicTask)
  /-- Art. 5(1)(b), 5(3): an implementation task. -/
  | implementation (t : ImplementationTask)
  deriving DecidableEq, Repr

/-- Art. 5(2): all strategic tasks. -/
def StrategicTask.all : List StrategicTask :=
  [.agenda, .prioritiesAndSupport, .synergies, .coordinatingNetwork, .adviceToMemberStates,
    .collaboration, .conferences, .researchResults]

/-- Art. 5(3): all implementation tasks. -/
def ImplementationTask.all : List ImplementationTask :=
  [.coordinatingCommunity, .annualWorkProgramme, .advancedDigitalSkills, .adviceToCommission,
    .ictInfrastructure, .awareness, .civilDefenceSynergies]

/-- Art. 5(1) to (3): all tasks, 8 strategic and 7 implementation tasks. -/
def Task.all : List Task :=
  StrategicTask.all.map .strategic ++ ImplementationTask.all.map .implementation

/-- Art. 5(1) to (3): the Competence Centre has 15 tasks. -/
theorem Task.all_length : Task.all.length = 15 := by decide

/-- Art. 5(2)(b)(i): the six areas for which the Competence Centre establishes priorities. -/
inductive Priority where
  /-- Art. 5(2)(b)(i)(1): research and innovation. -/
  | researchAndInnovation
  /-- Art. 5(2)(b)(i)(2): industrial, technological and research capacities. -/
  | capacities
  /-- Art. 5(2)(b)(i)(3): skills and competence, supporting gender balance. -/
  | skills
  /-- Art. 5(2)(b)(i)(4): deployment of products, services and processes. -/
  | deployment
  /-- Art. 5(2)(b)(i)(5): market uptake. -/
  | marketUptake
  /-- Art. 5(2)(b)(i)(6): adoption by public authorities and demand-side industries. -/
  | adoption
  deriving DecidableEq, Repr

/-- Art. 5(5): the cybersecurity parts of Horizon Europe not co-funded by Member States may be
    entrusted to the Competence Centre, subject to a contribution agreement. -/
def mayBeEntrustedWithHorizonParts (coFundedByMemberStates contributionAgreement : Bool) : Bool :=
  !coFundedByMemberStates && contributionAgreement

/-- Art. 7(1)(a) to (j): the tasks of the national coordination centres. -/
inductive NCCTask where
  /-- Art. 7(1)(a): national point of contact for the Community. -/
  | pointOfContact
  /-- Art. 7(1)(b): contributing to the strategic tasks of Art. 5(2). -/
  | strategicContribution
  /-- Art. 7(1)(c): facilitating participation in cross-border projects. -/
  | participation
  /-- Art. 7(1)(d): technical assistance in the application phase. -/
  | technicalAssistance
  /-- Art. 7(1)(e): synergies with national, regional and local activities. -/
  | nationalSynergies
  /-- Art. 7(1)(f): implementing actions funded by grants, including support to third parties. -/
  | grantActions
  /-- Art. 7(1)(g): engaging with national authorities on educational programmes. -/
  | education
  /-- Art. 7(1)(h): disseminating outcomes. -/
  | dissemination
  /-- Art. 7(1)(i): assessing requests to join the Community (Art. 8(4)). -/
  | assessingCommunityRequests
  /-- Art. 7(1)(j): advocating involvement and monitoring engagement. -/
  | advocacy
  deriving DecidableEq, Repr

/-- Art. 7(1): all tasks of a national coordination centre. -/
def NCCTask.all : List NCCTask :=
  [.pointOfContact, .strategicContribution, .participation, .technicalAssistance,
    .nationalSynergies, .grantActions, .education, .dissemination, .assessingCommunityRequests,
    .advocacy]

/-- Art. 7(1): ten tasks. -/
theorem NCCTask.all_length : NCCTask.all.length = 10 := by decide

/-- Art. 9: the tasks of the members of the Community. -/
inductive CommunityMemberTask where
  /-- Art. 9(a): supporting the Competence Centre. -/
  | support
  /-- Art. 9(b): participating in working groups under Art. 13(3)(n). -/
  | workingGroups
  /-- Art. 9(c): supporting the promotion of specific projects. -/
  | promotion
  deriving DecidableEq, Repr

/-- Art. 11(2): the bodies of the Competence Centre. -/
inductive Body where
  /-- Art. 11(2)(a). -/
  | governingBoard
  /-- Art. 11(2)(b). -/
  | executiveDirector
  /-- Art. 11(2)(c). -/
  | strategicAdvisoryGroup
  deriving DecidableEq, Repr

/-! ## Definitions (Art. 2) -/

/-- Art. 2(5): facts about an action, for the definition of a joint action. -/
structure Action where
  /-- Included in the annual work programme. -/
  inAnnualWorkProgramme : Bool
  /-- Financial support from Horizon Europe, the Digital Europe Programme or other Union
      programmes. -/
  unionProgrammeSupport : Bool
  /-- Member States giving financial or in-kind support. -/
  supportingStates : List MemberState
  /-- Member States in which the beneficiaries of the projects are established. -/
  beneficiaryStates : List MemberState
  deriving Repr

/-- Art. 2(5): a joint action (see the Assumptions on beneficiaries). -/
def isJointAction (a : Action) : Bool :=
  a.inAnnualWorkProgramme && a.unionProgrammeSupport && !a.supportingStates.isEmpty &&
    a.beneficiaryStates.any (fun m => a.supportingStates.contains m)

/-- Art. 2(6) and Art. 21(7): an in-kind contribution is the eligible costs of national
    coordination centres and other public entities not financed by a Union contribution or by
    Member States' financial contributions (amounts in cents). -/
def inKindContribution (eligibleCosts unionContribution memberStateFinancial : Nat) : Nat :=
  eligibleCosts - unionContribution - memberStateFinancial

/-- Art. 2(6): an in-kind contribution never exceeds the eligible costs. -/
theorem inKind_le_eligible (e u f : Nat) : inKindContribution e u f ≤ e := by
  unfold inKindContribution; omega

/-! ## National coordination centres and the Network (Arts. 6, 7) -/

/-- Art. 6(5): facts about an entity proposed as national coordination centre. -/
structure NCCCandidate where
  /-- A public sector entity. -/
  publicSectorEntity : Bool
  /-- An entity a majority of which is owned by the Member State. -/
  majorityStateOwned : Bool
  /-- Performs public administrative functions under national law, including by delegation. -/
  publicAdministrativeFunctions : Bool
  /-- Capacity to support the Competence Centre and the Network in their mission. -/
  capacityToSupport : Bool
  /-- Possesses or has access to research and technological expertise in cybersecurity. -/
  researchExpertise : Bool
  /-- Capacity to engage and coordinate with industry, the public sector, academia, citizens and
      the NIS authorities. -/
  capacityToEngage : Bool
  deriving Repr

/-- Art. 6(5): the criteria for a national coordination centre (see the Assumptions). -/
def nccEligible (c : NCCCandidate) : Bool :=
  (c.publicSectorEntity || c.majorityStateOwned) && c.publicAdministrativeFunctions &&
    c.capacityToSupport && c.researchExpertise && c.capacityToEngage

/-- Art. 6(5): a private entity not majority owned by the State is never eligible. -/
theorem private_not_eligible (c : NCCCandidate) (h1 : c.publicSectorEntity = false)
    (h2 : c.majorityStateOwned = false) : nccEligible c = false := by
  simp [nccEligible, h1, h2]

/-- Art. 6(1), (4), (7): the current national coordination centre of a Member State, from the
    notifications to the Governing Board in chronological order; the latest nomination prevails. -/
def ncc (notifications : List (MemberState × String)) (m : MemberState) : Option String :=
  (notifications.reverse.find? (fun p => p.1 == m)).map (·.2)

/-- Art. 6(4): a new nomination replaces the previous national coordination centre. -/
theorem ncc_latest (ns : List (MemberState × String)) (m : MemberState) (e : String) :
    ncc (ns ++ [(m, e)]) m = some e := by
  simp [ncc]

/-- Art. 6(7): the Network, composed of the notified national coordination centres, one per
    Member State. -/
def network (notifications : List (MemberState × String)) : List (MemberState × String) :=
  EuLaw.GDPR.LawfulBasis.MemberState.all.filterMap
    (fun m => (ncc notifications m).map (fun e => (m, e)))

/-- Art. 6(1), (7): the Network never has more than 27 national coordination centres. -/
theorem network_length_le (ns : List (MemberState × String)) : (network ns).length ≤ 27 := by
  have h := List.length_filterMap_le (fun m => (ncc ns m).map (fun e => (m, e)))
    EuLaw.GDPR.LawfulBasis.MemberState.all
  have h27 : EuLaw.GDPR.LawfulBasis.MemberState.all.length = 27 := by decide
  unfold network
  omega

/-- Art. 6(2) and (6): events concerning the capacity of a national coordination centre to manage
    funds, in chronological order. -/
inductive CapacityEvent where
  /-- Art. 6(2): opinion of the Commission to the Member State. -/
  | opinion (positive : Bool)
  /-- Art. 6(6), first subparagraph: decision on a request (or a resubmitted request). -/
  | decision (positive : Bool)
  /-- Art. 6(6), sixth subparagraph: review after a change notified by the Member State. -/
  | review (positive : Bool)
  deriving DecidableEq, Repr

/-- Art. 6(6): effect of one event; a positive opinion is deemed a recognition decision, a
    negative opinion is not a decision and changes nothing. -/
def CapacityEvent.step (s : Bool) : CapacityEvent → Bool
  | .opinion true => true
  | .opinion false => s
  | .decision b => b
  | .review b => b

/-- Art. 6(6): the centre is recognised as having the capacity to manage funds. -/
def recognised (events : List CapacityEvent) : Bool := events.foldl CapacityEvent.step false

/-- Art. 6(6), second subparagraph: a positive opinion is deemed a recognition decision. -/
theorem recognised_after_positive_opinion (es : List CapacityEvent) :
    recognised (es ++ [.opinion true]) = true := by
  simp [recognised, List.foldl_append, CapacityEvent.step]

/-- Art. 6(6): a negative opinion is not a decision withholding recognition. -/
theorem negative_opinion_no_effect (es : List CapacityEvent) :
    recognised (es ++ [.opinion false]) = recognised es := by
  simp [recognised, List.foldl_append, CapacityEvent.step]

/-- Art. 6(6), fifth subparagraph: a rejected centre may resubmit and be recognised. -/
theorem resubmission_possible (es : List CapacityEvent) :
    recognised (es ++ [.decision false, .decision true]) = true := by
  simp [recognised, List.foldl_append, CapacityEvent.step]

/-- Art. 7(3): a national coordination centre may receive a grant for its tasks only on the basis
    of an Art. 6(6) decision recognising its capacity. -/
def grantEligible (events : List CapacityEvent) : Bool := recognised events

/-! ## The Cybersecurity Competence Community (Art. 8) -/

/-- Art. 8(3)(a) to (f): domains of cybersecurity expertise. -/
inductive ExpertiseDomain where
  /-- Art. 8(3)(a). -/
  | academiaResearchInnovation
  /-- Art. 8(3)(b). -/
  | industrialProductDevelopment
  /-- Art. 8(3)(c). -/
  | trainingEducation
  /-- Art. 8(3)(d). -/
  | infoSecIncidentResponse
  /-- Art. 8(3)(e). -/
  | ethics
  /-- Art. 8(3)(f). -/
  | standardisation
  deriving DecidableEq, Repr

/-- Art. 8(3): all six domains. -/
def ExpertiseDomain.all : List ExpertiseDomain :=
  [.academiaResearchInnovation, .industrialProductDevelopment, .trainingEducation,
    .infoSecIncidentResponse, .ethics, .standardisation]

/-- Art. 8(4) and (6): an applicant is an entity or a Union institution, body, office or agency. -/
inductive ApplicantKind where
  /-- Art. 8(4). -/
  | entity
  /-- Art. 8(6). -/
  | unionBody
  deriving DecidableEq, Repr

/-- Art. 8(3): facts about an applicant for membership of the Community. -/
structure Applicant where
  /-- Art. 8(4), (6). -/
  kind : ApplicantKind
  /-- Member State of establishment (`none` if established outside the Member States). -/
  establishedIn : Option MemberState
  /-- Demonstrated ability to contribute to the mission. -/
  ableToContribute : Bool
  /-- Domains of cybersecurity expertise. -/
  domains : List ExpertiseDomain
  deriving Repr

/-- Art. 8(3): the criteria for membership of the Community. -/
def meetsCriteria (a : Applicant) : Bool :=
  a.establishedIn.isSome && a.ableToContribute && !a.domains.isEmpty

/-- Art. 8(4) and (6): who assesses the criteria. -/
inductive Assessor where
  /-- Art. 8(4): the national coordination centre of the Member State of establishment. -/
  | ncc (m : MemberState)
  /-- Art. 8(6): the Competence Centre itself. -/
  | competenceCentre
  deriving DecidableEq, Repr

/-- Art. 8(4) and (6): the assessor of an applicant. -/
def assessor (a : Applicant) : Option Assessor :=
  match a.kind with
  | .unionBody => some .competenceCentre
  | .entity => a.establishedIn.map Assessor.ncc

/-- Art. 8(4) and (6): registration as a member of the Community; entities must request it; the
    assessor must confirm the criteria. -/
def registered (a : Applicant) (requested assessmentConfirms : Bool) : Bool :=
  (a.kind == .unionBody || requested) && (assessor a).isSome && meetsCriteria a &&
    assessmentConfirms

/-- Art. 8(3): no registration without expertise in at least one domain. -/
theorem registered_has_domain (a : Applicant) (r c : Bool) (h : registered a r c = true) :
    a.domains ≠ [] := by
  intro hd
  simp [registered, meetsCriteria, hd] at h

/-- Art. 8(3): only entities established within the Member States are registered. -/
theorem registered_established (a : Applicant) (r c : Bool) (h : registered a r c = true) :
    a.establishedIn.isSome = true := by
  cases he : a.establishedIn <;> simp_all [registered, meetsCriteria]

/-- Art. 8(4) and (6): registrations are not limited in time (no expiry date). -/
def registrationExpiry : Option Date := none

/-- Art. 8(4) and (6): grounds for revoking a registration. -/
inductive RevocationGround where
  /-- The criteria of Art. 8(3) are no longer fulfilled. -/
  | criteriaNoLongerMet
  /-- The member falls under Art. 136 of the Financial Regulation (exclusion). -/
  | financialRegulationExclusion
  /-- Justified security grounds (Art. 8(4) only). -/
  | securityGrounds
  deriving DecidableEq, Repr

/-- Art. 8(4) and (6): facts about a revocation. -/
structure Revocation where
  /-- The ground relied on. -/
  ground : RevocationGround
  /-- The ground is established: the national coordination centre (entities) or the Competence
      Centre (Union bodies) considers it met, or the security grounds are justified. -/
  groundEstablished : Bool
  /-- The decision is reasoned. -/
  reasoned : Bool
  /-- The decision is proportional. -/
  proportional : Bool
  deriving Repr

/-- Art. 8(4) and (6): a revocation is lawful; on security grounds it must also be proportional
    and reasoned; Union bodies cannot be revoked on security grounds. -/
def revocationLawful (k : ApplicantKind) (r : Revocation) : Bool :=
  match k, r.ground with
  | .unionBody, .securityGrounds => false
  | .entity, .securityGrounds => r.groundEstablished && r.reasoned && r.proportional
  | _, _ => r.groundEstablished

/-- Art. 8(6): a Union body's registration is never revoked on security grounds. -/
theorem unionBody_no_security_revocation (r : Revocation) (h : r.ground = .securityGrounds) :
    revocationLawful .unionBody r = false := by
  simp [revocationLawful, h]

/-- Art. 8(4): an unreasoned revocation on security grounds is unlawful. -/
theorem security_revocation_reasoned (r : Revocation) (h : r.ground = .securityGrounds)
    (hr : r.reasoned = false) : revocationLawful .entity r = false := by
  simp [revocationLawful, h, hr]

/-! ## Governing Board: composition and meetings (Arts. 12, 14) -/

/-- Art. 12(1): number of seats: one per Member State and two for the Commission. -/
def boardSeats (nStates : Nat) : Nat := nStates + 2

/-- Art. 12(1): 29 seats with 27 Member States. -/
theorem boardSeats_27 : boardSeats 27 = 29 := rfl

/-- Art. 12(4): term of office of members and alternates, four years, renewable. -/
def boardTermEnd (start : Date) : Date := start.addMonths 48

/-- Art. 14(1): end of the term of the Chairperson or Deputy Chairperson, three years, extended
    once by three years at most; it expires automatically when board membership ends. -/
def chairTermEnd (elected : Date) (extended : Bool) (membershipEnds : Option Date) : Date :=
  let scheduled := elected.addMonths (if extended then 72 else 36)
  match membershipEnds with
  | some e => earlier e scheduled
  | none => scheduled

/-- Art. 14(1): the end of board membership cuts the Chairperson's term short. -/
theorem chairTermEnd_le_membership (elected : Date) (x : Bool) (e : Date) :
    chairTermEnd elected x (some e) ≤ e := earlier_le_left _ _

/-- Art. 14(2): at least three ordinary meetings a year. -/
def ordinaryMeetingsSufficient (meetingsInYear : Nat) : Bool := 3 ≤ meetingsInYear

/-- Art. 14(2): who may request an extraordinary meeting. -/
inductive Requester where
  /-- The Commission. -/
  | commission
  /-- The Chairperson. -/
  | chairperson
  /-- The Executive Director, in the fulfilment of his or her tasks. -/
  | executiveDirector
  /-- A number of members of the Governing Board. -/
  | members (k : Nat)
  deriving DecidableEq, Repr

/-- Art. 14(2): a valid request for an extraordinary meeting; members must be at least one third
    of all seats (see the Assumptions). -/
def extraordinaryRequestValid (nStates : Nat) : Requester → Bool
  | .members k => decide (boardSeats nStates ≤ 3 * k)
  | _ => true

/-! ## Governing Board: voting (Art. 15) -/

/-- Art. 13(3), first subparagraph: the strategic decisions of the Governing Board, points (a)
    to (z). -/
inductive Point where
  | a | b | c | d | e | f | g | h | i | j | k | l | m
  | n | o | p | q | r | s | t | u | v | w | x | y | z
  deriving DecidableEq, Repr

/-- Art. 13(3): all 26 points. -/
def Point.all : List Point :=
  [.a, .b, .c, .d, .e, .f, .g, .h, .i, .j, .k, .l, .m,
    .n, .o, .p, .q, .r, .s, .t, .u, .v, .w, .x, .y, .z]

/-- Art. 13(3): 26 points. -/
theorem Point.all_length : Point.all.length = 26 := rfl

/-- Art. 15(4): the points for which the Commission has 26 % of the total votes. -/
def Point.commission26 : Point → Bool
  | .b | .c | .d | .e | .f | .k | .l | .p | .q | .t | .u | .w | .x | .y => true
  | _ => false

/-- Art. 15(4): fourteen points. -/
theorem commission26_count : (Point.all.filter Point.commission26).length = 14 := by decide

/-- Art. 13(4): ENISA's strategic advice is taken into account for points (a), (b) and (c). -/
def Point.enisaInput : Point → Bool
  | .a | .b | .c => true
  | _ => false

/-- Art. 15: a matter decided by the Governing Board. -/
inductive Matter where
  /-- A decision under a point of Art. 13(3). -/
  | point (pt : Point)
  /-- Any other decision (for example Arts. 6(3), 14(1), 16(8), 21(10)). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 15(3) and Art. 21(10): decisions on joint actions, points (f) and (g) of Art. 13(3). -/
def Matter.jointAction : Matter → Bool
  | .point .f | .point .g => true
  | _ => false

/-- Art. 15(3) to (5): the weighting of votes. -/
inductive Rule where
  /-- Art. 15(5): each Member State and the Union have one vote. -/
  | oneVoteEach
  /-- Art. 15(4): the Commission has 26 % of the total votes. -/
  | commission26
  /-- Art. 15(3)(b): votes proportional to contributions to the joint action. -/
  | contributionWeighted
  deriving DecidableEq, Repr

/-- Art. 15(3) to (5): the weighting that applies to a matter. Point (f) falls under
    Art. 15(3)(a) and (4); point (g) under Art. 15(3)(b). -/
def Matter.rule : Matter → Rule
  | .point .g => .contributionWeighted
  | .point pt => if pt.commission26 then .commission26 else .oneVoteEach
  | .other => .oneVoteEach

/-- Art. 15: the position of a Member State's representative (or its proxy) in a vote. -/
structure StateVote where
  /-- The Member State. -/
  state : MemberState
  /-- Votes in favour. -/
  inFavour : Bool
  /-- Art. 15(3)(b): contribution to the joint action, in cents. -/
  contribution : Nat := 0
  /-- Art. 21(10): voting right on joint actions suspended for default. -/
  suspended : Bool := false
  deriving Repr

/-- Art. 15: a vote of the Governing Board. -/
structure Ballot where
  /-- One entry per Member State on the Governing Board. -/
  states : List StateVote
  /-- Art. 15(2), (5): the vote of the Union, cast jointly by the two Commission representatives. -/
  unionInFavour : Bool
  /-- Art. 15(3)(b): the Union's contribution to the joint action, in cents. -/
  unionContribution : Nat := 0
  deriving Repr

/-- Art. 21(10): the Member States entitled to vote on the matter. -/
def voters (m : Matter) (b : Ballot) : List StateVote :=
  b.states.filter (fun v => !(m.jointAction && v.suspended))

/-- Helper for Art. 15: number of Member States entitled to vote. -/
def nStates (m : Matter) (b : Ballot) : Nat := (voters m b).length

/-- Helper for Art. 15: number of Member States voting in favour. -/
def nStatesYes (m : Matter) (b : Ballot) : Nat := ((voters m b).filter (·.inFavour)).length

/-- Helper for Art. 15(3)(b): contributions of the Member States entitled to vote. -/
def contribTotal (m : Matter) (b : Ballot) : Nat := ((voters m b).map (·.contribution)).sum

/-- Helper for Art. 15(3)(b): contributions of the Member States voting in favour. -/
def contribYes (m : Matter) (b : Ballot) : Nat :=
  (((voters m b).filter (·.inFavour)).map (·.contribution)).sum

/-- Helper for Art. 15: no more Member States in favour than entitled to vote. -/
theorem nStatesYes_le (m : Matter) (b : Ballot) : nStatesYes m b ≤ nStates m b := by
  unfold nStatesYes nStates
  exact List.length_filter_le _ _

/-- Helper for Art. 15(3)(b): the contributions in favour do not exceed the total. -/
theorem sum_filter_le (l : List StateVote) (q : StateVote → Bool) :
    ((l.filter q).map (·.contribution)).sum ≤ (l.map (·.contribution)).sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    cases hq : q a <;> simp [hq] <;> omega

/-- Helper for Art. 15(3)(b). -/
theorem contribYes_le (m : Matter) (b : Ballot) : contribYes m b ≤ contribTotal m b :=
  sum_filter_le _ _

/-- Art. 15(2), (4), (5), (3)(b): weight of the Union's vote. -/
def unionWeight (m : Matter) (b : Ballot) : Nat :=
  match m.rule with
  | .oneVoteEach => 1
  | .commission26 => 26 * nStates m b
  | .contributionWeighted => b.unionContribution

/-- Art. 15(4), (5), (3)(b): total weight of the Member States' votes. -/
def statesWeight (m : Matter) (b : Ballot) : Nat :=
  match m.rule with
  | .oneVoteEach => nStates m b
  | .commission26 => 74 * nStates m b
  | .contributionWeighted => contribTotal m b

/-- Art. 15(4), (5), (3)(b): weight of the Member States' votes in favour. -/
def statesWeightYes (m : Matter) (b : Ballot) : Nat :=
  match m.rule with
  | .oneVoteEach => nStatesYes m b
  | .commission26 => 74 * nStatesYes m b
  | .contributionWeighted => contribYes m b

/-- Art. 15(2): the votes of all members. -/
def totalVotes (m : Matter) (b : Ballot) : Nat := unionWeight m b + statesWeight m b

/-- Art. 15(2): the votes in favour. -/
def votesInFavour (m : Matter) (b : Ballot) : Nat :=
  (if b.unionInFavour then unionWeight m b else 0) + statesWeightYes m b

/-- Art. 15(2): a decision is adopted by at least 75 % of the votes of all members. -/
def Adopted (m : Matter) (b : Ballot) : Prop :=
  0 < totalVotes m b ∧ 75 * totalVotes m b ≤ 100 * votesInFavour m b

/-- Art. 15(2): adoption is decidable. -/
instance (m : Matter) (b : Ballot) : Decidable (Adopted m b) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Art. 15(1): the Governing Board decides by consensus or, failing that, by a vote. -/
def decided (consensus : Bool) (m : Matter) (b : Ballot) : Bool :=
  consensus || decide (Adopted m b)

/-- Art. 15(4): the Commission holds exactly 26 % of the total votes. -/
theorem commission26_share (m : Matter) (b : Ballot) (hr : m.rule = .commission26) :
    100 * unionWeight m b = 26 * totalVotes m b := by
  simp only [totalVotes, unionWeight, statesWeight, hr]
  omega

/-- Art. 15(4): since 26 % exceeds 25 %, no decision is adopted against the Commission. -/
theorem commission26_union_veto (m : Matter) (b : Ballot) (hr : m.rule = .commission26)
    (hu : b.unionInFavour = false) : ¬ Adopted m b := by
  intro ⟨h0, h⟩
  have hle := nStatesYes_le m b
  simp only [totalVotes, votesInFavour, unionWeight, statesWeight, statesWeightYes, hr, hu]
    at h0 h
  simp at h
  omega

/-- Art. 15(4): with 27 Member States, the Commission and 18 Member States suffice. -/
theorem commission26_eighteen (m : Matter) (b : Ballot) (hr : m.rule = .commission26)
    (h27 : nStates m b = 27) (hu : b.unionInFavour = true) (hy : 18 ≤ nStatesYes m b) :
    Adopted m b := by
  simp only [Adopted, totalVotes, votesInFavour, unionWeight, statesWeight, statesWeightYes,
    hr, hu, h27, ↓reduceIte]
  omega

/-- Art. 15(4): with 27 Member States, the Commission and 17 Member States do not suffice. -/
theorem commission26_seventeen (m : Matter) (b : Ballot) (hr : m.rule = .commission26)
    (h27 : nStates m b = 27) (hy : nStatesYes m b ≤ 17) : ¬ Adopted m b := by
  intro ⟨_, h⟩
  simp only [totalVotes, votesInFavour, unionWeight, statesWeight, statesWeightYes, hr, h27] at h
  split at h <;> omega

/-- Art. 15(5): with 27 Member States, 21 Member States carry a decision even against the Union
    (no Union veto). -/
theorem oneVote_no_union_veto (m : Matter) (b : Ballot) (hr : m.rule = .oneVoteEach)
    (h27 : nStates m b = 27) (hy : 21 ≤ nStatesYes m b) : Adopted m b := by
  simp only [Adopted, totalVotes, votesInFavour, unionWeight, statesWeight, statesWeightYes,
    hr, h27]
  split <;> omega

/-- Art. 15(5): with 27 Member States, eight Member States voting against block a decision
    (at most 19 in favour, plus the Union, is 20 of 28 votes). -/
theorem oneVote_blocking_minority (m : Matter) (b : Ballot) (hr : m.rule = .oneVoteEach)
    (h27 : nStates m b = 27) (hy : nStatesYes m b ≤ 19) : ¬ Adopted m b := by
  intro ⟨_, h⟩
  simp only [totalVotes, votesInFavour, unionWeight, statesWeight, statesWeightYes, hr, h27] at h
  split at h <;> omega

/-- Art. 15(3)(b) with Art. 21(3)(b): where the Union matches the Member States' contributions to
    a joint action, it holds exactly half of the votes. -/
theorem matched_union_half (m : Matter) (b : Ballot) (hr : m.rule = .contributionWeighted)
    (hm : b.unionContribution = contribTotal m b) : 2 * unionWeight m b = totalVotes m b := by
  simp only [totalVotes, unionWeight, statesWeight, hr, hm]
  omega

/-- Art. 15(3)(b) with Art. 21(3)(b): with matched contributions, nothing is adopted against the
    Union. -/
theorem matched_union_veto (m : Matter) (b : Ballot) (hr : m.rule = .contributionWeighted)
    (hm : b.unionContribution = contribTotal m b) (hu : b.unionInFavour = false) :
    ¬ Adopted m b := by
  intro ⟨h0, h⟩
  have hle := contribYes_le m b
  simp only [totalVotes, votesInFavour, unionWeight, statesWeight, statesWeightYes, hr, hm, hu]
    at h0 h
  simp at h
  omega

/-- Art. 15(3)(b) with Art. 21(3)(b): with matched contributions, the Union cannot decide alone. -/
theorem matched_union_not_alone (m : Matter) (b : Ballot) (hr : m.rule = .contributionWeighted)
    (hm : b.unionContribution = contribTotal m b) (hy : contribYes m b = 0) : ¬ Adopted m b := by
  intro ⟨h0, h⟩
  simp only [totalVotes, votesInFavour, unionWeight, statesWeight, statesWeightYes, hr, hm, hy]
    at h0 h
  split at h <;> omega

/-- Art. 15(2): an additional vote in favour by the Union never prevents adoption
    (monotonicity). -/
theorem adopted_union_mono (m : Matter) (b : Ballot) (h : Adopted m b) :
    Adopted m { b with unionInFavour := true } := by
  obtain ⟨h0, h1⟩ := h
  have ht : totalVotes m { b with unionInFavour := true } = totalVotes m b := rfl
  have hw : unionWeight m { b with unionInFavour := true } = unionWeight m b := rfl
  have hs : statesWeightYes m { b with unionInFavour := true } = statesWeightYes m b := rfl
  have hv : votesInFavour m b ≤ votesInFavour m { b with unionInFavour := true } := by
    unfold votesInFavour
    rw [hw, hs]
    cases hu : b.unionInFavour <;> simp
  refine ⟨ht ▸ h0, ?_⟩
  rw [ht]
  omega

/-- Art. 15(2): a member of the Governing Board for voting purposes; the two Commission
    representatives are a single member. -/
inductive Member where
  /-- The Union, represented by the Commission. -/
  | commission
  /-- A Member State's representative. -/
  | state (m : MemberState)
  deriving DecidableEq, Repr

/-- Art. 15(2): to whom an absent member delegates the vote. -/
inductive Holder where
  /-- The absent member's alternate. -/
  | alternate
  /-- Another member. -/
  | member (x : Member)
  deriving DecidableEq, Repr

/-- Art. 15(2): a delegation of a vote by an absent member. -/
structure Delegation where
  /-- The absent member. -/
  absent : Member
  /-- The alternate of the absent member is available. -/
  alternateAvailable : Bool
  /-- The holder of the delegated vote. -/
  holder : Holder
  deriving Repr

/-- Art. 15(2): number of other members represented by a member. -/
def representedBy (ds : List Delegation) (x : Member) : Nat :=
  (ds.filter (fun d => d.holder == .member x)).length

/-- Art. 15(2): delegations are valid: to the alternate, or to another member only in the
    alternate's absence; no member represents more than one other member. -/
def delegationsValid (ds : List Delegation) : Bool :=
  ds.all (fun d =>
    match d.holder with
    | .alternate => d.alternateAvailable
    | .member x => !d.alternateAvailable && x != d.absent && decide (representedBy ds x ≤ 1))

/-! ## Executive Director and Strategic Advisory Group (Arts. 16, 18, 19) -/

/-- Art. 16(5): term of office of the Executive Director, in months. -/
def edTermMonths : Nat := 48

/-- Art. 16(6): the term may be extended once, for no more than four years. -/
def edExtensionAllowed (alreadyExtended : Bool) (months : Nat) : Bool :=
  !alreadyExtended && decide (months ≤ 48)

/-- Art. 16(5), (6): longest possible tenure of an Executive Director, in months. -/
def edMaxTenureMonths : Nat := edTermMonths + 48

/-- Art. 16(7): an Executive Director whose term has been extended may not take part in another
    selection procedure for the same post. -/
def edMayReapply (extended : Bool) : Bool := !extended

/-- Art. 16(8): removal requires a proposal from the Commission or from at least 50 % of the
    Member States. -/
def removalProposalValid (byCommission : Bool) (statesProposing nStates : Nat) : Bool :=
  byCommission || decide (nStates ≤ 2 * statesProposing)

/-- Art. 16(8): with 27 Member States, 14 can propose removal and 13 cannot. -/
theorem removal_fourteen :
    removalProposalValid false 14 27 = true ∧ removalProposalValid false 13 27 = false := by
  decide

/-- Art. 18(1): facts about a candidate for the Strategic Advisory Group. -/
structure SAGCandidate where
  /-- Represents a member of the Community. -/
  representsCommunityMember : Bool
  /-- Represents a Union institution, body, office or agency. -/
  unionBody : Bool
  /-- The member represented is controlled by a third country or a third-country entity. -/
  thirdCountryControlled : Bool
  /-- Art. 18(2): expertise in cybersecurity research, industrial development or services. -/
  hasExpertise : Bool
  deriving Repr

/-- Art. 18(1), (2): eligibility for the Strategic Advisory Group. -/
def sagEligible (c : SAGCandidate) : Bool :=
  c.representsCommunityMember && !c.unionBody && !c.thirdCountryControlled && c.hasExpertise

/-- Art. 18(1): at most 20 members. -/
def sagSizeValid (members : Nat) : Bool := decide (members ≤ 20)

/-- Art. 18(4): two-year terms. -/
def sagTermMonths : Nat := 24

/-- Art. 18(4): a term is renewable once, so a member may be appointed only while fewer than two
    terms have been served. -/
def sagAppointmentAllowed (termsServed : Nat) : Bool := decide (termsServed < 2)

/-- Art. 19(1): at least three meetings a year. -/
def sagMeetingsSufficient (meetingsInYear : Nat) : Bool := decide (3 ≤ meetingsInYear)

/-- Art. 19(3), (5): a simple majority of the members of the Strategic Advisory Group. -/
def sagSimpleMajority (inFavour members : Nat) : Bool := decide (members < 2 * inFavour)

/-! ## Financial provisions (Arts. 21 to 25) -/

/-- Art. 21(3)(a): maximum contribution from the Digital Europe Programme, EUR 1 649 566 000, in
    cents. -/
def depMaxCents : Nat := 164956600000

/-- Art. 21(3)(a): of which up to EUR 32 000 000 for administrative costs, in cents. -/
def depAdminMaxCents : Nat := 3200000000

/-- Art. 21(3): the Union's contribution, in cents. -/
structure UnionContribution where
  /-- Art. 21(3)(a): Digital Europe Programme, operational costs. -/
  depOperational : Nat
  /-- Art. 21(3)(a): Digital Europe Programme, administrative costs. -/
  depAdministrative : Nat
  /-- Art. 21(3)(b): Horizon Europe. -/
  horizon : Nat
  /-- Art. 21(3)(c): other Union programmes. -/
  other : Nat
  deriving Repr

/-- Art. 21(3)(a): the Digital Europe Programme ceilings are respected. -/
def depWithinCeiling (c : UnionContribution) : Bool :=
  decide (c.depAdministrative ≤ depAdminMaxCents) &&
    decide (c.depOperational + c.depAdministrative ≤ depMaxCents)

/-- Art. 21(3)(b): the Horizon Europe amount equals the Member States' contributions but does
    not exceed the amount set in the strategic planning process. -/
def horizonContribution (memberStates planningCap : Nat) : Nat := min memberStates planningCap

/-- Art. 21(3)(b): the Horizon Europe amount never exceeds the Member States' contributions. -/
theorem horizon_le_memberStates (ms cap : Nat) : horizonContribution ms cap ≤ ms :=
  Nat.min_le_left _ _

/-- Art. 21(3)(b): the Horizon Europe amount never exceeds the planning cap. -/
theorem horizon_le_cap (ms cap : Nat) : horizonContribution ms cap ≤ cap :=
  Nat.min_le_right _ _

/-- Art. 21(3)(b): below the cap, the Union matches the Member States exactly. -/
theorem horizon_matches (ms cap : Nat) (h : ms ≤ cap) : horizonContribution ms cap = ms :=
  Nat.min_eq_left h

/-- Art. 21(7): forms of Member State contributions. -/
inductive ContributionForm where
  /-- A financial contribution. -/
  | financial
  /-- An in-kind contribution (Art. 2(6)). -/
  | inKind
  deriving DecidableEq, Repr

/-- Art. 21(7): kinds of costs of joint actions. -/
inductive CostType where
  /-- Administrative costs. -/
  | administrative
  /-- Operational costs. -/
  | operational
  deriving DecidableEq, Repr

/-- Art. 21(7): administrative costs are met by financial contributions only; operational costs
    by financial or in-kind contributions. -/
def mayCover : ContributionForm → CostType → Bool
  | .inKind, .administrative => false
  | _, _ => true

/-- Art. 21(7), first subparagraph, second sentence, and Art. 22(1): a contributing Member
    State's share of the administrative costs, in proportion to its contribution to the joint
    action (cents, rounded down). -/
def adminShare (adminCosts contribution totalContributions : Nat) : Nat :=
  if totalContributions = 0 then 0 else adminCosts * contribution / totalContributions

/-- Art. 21(7): no Member State's share exceeds the administrative costs. -/
theorem adminShare_le (a c t : Nat) (h : c ≤ t) : adminShare a c t ≤ a := by
  unfold adminShare
  split
  · exact Nat.zero_le _
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm t a]
    exact Nat.mul_le_mul_left a h

/-- Art. 21(10): a Member State's default on its contributions to joint actions. -/
structure ContributionDefault where
  /-- Day of the default. -/
  defaultOn : Date
  /-- Day on which the default is remedied, if any. -/
  remediedOn : Option Date
  deriving Repr

/-- Art. 21(10), third sentence: the right to vote on joint actions is suspended until the default
    is remedied. -/
def votingSuspendedOn (d : ContributionDefault) (day : Date) : Bool :=
  decide (d.defaultOn ≤ day) &&
    match d.remediedOn with
    | some r => decide (day < r)
    | none => true

/-- Art. 21(11): the Union contribution to a joint action reduced in proportion to the Member
    States' failure to contribute (cents, rounded down). -/
def proportionateUnionContribution (planned promised paid : Nat) : Nat :=
  if promised = 0 then planned else planned * min paid promised / promised

/-- Art. 21(11): the reduction never increases the Union contribution. -/
theorem proportionate_le_planned (planned promised paid : Nat) :
    proportionateUnionContribution planned promised paid ≤ planned := by
  unfold proportionateUnionContribution
  split
  · exact Nat.le_refl _
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm promised planned]
    exact Nat.mul_le_mul_left planned (Nat.min_le_right paid promised)

/-- Art. 21(12): the contributing Member States report by 31 January of each year on the
    contributions of the previous financial year. -/
def contributionReportDue (year : Nat) : Date := ⟨year, 1, 31⟩

/-- Art. 24: the financial year runs from 1 January to 31 December, so it is the calendar year. -/
def financialYear (d : Date) : Nat := d.year

/-- Art. 25(3): the statement of estimates is sent to the Commission by 31 January of each year. -/
def statementOfEstimatesDue (year : Nat) : Date := ⟨year, 1, 31⟩

/-- Art. 22(3): the resources of the Competence Centre entered into its budget, in cents. -/
structure Resources where
  /-- Art. 22(3)(a): Union financial contributions. -/
  union : Nat
  /-- Art. 22(3)(b): Member States' financial contributions to administrative costs. -/
  statesAdministrative : Nat
  /-- Art. 22(3)(c): Member States' financial contributions to operational costs. -/
  statesOperational : Nat
  /-- Art. 22(3)(d), (4): revenue, including interest on Member State contributions. -/
  revenue : Nat
  /-- Art. 22(3)(e): any other contributions, resources or revenues. -/
  other : Nat
  deriving Repr

/-- Art. 22(3): total resources. -/
def Resources.total (r : Resources) : Nat :=
  r.union + r.statesAdministrative + r.statesOperational + r.revenue + r.other

/-- Art. 23: financial commitments shall not exceed the available resources. -/
def commitmentPermitted (existing new : Nat) (r : Resources) : Bool :=
  decide (existing + new ≤ r.total)

/-! ## Winding-up (Art. 47) -/

/-- Art. 47(4): the surplus after covering liabilities and winding-up expenditure, in cents. -/
def windingUpSurplus (assets liabilities windingUpCosts : Nat) : Nat :=
  assets - liabilities - windingUpCosts

/-- Art. 47(4): the share of a contributor (the Union or a contributing Member State) in the
    surplus, in proportion to its financial contribution (cents, rounded down). -/
def surplusShare (surplus contribution totalContributions : Nat) : Nat :=
  if totalContributions = 0 then 0 else surplus * contribution / totalContributions

/-- Art. 47(4): no share exceeds the surplus. -/
theorem surplusShare_le (s c t : Nat) (h : c ≤ t) : surplusShare s c t ≤ s := by
  unfold surplusShare
  split
  · exact Nat.zero_le _
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm t s]
    exact Nat.mul_le_mul_left s h

end EuLaw.Digital.CybersecurityCentre
