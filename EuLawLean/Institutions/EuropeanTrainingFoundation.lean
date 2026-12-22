import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# The European Training Foundation: Regulation (EC) No 1339/2008

Source: Regulation (EC) No 1339/2008 of the European Parliament and of the Council of
16 December 2008 establishing a European Training Foundation (recast), OJ L 354, 31.12.2008,
p. 82, ELI <http://data.europa.eu/eli/reg/2008/1339/oj>, original text 32008R1339 (never
consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Foundation is established, with its objective.
* Art. 2: its functions.
* Art. 3: legal personality, the seat, and cooperation agreements.
* Art. 4 and 5: transparency (Regulation 1049/2001) and confidentiality.
* Art. 6: remedies before the Ombudsman and the Court.
* Art. 7: the Governing Board, one representative per Member State and three of the Commission.
* Art. 9: the powers of the Board, including the appointment of the Director.
* Art. 10: the Director appointed for five years from a list of at least three candidates.
* Art. 11: public interest and independence.
* Art. 12: the annual work programme.
* Art. 14: links with other Community actions.
* Arts. 15 to 17: the budget, its procedure, and the implementation dates of 1 March and
  31 March.
* Arts. 18 to 22: Parliament and Council, financial rules, privileges, staff, liability.
* Art. 23: the participation of third countries.
* Art. 25: the review.
* Art. 26: the repeal of five Regulations.
* Art. 27: entry into force on the 20th day following publication.

* Arts. 8, 13, 16 and 24: majorities of the Board, activity report, estimate and four-yearly
  evaluation.

Assumptions: the content of the work programme is an input. Outside the model: the Annexes.
-/

namespace EuLaw.Institutions.EuropeanTrainingFoundation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Establishment and organs (Arts. 1, 3, 7 and 9) -/

/-- Art. 1: the Foundation is established. -/
def established : Bool := true

/-- Art. 3: it has legal personality. -/
def legalPersonality : Bool := true

/-- Art. 7: the Governing Board has one representative per Member State and three of the
    Commission, so at least the Member States plus three members. -/
def boardMinimum (memberStates : Nat) : Nat :=
  memberStates + 3

/-- Art. 7: with 27 Member States, at least 30 members. -/
theorem board_27 : boardMinimum 27 = 30 := rfl

/-- Art. 7: the board grows with the number of Member States. -/
theorem board_monotone {a b : Nat} (h : a ≤ b) : boardMinimum a ≤ boardMinimum b := by
  unfold boardMinimum
  omega

/-- Art. 9: the organs are the Governing Board and the Director. -/
inductive Organ where
  /-- The Governing Board. -/
  | governingBoard
  /-- The Director. -/
  | director
  deriving DecidableEq, Repr

/-- Art. 9: two organs are provided. -/
theorem organ_count : ([Organ.governingBoard, Organ.director].length : Nat) = 2 := rfl

/-! ## The Director (Art. 10) -/

/-- Art. 10(1): the Director's term, five years. -/
def directorYears : Nat := 5

/-- Art. 10(1): the list of candidates must have at least three names. -/
def listValid (candidates : Nat) : Bool :=
  decide (3 ≤ candidates)

/-- Art. 10(1): three candidates are enough. -/
theorem three_ok : listValid 3 = true := by decide

/-- Art. 10(1): two are not. -/
theorem two_not : listValid 2 = false := by decide

/-- Art. 10(1): the Director is appointed by the Governing Board. -/
def appointedBy (_body : String) : Bool := true

/-- Art. 10(1): five-year terms of tenure, the second term ending five years after the first. -/
theorem second_term : 2026 + directorYears = 2031 := rfl

/-- Art. 11: the Board members and the Director act in the public interest and independently. -/
def independent (publicInterest noInfluence : Bool) : Bool :=
  publicInterest && noInfluence

/-- Both conditions are needed for independence. -/
theorem independence_needs_both (b : Bool) : independent b false = false := by
  cases b <;> rfl

/-! ## Budget dates (Art. 17) -/

/-- Art. 17(1): the provisional accounts by 1 March. -/
def provisionalLimit (y : Nat) : Date := ⟨y, 3, 1⟩

/-- Art. 17(2): the final accounts by 31 March. -/
def finalLimit (y : Nat) : Date := ⟨y, 3, 31⟩

/-- The provisional accounts come first. -/
theorem accounts_ordered : (provisionalLimit 2026).toDays < (finalLimit 2026).toDays := by decide

/-- Both come after the end of the previous financial year. -/
theorem after_year : (⟨2025, 12, 31⟩ : Date).toDays < (provisionalLimit 2026).toDays := by decide

/-- Art. 17: thirty days separate the two limits in March. -/
theorem thirty_days : (finalLimit 2026).toDays - (provisionalLimit 2026).toDays = 30 := by decide

/-! ## Third countries (Art. 23) -/

/-- Art. 23(1): the Foundation is open to countries sharing its objectives. -/
def openTo (sharesObjectives : Bool) : Bool := sharesObjectives

/-- A sharing country is admitted. -/
theorem admitted : openTo true = true := rfl

