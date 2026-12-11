import EuLawLean.Time.Calendar
import EuLawLean.Institutions.Voting
import EuLawLean.Institutions.OfficialJournal

/-!
# European Union Agency for Fundamental Rights: Council Regulation (EC) No 168/2007

Council Regulation (EC) No 168/2007 of 15 February 2007 establishing a European Union Agency for
Fundamental Rights (OJ L 53, 22.2.2007, p. 1), ELI <http://data.europa.eu/eli/reg/2007/168/oj>.
Version used: consolidated text `02007R0168-20220427`, retrieved from CELLAR, which includes the
only amending act recorded by CELLAR, Council Regulation (EU) 2022/555 of 5 April 2022
(OJ L 108, 7.4.2022, p. 1). The original 2007 text (CELEX 32007R0168) and the text of
Regulation 2022/555 (CELEX 32022R0555) were also read on CELLAR in this run, to model the
change of regime (Art. 5 original, Art. 5a new) and the old voting rule of Art. 12(8).
Arts. 29 and 31 were deleted by Regulation 2022/555 (its Art. 1, points 22 and 24).
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Arts. 1 and 2: the Agency is established; its objective is to provide Union institutions, bodies,
  offices and agencies and the Member States when implementing Union law with assistance and
  expertise relating to fundamental rights.
* Art. 3(1) and (3): tasks within the competences of the Union; fundamental rights issues in the
  Union and in the Member States when implementing Union law, except acts or activities in
  relation with or in the framework of the common foreign and security policy.
* Art. 4(1): tasks (a) to (h); 4(1)(c) research and 4(1)(d) conclusions and opinions may be
  carried out at the request of the European Parliament, the Council or the Commission.
* Art. 4(2): the conclusions, opinions and reports may concern Commission proposals (Art. 293
  TFEU) or positions of the institutions in legislative procedures only where the respective
  institution has made a request under 4(1)(d); they shall not deal with the legality of acts
  (Art. 263 TFEU) or with whether a Member State has failed to fulfil an obligation (Art. 258
  TFEU).
* Art. 4(3): the Scientific Committee is consulted before adoption of the annual report of
  4(1)(e). Art. 4(4): reports (e) and (g) by 15 June each year.
* Art. 5: tasks on the basis of the annual and multiannual work programmes, without prejudice to
  responses to requests under 4(1)(c) and (d) outside them, resources permitting.
* Art. 5a (inserted by Regulation 2022/555): draft programming document each year, sent, as
  endorsed by the Management Board, to the Parliament, the Council and the Commission, and to the
  national liaison officers and the Scientific Committee, no later than 31 January; then adopted
  by the Management Board. Before Regulation 2022/555, original Art. 5(1) to (3): the Council, on
  a proposal from the Commission and after consulting the Parliament, adopted a Multiannual
  Framework covering five years and determining the thematic areas.
* Art. 8(3): the Management Board re-examines and adopts the cooperation arrangements by a
  two-thirds majority of all members where the Commission disagrees.
* Art. 9: the agreement with the Council of Europe includes the appointment of an independent
  person to the Management Board and the Executive Board.
