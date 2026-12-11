import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2018/1726: the eu-LISA Agency

Regulation (EU) 2018/1726 of the European Parliament and of the Council of 14 November 2018 on
the European Union Agency for the Operational Management of Large-Scale IT Systems in the Area
of Freedom, Security and Justice (eu-LISA), and amending Regulation (EC) No 1987/2006 and Council
Decision 2007/533/JHA and repealing Regulation (EU) No 1077/2011, OJ L 295, 21.11.2018, p. 99,
ELI <http://data.europa.eu/eli/reg/2018/1726/oj>, CELEX 32018R1726.

## Version used

Consolidated version 02018R1726-20250128 (CELLAR), which includes:

* M1, Regulation (EU) 2019/816 (ECRIS-TCN): Art. 1(4), Art. 8a, Art. 19(1)(ee), (ff)(v), (lla),
  (mm)(iv), Art. 22(4), Art. 27(1)(da) and (3).
* M2 and M3, Regulations (EU) 2019/817 and 2019/818 (interoperability), with their corrigenda
  (OJ L 10, 15.1.2020): Art. 12, Art. 19(1)(eea), (ff)(vi), (hh), (mm)(v), Art. 27(1)(db).
* M4, Regulation (EU) 2022/850 (e-CODEX): Art. 1(4a), Art. 8b, Art. 27(1)(dc).
* M5, Regulation (EU) 2023/969 (JITs collaboration platform): Art. 1(4b), Art. 8c,
  Art. 27(1)(dd).
* M6, Regulation (EU) 2024/982 (Prum II): Art. 8d, Art. 19(1)(eeb).
* M7, Regulation (EU) 2025/12 (advance passenger information): Art. 13a (router for
  Regulations (EU) 2025/12 and 2025/13), Art. 17(3), Art. 19(1)(eec), Art. 27(1)(de).

CELLAR records no amending act after Regulation (EU) 2025/12, and the consolidated version is
dated the day that act entered into force, so it is up to date at 11 December 2026. The texts
of the amending acts themselves were not read in this run: the dates from which their tasks
apply are not modelled. References to repealed acts (Regulation (EU) No 603/2013 on Eurodac,
Regulation (EC) No 1987/2006 on SIS II) are kept as the consolidated text writes them.
Pending proposals were not checked against their text; none is modelled.

The ETIAS rules themselves (Regulation (EU) 2018/1240) are in `EuLaw.Migration.ETIAS`; this
module only says which tasks the Agency has for ETIAS (Art. 7). No module on the
interoperability Regulations 2019/817 and 2019/818 exists on `main`. CELLAR links no judgment
of the Court of Justice to this Regulation, and none is cited.

## Checked figures and rules

* Art. 1(3) to (5): the systems and components entrusted (SIS II, VIS, Eurodac; EES, DubliNet,
  ETIAS, ECRIS-TCN and the ECRIS reference implementation; e-CODEX; the JITs collaboration
  platform; other systems only if a Union act based on Arts. 67 to 89 TFEU so provides).
  Art. 1(6): systems exchange data only if a specific Union act so provides. Art. 1(7): the
  horizontal tasks of Arts. 12 to 16.
* Arts. 3 to 9, 8a to 8d and 13a: the task article of each system, the governing act, and the
  training tasks (none for the Prum II router and the API router); training of Schengen
  evaluation experts for SIS II, the VIS, the EES and ETIAS only.
* Art. 10: duplication of a system for 24/7 operation needs an independent impact assessment
  and cost-benefit analysis, consultation of the Commission and a positive Board decision.
* Art. 11: on EuroDomain systems the Commission keeps budget, acquisition and renewal and
  contractual matters; delivery, setting up, maintenance and monitoring may be outsourced;
  encryption keys may not (Art. 11(5)); outsourced entities never access operational data.
* Art. 12(2): the central repository holds only anonymised data; Art. 13: interoperability
  actions where a Union act stipulates it (Boolean inputs only).
* Art. 14(1): the systems whose research developments are monitored; Art. 14(3): reporting at
  least once a year.
* Art. 15: pilot projects need a specific and precise Commission request, the European
  Parliament and the Council informed at least three months before the request, a positive
  Board decision and a delegation agreement; appropriations for no more than two consecutive
  financial years. Proofs of concept: request of the Commission or the Council. Testing:
  positive Board decision.
* Art. 16(2): ad hoc support; Art. 16(4): a common IT component for a group of at least five
  Member States, with prior Commission approval, a positive Board decision, a delegation
  agreement and all costs borne by the participants; later participation.
* Art. 17(3) to (5): seat in Tallinn, technical site in Strasbourg, backup site in Sankt Johann
  im Pongau; simultaneous operation; a second site needs an impact assessment and cost-benefit
  analysis.
* Art. 18: the structure. Art. 19(1)(b) and (r): budget and single programming document by a
  two-thirds majority. Art. 19(1)(p), (q), (r), (s), (t) and Art. 44(2), (3): 31 January, before
  30 November, end of August, 1 July.
* Art. 20: one representative per Member State and two of the Commission, each with an
  alternate; four-year renewable terms; associated countries appoint one representative each.
* Art. 21: Chair and Deputy Chair from Member States fully bound by all the acts of the systems
  managed, elected by two thirds; four years, renewable once; the term ends with membership.
* Art. 22: at least two ordinary meetings a year; extra meetings on request of the Chair, the
  Commission, the Executive Director or one third of the voting members; observers (Art. 22(4)).
* Art. 23: majority of members with the right to vote; one vote each; only members from
  Member States bound by the act of a system vote on it; Denmark if it implements the act under
  Art. 4 of Protocol No 22; associated countries under Art. 42 arrangements; two thirds to find
  that a vote does not concern a system; the Chair's vote is cast by the alternate.
* Art. 25: appointment from at least three Commission candidates after an OJ call and a
  hearing of the European Parliament; five-year term, extended once for at most five years; no
  new selection after an extension; removal on a proposal of a majority of voting members or of
  the Commission; two thirds for appointment, extension and removal.
* Art. 26: Deputy Executive Director, at least three candidates proposed by the Executive
  Director, two thirds, five years extendable once for at most five.
* Art. 27: the nine named Advisory Groups, four-year renewable terms, the observers of
  Art. 27(3), incompatibility with the Board (Art. 27(4)), consensus or majority opinion
  (Art. 27(6)).