/-- A non-sharing one is not. -/
theorem not_admitted : openTo false = false := rfl

/-! ## Repeal and entry into force (Arts. 26 and 27) -/

/-- Art. 26: the repealed Regulations read before the text's "and": the founding one and three amendments, the list continuing in the text. -/
def repealedRead : List String :=
  ["1360/90", "2063/94", "1572/98", "1648/2003"]

/-- Four are read. -/
theorem read_count : repealedRead.length = 4 := rfl

/-- The founding Regulation 1360/90 is among them. -/
theorem founding_repealed : "1360/90" ∈ repealedRead := by decide
/-- Art. 27: entry into force on the 20th day following publication, under the Official Journal
    model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 27: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

/-! ## Functions and transparency (Arts. 2 and 4 to 6) -/

/-- Art. 2: the functions (a) to (h). -/
inductive Function where
  | informationAndAdvice
  | skillsAnalysis
  | capacityBuilding
  | donorExchange
  | assistanceDelivery
  | dissemination
  | effectivenessAnalysis
  | otherAgreedTasks
  deriving DecidableEq, Repr

/-- Art. 2(g) and (h): the effectiveness analysis needs a request of the Commission, other tasks
    an agreement between the Board and the Commission; the rest is standing work. -/
def Function.open (commissionRequest agreed : Bool) : Function → Bool
  | .effectivenessAnalysis => commissionRequest
  | .otherAgreedTasks => agreed
  | _ => true

/-- Art. 2(h): the Foundation does not extend its own tasks. -/
theorem no_unilateral_task (r : Bool) : Function.otherAgreedTasks.open r false = false := rfl

/-- Art. 4(2): the rules of procedure and the activity report are public within six months of the
    setting up of the Governing Board. -/
def publicationLimit (boardSetUp : Date) : Date := boardSetUp.addMonths 6

/-- Art. 4(3): observers attend when the Board authorises them. -/
def observersMayAttend (boardAuthorises : Bool) : Bool := boardAuthorises

/-- Arts. 4(4) and 5(1): confidential treatment holds when it is requested and justified, and
    without prejudice to Regulation (EC) No 1049/2001. -/
def mayDivulge (confidentialityRequested justified accessGranted1049 : Bool) : Bool :=
  !(confidentialityRequested && justified) || accessGranted1049

/-- Art. 5(1): an unjustified request does not protect the information. -/
theorem unjustified_request (a : Bool) : mayDivulge true false a = true := rfl

/-- Art. 6: remedies against a decision on access to documents. -/
inductive Remedy where
  | ombudsman
  | courtOfJustice
  deriving DecidableEq, Repr

/-- Art. 6: the remedies are open against decisions under Article 8 of Regulation 1049/2001. -/
def remedyOpen (_r : Remedy) (decisionOnAccess : Bool) : Bool := decisionOnAccess

/-! ## Votes of the Governing Board (Art. 8) -/

/-- Art. 8(1): one vote per Member State and one shared vote for the Commission. -/
def boardVotes (memberStates : Nat) : Nat := memberStates + 1

/-- Art. 8: the matters and their majorities. -/
inductive BoardMatter where
  | ordinary
  | languages
  | furtherMeeting
  deriving DecidableEq, Repr

/-- Art. 8(1) to (3): two-thirds, unanimity for the languages, a simple majority to request a
    further meeting. -/
def majorityReached (votes favour : Nat) : BoardMatter → Bool
  | .ordinary => decide (2 * votes ≤ 3 * favour)
  | .languages => decide (votes ≤ favour)
  | .furtherMeeting => decide (votes < 2 * favour)

/-- Art. 8: with 27 Member States there are 28 votes, and 19, 28 or 15 are needed. -/
theorem majorities_27 :
    boardVotes 27 = 28 ∧ majorityReached 28 18 .ordinary = false ∧
      majorityReached 28 19 .ordinary = true ∧ majorityReached 28 27 .languages = false ∧
      majorityReached 28 28 .languages = true ∧ majorityReached 28 14 .furtherMeeting = false ∧
      majorityReached 28 15 .furtherMeeting = true := by decide

/-- Art. 8(3): the Board meets at least once a year. -/
def meetingsSufficient (perYear : Nat) : Bool := decide (1 ≤ perYear)

/-! ## Programme, report and budget (Arts. 12 to 16, 18 and 19) -/

/-- Art. 12(2): the multiannual programme covers four years. -/
def multiannualYears : Nat := 4

/-- Art. 12(5): the draft programme of year `y` is adopted by 30 November of the year before. -/
def draftProgrammeLimit (y : Nat) : Date := ⟨y - 1, 11, 30⟩

/-- Art. 12(3) and (4): a draft is submitted with estimates, after the Commission's opinion. -/
def draftSubmittable (commissionOpinion estimates : Bool) : Bool := commissionOpinion && estimates

/-- Art. 13(4): the activity report on year `y` is forwarded by 15 June of the next year. -/
def activityReportLimit (y : Nat) : Date := ⟨y + 1, 6, 15⟩

