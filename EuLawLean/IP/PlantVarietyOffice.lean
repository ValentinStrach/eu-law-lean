import EuLawLean.IP.PlantVariety
import EuLawLean.Institutions.RegulatoryProcedure1999

/-!
# The Community Plant Variety Office: organisation, budget and implementing rules

Council Regulation (EC) No 2100/94 (OJ L 227, 1.9.1994, p. 1, ELI
<http://data.europa.eu/eli/reg/1994/2100/oj>), consolidated version of 31 January 2008 (CELLAR
01994R2100-20080131), read on CELLAR on 25 December 2026: Part Three (Arts. 30 to 48), Part
Seven (Arts. 108 to 115) and the final provisions of Arts. 117 and 118. The rules on the rights
themselves are in `PlantVariety.lean` and `PlantVarietySubstance.lean`.

## Assumptions

* Art. 41: abstentions and absences are not dealt with by the text: a majority is counted on all
  the representatives of the Member States, each with one vote; the Commission's representative
  does not vote.
* Art. 41(2) still lists Art. 12(1)(b), which Regulation 15/2008 removed: it has no object.
* Art. 113(3)(b): "the fourth year from the date laid down in Article 118(2)" (27 April 1995) is
  read as calendar year 1999, that is 1995 plus four.
* Art. 115: the reference to Arts. 5 and 7 of Decision 1999/468/EC is read, since 1 March 2011,
  as a reference to the examination procedure of Regulation (EU) No 182/2011 (Art. 13(1)(c)
  of that Regulation, by which no opinion bars the adoption).
* Old references to the Treaties and to the Court of Justice of the European Communities are
  kept as in the text.
-/

namespace EuLaw.IP.PlantVariety.Office

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Status (Arts. 30 to 34) -/

/-- Art. 30(1) to (3): the legal attributes of the Office. -/
inductive Attribute where
  /-- Art. 30(1): body of the Community with legal personality. -/
  | legalPersonality
  /-- Art. 30(2): the most extensive legal capacity of legal persons under national law. -/
  | acquiresAndDisposesOfProperty
  | partyToLegalProceedings
  deriving DecidableEq, Repr

/-- Art. 30(1), (2): the Office has every one of these attributes in each Member State. -/
def officeHas (_a : Attribute) : Bool := true

/-- Art. 30(3): the Office is represented by its President. -/
def representedBy : String := "President of the Office"

/-- Art. 30(4): entrusting national agencies with administrative functions, or setting up
    sub-offices, needs the consent of the Administrative Council and of the Member State. -/
def mayDelegateLocally (councilConsent memberStateConsent : Bool) : Bool :=
  councilConsent && memberStateConsent

/-- Arts. 31 and 47: the rules which govern a person working for the Office. -/
inductive StaffRules where
  /-- Art. 31(1): the Staff Regulations, the Conditions of Employment and their joint rules. -/
  | staffRegulations
  /-- Arts. 31(1) and 47: members of the Boards of Appeal keep the guarantees of Art. 47. -/
  | staffRegulationsWithArt47
  deriving DecidableEq, Repr

/-- Art. 31(1): the applicable rules. -/
def staffRules (boardOfAppealMember : Bool) : StaffRules :=
  if boardOfAppealMember then .staffRegulationsWithArt47 else .staffRegulations

/-- Arts. 31(2) and 43: who holds the powers of the appointing authority: the Office for its own
    staff, the Council for the President and the Vice-Presidents. -/
def appointingAuthority (seniorOfficial : Bool) : String :=
  if seniorOfficial then "Council" else "Office"

/-- Art. 32: the Protocol on the Privileges and Immunities applies to the Office. -/
def protocolOnPrivilegesApplies : Bool := true

/-- Art. 33: the kinds of liability. -/
inductive Liability where
  /-- Art. 33(1): contractual, with or without an arbitration clause (Art. 33(2)). -/
  | contractual (arbitrationClause : Bool)
  /-- Art. 33(3): non-contractual. -/
  | nonContractual
  /-- Art. 33(5): personal liability of servants towards the Office. -/
  | servants
  deriving DecidableEq, Repr

/-- Art. 33(1), (3), (5): the law which governs the liability. -/
def Liability.law : Liability → String
  | .contractual _ => "law applicable to the contract"
  | .nonContractual => "general principles common to the laws of the Member States"
  | .servants => "Staff Regulations or Conditions of Employment"