* Art. 28(4): no interim staff for sensitive financial duties.
* Art. 33(2): the single programming document and the annual activity report in all official
  languages (reusing `EuLaw.Institutions.OfficialJournal.officialLanguages`); Art. 34(5): reply
  in the language of the correspondence.
* Arts. 35 and 36: Regulation (EU) 2018/1725 applies; personal data only for operational
  management of entrusted systems or administrative tasks, where necessary. Art. 41(5): onward
  transmission needs a working arrangement and prior approval of the EDPS.
* Art. 39(1): evaluation by 12 December 2023 and every five years thereafter.
* Art. 45(9): two weeks for a branch of the budgetary authority to announce an opinion on a
  property project (computed with Regulation (EEC, Euratom) No 1182/71); absent a reply the
  Agency may proceed.
* Art. 46(2) and (3): balanced budget, six revenue sources.
* Art. 47: provisional accounts by 1 March, financial report and consolidation by 31 March,
  final accounts by 1 July, reply to the Court of Auditors by 30 September, publication by
  15 November of year N+1, discharge before 15 May of year N+2.
* Art. 56: an Executive Director extended under Regulation (EU) No 1077/2011 before
  11 December 2018 stays until 31 October 2022.
* Arts. 57 and 58: Regulation (EU) No 1077/2011 repealed; entry into force on the twentieth
  day after publication (11 December 2018) and application from 11 December 2018; the
  EPPO-related provisions from the date set under Art. 120(2) of Regulation (EU) 2017/1939
  (a parameter here).

## Assumptions

* "Majority of its members with the right to vote" (Art. 23(1)) counts members entitled to
  vote on the question, not votes cast: abstentions count against.
* "Two-thirds majority" is at least two thirds of the members entitled to vote.
* "Before 30 November" (Art. 19(1)(r), Art. 44(3)) and "before 15 May" (Art. 47(12)) end the
  day before; "by" a date includes that date.
* Commission representatives vote on every question (Art. 20(1), Art. 23(2)); Art. 23(3) only
  restricts members appointed by Member States.
* Denmark is "fully bound under Union law" (Art. 21(1)) only by acts it is bound by as Union
  law, not by acts it implements under Art. 4 of Protocol No 22.
* Whether an associated country votes is an input (Art. 23(4) and Art. 42 arrangements).
* For other systems (Art. 9), training is assumed to be due ("as appropriate").
* Art. 45(9) "within two weeks" is computed under Regulation No 1182/71 (Art. 3(2)(c), 3(4)).

## Doubts noted in the text

* Art. 23(1) saves "Article 25(8)", but the two-thirds rule for the Executive Director is in
  Art. 25(10); Art. 25(8) bars a new selection after an extension. The model applies
  Art. 25(10).
* Art. 1(5) refers to "paragraphs 3, 4 and 4a", not to paragraph 4b (JITs platform).
* Art. 14(1) does not list the ECRIS reference implementation, the Prum II router or the API
  router; the model follows the letter.
-/

namespace EuLaw.Migration.EuLISA

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 56 to 58) -/

/-- Art. 58: the Regulation was published in OJ L 295 of 21 November 2018. -/
def published : Date := ⟨2018, 11, 21⟩

/-- Art. 58, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 58, second paragraph: the Regulation applies from 11 December 2018. -/
def applicationDate : Date := ⟨2018, 12, 11⟩

/-- Art. 58: entry into force and application coincide on 11 December 2018. -/
theorem entryIntoForce_eq : entryIntoForce = applicationDate := by decide

/-- Art. 58, second paragraph: a provision applies at `d`. EPPO-related provisions (Art. 19(1)(x),
    Art. 24(3)(h) and (i), Art. 50(5), and Art. 50(1) as to Regulation (EU) 2017/1939) apply
    from `eppoDate`, the date set under Art. 120(2) of Regulation (EU) 2017/1939. -/
def applies (eppoRelated : Bool) (eppoDate d : Date) : Bool :=
  if eppoRelated then decide (eppoDate ≤ d) else decide (applicationDate ≤ d)

/-- Art. 56: end of the term of the Executive Director appointed under Regulation (EU)
    No 1077/2011; an extension decided before 11 December 2018 runs to 31 October 2022. -/
def transitionalDirectorEnd (originalEnd : Date) (extensionDecision : Option Date) : Date :=
  match extensionDecision with
  | some e => if e < applicationDate then ⟨2022, 10, 31⟩ else originalEnd
  | none => originalEnd

/-- Art. 57: Regulation (EU) No 1077/2011 is repealed, and references to it read as references
    to this Regulation. -/
def repealedAct : String := "Regulation (EU) No 1077/2011"

/-! ## Systems entrusted to the Agency (Arts. 1 to 9, 13a) -/

/-- Arts. 1(3) to 1(5), 8d and 13a: the large-scale IT systems and components of the Agency.
    `other act` is a system entrusted under Art. 1(5) by the Union act `act`. -/
inductive System where
  | sisII | vis | eurodac | ees | dubliNet | etias | ecrisTCN | ecrisRI | eCodex
  | jitsPlatform | pruemRouter | apiRouter
  | other (act : String)
  deriving DecidableEq, Repr

/-- Arts. 1(3) to 1(4b), 8d and 13a: the systems named in the Regulation. -/
def namedSystems : List System :=
  [.sisII, .vis, .eurodac, .ees, .dubliNet, .etias, .ecrisTCN, .ecrisRI, .eCodex,
   .jitsPlatform, .pruemRouter, .apiRouter]

/-- Art. 1: the kind of responsibility conferred. -/
inductive Mandate where
  /-- Art. 1(3): operational management. -/
  | operational
  /-- Art. 1(4) and 1(5): preparation, development or operational management. -/
  | preparationDevelopmentOrOperation
  /-- Art. 1(4a) and 1(4b): development and operational management, including technical
      evolutions. -/
  | developmentOperationEvolution
  /-- Arts. 8d and 13a: the tasks conferred by the router Regulations. -/
  | conferredTasks
  deriving DecidableEq, Repr

/-- Art. 1(3) to (5), Arts. 8d and 13a: the mandate for each system. -/
def mandate : System → Mandate
  | .sisII | .vis | .eurodac => .operational
  | .ees | .dubliNet | .etias | .ecrisTCN | .ecrisRI | .other _ =>
      .preparationDevelopmentOrOperation
  | .eCodex | .jitsPlatform => .developmentOperationEvolution
  | .pruemRouter | .apiRouter => .conferredTasks