* Art. 11: four bodies.
* Art. 12(1): one independent person per Member State, one appointed by the Council of Europe,
  two representatives of the Commission. Art. 12(3): five-year terms; a former member may be
  reappointed for one more non-consecutive term (the 2007 text said "It shall not be
  renewable"). Art. 12(4): replacement for the remaining term, extendable to a full five-year
  term when less than two years remain; independence proposals by one third of the members or
  the Commission. Art. 12(5): Chairperson, Vice-Chairperson and two Executive Board members
  elected from the Member State members for two and a half years, renewable once; Chairperson and
  Vice-Chairperson by two thirds, the other two by a majority, of the members under 12(1)(a)
  and (c). Art. 12(6) points (a) to (o). Art. 12(7): no delegation to the Executive Board of
  points (a), (b), (c), (d), (e), (g), (h), (k), (l). Art. 12(7a) and (7b): appointing authority
  powers delegated to the Director, suspendable in exceptional circumstances.
  Art. 12(8): majority of all members as a rule; two thirds of all members for points (a) to
  (e), (g), (k), (l); unanimity for Art. 25(2); casting vote of the Chairperson; the Council of
  Europe person votes only on points (a), (b), (k). (The 2007 text: simple majority of the votes
  cast as a rule.) Art. 12(9): two ordinary meetings a year, extraordinary meetings on the
  Chairperson's initiative or at the request of the Commission or of one third of the members.
  Art. 12(10): observers.
* Art. 13: Executive Board of five (Chairperson, Vice-Chairperson, two elected members, one
  Commission representative); the Council of Europe person may participate and vote on items
  related to points (a), (b), (k); majority of members present; provisional decisions in urgency;
  the Director takes part without voting rights.
* Art. 14: Scientific Committee of 11, five-year term not renewable, incompatible with Management
  Board membership, two-thirds majority, four meetings a year, extraordinary meetings at the
  request of at least four members, Chairperson elected for one year.
* Art. 15: Director appointed after the concertation procedure; term five years; evaluation by
  the Commission in the 12 months before the end; extension once for no more than five years on a
  Commission proposal; holdover until the successor is appointed if not extended; dismissal on a
  proposal of two thirds of the members or of the Commission for misconduct, unsatisfactory
  performance or recurring or serious irregularities.
* Art. 20(5): estimate sent to the Commission by 31 March; Art. 20(10): opinion within six weeks.
* Art. 21(2), (3), (6), (8) and (10): 1 March, 31 March, 1 July, 30 September and before 30 April
  of year N + 2. (Art. 21 cites the Financial Regulation 1605/2002 and Regulation 2343/2002; its
  dates are modelled as written, without checking the current status of the acts it names.)
* Art. 23(4) and (5): legal successor of the European Monitoring Centre on Racism and Xenophobia;
  seat in Vienna. Art. 25(2): internal language arrangements (unanimity under Art. 12(8)).
* Art. 28: candidate countries and countries with a Stabilisation and Association Agreement as
  observers; issues in such a country on a decision of the Association Council.
* Art. 30(3) and (4): evaluation by 28 April 2027 and every five years thereafter; every second
  evaluation also assesses the results achieved.
* Arts. 32 to 34: operational by 1 March 2007; Regulation 1035/97 repealed from 1 March 2007; entry
  into force on the day following publication (22.2.2007), application from 1 March 2007.
  Regulation 2022/555, Art. 2: entry into force on the twentieth day following publication
  (7.4.2022), i.e. 27 April 2022, the date of the consolidated version.

## Assumptions

* "The respective institution" (Art. 4(2)) is the institution whose proposal (the Commission) or
  position is concerned; that institution must have made a request under Art. 4(1)(d), so only a
  task under point (d) may concern such a file. Recital 13 of the 2007 text supports this: "the
  institutions should be able to request opinions on their legislative proposals or positions".
* Art. 5: a task is either in the work programmes or a request under 4(1)(c) or (d) with
  resources permitting; "resources permit" is a Boolean input.
* "All members" (Art. 12(8)) is ambiguous for decisions on which the Council of Europe person may
  not vote. Both readings are modelled (`Reading`): the whole Board, or only the members entitled
  to vote on the decision. With 27 Member States the readings agree for two-thirds decisions and
  differ for majority decisions only when exactly 15 members are in favour and the Chairperson is
  not (`readings_differ`).
* The casting vote is read as deciding when exactly half of the base is in favour and the
  Chairperson is in favour. A tie among the votes cast (as many for as against) can never reach a
  majority of all members (`tie_cast_never_majority`), so on the other reading the casting vote
  is idle. The casting vote is not applied to two-thirds, unanimity or election votes.
* Unanimity (Art. 25(2)) requires every member entitled to vote to be in favour: an abstention
  or absence blocks. The base is always the entitled members, since on the whole-Board reading
  unanimity would be unreachable for a decision on which the Council of Europe person cannot vote.
* Art. 12(7) is read as covering only the responsibilities of Art. 12(6); decisions under
  Arts. 8(3) and 25(2) and other decisions are treated as not delegable.
* Art. 12(3): any earlier term, including a replacement term, counts as a term.
* Art. 14(6): the two-thirds majority is two thirds of the 11 members.
* Art. 15(3): the holdover applies only when the term is not extended.
* Art. 21(8): the reply to the Court of Auditors is due on 30 September of year N + 1.
* Art. 30(4): the evaluation due by 28 April 2027 is counted as the first; the second, fourth, and
  so on include the assessment of results.
* Art. 5a(4): adoption follows the transmission of the draft to the institutions, the national
  liaison officers and the Scientific Committee.

Case law: CELLAR links only C-601/19 P (BP v FRA) to this act; it concerns staff matters under the
pre-2022 wording of Arts. 12(6)(i), 15(4)(c) and 24 and no modelled rule rests on it, so it is
not cited further.
-/

namespace EuLaw.Institutions.FundamentalRightsAgency

open EuLaw.Time
open EuLaw.Institutions

/-! ## Arts. 32 to 34 and Regulation 2022/555: dates -/

/-- Art. 34: publication of Regulation 168/2007 in the Official Journal (OJ L 53, 22.2.2007). -/
def published : Date := ⟨2007, 2, 22⟩

/-- Art. 34, first paragraph: entry into force on the day following publication. -/
def inForce : Date := OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 34, second paragraph, and Art. 32: application from, and operation by, 1 March 2007;
Art. 33(1): repeal of Regulation 1035/97 with effect from the same date. -/
def applicationDate : Date := ⟨2007, 3, 1⟩

/-- Art. 34: the Regulation entered into force on 23 February 2007. -/
theorem inForce_eq : inForce = ⟨2007, 2, 23⟩ := by decide

/-- Arts. 32 to 34: entry into force precedes application and the repeal of Regulation 1035/97. -/
theorem inForce_lt_application : inForce < applicationDate := by decide

/-- Regulation 2022/555 (amending Arts. 2 to 30): publication, OJ L 108, 7.4.2022. -/
def published2022 : Date := ⟨2022, 4, 7⟩

/-- Regulation 2022/555, Art. 2: entry into force on the twentieth day following publication. -/
def inForce2022 : Date := OfficialJournal.entryIntoForce published2022 (some .twentiethDay)

/-- Regulation 2022/555 entered into force on 27 April 2022, the date of the consolidated
version `02007R0168-20220427` (Art. 5a applies from then). -/
theorem inForce2022_eq : inForce2022 = ⟨2022, 4, 27⟩ := by decide

/-! ## Art. 11 and Art. 23: bodies, seat, succession -/

/-- Art. 11: the bodies of the Agency. -/
inductive Body where
  /-- Art. 11(a), Art. 12: Management Board. -/
  | managementBoard
  /-- Art. 11(b), Art. 13: Executive Board. -/
  | executiveBoard
  /-- Art. 11(c), Art. 14: Scientific Committee. -/
  | scientificCommittee
  /-- Art. 11(d), Art. 15: Director. -/
  | director
  deriving DecidableEq, Repr

/-- Art. 23(5): the seat of the Agency. -/
def seat : String := "Vienna"

/-- Art. 23(4): the body the Agency legally succeeds. -/
def legalPredecessor : String := "European Monitoring Centre on Racism and Xenophobia"

/-! ## Arts. 2 to 5 and 28: the task check -/

/-- Art. 4(1): the tasks of the Agency. -/
inductive Task where
  /-- Art. 4(1)(a): collect, record, analyse and disseminate information and data. -/
  | collectData
  /-- Art. 4(1)(b): develop methods and standards for comparable data. -/
  | methods
  /-- Art. 4(1)(c): scientific research and surveys, preparatory and feasibility studies. -/
  | research
  /-- Art. 4(1)(d): conclusions and opinions on specific thematic topics. -/
  | conclusionsOpinions
  /-- Art. 4(1)(e): annual report on fundamental-rights issues. -/
  | annualRightsReport
  /-- Art. 4(1)(f): thematic reports. -/
  | thematicReport
  /-- Art. 4(1)(g): annual report on the Agency's activities. -/
  | activityReport
  /-- Art. 4(1)(h): communication strategy and dialogue with civil society. -/
  | communication
  deriving DecidableEq, Repr

/-- Art. 4(1)(c) and (d), Art. 4(2), Art. 5: the institutions that may request work. -/
inductive Institution where
  /-- The European Parliament. -/
  | parliament
  /-- The Council. -/
  | council
  /-- The Commission. -/
  | commission
  deriving DecidableEq, Repr

/-- Arts. 2, 3(3) and 28(2): whose acts or activities the issue concerns. -/
inductive Subject where
  /-- Art. 3(3): the Union (its institutions, bodies, offices and agencies). -/
  | union
  /-- Art. 3(3): a Member State when implementing Union law. -/
  | memberStateImplementing
  /-- A Member State acting outside the scope of Union law. -/
  | memberStateOther
  /-- Art. 28(2) and (3): a participating candidate or Stabilisation and Association country;
  `decision` records the Association Council decision allowing the Agency to deal with issues
  in that country. -/
  | associatedCountry (decision : Bool)
  /-- Any other third country. -/
  | otherThirdCountry
  deriving DecidableEq, Repr

/-- Arts. 2, 3(3) and 28(2): whether the issue falls within the Agency's field. -/
def subjectInScope : Subject → Bool
  | .union => true
  | .memberStateImplementing => true
  | .memberStateOther => false
  | .associatedCountry d => d
  | .otherThirdCountry => false

/-- Arts. 3 to 5: a proposed activity of the Agency. -/
structure Activity where
  /-- Art. 4(1): the task. -/
  task : Task
  /-- Art. 3(3), Art. 28(2): whose acts the issue concerns. -/
  subject : Subject
  /-- Art. 3(1): within the competences of the Union. -/
  withinUnionCompetence : Bool
  /-- Art. 3(3): acts or activities in relation with or in the framework of the CFSP. -/
  cfsp : Bool
  /-- Art. 4(2): deals with the legality of acts within the meaning of Art. 263 TFEU. -/
  assessesLegality : Bool
  /-- Art. 4(2): deals with whether a Member State failed to fulfil an obligation (Art. 258
  TFEU). -/
  assessesInfringement : Bool
  /-- Art. 4(2): the institution whose proposal (Art. 293 TFEU) or legislative position the
  output concerns, if any. -/
  legislativeFile : Option Institution
  /-- Art. 4(1)(c) and (d), Art. 5: the institution that requested the work, if any. -/
  requestedBy : Option Institution
  /-- Art. 5: within the annual and multiannual work programmes. -/
  inProgramme : Bool
  /-- Art. 5: the financial and human resources permit. -/
  resourcesPermit : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2), first sentence: an output concerning a proposal or legislative position requires