/-- Art. 33(2), (4): the jurisdiction given by this Article to the Court of Justice. -/
def Liability.courtOfJustice : Liability → Bool
  | .contractual a => a
  | .nonContractual => true
  | .servants => false

/-- Art. 33(2): without an arbitration clause, contractual disputes are not for the Court of
    Justice under this Article. -/
theorem contract_without_clause : (Liability.contractual false).courtOfJustice = false := rfl

/-- Art. 33a(2): entry into force of Regulation 1650/2003, 1 October 2003. -/
def reg1650InForce : Date := ⟨2003, 10, 1⟩

/-- Art. 33a(1), (2): Regulation 1049/2001 applies to the documents held by the Office; the
    practical arrangements were due within six months of the entry into force of
    Regulation 1650/2003. -/
def accessArrangementsDue : Date := reg1650InForce.addMonths 6

/-- Art. 33a(3): the remedies against a decision under Art. 8 of Regulation 1049/2001. -/
inductive AccessRemedy where
  | complaintToOmbudsman
  | actionBeforeCourtOfJustice
  deriving DecidableEq, Repr

/-- Art. 34(2), (3): the languages: an application is filed in one of the official languages; a
    party uses any official language, with translation, and interpretation at hearings, into
    any other official language chosen by another party. -/
def filingLanguageOk (official : List String) (l : String) : Bool := official.contains l

/-- Art. 34(3): the languages into which the party's submissions are translated: those chosen by
    the other parties, other than its own. -/
def translationsDue (own : String) (chosenByOthers : List String) : List String :=
  (chosenByOthers.filter (· != own)).eraseDups

/-- Art. 34(3): these rights imply no specific charge for the parties. -/
def translationChargeCents (_languages : List String) : Nat := 0

/-- Art. 34(4): the translation services are in principle provided by this body. -/
def translationBody : String := "Translation Centre of the Bodies of the Union"

/-! ## Decisions (Art. 35) -/

/-- Art. 35: who takes a decision of the Office. -/
inductive DecisionMaker where
  | boardOfAppeal
  /-- Art. 35(2): a Committee of three members of the staff. -/
  | committeeOfThree
  /-- Art. 35(1), (3): the President, or a member of the staff with delegated power. -/
  | presidentOrDelegate
  deriving DecidableEq, Repr

/-- Art. 35(2): the provisions whose decisions need a Committee of three: Arts. 20, 21, 29, 59,
    61, 62, 63, 66 and 100(2). -/
def committeeBasis : DecisionBasis → Bool
  | .nullity | .cancellation | .compulsoryLicence | .objections | .refusal | .grant
  | .denomination | .amendedDenomination | .art100_2 => true
  | _ => false

/-- Art. 35(1) to (3): the decision maker. -/
def decisionMaker (onAppealUnderArt72 : Bool) (b : DecisionBasis) : DecisionMaker :=
  if onAppealUnderArt72 then .boardOfAppeal
  else if committeeBasis b then .committeeOfThree else .presidentOrDelegate

/-- Art. 35(2), last sentence: the Committee is not bound by any instructions; other decisions are
    taken under the authority of the President. -/
def boundByInstructions : DecisionMaker → Bool
  | .presidentOrDelegate => true
  | _ => false

/-- Arts. 35(2) and 67: every decision of a Committee of three is open to appeal when no direct
    action is brought. -/
theorem committee_decisions_appealable (b : DecisionBasis) (h : committeeBasis b = true) :
    b.appealable false = true := by
  cases b <;> simp_all [committeeBasis, DecisionBasis.appealable]

/-! ## Administrative Council (Arts. 36 to 41) -/

/-- Arts. 36, 41(2): the decisions of the Administrative Council. -/
inductive CouncilDecision where
  /-- Art. 36(1)(a): advice and general guidelines. -/
  | guidelines
  /-- Art. 36(1)(b): examination of the management report, monitoring of the Office. -/
  | monitoring
  /-- Art. 36(1)(c): number, work and term of the Committees of Art. 35. -/
  | committees
  /-- Art. 36(1)(d): working methods. -/
  | workingMethods
  /-- Art. 36(1)(e): test guidelines (Art. 56(2)). -/
  | testGuidelines
  /-- Art. 29: opinion or approval on compulsory licences. -/
  | compulsoryLicences
  /-- Art. 43: opinion on senior officials. -/
  | seniorOfficials
  /-- Art. 47: list of members of the Boards of Appeal. -/
  | boardsOfAppeal
  /-- Art. 109(3): adoption of the budget. -/
  | budget
  /-- Art. 112: internal financial provisions. -/
  | financialProvisions
  /-- Art. 36(2): opinions, drafts forwarded to the Commission, and other matters. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 41(2): the decisions which need three quarters of the representatives. -/