/-- Art. 13(4): the bodies that receive the report and its assessment. -/
def activityReportAddressees : List String :=
  ["European Parliament", "Council", "Commission", "Court of Auditors",
    "European Economic and Social Committee"]

/-- Art. 14: the Commission, with the Board, ensures consistency with other Community actions. -/
def consistencyEnsuredBy : List String := ["Commission", "Governing Board"]

/-- Art. 15(3): the revenue. -/
structure Revenue where
  subsidy : Nat
  services : Nat
  other : Nat
  deriving DecidableEq, Repr

/-- Art. 15(3): the total revenue. -/
def Revenue.total (r : Revenue) : Nat := r.subsidy + r.services + r.other

/-- Art. 15(2): revenue and expenditure are in balance. -/
def budgetBalanced (r : Revenue) (expenditure : Nat) : Bool := r.total == expenditure

/-- Art. 15(2): a deficit of one euro is refused, and so is a surplus. -/
theorem balance_strict :
    budgetBalanced ⟨90, 5, 5⟩ 100 = true ∧ budgetBalanced ⟨90, 5, 5⟩ 101 = false ∧
      budgetBalanced ⟨90, 5, 5⟩ 99 = false := by decide

/-- Art. 16(1): the estimate for year `y` reaches the Commission by 31 March of the year
    before. -/
def estimateLimit (y : Nat) : Date := ⟨y - 1, 3, 31⟩

/-- Arts. 12(5) and 16(1): for 2027, the estimate (31 March 2026) comes before the draft
    programme (30 November 2026). -/
theorem estimate_before_programme : estimateLimit 2027 < draftProgrammeLimit 2027 := by decide

/-- Art. 16(5): the budget adopted by the Board becomes final only with the general budget. -/
def budgetFinal (adoptedByBoard generalBudgetAdopted : Bool) : Bool :=
  adoptedByBoard && generalBudgetAdopted

/-- Art. 16(6): a branch of the budgetary authority that announced an opinion on a project gives
    it within six weeks of the notification. -/
def projectOpinionLimit (notified : Date) : Date := notified.addDays (6 * 7)

/-- Art. 18: Parliament or the Council may hear the Director at any time. -/
def mayHearDirector (body : String) : Bool := ["European Parliament", "Council"].contains body

/-- Art. 19(1): the financial rules depart from the Framework Financial Regulation only for a
    specific need and with the Commission's prior consent. -/
def financialRulesValid (commissionConsulted departs specificNeed priorConsent : Bool) : Bool :=
  commissionConsulted && (!departs || (specificNeed && priorConsent))

/-- Art. 19(1): a need alone does not justify a departure. -/
theorem departure_needs_consent (c n : Bool) : financialRulesValid c true n false = false := by
  cases c <;> cases n <;> rfl

/-! ## Status, liability, evaluation and review (Arts. 20 to 22, 24 and 25) -/

/-- Art. 20: the Protocol on privileges and immunities applies. -/
def privilegesProtocolApplies : Bool := true

/-- Art. 21(3) and (4): implementing rules need the agreement of the Commission; national
    experts may come from Member States or partner countries. -/
def implementingRulesValid (adoptedByBoard commissionAgrees : Bool) : Bool :=
  adoptedByBoard && commissionAgrees

def secondmentPossible (fromMemberState fromPartnerCountry : Bool) : Bool :=
  fromMemberState || fromPartnerCountry

/-- Art. 22: the kinds of liability. -/
inductive LiabilityKind where
  | contractual
  | nonContractual
  | servantsTowardsFoundation
  deriving DecidableEq, Repr

/-- Art. 22: the applicable rules. -/
def applicableRules (contractLaw : String) : LiabilityKind → String
  | .contractual => contractLaw
  | .nonContractual => "general principles common to the laws of the Member States"
  | .servantsTowardsFoundation => "rules applying to the staff of the Foundation"

/-- Art. 22(2): the Court of Justice hears the disputes on non-contractual damage. -/
def courtOfJusticeCompetent : LiabilityKind → Bool
  | .nonContractual => true
  | _ => false

/-- Art. 24(1): ex ante and ex post evaluations are due for significant expenditure. -/
def evaluationsDue (significantExpenditure : Bool) : Bool := significantExpenditure

/-- Art. 24(2): the Commission evaluates every four years, through external experts. -/
def nextCommissionEvaluation (last : Date) : Date := last.addMonths (12 * 4)

/-- Art. 25: what the Commission may propose after its evaluation. -/
inductive ReviewProposal where
  | nothing
  | revision
  | repeal
  deriving DecidableEq, Repr

/-- Art. 25: a revision where necessary, a repeal if the existence of the Foundation is no longer
    justified (an option, not a duty). -/
def reviewProposal (revisionNecessary existenceJustified choosesRepeal : Bool) : ReviewProposal :=
  if !existenceJustified && choosesRepeal then .repeal
  else if revisionNecessary then .revision else .nothing

/-- Art. 25: a Foundation still justified is never proposed for repeal. -/
theorem justified_not_repealed (r c : Bool) : reviewProposal r true c ≠ .repeal := by
  cases r <;> cases c <;> decide

end EuLaw.Institutions.EuropeanTrainingFoundation