a request by the respective institution under Art. 4(1)(d). -/
def legislativeFileOk (a : Activity) : Bool :=
  match a.legislativeFile with
  | none => true
  | some i => a.task == .conclusionsOpinions && a.requestedBy == some i

/-- Art. 5: in the work programmes, or a request under Art. 4(1)(c) or (d) outside them, resources
permitting. -/
def programmeOk (a : Activity) : Bool :=
  a.inProgramme ||
    (a.requestedBy.isSome && (a.task == .research || a.task == .conclusionsOpinions) &&
      a.resourcesPermit)

/-- Arts. 3, 4(2) and 5: the Agency may carry out the activity. -/
def permitted (a : Activity) : Bool :=
  a.withinUnionCompetence && subjectInScope a.subject && !a.cfsp && !a.assessesLegality &&
    !a.assessesInfringement && legislativeFileOk a && programmeOk a

/-- Art. 4(2), second sentence: never on the legality of acts (Art. 263 TFEU). -/
theorem legality_excluded (a : Activity) (h : a.assessesLegality = true) :
    permitted a = false := by
  simp [permitted, h]

/-- Art. 4(2), second sentence: never on infringements by Member States (Art. 258 TFEU). -/
theorem infringement_excluded (a : Activity) (h : a.assessesInfringement = true) :
    permitted a = false := by
  simp [permitted, h]

/-- Art. 3(3): CFSP acts and activities are excluded. -/
theorem cfsp_excluded (a : Activity) (h : a.cfsp = true) : permitted a = false := by
  simp [permitted, h]

/-- Art. 3(1): outside the competences of the Union nothing is permitted. -/
theorem competence_required (a : Activity) (h : a.withinUnionCompetence = false) :
    permitted a = false := by
  simp [permitted, h]

/-- Arts. 2 and 3(3): a Member State acting outside Union law is outside the Agency's field. -/
theorem memberStateOther_excluded (a : Activity) (h : a.subject = .memberStateOther) :
    permitted a = false := by
  simp [permitted, h, subjectInScope]

/-- Art. 28(2): without an Association Council decision, issues in an associated country are
outside the field. -/
theorem associated_needs_decision (a : Activity) (h : a.subject = .associatedCountry false) :
    permitted a = false := by
  simp [permitted, h, subjectInScope]

/-- Art. 4(2), first sentence: an unrequested output on a Commission proposal is not permitted. -/
theorem legislativeFile_needs_request (a : Activity) (i : Institution)
    (h : a.legislativeFile = some i) (hr : a.requestedBy = none) : permitted a = false := by
  simp [permitted, legislativeFileOk, h, hr]

/-- Art. 4(2), first sentence: a thematic report (point (f)) can never concern a legislative
file, even when requested. -/
theorem legislativeFile_only_point_d (a : Activity) (i : Institution)
    (h : a.legislativeFile = some i) (ht : a.task = .thematicReport) : permitted a = false := by
  simp [permitted, legislativeFileOk, h, ht]

/-- Art. 5: outside the work programmes, only research or conclusions and opinions requested by
an institution are possible. -/
theorem outside_programme_only_c_d (a : Activity) (hp : a.inProgramme = false)
    (h : permitted a = true) :
    a.requestedBy.isSome = true ∧ (a.task = .research ∨ a.task = .conclusionsOpinions) := by
  simp only [permitted, programmeOk, hp, Bool.and_eq_true, Bool.false_or, Bool.or_eq_true,
    beq_iff_eq] at h
  exact ⟨h.2.1.1, h.2.1.2⟩

/-- Art. 5: putting an activity in the work programmes never makes it impermissible. -/
theorem permitted_mono_programme (a : Activity) (h : permitted a = true) :
    permitted { a with inProgramme := true } = true := by
  simp only [permitted, programmeOk, Bool.and_eq_true, Bool.true_or, and_true] at h ⊢
  exact h.1

/-- Non-vacuity of Arts. 3 to 5: an opinion requested by the Parliament on its own position. -/
def sampleOpinion : Activity :=
  { task := .conclusionsOpinions, subject := .union, withinUnionCompetence := true,
    cfsp := false, assessesLegality := false, assessesInfringement := false,
    legislativeFile := some .parliament, requestedBy := some .parliament, inProgramme := false,
    resourcesPermit := true }

/-- Non-vacuity of Arts. 3 to 5: the sample opinion is permitted. -/
theorem sampleOpinion_permitted : permitted sampleOpinion = true := by decide

/-- Art. 4(3): the annual fundamental-rights report requires prior consultation of the Scientific
Committee. -/
def annualReportAdoptable (scientificCommitteeConsulted : Bool) : Bool :=
  scientificCommitteeConsulted

/-- Art. 4(4): reports (e) and (g) are submitted no later than 15 June each year. -/
def reportDeadline (y : Nat) : Date := ⟨y, 6, 15⟩

/-- Art. 4(4): a report of year `y` submitted on `d` is in time. -/
def reportInTime (y : Nat) (d : Date) : Bool := decide (d ≤ reportDeadline y)

/-! ## Art. 5 (original) and Art. 5a: Multiannual Framework replaced by the programming document -/

/-- Original Art. 5 and Art. 5a: the instrument that sets the Agency's areas of activity. -/
inductive PlanningRegime where
  /-- Original Art. 5(1) and (2): a five-year Multiannual Framework adopted by the Council. -/
  | multiannualFramework
  /-- Art. 5a, as inserted by Regulation 2022/555: the annual programming document. -/
  | programmingDocument
  deriving DecidableEq, Repr

/-- Original Art. 5 and Art. 5a: the instrument applicable on date `d`. -/
def regimeAt (d : Date) : PlanningRegime :=
  if d < inForce2022 then .multiannualFramework else .programmingDocument

/-- Original Art. 5(1) and Art. 12(6)(a): who adopts the instrument. -/
inductive Adopter where
  /-- Original Art. 5(1): the Council, on a Commission proposal, after consulting Parliament. -/
  | council
  /-- Art. 5a(4) and Art. 12(6)(a): the Management Board. -/
  | managementBoard
  deriving DecidableEq, Repr

/-- Original Art. 5(1) and Art. 5a(4): the adopter under each regime. -/
def adopter : PlanningRegime → Adopter
  | .multiannualFramework => .council
  | .programmingDocument => .managementBoard

/-- Original Art. 5(2)(a): the Multiannual Framework covered five years. -/
def frameworkYears : Nat := 5

/-- Art. 5a: from 27 April 2022 the programming document applies. -/
theorem regime_after_2022 (d : Date) (h : inForce2022 ≤ d) :
    regimeAt d = .programmingDocument := by
  have : ¬ d < inForce2022 := by
    intro h'
    have h1 : d.toDays < inForce2022.toDays := h'
    have h2 : inForce2022.toDays ≤ d.toDays := h
    exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h1 h2)
  unfold regimeAt
  split
  next h' => exact absurd h' this
  next => rfl

/-- Original Art. 5: on 1 January 2022 the Multiannual Framework still applied. -/
theorem regime_2021 : regimeAt ⟨2022, 1, 1⟩ = .multiannualFramework := by decide

/-- Art. 5a(2) and (3): deadline for sending the draft programming document. -/
def draftDeadline (y : Nat) : Date := ⟨y, 1, 31⟩