/-- Arts. 3 to 9, 8a to 8d and 13a: the article setting the Agency's tasks for each system. -/
def taskArticle : System → String
  | .sisII => "Art. 3" | .vis => "Art. 4" | .eurodac => "Art. 5" | .ees => "Art. 6"
  | .etias => "Art. 7" | .dubliNet => "Art. 8" | .ecrisTCN | .ecrisRI => "Art. 8a"
  | .eCodex => "Art. 8b" | .jitsPlatform => "Art. 8c" | .pruemRouter => "Art. 8d"
  | .apiRouter => "Art. 13a" | .other _ => "Art. 9"

/-- Arts. 3(a) to 9 and 13a: the Union act conferring the tasks. -/
def governingAct : System → String
  | .sisII => "Regulation (EC) No 1987/2006 and Decision 2007/533/JHA"
  | .vis => "Regulation (EC) No 767/2008 and Decision 2008/633/JHA"
  | .eurodac => "Regulation (EU) No 603/2013"
  | .ees => "Regulation (EU) 2017/2226"
  | .etias => "Regulation (EU) 2018/1240"
  | .dubliNet => "Article 18 of Regulation (EC) No 1560/2003"
  | .ecrisTCN | .ecrisRI => "Regulation (EU) 2019/816"
  | .eCodex => "Regulation (EU) 2022/850"
  | .jitsPlatform => "Regulation (EU) 2023/969"
  | .pruemRouter => "Regulation (EU) 2024/982"
  | .apiRouter => "Regulations (EU) 2025/12 and (EU) 2025/13"
  | .other act => act

/-- Arts. 3(b) to 9: the Agency has training tasks on the technical use of the system. Arts. 8d
    and 13a confer none for the routers; Art. 9 says "as appropriate" (assumed due). -/
def trainingTask : System → Bool
  | .pruemRouter | .apiRouter => false
  | _ => true

/-- Arts. 3(b), 4(b), 6(b) and 7(b): training of experts for Schengen evaluation. -/
def schengenEvaluationTraining : System → Bool
  | .sisII | .vis | .ees | .etias => true
  | _ => false

/-- Art. 1(5): another system may be entrusted only if a Union act based on Arts. 67 to 89
    TFEU so provides. -/
def mayEntrustOther (providedByUnionAct basedOnTitleV : Bool) : Bool :=
  providedByUnionAct && basedOnTitleV

/-- Art. 1(6): systems exchange data or share information only if a specific Union act so
    provides. -/
def mayExchangeData (specificUnionAct : Bool) : Bool := specificUnionAct

/-- Art. 1(7): the horizontal tasks of the Agency. -/
inductive HorizontalTask where
  | dataQuality | interoperability | research | pilots | support
  deriving DecidableEq, Repr

/-- Art. 1(7)(a) to (e): the article governing each horizontal task. -/
def HorizontalTask.article : HorizontalTask → String
  | .dataQuality => "Art. 12" | .interoperability => "Art. 13" | .research => "Art. 14"
  | .pilots => "Art. 15" | .support => "Art. 16"

/-- Art. 13: the Agency develops interoperability actions where a Union act stipulates it. -/
def interoperabilityDuty (stipulatedByUnionAct : Bool) : Bool := stipulatedByUnionAct

/-- Art. 12(2): the central repository for reporting and statistics holds only anonymised
    data. -/
def repositoryMayHold (anonymised : Bool) : Bool := anonymised

/-- Art. 14(1): systems whose research developments the Agency monitors (by the letter). -/
def researchMonitored : System → Bool
  | .ecrisRI | .pruemRouter | .apiRouter => false
  | _ => true

/-- Art. 14(3): the Agency reports on research at least once a year. -/
def researchReportingOk (reportsInYear : Nat) : Bool := 1 ≤ reportsInYear

/-- Art. 9: Schengen-evaluation training implies training on the technical use. -/
theorem schengen_implies_training (s : System) (h : schengenEvaluationTraining s = true) :
    trainingTask s = true := by
  cases s <;> simp_all [schengenEvaluationTraining, trainingTask]

/-- Arts. 8d and 13a: the only systems without training tasks are the two routers. -/
theorem training_false_iff (s : System) :
    trainingTask s = false ↔ s = .pruemRouter ∨ s = .apiRouter := by
  cases s <;> simp [trainingTask]

/-- Art. 1: twelve systems or components are named. -/
theorem namedSystems_length : namedSystems.length = 12 := rfl

/-- Art. 1(5): no Union act, no new system. -/
theorem no_act_no_entrustment (b : Bool) : mayEntrustOther false b = false := rfl

/-! ## Technical solutions and communication infrastructure (Arts. 10, 11) -/

/-- Art. 10: a duplication of a system or of components for 24/7 operation. -/
def duplicationAllowed (impactAssessment costBenefit commissionConsulted boardPositive : Bool) :
    Bool :=
  impactAssessment && costBenefit && commissionConsulted && boardPositive

/-- Art. 11: tasks relating to the communication infrastructure. -/
inductive CommTask where
  | budget | acquisitionRenewal | contractual | operationalManagement | security
  | encryptionKeys | delivery | settingUp | maintenance | monitoring
  deriving DecidableEq, Repr

/-- Art. 11(1): who is responsible. -/
inductive Responsible where
  | agency | commission | shared
  deriving DecidableEq, Repr

/-- Art. 11(1): for systems using the EuroDomain, the Commission keeps budget, acquisition and
    renewal and contractual matters, and operational management and security are divided as
    the system's act provides; otherwise the Agency carries out every task. -/
def commResponsible (euroDomain : Bool) : CommTask → Responsible
  | .budget | .acquisitionRenewal | .contractual => if euroDomain then .commission else .agency
  | .operationalManagement | .security => if euroDomain then .shared else .agency
  | _ => .agency

/-- Art. 11(4) and (5): tasks that may be entrusted to external private-sector entities. -/
def mayOutsource : CommTask → Bool
  | .delivery | .settingUp | .maintenance | .monitoring => true
  | _ => false

/-- Art. 11(4), second subparagraph: outsourced entities have no access to operational data. -/
def privateEntityMayAccessOperationalData : Bool := false

/-- Art. 11(5): encryption keys stay with the Agency. -/
theorem encryptionKeys_not_outsourced : mayOutsource .encryptionKeys = false := rfl

/-- Art. 11(1): encryption key management is the Agency's even on EuroDomain systems. -/
theorem encryptionKeys_agency (e : Bool) : commResponsible e .encryptionKeys = .agency := rfl

/-! ## Pilot projects, proofs of concept and testing (Art. 15) -/