def CouncilDecision.threeQuarters : CouncilDecision → Bool
  | .guidelines | .monitoring | .workingMethods | .testGuidelines | .compulsoryLicences
  | .seniorOfficials | .boardsOfAppeal | .budget | .financialProvisions => true
  | .committees | .other => false

/-- Art. 41(1), (2), (3): the decision is taken with `inFavour` of the `members` representatives
    of the Member States, one vote each. -/
def councilAdopts (d : CouncilDecision) (members inFavour : Nat) : Bool :=
  if d.threeQuarters then decide (3 * members ≤ 4 * inFavour) else decide (members < 2 * inFavour)

/-- Art. 41: with 27 Member States, 14 votes make a simple majority and 21 three quarters. -/
theorem majorities_27 :
    councilAdopts .other 27 14 = true ∧ councilAdopts .other 27 13 = false ∧
    councilAdopts .budget 27 21 = true ∧ councilAdopts .budget 27 20 = false := by decide

/-- Art. 41(2): with at least one member, three quarters also makes a simple majority. -/
theorem threeQuarters_imp_simple (m f : Nat) (hm : 0 < m)
    (h : councilAdopts .budget m f = true) : councilAdopts .other m f = true := by
  simp only [councilAdopts, CouncilDecision.threeQuarters, ite_true, decide_eq_true_eq] at h
  simp only [councilAdopts, CouncilDecision.threeQuarters, Bool.false_eq_true, ite_false,
    decide_eq_true_eq]
  omega

/-- Art. 41(4): the decisions of the Council have no binding force within the meaning of Art. 189
    of the Treaty (now Art. 288 TFEU). -/
def bindingUnderTreaty (_d : CouncilDecision) : Bool := false

/-- Art. 36(2): what the Administrative Council may ask or send, and to whom. -/
inductive CouncilInitiative where
  /-- First indent: opinions to, and information from, the Office or the Commission. -/
  | opinionOrInformation
  /-- Second indent: drafts, its own or the President's, forwarded to the Commission. -/
  | draftToCommission
  /-- Third indent: consulted under Arts. 113(4) and 114(2). -/
  | consultedOnImplementingRules
  /-- Fourth indent: budget functions under Arts. 109, 111 and 112. -/
  | budgetFunctions
  deriving DecidableEq, Repr

/-- Art. 37(1): the members: one representative per Member State and one of the Commission. -/
def councilSize (memberStates : Nat) : Nat := memberStates + 1

/-- Art. 39(2), 41(3): who votes. The Commission's representative has no vote under Art. 41, and
    the President of the Office takes part in the deliberations without a vote. -/
inductive Attendee where
  | memberStateRepresentative
  | commissionRepresentative
  | presidentOfOffice
  /-- Arts. 37(2), 39(5): advisers, experts and observers. -/
  | adviserOrObserver
  deriving DecidableEq, Repr

/-- Arts. 39(2) and 41(3): the attendee has one vote. -/
def Attendee.votes : Attendee → Bool
  | .memberStateRepresentative => true
  | _ => false

/-- Art. 38(2): the last day of the term of the Chairman or Deputy Chairman elected on
    `elected`: three years, or earlier with the end of the membership of the Council or the
    election of a successor. -/
def chairTermEnd (elected : Date) (membershipEnd successorElected : Option Date) : Date :=
  let earlier (a : Date) : Option Date → Date
    | some b => if b ≤ a then b else a
    | none => a
  earlier (earlier (elected.addMonths 36) membershipEnd) successorElected

/-- Art. 38(1): the Deputy Chairman replaces the Chairman who is prevented from attending. -/
def presidingMember (chairmanPresent : Bool) : String :=
  if chairmanPresent then "Chairman" else "Deputy Chairman"

/-- Art. 39(3): who may ask for a meeting besides the yearly ordinary one: the Chairman, the
    Commission, or one third of the Member States. -/