/-- Art. 5a: one yearly programming round. -/
structure ProgrammingRound where
  /-- Art. 5a(2): the year of transmission. -/
  year : Nat
  /-- Art. 5a(2): the Management Board endorsed the draft. -/
  endorsedByBoard : Bool
  /-- Art. 5a(2): transmission to the Parliament, the Council and the Commission. -/
  sentToInstitutions : Date
  /-- Art. 5a(3): transmission to the national liaison officers and the Scientific Committee. -/
  sentToLiaisonAndCommittee : Date
  /-- Art. 5a(4): adoption by the Management Board. -/
  adoptedOn : Date
  deriving Repr

/-- Art. 5a(2) to (4): the round complies with the deadlines and the order of steps. -/
def roundCompliant (r : ProgrammingRound) : Bool :=
  r.endorsedByBoard && decide (r.sentToInstitutions ≤ draftDeadline r.year) &&
    decide (r.sentToLiaisonAndCommittee ≤ draftDeadline r.year) &&
    decide (r.sentToInstitutions ≤ r.adoptedOn) && decide (r.sentToLiaisonAndCommittee ≤ r.adoptedOn)

/-- Art. 5a(2): an unendorsed draft never complies. -/
theorem round_needs_endorsement (r : ProgrammingRound) (h : r.endorsedByBoard = false) :
    roundCompliant r = false := by
  simp [roundCompliant, h]

/-! ## Art. 12: Management Board -/

/-- Art. 12(1): the seats of the Management Board. -/
inductive Seat where
  /-- Art. 12(1)(a): an independent person appointed by a Member State. -/
  | memberState
  /-- Art. 12(1)(b) and Art. 9: the independent person appointed by the Council of Europe. -/
  | councilOfEurope
  /-- Art. 12(1)(c): a representative of the Commission. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 12(1): number of Board members with `nMS` Member States. -/
def boardSize (nMS : Nat) : Nat := nMS + 1 + 2

/-- Art. 12(1): with 27 Member States the Board has 30 members. -/
theorem boardSize_27 : boardSize 27 = 30 := rfl

/-- Art. 12(6), Arts. 8(3) and 25(2): the decisions of the Management Board. -/
inductive Decision where
  /-- Art. 12(6)(a): annual and multiannual work programmes. -/
  | workProgrammes
  /-- Art. 12(6)(b): the annual reports of Art. 4(1)(e) and (g). -/
  | annualReports
  /-- Art. 12(6)(c): appointment and dismissal of the Director. -/
  | director
  /-- Art. 12(6)(d): annual draft and final budgets. -/
  | budget
  /-- Art. 12(6)(e): appointing authority powers. -/
  | appointingAuthority
  /-- Art. 12(6)(f): estimate of expenditure and revenue. -/
  | estimate
  /-- Art. 12(6)(g): rules of procedure. -/
  | rulesOfProcedure
  /-- Art. 12(6)(h): financial rules. -/
  | financialRules
  /-- Art. 12(6)(i): implementing rules for the Staff Regulations. -/
  | staffImplementingRules
  /-- Art. 12(6)(j): transparency and access to documents. -/
  | transparencyRules
  /-- Art. 12(6)(k): appointment and revocation of Scientific Committee members. -/
  | scientificCommittee
  /-- Art. 12(6)(l): lack of independence of a Board member. -/
  | independence
  /-- Art. 12(6)(m): security strategy. -/
  | securityStrategy
  /-- Art. 12(6)(n): conflicts of interest rules. -/
  | conflictsOfInterest
  /-- Art. 12(6)(o): communication strategy. -/
  | communicationStrategy
  /-- Art. 25(2): internal language arrangements. -/
  | languageArrangements
  /-- Art. 8(3): re-adoption of cooperation arrangements after Commission disagreement. -/
  | cooperationArrangementsReexamined
  /-- Art. 12(8), first subparagraph: any other decision. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 12(8): the majorities. -/
inductive Majority where
  /-- Art. 12(8), first subparagraph: majority of all members. -/
  | absolute
  /-- Art. 12(8), second subparagraph, and Art. 8(3): two thirds of all members. -/
  | twoThirds
  /-- Art. 12(8), third subparagraph: unanimity. -/
  | unanimity
  deriving DecidableEq, Repr

/-- Art. 12(8) and Art. 8(3): the majority required for each decision. -/
def required : Decision → Majority
  | .workProgrammes | .annualReports | .director | .budget | .appointingAuthority
  | .rulesOfProcedure | .scientificCommittee | .independence
  | .cooperationArrangementsReexamined => .twoThirds
  | .languageArrangements => .unanimity
  | _ => .absolute

/-- Art. 12(8), fifth subparagraph, and Art. 9: the Council of Europe person votes only on
points (a), (b) and (k) of Art. 12(6). -/
def coeMayVote : Decision → Bool
  | .workProgrammes | .annualReports | .scientificCommittee => true
  | _ => false

/-- Art. 12(7): responsibilities the Board may delegate to the Executive Board. -/
def delegable : Decision → Bool
  | .estimate | .staffImplementingRules | .transparencyRules | .securityStrategy
  | .conflictsOfInterest | .communicationStrategy => true
  | _ => false

/-- Art. 12(8): whether a seat may vote on a decision. -/
def entitled (d : Decision) : Seat → Bool
  | .councilOfEurope => coeMayVote d
  | _ => true

/-- Art. 12(8), fourth subparagraph: a ballot of the Board, one vote per member (or, in the
member's absence, the alternate's, Art. 12(2)); an absent member is recorded as abstaining. -/
abbrev BoardBallot := List (Seat × Vote)

/-- Art. 12(8): number of members in favour who may vote on the decision. -/
def yesFor (d : Decision) : BoardBallot → Nat
  | [] => 0
  | (s, v) :: b => (if entitled d s = true ∧ v = .inFavour then 1 else 0) + yesFor d b

/-- Art. 12(8): number of members entitled to vote on the decision. -/
def entitledCount (d : Decision) : BoardBallot → Nat
  | [] => 0
  | (s, _) :: b => (if entitled d s = true then 1 else 0) + entitledCount d b

/-- Art. 12(8): the two readings of "all members" (see Assumptions). -/
inductive Reading where
  /-- Every member of the Board. -/
  | wholeBoard
  /-- The members entitled to vote on the decision. -/
  | entitledOnly
  deriving DecidableEq, Repr

/-- Art. 12(8): the base for "all members" under a reading. -/
def base (r : Reading) (d : Decision) (b : BoardBallot) : Nat :=
  match r with
  | .wholeBoard => b.length
  | .entitledOnly => entitledCount d b