/-- Art. 15(1): a Commission request for a pilot project. -/
structure PilotRequest where
  /-- Art. 15(1): date the Commission informed the European Parliament and the Council. -/
  informed : Date
  /-- Art. 15(1): date of the request. -/
  request : Date
  /-- Art. 15(1): the request is specific and precise. -/
  specificAndPrecise : Bool
  /-- Art. 15(1): positive decision of the Management Board. -/
  boardPositive : Bool
  /-- Art. 15(1): a delegation agreement. -/
  delegationAgreement : Bool
  deriving DecidableEq, Repr

/-- Art. 15(1): the Agency may be entrusted with the pilot project. -/
def pilotAllowed (r : PilotRequest) : Bool :=
  r.specificAndPrecise && r.boardPositive && r.delegationAgreement &&
    decide (r.informed.addMonths 3 ≤ r.request)

/-- Art. 15(2): appropriations for no more than two consecutive financial years. -/
def pilotAppropriationsOk (firstYear lastYear : Nat) : Bool :=
  firstYear ≤ lastYear && lastYear - firstYear + 1 ≤ 2

/-- Art. 15(3): who may request a proof of concept. -/
inductive Requester where
  | commission | council | memberState
  deriving DecidableEq, Repr

/-- Art. 15(3): budget implementation tasks for proofs of concept. -/
def proofOfConceptAllowed (by_ : Requester) (epInformed boardPositive delegation : Bool) : Bool :=
  (by_ == .commission || by_ == .council) && epInformed && boardPositive && delegation

/-- Art. 15(4): testing activities need a positive Board decision. -/
def testingAllowed (boardPositive : Bool) : Bool := boardPositive

/-- Art. 15(1): an allowed request comes after the information of Parliament and Council. -/
theorem pilot_informed_first (r : PilotRequest) (hv : r.informed.Valid)
    (h : pilotAllowed r = true) : r.informed ≤ r.request := by
  simp only [pilotAllowed, Bool.and_eq_true, decide_eq_true_eq] at h
  have h1 := Date.toDays_le_addMonths hv 3
  have h2 : (r.informed.addMonths 3).toDays ≤ r.request.toDays := h.2
  show r.informed.toDays ≤ r.request.toDays
  omega

/-- Art. 15(1): without the Board there is no pilot project. -/
theorem pilot_needs_board (r : PilotRequest) (h : r.boardPositive = false) :
    pilotAllowed r = false := by
  simp [pilotAllowed, h]

/-- Art. 15(2): three financial years are too many. -/
theorem pilot_three_years : pilotAppropriationsOk 2026 2028 = false := rfl

/-- Art. 15(3): a Member State cannot request a proof of concept. -/
theorem poc_memberState (a b c : Bool) : proofOfConceptAllowed .memberState a b c = false := rfl

/-! ## Support to Member States and the Commission (Art. 16) -/

/-- Art. 16(2): outcome of a Member State's request for ad hoc support. -/
inductive AdHocOutcome where
  | transmittedToAgency | memberStateInformedNegative
  deriving DecidableEq, Repr

/-- Art. 16(2): the Commission transmits the request if it assesses that extraordinary
    security or migratory needs require it; otherwise the Member State is informed. -/
def adHocSupport (commissionPositive : Bool) : AdHocOutcome :=
  if commissionPositive then .transmittedToAgency else .memberStateInformedNegative

/-- Art. 16(4): a common IT component for a group of Member States. -/
structure CommonComponent where
  /-- Art. 16(4): number of requesting Member States. -/
  requesting : Nat
  /-- Art. 16(4), third subparagraph: prior approval of the Commission. -/
  commissionApproval : Bool
  /-- Art. 16(4), third subparagraph: positive decision of the Management Board. -/
  boardPositive : Bool
  /-- Art. 16(4), fourth subparagraph: a delegation agreement. -/
  delegationAgreement : Bool
  /-- Art. 16(4), fourth subparagraph: all costs covered by the participating Member States. -/
  costsCovered : Bool
  deriving DecidableEq, Repr

/-- Art. 16(4): the minimum group of Member States. -/
def minimumGroup : Nat := 5

/-- Art. 16(4): the Agency may be entrusted with the common IT component. -/
def commonComponentAllowed (c : CommonComponent) : Bool :=
  decide (minimumGroup ≤ c.requesting) && c.commissionApproval && c.boardPositive &&
    c.delegationAgreement && c.costsCovered

/-- Art. 16(4), fifth subparagraph: another Member State joins a common IT solution. -/
def mayJoinCommonComponent (agreementProvides commissionApproval boardPositive : Bool) : Bool :=
  agreementProvides && commissionApproval && boardPositive