def extraordinaryMeeting (chairman commission : Bool) (states requesting : Nat) : Bool :=
  chairman || commission || decide (0 < requesting ∧ states ≤ 3 * requesting)

/-- Art. 39(3): with 27 Member States, nine may call a meeting, eight may not. -/
theorem third_of_27 : extraordinaryMeeting false false 27 9 = true ∧
    extraordinaryMeeting false false 27 8 = false := by decide

/-- Art. 39(1), (4), (6): the Chairman convenes, the Council adopts its rules of procedure and
    may set up Committees under its authority, the Office provides the secretariat. -/
def secretariat : String := "Community Plant Variety Office"

/-- Art. 40: the places where the Administrative Council may meet. -/
inductive MeetingPlace where
  | commissionSeat
  | office
  | examinationOffice
  | elsewhere
  deriving DecidableEq, Repr

/-- Art. 40: the place is allowed. -/
def MeetingPlace.allowed : MeetingPlace → Bool
  | .elsewhere => false
  | _ => true

/-! ## President and control of legality (Arts. 42 to 44) -/

/-- Art. 42(2): the functions of the President, points (a) to (h). -/
inductive PresidentFunction where
  /-- (a) Internal instructions and notices for the functioning of the Office. -/
  | functioning
  /-- (b) Management report each year to the Commission and the Administrative Council. -/
  | managementReport
  /-- (c) Powers over the staff (Art. 31(2)). -/
  | staff
  /-- (d) Proposals under Arts. 36(1)(c) and 47(2). -/
  | proposals
  /-- (e) Estimates (Art. 109(1)) and implementation of the budget (Art. 110). -/
  | budget
  /-- (f) Information required by the Administrative Council. -/
  | information
  /-- (g) Draft amendments placed before the Administrative Council. -/
  | draftAmendments
  /-- (h) Delegation of powers to other members of the staff. -/
  | delegation
  deriving DecidableEq, Repr

/-- Art. 42(3): who exercises the functions: the President, or a Vice-President where the
    President is absent or indisposed. -/
def acting (presidentAvailable : Bool) (_f : PresidentFunction) : String :=
  if presidentAvailable then "President" else "Vice-President"

/-- Art. 43(1), (3): the steps of the appointment of the President or of a Vice-President. -/
structure Appointment where
  /-- Opinion of the Administrative Council obtained by the Commission. -/
  councilOpinion : Bool
  /-- List of candidates proposed by the Commission. -/
  commissionList : Bool
  /-- For a Vice-President: the President was consulted. -/
  presidentConsulted : Bool
  /-- Appointed by the Council. -/
  byCouncil : Bool
  deriving DecidableEq, Repr

/-- Art. 43(1), (3): the appointment is regular. -/
def Appointment.regular (a : Appointment) (vicePresident : Bool) : Bool :=
  a.councilOpinion && a.commissionList && a.byCouncil && (!vicePresident || a.presidentConsulted)

/-- Art. 43(2): the term of the President does not exceed five years; it is renewable. -/
def presidentTermOk (start stop : Date) : Bool := decide (stop ≤ start.addMonths 60)

/-- Art. 43(1), (4): dismissal and discipline of senior officials lie with the Council. -/
def disciplinaryAuthority : String := "Council"

/-- Art. 44(1): the acts whose legality the Commission controls: acts of the President subject to
    no other control of legality, and budget acts of the Administrative Council. -/
inductive ControlledAct where
  | president (otherControlProvided : Bool)
  | administrativeCouncil (budgetary : Bool)
  deriving DecidableEq, Repr

/-- Art. 44(1): the act is subject to the Commission's control. -/
def ControlledAct.controlled : ControlledAct → Bool
  | .president o => !o
  | .administrativeCouncil b => b

/-- Art. 44(2): the Commission requires the alteration or annulment of an unlawful act. -/
def mustBeAlteredOrAnnulled (a : ControlledAct) (unlawful : Bool) : Bool :=
  a.controlled && unlawful

/-- Art. 44(3): last day for referring an act to the Commission, two months after the person
    became aware of it. -/
def referralEnd (hol : List Date) (aware : Date) : Nat := periodEnd hol aware (.months 2)

/-- Art. 44(3): last day for the Commission's decision, two months after the referral. -/
def commissionDecisionEnd (hol : List Date) (referral : Date) : Nat :=
  periodEnd hol referral (.months 2)