/-- Art. 12(8): the majority test on counts (`n` the base, `yes` the members in favour,
`chairYes` the Chairperson's casting vote). -/
def passes : Majority → Nat → Nat → Bool → Bool
  | .absolute, n, yes, chairYes => decide (2 * yes > n) || (chairYes && decide (2 * yes = n))
  | .twoThirds, n, yes, _ => decide (3 * yes ≥ 2 * n)
  | .unanimity, n, yes, _ => decide (yes = n) && decide (1 ≤ n)

/-- Art. 12(8): adoption of a decision by the Board, `chair` being the Chairperson's vote. -/
def adopted (r : Reading) (d : Decision) (b : BoardBallot) (chair : Vote) : Bool :=
  match required d with
  | .unanimity => passes .unanimity (entitledCount d b) (yesFor d b) false
  | m => passes m (base r d b) (yesFor d b) (decide (chair = .inFavour))

/-- Helper for Art. 12(8): the majority-of-all-members test. -/
theorem passes_absolute_iff (n yes : Nat) (c : Bool) :
    passes .absolute n yes c = true ↔ 2 * yes > n ∨ (c = true ∧ 2 * yes = n) := by
  simp [passes]

/-- Helper for Art. 12(8): the two-thirds test. -/
theorem passes_twoThirds_iff (n yes : Nat) (c : Bool) :
    passes .twoThirds n yes c = true ↔ 3 * yes ≥ 2 * n := by
  simp [passes]

/-- Helper for Art. 12(8): the unanimity test. -/
theorem passes_unanimity_iff (n yes : Nat) (c : Bool) :
    passes .unanimity n yes c = true ↔ yes = n ∧ 1 ≤ n := by
  simp [passes]

/-- Art. 12(8): more members in favour never defeats a decision. -/
theorem passes_mono (m : Majority) {n yes yes' : Nat} (c : Bool) (h : yes ≤ yes')
    (hb : yes' ≤ n) (hp : passes m n yes c = true) : passes m n yes' c = true := by
  cases m with
  | absolute =>
    rw [passes_absolute_iff] at hp ⊢
    rcases hp with h1 | ⟨hc, h2⟩
    · exact Or.inl (by omega)
    · rcases Nat.lt_or_eq_of_le h with h3 | h3
      · exact Or.inl (by omega)
      · exact Or.inr ⟨hc, by omega⟩
  | twoThirds => rw [passes_twoThirds_iff] at hp ⊢; omega
  | unanimity => rw [passes_unanimity_iff] at hp ⊢; omega

/-- Art. 12(8): a two-thirds majority is always a majority of all members. -/
theorem twoThirds_imp_absolute {n yes : Nat} (c c' : Bool) (hn : 1 ≤ n)
    (h : passes .twoThirds n yes c = true) : passes .absolute n yes c' = true := by
  rw [passes_twoThirds_iff] at h
  rw [passes_absolute_iff]
  exact Or.inl (by omega)

/-- Art. 12(8): unanimity implies two thirds. -/
theorem unanimity_imp_twoThirds {n yes : Nat} (c c' : Bool)
    (h : passes .unanimity n yes c = true) : passes .twoThirds n yes c' = true := by
  rw [passes_unanimity_iff] at h
  rw [passes_twoThirds_iff]
  omega

/-- Art. 12(8): two contrary motions, supported by disjoint groups of members, cannot both obtain
a majority of all members. -/
theorem no_contrary_majorities {n a b : Nat} (hab : a + b ≤ n) : ¬ (2 * a > n ∧ 2 * b > n) := by
  omega

/-- Art. 12(8): nor two thirds. -/
theorem no_contrary_twoThirds {n a b : Nat} (hn : 1 ≤ n) (hab : a + b ≤ n) :
    ¬ (3 * a ≥ 2 * n ∧ 3 * b ≥ 2 * n) := by
  omega

/-- Art. 12(8), casting vote: with an odd base the casting vote never matters. -/
theorem casting_irrelevant_odd {n : Nat} (yes : Nat) (c : Bool) (hn : n % 2 = 1) :
    passes .absolute n yes c = passes .absolute n yes false := by
  have : ¬ 2 * yes = n := by omega
  simp [passes, this]

/-- Art. 12(8), casting vote: a tie among the votes cast never reaches a majority of all
members, so on that reading the casting vote is idle for majority decisions. -/
theorem tie_cast_never_majority {n yes against : Nat} (hc : yes + against ≤ n)
    (ht : yes = against) : ¬ 2 * yes > n := by
  omega

/-- Art. 12(8) with 27 Member States, whole Board (30): a majority needs 16 members, or 15 with
the Chairperson in favour. -/
theorem absolute_30 (yes : Nat) (c : Bool) :
    passes .absolute 30 yes c = true ↔ yes ≥ 16 ∨ (yes = 15 ∧ c = true) := by
  rw [passes_absolute_iff]
  constructor
  · rintro (h | ⟨hc, h⟩)
    · exact Or.inl (by omega)
    · exact Or.inr ⟨by omega, hc⟩
  · rintro (h | ⟨h, hc⟩)
    · exact Or.inl (by omega)
    · exact Or.inr ⟨hc, by omega⟩

/-- Art. 12(8) with 27 Member States, entitled members only (29): a majority needs 15 members. -/
theorem absolute_29 (yes : Nat) (c : Bool) : passes .absolute 29 yes c = true ↔ yes ≥ 15 := by
  rw [passes_absolute_iff]
  constructor
  · rintro (h | ⟨_, h⟩) <;> omega
  · intro h; exact Or.inl (by omega)

/-- Art. 12(8) with 27 Member States: two thirds of 30 is 20 members. -/
theorem twoThirds_30 (yes : Nat) (c : Bool) : passes .twoThirds 30 yes c = true ↔ yes ≥ 20 := by
  rw [passes_twoThirds_iff]; omega

/-- Art. 12(8) with 27 Member States: two thirds of 29 is also 20 members. -/
theorem twoThirds_29 (yes : Nat) (c : Bool) : passes .twoThirds 29 yes c = true ↔ yes ≥ 20 := by
  rw [passes_twoThirds_iff]; omega

/-- Art. 12(8) with 27 Member States: both readings of "all members" agree on two thirds. -/
theorem readings_agree_twoThirds_27 (yes : Nat) (c : Bool) :
    passes .twoThirds (boardSize 27) yes c = passes .twoThirds (boardSize 27 - 1) yes c := by
  simp only [boardSize, passes]
  have : (3 * yes ≥ 2 * 30) ↔ (3 * yes ≥ 2 * 29) := by omega
  simp [this]

/-- Art. 12(8): with 28 Member States the readings would differ on two thirds (20 of 31 fails,
20 of 30 passes); the agreement at 27 is a coincidence of the figures. -/
theorem readings_differ_twoThirds_28 :
    passes .twoThirds (boardSize 28) 20 false = false ∧
      passes .twoThirds (boardSize 28 - 1) 20 false = true := by decide

/-- Art. 12(8) with 27 Member States: on a majority decision the readings differ exactly when
15 members are in favour and the Chairperson is not. -/
theorem readings_differ :
    passes .absolute 30 15 false = false ∧ passes .absolute 29 15 false = true ∧
      passes .absolute 30 15 true = true := by decide

/-- Art. 12(1) and (8): the 27 Member State members can alone adopt any two-thirds decision. -/
theorem memberStates_alone_twoThirds : passes .twoThirds (boardSize 27) 27 false = true := by
  decide

/-- Art. 12(1) and (8): the two Commission representatives cannot block a two-thirds decision;
eleven members not in favour can, ten cannot. -/
theorem blocking_twoThirds_27 :
    passes .twoThirds 30 28 false = true ∧ passes .twoThirds 30 19 false = false ∧
      passes .twoThirds 30 20 false = true := by decide

/-- Art. 12(8): the Council of Europe person's vote is ignored on decisions outside points (a),
(b) and (k). -/
theorem coe_vote_ignored (d : Decision) (hd : coeMayVote d = false) (v : Vote)
    (b : BoardBallot) : yesFor d ((.councilOfEurope, v) :: b) = yesFor d b := by
  simp [yesFor, entitled, hd]

/-- Art. 9 and Art. 12(8): the Council of Europe person votes on the work programmes, the
annual reports and the Scientific Committee. -/
theorem coe_votes_on_programmes :
    coeMayVote .workProgrammes = true ∧ coeMayVote .annualReports = true ∧
      coeMayVote .scientificCommittee = true ∧ coeMayVote .budget = false := by decide

/-- Art. 12(7) and (8): every two-thirds or unanimity decision is non-delegable. -/
theorem twoThirds_not_delegable (d : Decision) (h : required d ≠ .absolute) :
    delegable d = false := by
  cases d <;> simp_all [required, delegable]

/-- Art. 12(7): the converse fails: the financial rules (point (h)) need only a majority but may
not be delegated. -/
theorem financialRules_counterexample :
    required .financialRules = .absolute ∧ delegable .financialRules = false := by decide

/-- Art. 12(8), Voting bridge: a board ballot as a Council-style ballot (`EuLaw.Institutions`),
the votes of members not entitled to vote recorded as abstentions. -/
def toCouncilBallot (d : Decision) : BoardBallot → Ballot
  | [] => []
  | (s, v) :: b => (0, if entitled d s = true then v else .abstain) :: toCouncilBallot d b

/-- Helper for Art. 12(8): members in favour are preserved by the bridge. -/
theorem yesCount_toCouncilBallot (d : Decision) (b : BoardBallot) :
    yesCount (toCouncilBallot d b) = yesFor d b := by
  induction b with
  | nil => rfl
  | cons x b ih =>
    obtain ⟨s, v⟩ := x
    simp only [toCouncilBallot, yesCount, yesFor, ih]
    by_cases he : entitled d s = true <;> by_cases hv : v = .inFavour <;> simp [he, hv]

/-- Helper for Art. 12(8): the number of members is preserved by the bridge. -/
theorem members_toCouncilBallot (d : Decision) (b : BoardBallot) :
    members (toCouncilBallot d b) = b.length := by
  induction b with
  | nil => rfl
  | cons x b ih =>
    obtain ⟨s, v⟩ := x
    simp only [members, toCouncilBallot, List.length_cons] at ih ⊢
    omega

/-- Art. 12(8), whole-Board reading: a majority of all members (without casting vote) is
`SimpleMajority` of `EuLaw.Institutions` on the bridged ballot. -/
theorem absolute_iff_simpleMajority (d : Decision) (b : BoardBallot) :
    2 * yesFor d b > b.length ↔ SimpleMajority (toCouncilBallot d b) := by
  unfold SimpleMajority
  rw [yesCount_toCouncilBallot, members_toCouncilBallot]

/-- Art. 12(8) as adopted in 2007: "a simple majority of the votes cast". -/
def majority2007 (yes against : Nat) : Bool := decide (yes > against)

/-- Art. 12(8): the 2022 rule is stricter than the 2007 rule. -/
theorem rule2022_stricter {n yes against : Nat} (hc : yes + against ≤ n) (h : 2 * yes > n) :
    majority2007 yes against = true := by
  simp [majority2007]; omega

/-- Art. 12(8): counterexample to the converse: 10 for, 5 against, 15 abstaining or absent of 30
passed in 2007 and fails now. -/
theorem rule2007_weaker :
    majority2007 10 5 = true ∧ passes .absolute 30 10 false = false := by decide

/-! ## Art. 12(3) to (5), (7a), (7b), (9) and (10): terms, elections, meetings -/

/-- Art. 12(3): term of office of Board members and alternates, in months. -/
def boardTermMonths : Nat := 60

/-- Art. 12(3): a person may be appointed if never a member before, or once before but not in
the immediately preceding term. -/
def mayBeAppointed (priorTerms : Nat) (servedImmediatelyBefore : Bool) : Bool :=
  priorTerms == 0 || (priorTerms == 1 && !servedImmediatelyBefore)

/-- Art. 12(3) as adopted in 2007: "It shall not be renewable". -/
def mayBeAppointed2007 (priorTerms : Nat) : Bool := priorTerms == 0

/-- Art. 12(3): nobody serves more than two terms. -/
theorem at_most_two_terms (p : Nat) (s : Bool) (h : mayBeAppointed p s = true) : p ≤ 1 := by
  simp [mayBeAppointed] at h; omega

/-- Art. 12(3): the second term is never consecutive. -/
theorem never_consecutive (p : Nat) (h : mayBeAppointed p true = true) : p = 0 := by
  simp [mayBeAppointed] at h; exact h

/-- Art. 12(3): the 2022 rule allows what the 2007 rule refused. -/
theorem reappointment_new_2022 : mayBeAppointed 1 false = true ∧ mayBeAppointed2007 1 = false := by
  decide

/-- Art. 12(4) and Art. 14(3): term of a replacement member, in months, from the remaining term;
`extend` records the choice to extend to a full term when less than two years remain. -/
def replacementTermMonths (remaining : Nat) (extend : Bool) : Nat :=
  if extend = true ∧ remaining < 24 then 60 else remaining

/-- Art. 12(4) and Art. 14(3): a replacement term never exceeds five years. -/
theorem replacement_le_full (remaining : Nat) (extend : Bool) (h : remaining ≤ 60) :
    replacementTermMonths remaining extend ≤ 60 := by
  unfold replacementTermMonths; split <;> omega

/-- Art. 12(4) and Art. 14(3): a replacement term is never shorter than the remaining term. -/
theorem remaining_le_replacement (remaining : Nat) (extend : Bool) (h : remaining ≤ 60) :
    remaining ≤ replacementTermMonths remaining extend := by
  unfold replacementTermMonths; split <;> omega

/-- Art. 12(4), (9) and Art. 14(3): a proposal or request by at least one third of the `n`
members. -/
def oneThird (k n : Nat) : Bool := decide (3 * k ≥ n)

/-- Art. 12(4) and (6)(l): the procedure to establish a lack of independence may start on a
proposal of one third of the members or of the Commission. -/
def independenceProposalValid (proposers n : Nat) (byCommission : Bool) : Bool :=
  byCommission || oneThird proposers n

/-- Art. 12(9): ordinary meetings a year. -/
def ordinaryMeetingsPerYear : Nat := 2

/-- Art. 12(9): an extraordinary meeting is convened on the Chairperson's initiative or at the
request of the Commission or of one third of the members. -/
def extraordinaryMeeting (chairInitiative commissionRequest : Bool) (requesters n : Nat) : Bool :=
  chairInitiative || commissionRequest || oneThird requesters n

/-- Art. 12(9): with 30 members, 10 requesters suffice and 9 do not. -/
theorem extraordinary_30 :
    extraordinaryMeeting false false 10 30 = true ∧
      extraordinaryMeeting false false 9 30 = false := by decide

/-- Art. 12(5): only Member State members may be Chairperson, Vice-Chairperson or elected
Executive Board members. -/
def eligibleForOffice : Seat → Bool
  | .memberState => true
  | _ => false

/-- Art. 12(5): the electorate, the members under Art. 12(1)(a) and (c). -/
def electionBase (nMS : Nat) : Nat := nMS + 2

/-- Art. 12(5): election of the Chairperson or Vice-Chairperson (two thirds of the electorate). -/
def chairElected (nMS yes : Nat) : Bool := passes .twoThirds (electionBase nMS) yes false

/-- Art. 12(5): election of the other two Executive Board members (majority of the electorate). -/
def ebMemberElected (nMS yes : Nat) : Bool := passes .absolute (electionBase nMS) yes false

/-- Art. 12(5) with 27 Member States: the Chairperson needs 20 of 29 votes. -/
theorem chairElected_27 (yes : Nat) : chairElected 27 yes = true ↔ yes ≥ 20 := by
  unfold chairElected electionBase; rw [passes_twoThirds_iff]; omega

/-- Art. 12(5) with 27 Member States: the other Executive Board members need 15 of 29. -/
theorem ebMemberElected_27 (yes : Nat) : ebMemberElected 27 yes = true ↔ yes ≥ 15 := by
  unfold ebMemberElected electionBase; exact absolute_29 yes false

/-- Art. 12(5): the term of the Chairperson, Vice-Chairperson and elected Executive Board
members, in months. -/
def officeTermMonths : Nat := 30

/-- Art. 12(5): renewable once. -/
def mayRenewOffice (priorOfficeTerms : Nat) : Bool := decide (priorOfficeTerms ≤ 1)

/-- Art. 12(3) and (5): two offices of two and a half years fill one Board term. -/
theorem two_offices_one_term : 2 * officeTermMonths = boardTermMonths := rfl

/-- Art. 12(7a) and (7b): who exercises the appointing authority powers. -/
inductive AppointingHolder where
  /-- Art. 12(7a): the Director, by delegation (and those to whom he or she sub-delegates). -/
  | director
  /-- Art. 12(7b): the Management Board itself. -/
  | board
  /-- Art. 12(7b): one of the Board's members. -/
  | boardMember
  /-- Art. 12(7b): a staff member other than the Director. -/
  | staffMember
  deriving DecidableEq, Repr

/-- Art. 12(7a) and (7b): the holder, given an optional temporary suspension in exceptional
circumstances naming the new holder. -/
def appointingHolder (suspension : Option AppointingHolder) : AppointingHolder :=
  match suspension with
  | some h => if h = .director then .board else h
  | none => .director

/-- Art. 12(10): observers at Board meetings. -/
inductive Observer where
  /-- The Chairperson or Vice-Chairperson of the Scientific Committee. -/
  | scientificCommitteeChair
  /-- The Director of the European Institute for Gender Equality. -/
  | eigeDirector
  /-- The Director of another relevant Union agency or body. -/
  | unionAgencyDirector
  /-- The Director of an international body under Arts. 8 and 9. -/
  | internationalBodyDirector
  deriving DecidableEq, Repr

/-- Art. 12(10): the first two may always attend; the others when invited by the Executive
Board. -/
def mayObserve (o : Observer) (invitedByExecutiveBoard : Bool) : Bool :=
  match o with
  | .scientificCommitteeChair | .eigeDirector => true
  | _ => invitedByExecutiveBoard

/-! ## Art. 13: Executive Board -/

/-- Art. 13(2): tasks of the Executive Board. -/
inductive ExecutiveTask where
  /-- Art. 13(2)(a): review the programming document. -/
  | reviewProgramming
  /-- Art. 13(2)(b): review the draft annual budget. -/
  | reviewBudget
  /-- Art. 13(2)(c): review the draft annual activity report. -/
  | reviewActivityReport
  /-- Art. 13(2)(d): adopt the anti-fraud strategy. -/
  | antiFraudStrategy
  /-- Art. 13(2)(e): follow up audits, evaluations, OLAF and EPPO investigations. -/
  | auditFollowUp
  /-- Art. 13(2)(f): assist and advise the Director. -/
  | adviseDirector
  deriving DecidableEq, Repr

/-- Art. 13(2): the Executive Board itself adopts only the anti-fraud strategy; the other
reviews are submitted to the Management Board. -/
def executiveAdopts : ExecutiveTask → Bool
  | .antiFraudStrategy => true
  | _ => false

/-- Art. 13(4): Chairperson, Vice-Chairperson, two elected members, one Commission
representative. -/
def executiveBoardSize : Nat := 5

/-- Art. 13(4) and (5): voting members on an item, the Council of Europe person voting on items
related to Art. 12(6)(a), (b) and (k) when present. The Director does not vote (Art. 13(6)). -/
def executiveVoters (d : Decision) (coePresent : Bool) : Nat :=
  executiveBoardSize + (if coePresent && coeMayVote d then 1 else 0)

/-- Art. 13(5): decisions by a majority of the members present. -/
def executiveAdopted (present yes : Nat) : Bool := decide (2 * yes > present)

/-- Art. 12(7) and Art. 13(3): the Executive Board may act on a matter delegated to it, or
provisionally on behalf of the Management Board where urgency requires. -/
def executiveMayAct (d : Decision) (urgent : Bool) : Bool := delegable d || urgent

/-- Art. 13(3): without urgency, the Executive Board cannot decide on the budget. -/
theorem executive_budget_needs_urgency : executiveMayAct .budget false = false := by decide

/-! ## Art. 14: Scientific Committee -/

/-- Art. 14(1): number of members. -/
def scientificCommitteeSize : Nat := 11

/-- Art. 14(2): term in months. -/
def scientificTermMonths : Nat := 60

/-- Art. 14(2): the term is not renewable. -/
def scientificMayBeAppointed (priorTerms : Nat) (isBoardMember : Bool) : Bool :=
  priorTerms == 0 && !isBoardMember

/-- Art. 14(6): the Committee pronounces itself by two thirds (of its 11 members). -/
def scientificAdopted (yes : Nat) : Bool := passes .twoThirds scientificCommitteeSize yes false

/-- Art. 14(6): eight of eleven members are needed. -/
theorem scientificAdopted_iff (yes : Nat) : scientificAdopted yes = true ↔ yes ≥ 8 := by
  unfold scientificAdopted scientificCommitteeSize; rw [passes_twoThirds_iff]; omega

/-- Art. 14(6): ordinary meetings a year. -/
def scientificMeetingsPerYear : Nat := 4

/-- Art. 14(6): an extraordinary meeting at the request of at least four members. -/
def scientificExtraordinary (chairInitiative : Bool) (requesters : Nat) : Bool :=
  chairInitiative || decide (requesters ≥ 4)

/-- Art. 14(4): term of the Committee's Chairperson and Vice-Chairperson, in months. -/
def scientificChairTermMonths : Nat := 12

/-- Art. 14(1) and (2): a Board member cannot sit on the Scientific Committee, and nobody serves
two terms. -/
theorem scientific_incompatible (p : Nat) :
    scientificMayBeAppointed p true = false ∧ scientificMayBeAppointed 1 false = false := by
  simp [scientificMayBeAppointed]

/-! ## Art. 15: Director -/

/-- Art. 15(3): the Director's term in months. -/
def directorTermMonths : Nat := 60

/-- Art. 15(2): the concertation procedure. -/
structure Concertation where
  /-- Art. 15(2)(a): list drawn up by the Commission after a call and a transparent selection. -/
  commissionList : Bool
  /-- Art. 15(2)(a): candidates heard by the Council and the competent Parliament committee. -/
  hearings : Bool
  /-- Art. 15(2)(b): opinions and orders of preference of the Parliament and the Council. -/
  opinions : Bool
  deriving DecidableEq, Repr

/-- Arts. 15(1), (2) and 12(6)(c), (8): appointment after the concertation procedure by two
thirds of the Board (`n` the base, `yes` in favour). -/
def appointmentValid (c : Concertation) (n yes : Nat) : Bool :=
  c.commissionList && c.hearings && c.opinions && passes .twoThirds n yes false

/-- Art. 15(3): an extension of `months` may be granted once, on a Commission proposal, taking
the evaluation into account, for no more than five years. -/
def extensionAllowed (alreadyExtended commissionProposal evaluationDone : Bool)
    (months : Nat) : Bool :=
  !alreadyExtended && commissionProposal && evaluationDone && decide (0 < months) &&
    decide (months ≤ 60)

/-- Art. 15(3): scheduled end of office, `ext` being the months of extension (0 if none). -/
def scheduledEnd (appointed : Date) (ext : Nat) : Date := appointed.addMonths (60 + ext)

/-- Art. 15(3): the Commission's evaluation falls in the 12 months preceding the end of the
five-year period. -/
def evaluationInWindow (appointed e : Date) : Bool :=
  decide (appointed.addMonths 48 ≤ e) && decide (e < appointed.addMonths 60)

/-- Art. 15(3): with a lawful extension the scheduled tenure is at most ten years. -/
theorem tenure_le_ten_years (a b c : Bool) (m : Nat) (h : extensionAllowed a b c m = true) :
    60 + m ≤ 120 := by
  simp [extensionAllowed] at h; omega

/-- Art. 15(3): only one extension. -/
theorem extension_once (b c : Bool) (m : Nat) : extensionAllowed true b c m = false := by
  simp [extensionAllowed]

/-- Art. 15(3), last subparagraph: the Director is in office on `d`; without extension, he or
she remains in office until the successor is appointed. -/
def inOffice (appointed : Date) (ext : Nat) (successorAppointed : Option Date) (d : Date) :
    Bool :=
  decide (appointed ≤ d) &&
    (decide (d < scheduledEnd appointed ext) ||
      (ext == 0 &&
        match successorAppointed with
        | none => true
        | some s => decide (d < s)))

/-- Art. 15(3): the ten-year figure is not a hard cap: without extension and without a
successor, the Director stays in office indefinitely. -/
theorem holdover_unbounded (a : Date) (k : Nat) : inOffice a 0 none (a.addDays k) = true := by
  have h : a ≤ a.addDays k := by
    show a.toDays ≤ (a.addDays k).toDays
    simp only [Date.addDays, (Date.ofDays_spec _).2]
    omega
  simp [inOffice, h]

/-- Art. 15(7): grounds for dismissal. -/
inductive DismissalGround where
  /-- Misconduct. -/
  | misconduct
  /-- Unsatisfactory performance. -/
  | unsatisfactoryPerformance
  /-- Recurring or serious irregularities. -/
  | irregularities
  deriving DecidableEq, Repr

/-- Art. 15(7) and Art. 12(6)(c), (8): dismissal on a ground, on a proposal of two thirds of the
`n` members or of the Commission, by a two-thirds decision. -/
def dismissalValid (ground : Option DismissalGround) (proposers n : Nat) (byCommission : Bool)
    (yes : Nat) : Bool :=
  ground.isSome && (byCommission || decide (3 * proposers ≥ 2 * n)) &&
    passes .twoThirds n yes false

/-- Art. 15(7): no dismissal without a ground. -/
theorem dismissal_needs_ground (p n : Nat) (c : Bool) (yes : Nat) :
    dismissalValid none p n c yes = false := by
  simp [dismissalValid]

/-! ## Arts. 20, 21 and 30: financial and evaluation dates -/

/-- Art. 20(5): estimate for year `y + 1` sent to the Commission by 31 March of year `y`. -/
def estimateDeadline (y : Nat) : Date := ⟨y, 3, 31⟩

/-- Art. 20(10): opinion of a branch of the budgetary authority within six weeks. -/
def projectOpinionDeadline (notified : Date) : Date := notified.addDays 42

/-- Art. 21(2): provisional accounts of financial year `N` by 1 March of `N + 1`. -/
def provisionalAccountsDeadline (N : Nat) : Date := ⟨N + 1, 3, 1⟩

/-- Art. 21(3): transmission to the Court of Auditors by 31 March of `N + 1`. -/
def auditorsDeadline (N : Nat) : Date := ⟨N + 1, 3, 31⟩

/-- Art. 21(6): final accounts by 1 July of `N + 1`. -/
def finalAccountsDeadline (N : Nat) : Date := ⟨N + 1, 7, 1⟩

/-- Art. 21(8): reply to the Court of Auditors by 30 September (of `N + 1`, see Assumptions). -/
def replyDeadline (N : Nat) : Date := ⟨N + 1, 9, 30⟩

/-- Art. 21(10): discharge before 30 April of `N + 2`. -/
def dischargeBefore (N : Nat) : Date := ⟨N + 2, 4, 30⟩

/-- Helper for Art. 21: validity of a date given by its parts. -/
theorem valid_of {y m d : Nat} (hy : 1 ≤ y) (hm1 : 1 ≤ m) (hm2 : m ≤ 12) (hd1 : 1 ≤ d)
    (hd2 : d ≤ daysInMonth y m) : Date.Valid ⟨y, m, d⟩ :=
  ⟨hy, hm1, hm2, hd1, hd2⟩

/-- Helper for Art. 21: two valid dates compare as their keys. -/
theorem fixed_lt {y₁ m₁ d₁ y₂ m₂ d₂ : Nat} (h1 : Date.Valid ⟨y₁, m₁, d₁⟩)
    (h2 : Date.Valid ⟨y₂, m₂, d₂⟩)
    (h : y₁ * 10000 + m₁ * 100 + d₁ < y₂ * 10000 + m₂ * 100 + d₂) :
    (⟨y₁, m₁, d₁⟩ : Date) < ⟨y₂, m₂, d₂⟩ :=
  Date.toDays_lt_of_key_lt h1 h2 h

/-- Art. 21: for every financial year the deadlines come in order. -/
theorem budget_deadlines_ordered (N : Nat) :
    provisionalAccountsDeadline N < auditorsDeadline N ∧
      auditorsDeadline N < finalAccountsDeadline N ∧
      finalAccountsDeadline N < replyDeadline N ∧ replyDeadline N < dischargeBefore N := by
  unfold provisionalAccountsDeadline auditorsDeadline finalAccountsDeadline replyDeadline
    dischargeBefore
  refine ⟨?_, ?_, ?_, ?_⟩ <;> apply fixed_lt <;>
    first | omega | (apply valid_of <;> first | omega | simp [daysInMonth])

/-- Art. 30(3): the `k`-th evaluation (from 0) is due by 28 April of 2027 + 5k. -/
def evaluationDue (k : Nat) : Date := ⟨2027 + 5 * k, 4, 28⟩

/-- Art. 30(4): every second evaluation also assesses the results achieved. -/
def includesResultsAssessment (k : Nat) : Bool := k % 2 == 1

/-- Art. 30(3): evaluations are five years apart. -/
theorem evaluations_increasing (k : Nat) : evaluationDue k < evaluationDue (k + 1) := by
  unfold evaluationDue
  apply fixed_lt <;> first | omega | (apply valid_of <;> first | omega | simp [daysInMonth])

end EuLaw.Institutions.FundamentalRightsAgency