/-- Art. 16(4): more requesting Member States never hurts. -/
theorem commonComponent_mono (c : CommonComponent) (n : Nat) (hn : c.requesting ≤ n)
    (h : commonComponentAllowed c = true) :
    commonComponentAllowed { c with requesting := n } = true := by
  simp only [commonComponentAllowed, Bool.and_eq_true] at h ⊢
  obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := h
  have h1' : minimumGroup ≤ c.requesting := of_decide_eq_true h1
  exact ⟨⟨⟨⟨decide_eq_true (Nat.le_trans h1' hn), h2⟩, h3⟩, h4⟩, h5⟩

/-- Art. 16(4): four Member States are not enough. -/
theorem four_not_enough (c : CommonComponent) (h : c.requesting = 4) :
    commonComponentAllowed c = false := by
  simp [commonComponentAllowed, minimumGroup, h]

/-! ## Seat and technical sites (Art. 17) -/

/-- Art. 17(3): the Agency's locations. -/
inductive Site where
  | tallinn | strasbourg | sanktJohann
  deriving DecidableEq, Repr

/-- Art. 17(3): the role of each location. -/
inductive SiteRole where
  | seat | technicalSite | backupSite
  deriving DecidableEq, Repr

/-- Art. 17(3): Tallinn is the seat, Strasbourg the technical site, Sankt Johann im Pongau the
    backup site. -/
def Site.role : Site → SiteRole
  | .tallinn => .seat | .strasbourg => .technicalSite | .sanktJohann => .backupSite

/-- Art. 17(3): the host Member State of each location. -/
def Site.country : Site → String
  | .tallinn => "Estonia" | .strasbourg => "France" | .sanktJohann => "Austria"

/-- Art. 17(3), second subparagraph: the development and operational management tasks of
    Art. 1(4) and (5), Arts. 3 to 9, 11 and 13a are carried out in Strasbourg. -/
def taskSite (_ : System) : Site := .strasbourg

/-- Art. 17(4): both sites may run the systems simultaneously if the backup site stays able to
    ensure their operation on failure. -/
def simultaneousOperationOk (backupStillCapable : Bool) : Bool := backupStillCapable

/-- Art. 17(5): a second technical site in Strasbourg or Sankt Johann im Pongau. -/
def secondSiteJustified (site : Site) (impactAssessment costBenefit : Bool) : Bool :=
  site != .tallinn && impactAssessment && costBenefit

/-- Art. 17(3): every system task is carried out at the technical site, in France. -/
theorem taskSite_technical (s : System) :
    (taskSite s).role = .technicalSite ∧ (taskSite s).country = "France" := ⟨rfl, rfl⟩

/-- Art. 17(5): no second site in Tallinn under that provision. -/
theorem no_second_site_tallinn (a b : Bool) : secondSiteJustified .tallinn a b = false := rfl

/-! ## Management Board: composition and voting (Arts. 19 to 23) -/

/-- Art. 20(1): the Commission has two representatives. -/
def commissionRepresentatives : Nat := 2

/-- Art. 20(1): members with a right to vote under Art. 23, given the number of Member States
    (27 at 11 December 2026), not counting associated countries (Art. 20(4)). -/
def boardMembers (memberStates : Nat) : Nat := memberStates + commissionRepresentatives

/-- Art. 20(3): term of office of members and alternates, in months, renewable. -/
def memberTermMonths : Nat := 48

/-- Art. 20(1) and (4): who appointed a member of the Management Board. -/
inductive Appointer where
  /-- A Member State; `denmark` marks Denmark (Art. 23(3), second subparagraph). -/
  | memberState (denmark : Bool)
  | commission
  /-- Art. 20(4): a country associated with Schengen, Dublin and Eurodac. -/
  | associated
  deriving DecidableEq, Repr

/-- Art. 23: the question put to the vote. -/
inductive Question where
  | general
  | concerns (s : System)
  deriving DecidableEq, Repr

/-- Arts. 20 and 23: a member of the Management Board. -/
structure Member where
  /-- Art. 20(1), (4): who appointed the member. -/
  appointer : Appointer
  /-- Art. 23(3): the Member State is bound under Union law by the act governing the system. -/
  bound : System → Bool
  /-- Art. 23(3), second subparagraph: Denmark decided under Art. 4 of Protocol No 22 to
      implement the act governing the system. -/
  implements : System → Bool
  /-- Arts. 23(4) and 42: the association arrangement gives a vote on the question. -/
  arrangementVote : Question → Bool

/-- Art. 23(2) to (4): the member may vote on the question. -/
def Member.mayVote (m : Member) (q : Question) : Bool :=
  match m.appointer, q with
  | .commission, _ => true
  | .memberState _, .general => true
  | .memberState dk, .concerns s => m.bound s || (dk && m.implements s)
  | .associated, q => m.arrangementVote q

/-- Art. 23(1): number of members with the right to vote on the question. -/
def entitled (board : List Member) (q : Question) : Nat :=
  (board.filter (fun m => m.mayVote q)).length

/-- Art. 23(6): who casts the vote of a seat. -/
inductive Voter where
  | member | alternate
  deriving DecidableEq, Repr

/-- Art. 23(6) and Art. 20(2): the Chair (or the Deputy Chair replacing the Chair) does not vote;
    the alternate exercises the right instead, so the seat still counts. -/
def voterForSeat (chairing : Bool) : Voter := if chairing then .alternate else .member

/-- Art. 23: the majorities used by the Management Board. -/
inductive Majority where
  /-- Art. 23(1): a majority of members with the right to vote. -/
  | simple
  /-- Arts. 19(1)(b), (r), 21(1), 23(5), 25(10), 26(2), (3), 44(3): two thirds. -/
  | twoThirds
  deriving DecidableEq, Repr

/-- Art. 23(1): `votesFor` out of `entitledMembers` reaches the majority. -/
def Majority.passes : Majority → Nat → Nat → Bool
  | .simple, v, e => decide (e < 2 * v)
  | .twoThirds, v, e => decide (2 * e ≤ 3 * v)

/-- Art. 23(1): the least number of votes in favour needed. -/
def Majority.minVotes : Majority → Nat → Nat
  | .simple, e => e / 2 + 1
  | .twoThirds, e => (2 * e + 2) / 3

/-- Art. 23: decisions with a special majority. -/
inductive Decision where
  | budget | singleProgramming | electChair
  | appointDirector | extendDirector | removeDirector
  | appointDeputy | extendDeputy | dismissDeputy
  | notConcerningSystem
  | other
  deriving DecidableEq, Repr

/-- Art. 23(1) and the provisions it saves: Arts. 19(1)(b) and (r), 21(1), 23(5), 25(10) (cited
    as 25(8) in Art. 23(1)), 26(2) and (3), 44(3); every other decision by simple majority. -/
def Decision.majority : Decision → Majority
  | .other => .simple
  | _ => .twoThirds

/-- Art. 23: a decision is adopted with `votesFor` votes on question `q`. -/
def adopted (d : Decision) (board : List Member) (q : Question) (votesFor : Nat) : Bool :=
  decide (votesFor ≤ entitled board q) && d.majority.passes votesFor (entitled board q)

/-- Art. 21(1): the member may be elected Chair or Deputy Chair: appointed by a Member State
    fully bound under Union law by the acts of all the systems managed. -/
def chairEligible (managed : List System) (m : Member) : Bool :=
  match m.appointer with
  | .memberState _ => managed.all m.bound
  | _ => false

/-- Helper for Art. 21(2): a date capped by an earlier end of membership. -/
def capAt (base : Date) : Option Date → Date
  | some e => if e < base then e else base
  | none => base

/-- Art. 21(2): end of a Chair's term (four years, renewable once), cut short when the
    membership ends. -/
def chairTermEnd (start : Date) (renewed : Bool) (membershipEnds : Option Date) : Date :=
  capAt (start.addMonths (if renewed then 96 else 48)) membershipEnds

/-- Art. 22(3): an extra meeting is convened. -/
def extraMeeting (chair commission director : Bool) (requesting votingMembers : Nat) : Bool :=
  chair || commission || director || decide (votingMembers ≤ 3 * requesting)

/-- Art. 22(3): at least two ordinary meetings a year. -/
def ordinaryMeetingsOk (meetings : Nat) : Bool := 2 ≤ meetings

/-- European bodies that may observe Board meetings (Art. 22(4)) or sit in Advisory Groups
    (Art. 27(3)). -/
inductive Body where
  | europol | eurojust | ebcg | eppo
  deriving DecidableEq, Repr

/-- Art. 22(4): the agenda items that open the Board to observers. -/
inductive Topic where
  | sisDecision2007_533 | sisReg2016_1624 | visDecision2008_633 | eurodac603 | ees | etias
  | ecris2019_816 | interoperability
  deriving DecidableEq, Repr

/-- Art. 22(4): the bodies that may attend as observers on the topic. -/
def boardObservers : Topic → List Body
  | .sisDecision2007_533 => [.europol, .eurojust]
  | .sisReg2016_1624 => [.ebcg]
  | .visDecision2008_633 => [.europol]
  | .eurodac603 => [.europol]
  | .ees => [.europol]
  | .etias => [.europol, .ebcg]
  | .ecris2019_816 => [.eurojust, .europol, .eppo]
  | .interoperability => [.europol, .eurojust, .ebcg]

/-- Helper for Art. 23(1): the majority test matches the minimum number of votes. -/
theorem passes_iff_minVotes (m : Majority) (v e : Nat) :
    m.passes v e = true ↔ m.minVotes e ≤ v := by
  cases m <;> simp [Majority.passes, Majority.minVotes] <;> omega

/-- Art. 23: two thirds of a non-empty Board is also a majority. -/
theorem twoThirds_simple {v e : Nat} (he : 0 < e) (h : Majority.twoThirds.passes v e = true) :
    Majority.simple.passes v e = true := by
  simp [Majority.passes] at *
  omega

/-- Art. 23: more votes in favour never defeat a decision. -/
theorem passes_mono (m : Majority) {v w e : Nat} (hvw : v ≤ w) (h : m.passes v e = true) :
    m.passes w e = true := by
  cases m <;> simp [Majority.passes] at * <;> omega

/-- Art. 23(1) counterexample: a simple majority does not imply two thirds. -/
theorem simple_not_twoThirds :
    Majority.simple.passes 15 29 = true ∧ Majority.twoThirds.passes 15 29 = false := by decide

/-- Art. 23(1): with 27 Member States and 2 Commission members, 15 and 20 votes are needed. -/
theorem thresholds_29 :
    boardMembers 27 = 29 ∧ Majority.simple.minVotes 29 = 15 ∧
      Majority.twoThirds.minVotes 29 = 20 := by decide

/-- Art. 23(1): the number of voters never exceeds the Board. -/
theorem entitled_le (b : List Member) (q : Question) : entitled b q ≤ b.length :=
  List.length_filter_le _ _

/-- Art. 23(2): Commission representatives vote on every question. -/
theorem commission_votes (m : Member) (h : m.appointer = .commission) (q : Question) :
    m.mayVote q = true := by
  simp [Member.mayVote, h]

/-- Art. 23(3): a non-Danish Member State not bound by a system's act does not vote on it. -/
theorem unbound_no_vote (m : Member) (s : System) (h : m.appointer = .memberState false)
    (hb : m.bound s = false) : m.mayVote (.concerns s) = false := by
  simp [Member.mayVote, h, hb]

/-- Art. 23(3), second subparagraph: Denmark votes on a system whose act it implements. -/
theorem denmark_optIn (m : Member) (s : System) (h : m.appointer = .memberState true)
    (hi : m.implements s = true) : m.mayVote (.concerns s) = true := by
  simp [Member.mayVote, h, hi]

/-- Art. 21(1): the Commission cannot chair the Board. -/
theorem commission_not_chair (l : List System) (m : Member) (h : m.appointer = .commission) :
    chairEligible l m = false := by
  simp [chairEligible, h]

/-- Art. 21(1): a Chair is eligible for any subset of the systems. -/
theorem chairEligible_sublist {l l' : List System} (m : Member) (hs : ∀ x ∈ l', x ∈ l)
    (h : chairEligible l m = true) : chairEligible l' m = true := by
  unfold chairEligible at *
  split at h
  · simp only [List.all_eq_true] at *
    exact fun x hx => h x (hs x hx)
  · contradiction

/-- Helper for Art. 21(2): the cap never moves the date later. -/
theorem capAt_le (base : Date) (e : Option Date) : (capAt base e).toDays ≤ base.toDays := by
  cases e with
  | none => exact Nat.le_refl _
  | some x =>
    show (if x < base then x else base).toDays ≤ base.toDays
    by_cases hx : x < base
    · simp only [hx, ↓reduceIte]; exact Nat.le_of_lt hx
    · simp only [hx, ↓reduceIte]; exact Nat.le_refl _

/-- Art. 21(2): a Chair's term never runs past its renewed maximum. -/
theorem chairTermEnd_le (start : Date) (r : Bool) (e : Option Date) :
    (chairTermEnd start r e).toDays ≤
      (start.addMonths (if r then 96 else 48)).toDays :=
  capAt_le _ _

/-- Art. 22(4): the EPPO observes only questions on Regulation (EU) 2019/816. -/
theorem eppo_only_ecris (t : Topic) (h : Body.eppo ∈ boardObservers t) :
    t = .ecris2019_816 := by
  cases t <;> simp [boardObservers] at h ⊢

/-- Art. 23: every special decision requires two thirds. -/
theorem special_twoThirds (d : Decision) (h : d ≠ .other) : d.majority = .twoThirds := by
  cases d <;> simp_all [Decision.majority]

/-! ## Executive Director and Deputy (Arts. 24 to 26) -/

/-- Art. 25(5) and 26(3): the basic term, in months. -/
def directorTermMonths : Nat := 60

/-- Art. 25(6) and 26(3): the longest extension, granted once, in months. -/
def maxExtensionMonths : Nat := 60

/-- Arts. 25 and 26: the term of the Executive Director or the Deputy Executive Director. -/
structure DirectorTerm where
  /-- Art. 25(5): start of the term. -/
  start : Date
  /-- Art. 25(6): length of the single extension in months (0 if none). -/
  extensionMonths : Nat
  deriving DecidableEq, Repr

/-- Art. 25(6): the extension is at most five years. -/
def DirectorTerm.lawful (t : DirectorTerm) : Bool := t.extensionMonths ≤ maxExtensionMonths

/-- Art. 25(5) and (6): total months in office. -/
def DirectorTerm.totalMonths (t : DirectorTerm) : Nat := directorTermMonths + t.extensionMonths

/-- Art. 25(5) and (6): end of the term. -/
def DirectorTerm.endDate (t : DirectorTerm) : Date := t.start.addMonths t.totalMonths

/-- Art. 25(8): an Executive Director whose term was extended may not take part in another
    selection procedure for the post. -/
def mayApplyAgain (extended : Bool) : Bool := !extended

/-- Art. 25(1) to (4): an appointment of the Executive Director. -/
structure Appointment where
  /-- Art. 25(1): number of candidates on the Commission's list. -/
  candidates : Nat
  /-- Art. 25(1): call for expressions of interest published in the Official Journal. -/
  callInOJ : Bool
  /-- Art. 25(2): the candidates were heard by the European Parliament's committee. -/
  hearing : Bool
  /-- Art. 25(2): the Parliament's preferred candidate, if any (index in the list). -/
  preferred : Option Nat
  /-- Art. 25(3): the candidate appointed (index in the list). -/
  appointed : Nat
  /-- Art. 25(4): the Parliament and the Council were informed in writing of a departure from
      the preferred candidate. -/
  informedInWriting : Bool
  deriving DecidableEq, Repr

/-- Art. 25(1) to (4) and (10): the appointment is lawful with `votesFor` of `entitledMembers`. -/
def appointmentLawful (a : Appointment) (votesFor entitledMembers : Nat) : Bool :=
  decide (3 ≤ a.candidates) && a.callInOJ && a.hearing && decide (a.appointed < a.candidates) &&
    (match a.preferred with
     | some p => p == a.appointed || a.informedInWriting
     | none => true) &&
    Majority.twoThirds.passes votesFor entitledMembers

/-- Art. 25(7): the hearing on an extension takes place within the month before it. -/
def extensionHearingOk (hearing extension : Date) : Bool :=
  decide (hearing ≤ extension) && decide (extension ≤ hearing.addMonths 1)

/-- Art. 25(9) and (10): removal of the Executive Director. -/
def removalLawful (proposalByMajority proposalByCommission : Bool)
    (votesFor entitledMembers : Nat) : Bool :=
  (proposalByMajority || proposalByCommission) &&
    Majority.twoThirds.passes votesFor entitledMembers

/-- Art. 26(2): the Executive Director proposes at least three candidates for Deputy. -/
def deputyListOk (candidates : Nat) : Bool := 3 ≤ candidates

/-- Art. 24(5): a local office in a Member State. -/
def localOfficeAllowed (commission board hostState technicalActivities : Bool) : Bool :=
  commission && board && hostState && !technicalActivities

/-- Art. 25(6): a lawful term lasts at most ten years. -/
theorem total_le_ten_years (t : DirectorTerm) (h : t.lawful = true) : t.totalMonths ≤ 120 := by
  have h' : t.extensionMonths ≤ maxExtensionMonths := of_decide_eq_true h
  simp only [DirectorTerm.totalMonths, directorTermMonths, maxExtensionMonths] at h' ⊢
  omega

/-- Art. 25(5): every term lasts at least five years. -/
theorem total_ge_five_years (t : DirectorTerm) : 60 ≤ t.totalMonths := by
  simp only [DirectorTerm.totalMonths, directorTermMonths]
  omega

/-- Art. 25(1): two candidates are not enough. -/
theorem two_candidates_unlawful (a : Appointment) (h : a.candidates = 2) (v e : Nat) :
    appointmentLawful a v e = false := by
  simp [appointmentLawful, h]

/-! ## Advisory Groups (Art. 27) -/

/-- Art. 27(1): the Advisory Groups. -/
inductive AdvisoryGroup where
  | sisII | vis | eurodac | eesEtias | ecrisTCN | interoperability | eCodex | jitsPlatform
  | apiPnr
  | other (act : String)
  deriving DecidableEq, Repr

/-- Art. 27(1)(a) to (de): the named Advisory Groups. -/
def namedGroups : List AdvisoryGroup :=
  [.sisII, .vis, .eurodac, .eesEtias, .ecrisTCN, .interoperability, .eCodex, .jitsPlatform,
   .apiPnr]

/-- Art. 27(2): term of office of Advisory Group members, in months, renewable. -/
def groupTermMonths : Nat := 48

/-- Art. 27(3): the bodies that may each appoint a representative to the group. -/
def groupRepresentatives : AdvisoryGroup → List Body
  | .sisII => [.europol, .eurojust, .ebcg]
  | .vis | .eurodac => [.europol]
  | .eesEtias => [.europol, .ebcg]
  | .ecrisTCN => [.eurojust, .europol, .eppo]
  | .interoperability => [.europol, .eurojust, .ebcg]
  | _ => []

/-- Art. 27(4): a Board member or alternate may not sit in an Advisory Group. -/
def mayJoinGroup (boardMemberOrAlternate : Bool) : Bool := !boardMemberOrAlternate

/-- Art. 27(6): the group has an opinion: by consensus, or the reasoned position of the
    majority of members. -/
def groupOpinion (consensus : Bool) (inFavour members : Nat) : Bool :=
  consensus || Majority.simple.passes inFavour members

/-- Art. 27(1): nine Advisory Groups are named. -/
theorem namedGroups_length : namedGroups.length = 9 := rfl

/-- Art. 27(3): only the ECRIS-TCN group takes an EPPO representative. -/
theorem eppo_group (g : AdvisoryGroup) (h : Body.eppo ∈ groupRepresentatives g) :
    g = .ecrisTCN := by
  cases g <;> simp [groupRepresentatives] at h ⊢

/-! ## Staff, languages and data protection (Arts. 28, 33 to 36, 41) -/

/-- Art. 28(4): interim staff may not perform sensitive financial duties. -/
def interimStaffAllowed (sensitiveFinancial : Bool) : Bool := !sensitiveFinancial

/-- Art. 33(2): documents of the Agency. -/
inductive Document where
  | singleProgramming | annualActivityReport | other
  deriving DecidableEq, Repr

/-- Art. 33(2) and (3): languages in which the document must be produced; other documents
    follow the working-language decision of the Board. -/
def requiredLanguages : Document → List EuLaw.Institutions.OfficialJournal.Language
  | .singleProgramming | .annualActivityReport => EuLaw.Institutions.OfficialJournal.officialLanguages
  | .other => []

/-- Art. 34(5): the answer is in the language of the correspondence. -/
def replyLanguage (l : EuLaw.Institutions.OfficialJournal.Language) :
    EuLaw.Institutions.OfficialJournal.Language := l

/-- Art. 36(1): purposes of processing personal data. -/
inductive Purpose where
  | operationalManagement | administrative | other
  deriving DecidableEq, Repr

/-- Art. 36(1): the Agency may process personal data. -/
def mayProcess (p : Purpose) (necessary : Bool) : Bool :=
  match p with
  | .other => false
  | _ => necessary

/-- Art. 35(1) and 36(2): the data protection rules that apply. -/
def applicableRules : Purpose → List String
  | .operationalManagement =>
      ["Regulation (EU) 2018/1725", "the data protection provisions of the system's act"]
  | _ => ["Regulation (EU) 2018/1725"]

/-- Art. 41(5): onward transmission of personal data to a Union body needs a specific working
    arrangement and the prior approval of the European Data Protection Supervisor. -/
def onwardTransmissionAllowed (workingArrangement edpsApproval : Bool) : Bool :=
  workingArrangement && edpsApproval

/-- Art. 33(2): the single programming document is produced in all 24 official languages. -/
theorem spd_languages : (requiredLanguages .singleProgramming).length = 24 := by decide

/-- Art. 36(1): no purpose outside the two listed. -/
theorem other_purpose_barred (b : Bool) : mayProcess .other b = false := rfl

/-- Art. 41(5): no onward transmission without the EDPS. -/
theorem no_edps_no_transfer (w : Bool) : onwardTransmissionAllowed w false = false := by
  cases w <;> rfl

/-! ## Evaluation and budget (Arts. 39, 44 to 47) -/

/-- Art. 39(1): the `k`-th evaluation is due by 12 December 2023 + 5k. -/
def evaluationDue (k : Nat) : Date := ⟨2023 + 5 * k, 12, 12⟩

/-- Arts. 19(1), 44 and 47: the annual steps of the budget and programming cycle for financial
    year `N`. -/
inductive Step where
  | draftProgramming | programmingAdopted | interimReport | provisionalAccounts
  | financialReport | activityReport | finalAccounts | courtReply | accountsPublished
  | discharge
  deriving DecidableEq, Repr

/-- Arts. 19(1)(q), (r), (s), (t), 44(2), (3) and 47(3) to (12): last day for each step of
    financial year `n` (the programming steps fall in year `n - 1`, the accounts in `n + 1`). -/
def Step.deadline (n : Nat) : Step → Date
  | .draftProgramming => ⟨n - 1, 1, 31⟩
  | .programmingAdopted => ⟨n - 1, 11, 29⟩
  | .interimReport => ⟨n, 8, 31⟩
  | .provisionalAccounts => ⟨n + 1, 3, 1⟩
  | .financialReport => ⟨n + 1, 3, 31⟩
  | .activityReport => ⟨n + 1, 7, 1⟩
  | .finalAccounts => ⟨n + 1, 7, 1⟩
  | .courtReply => ⟨n + 1, 9, 30⟩
  | .accountsPublished => ⟨n + 1, 11, 15⟩
  | .discharge => ⟨n + 2, 5, 14⟩

/-- Arts. 19(1), 44 and 47: the step was taken in time. -/
def Step.onTime (s : Step) (n : Nat) (done : Date) : Bool := decide (done ≤ s.deadline n)

/-- Art. 45(9): the last day for a branch of the budgetary authority to announce an opinion on
    a project received on `receipt` (two weeks, Regulation No 1182/71). -/
def opinionNoticeDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.weeks 2)