/-! ## Boards of Appeal (Arts. 45 to 48) -/

/-- Art. 45(2): the Boards decide on the appeals of Art. 67. -/
def boardCompetent (b : DecisionBasis) (directAction : Bool) : Bool := b.appealable directAction

/-- Art. 46(1), (3): the size of a Board: a Chairman and two members, with up to two more where
    the nature of the appeal requires. -/
def boardSizeOk (n : Nat) (natureRequires : Bool) : Bool :=
  n == 3 || (natureRequires && (n == 4 || n == 5))

/-- Art. 46(1), (3): never fewer than three nor more than five. -/
theorem boardSize_bounds (n : Nat) (r : Bool) (h : boardSizeOk n r = true) : 3 ≤ n ∧ n ≤ 5 := by
  simp only [boardSizeOk, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq] at h
  omega

/-- Arts. 46(2) and 47(2): the Chairman picks the other members from the list of qualified
    members. -/
def selectionOk (list chosen : List Nat) : Bool := chosen.all list.contains

/-- Art. 47(1), (2): the appointing body: the Council for Chairmen and their alternates, the
    Administrative Council, on a proposal from the Office, for the list of other members. -/
def boardAppointedBy (chairmanOrAlternate : Bool) : String :=
  if chairmanOrAlternate then "Council" else "Administrative Council"

/-- Art. 47(1), (2): a term of five years, renewable. -/
def boardTermEnd (start : Date) : Date := start.addMonths 60

/-- Art. 47(4): duties incompatible with membership of a Board: the Committees of Art. 35 and any
    other duty in the Office; the function may be part-time. -/
def boardMemberCompatible (inArt35Committee otherOfficeDuty : Bool) : Bool :=
  !inArt35Committee && !otherOfficeDuty

/-- Art. 47(3), (5): removal during the term: serious grounds, an application by the Commission
    after the opinion of the Administrative Council, and a decision of the Court of Justice. -/
def mayBeRemoved (seriousGrounds commissionApplication councilOpinion courtDecision : Bool) : Bool :=
  seriousGrounds && commissionApplication && councilOpinion && courtDecision

/-- Art. 47(5): the Commission or the Administrative Council cannot remove a member alone. -/
theorem no_removal_without_court (s a o : Bool) : mayBeRemoved s a o false = false := by
  simp [mayBeRemoved]

/-- Art. 48(1), (3): the situation of a member in an appeal. -/
structure MemberSituation where
  /-- Art. 48(1): a personal interest. -/
  personalInterest : Bool := false
  /-- Art. 48(1): previously the representative of a party. -/
  formerRepresentative : Bool := false
  /-- Art. 48(1): took part in the decision under appeal. -/
  tookPartInDecision : Bool := false
  /-- Art. 48(3): suspected of partiality. -/
  suspectedPartiality : Bool := false
  deriving DecidableEq, Repr

/-- Art. 48(1): the member may not take part. -/
def MemberSituation.excluded (m : MemberSituation) : Bool :=
  m.personalInterest || m.formerRepresentative || m.tookPartInDecision

/-- Art. 48(3): an objection by a party is admissible: a ground of Art. 48(1) or suspected
    partiality, no procedural step taken while aware of the reason, and not based on
    nationality. -/
def objectionAdmissible (m : MemberSituation) (stepTakenWhileAware basedOnNationality : Bool) :
    Bool :=
  (m.excluded || m.suspectedPartiality) && !stepTakenWhileAware && !basedOnNationality

/-- Art. 48(4): the Board which decides on the withdrawal or objection: the member concerned is
    replaced by the alternate. -/
def decidingBoard (board : List Nat) (concerned alternate : Nat) : List Nat :=
  board.map fun m => if m == concerned then alternate else m

/-- Art. 48(4): the member concerned does not decide on his own case. -/
theorem concerned_not_deciding (board : List Nat) (c a : Nat) (h : a ≠ c) :
    c ∉ decidingBoard board c a := by
  intro hc
  simp only [decidingBoard, List.mem_map] at hc
  obtain ⟨m, _, hm⟩ := hc
  by_cases he : m = c
  · simp [he] at hm; exact h hm
  · simp [he] at hm

/-! ## Budget and control (Arts. 108 to 112) -/

/-- Art. 108(2) to (4): a budget, in cents. -/
structure Budget where
  /-- Art. 108(1): the financial year is the calendar year. -/
  year : Nat
  /-- Art. 108(3): fees under Art. 83. -/
  fees : Nat
  /-- Art. 108(3): other income. -/
  otherIncome : Nat
  /-- Art. 108(3): subsidy from the general budget, to the extent necessary. -/
  subsidy : Nat
  /-- Art. 108(4): fixed costs and normal functioning, sums due to the Examination Offices
      included. -/
  expenditure : Nat
  deriving DecidableEq, Repr

/-- Art. 108(3): total revenue. -/
def Budget.revenue (b : Budget) : Nat := b.fees + b.otherIncome + b.subsidy

/-- Art. 108(2): revenue and expenditure are in balance. -/
def Budget.balanced (b : Budget) : Bool := b.revenue == b.expenditure

/-- Art. 108(3): the subsidy necessary to balance the budget. -/
def necessarySubsidy (fees otherIncome expenditure : Nat) : Nat := expenditure - (fees + otherIncome)

/-- Art. 108(2), (3): where own income does not exceed the expenditure, the necessary subsidy
    balances the budget. -/
theorem necessarySubsidy_balances (y f o e : Nat) (h : f + o ≤ e) :
    (Budget.mk y f o (necessarySubsidy f o e) e).balanced = true := by
  simp only [Budget.balanced, Budget.revenue, necessarySubsidy, beq_iff_eq]
  omega

/-- Arts. 109(1) and 111(2): 31 March: the estimate for the following year goes to the
    Administrative Council, and the accounts of the preceding year to the Commission, the
    Administrative Council and the Court of Auditors. -/
def presidentDeadline (year : Nat) : Date := ⟨year, 3, 31⟩

/-- Art. 109(1), (2): the documents sent with the estimate: the list of posts, and an explanatory
    statement where a subsidy is provided for. -/
def estimateAnnexes (subsidy : Nat) : List String :=
  if subsidy = 0 then ["list of posts"] else ["list of posts", "explanatory statement"]

/-- Art. 109(2), (3): the bodies through which an estimate goes: a subsidy adds the Commission and
    the budget authority before the adoption by the Administrative Council. -/
def budgetPath (subsidy : Nat) : List String :=
  if subsidy = 0 then ["Administrative Council"]
  else ["Administrative Council", "Commission", "budget authority", "Administrative Council"]

/-- Art. 109(3): the budget adopted is adjusted to the appropriation in the general budget. -/
def adjustedSubsidy (requested appropriated : Nat) : Nat := min requested appropriated

/-- Arts. 110 and 111: the persons responsible for the budget. -/
inductive BudgetRole where
  /-- Art. 110: implementation. -/
  | implementation
  /-- Art. 111(1): internal audit, by an auditor appointed by, and responsible to, the
      President. -/
  | internalAudit
  /-- Art. 111(1): internal control systems. -/
  | internalControl
  /-- Art. 111(2): external examination of the accounts. -/
  | externalAudit
  /-- Art. 111(3): discharge to the President. -/
  | discharge
  deriving DecidableEq, Repr

/-- Arts. 110 and 111: who bears each role. -/
def BudgetRole.bearer : BudgetRole → String
  | .implementation => "President"
  | .internalAudit => "internal auditor"
  | .internalControl => "authorising officer"
  | .externalAudit => "Court of Auditors"
  | .discharge => "Administrative Council"

/-- Art. 112: a departure from the Financial Regulation in the internal financial provisions:
    after consultation of the Court of Auditors, and only where the specific requirements of the
    Office so dictate. -/
def financialProvisionOk (auditorsConsulted departs specificRequirement : Bool) : Bool :=
  auditorsConsulted && (!departs || specificRequirement)

/-! ## Fees regulations and implementing rules (Arts. 113 to 115) -/

/-- Art. 113(2): the matters for which at least fees are charged. -/
inductive FeeMatter where
  /-- (a) Processing of applications: Arts. 53, 54, 61, 62, 63 and 89. -/
  | application
  /-- (b) Technical examination. -/
  | technicalExamination
  /-- (c) Appeals, decision included. -/
  | appeal
  /-- (d) Each year of the duration of the right. -/
  | annual
  deriving DecidableEq, Repr

/-- Art. 113(1), (2): a fees regulation covers at least these matters. -/
def feesRegulationComplete (covered : List FeeMatter) : Bool :=
  [FeeMatter.application, .technicalExamination, .appeal, .annual].all covered.contains