/-- Art. 45(9): absent a notice, the Agency may proceed with the project on `today`. -/
def mayProceed (hol : List Date) (receipt today : Date) (noticeGiven : Bool) : Bool :=
  !noticeGiven && decide (opinionNoticeDeadline hol receipt < today.toDays)

/-- Art. 46(3): the revenue of the Agency. -/
inductive Revenue where
  | unionContribution | associatedCountries | delegationAgreements | memberStateServices
  | costRecovery | voluntary
  deriving DecidableEq, Repr

/-- Art. 46(2): the budget is balanced. -/
def balanced (revenue expenditure : Nat) : Bool := revenue == expenditure

/-- Art. 39(1): evaluations come every five years. -/
theorem evaluation_step (k : Nat) :
    (evaluationDue (k + 1)).year = (evaluationDue k).year + 5 := by
  simp [evaluationDue]
  omega

/-- Arts. 19(1)(q) and (r): the draft programming precedes its adoption. -/
theorem draft_before_adoption (n : Nat) :
    (Step.draftProgramming.deadline n).key < (Step.programmingAdopted.deadline n).key := by
  simp [Step.deadline, Date.key]

/-- Arts. 44(3) and 19(1)(s): the programming is adopted before the year it covers. -/
theorem adoption_before_interim (n : Nat) (h : 1 ≤ n) :
    (Step.programmingAdopted.deadline n).key < (Step.interimReport.deadline n).key := by
  simp [Step.deadline, Date.key]
  omega