/-- Art. 113(3)(a): the amounts are fixed so that fee revenue is in principle sufficient to
    balance the budget. -/
def feesSufficient (expectedFees expenditure : Nat) : Bool := decide (expenditure ≤ expectedFees)

/-- Art. 118(2): the date of application of most of the Regulation. -/
def applicationDate : Date := ⟨1995, 4, 27⟩

/-- Art. 113(3)(b): the end of the transitional period during which the subsidy could cover the
    running-in of the Office, with the possible extension of at most one year. -/
def runningInEnd (extended : Bool) : Date :=
  ⟨applicationDate.year + 4 + (if extended then 1 else 0), 12, 31⟩

/-- Art. 113(3)(b), (c): the subsidy may cover initial running costs, and activities other than
    applications, examinations and appeals, only during that period. -/
def subsidyMayCoverRunningIn (d : Date) (extended : Bool) : Bool := decide (d ≤ runningInEnd extended)

/-- Art. 113(3)(b): the transitional period is long over. -/
theorem runningIn_over : subsidyMayCoverRunningIn ⟨2001, 1, 1⟩ true = false := by decide

/-- Art. 114(1): the matters which the implementing rules must include. -/
inductive ImplementingContent where
  /-- First indent: relations with Examination Offices, agencies and sub-offices. -/
  | examinationOffices
  /-- Second indent: matters of Arts. 36(1) and 42(2). -/
  | councilAndPresident
  /-- Third indent: procedure of the Boards of Appeal. -/
  | boardsOfAppeal
  deriving DecidableEq, Repr

/-- Arts. 113(4), 114(2) and 115: the implementing rules and fees regulations may be adopted:
    the Administrative Council was consulted on the draft, and the committee delivered a
    supporting opinion (examination procedure since 2011). -/
def implementingRulesAdoptable (councilConsulted : Bool)
    (o : EuLaw.Institutions.RegulatoryProcedure1999.Opinion) : Bool :=
  councilConsulted && EuLaw.Institutions.RegulatoryProcedure1999.adoptableSince2011 o

/-- Art. 115(2): the period of Art. 5(6) of Decision 1999/468/EC was set at three months, the
    longest allowed. -/
def committeePeriodMonths : Nat := 3

/-- Art. 115(2): the period is lawful, one more month would not be. -/
theorem committeePeriod_longest :
    EuLaw.Institutions.RegulatoryProcedure1999.periodAllowed committeePeriodMonths = true ∧
    EuLaw.Institutions.RegulatoryProcedure1999.periodAllowed (committeePeriodMonths + 1) = false :=
  by decide

/-- Arts. 114(2) and 115: without a supporting opinion nothing is adopted at committee stage. -/
theorem no_adoption_without_opinion (c : Bool) :
    implementingRulesAdoptable c .noOpinion = false := by
  cases c <;> rfl

/-! ## Setting up and application (Arts. 117 and 118) -/

/-- Art. 118(1): publication, and entry into force on the same day. -/
def publicationDate : Date := ⟨1994, 9, 1⟩

/-- Art. 118(2): the articles which apply only from 27 April 1995: 1, 2, 3, 5 to 29 and 49 to
    106. -/
def deferredArticle (n : Nat) : Bool :=
  (1 ≤ n && n ≤ 3) || (5 ≤ n && n ≤ 29) || (49 ≤ n && n ≤ 106)

/-- Art. 118: the date from which an article applies. -/
def articleAppliesFrom (n : Nat) : Date :=
  if deferredArticle n then applicationDate else publicationDate

/-- Arts. 117 and 118: the provisions setting up the Office (Arts. 4 and 30 to 48) applied at
    once, so that it could assume its tasks on 27 April 1995. -/
theorem office_set_up_first : articleAppliesFrom 4 = publicationDate ∧
    articleAppliesFrom 30 = publicationDate ∧ articleAppliesFrom 48 = publicationDate ∧
    articleAppliesFrom 49 = applicationDate ∧ publicationDate < applicationDate := by decide

/-- Art. 117: the Office was to be set up in good time to assume its tasks fully from
    27 April 1995. -/
def setUpInTime (operational : Date) : Bool := decide (operational ≤ applicationDate)

end EuLaw.IP.PlantVariety.Office