/-- Art. 47(3), (4), (8), (10), (9) and (12): the accounts deadlines are in order. -/
theorem accounts_in_order (n : Nat) :
    (Step.interimReport.deadline n).key < (Step.provisionalAccounts.deadline n).key ∧
    (Step.provisionalAccounts.deadline n).key < (Step.financialReport.deadline n).key ∧
    (Step.financialReport.deadline n).key < (Step.finalAccounts.deadline n).key ∧
    (Step.finalAccounts.deadline n).key < (Step.courtReply.deadline n).key ∧
    (Step.courtReply.deadline n).key < (Step.accountsPublished.deadline n).key ∧
    (Step.accountsPublished.deadline n).key < (Step.discharge.deadline n).key := by
  simp [Step.deadline, Date.key]
  omega

/-- Art. 45(9): the Agency never proceeds within two weeks of the receipt. -/
theorem proceed_after_two_weeks (hol : List Date) (r t : Date) (b : Bool)
    (h : mayProceed hol r t b = true) : r.toDays + 14 < t.toDays := by
  simp only [mayProceed, opinionNoticeDeadline, Bool.and_eq_true] at h
  have h2 : periodEnd hol r (.weeks 2) < t.toDays := of_decide_eq_true h.2
  have := lastDay_le_periodEnd hol r (.weeks 2)
  simp only [Period.lastDay] at this
  omega

/-- Art. 45(9): a notice of intention stops the Agency from proceeding. -/
theorem notice_blocks (hol : List Date) (r t : Date) : mayProceed hol r t true = false := rfl

end EuLaw.Migration.EuLISA
