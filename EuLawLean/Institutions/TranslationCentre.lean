import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments

/-!
# Council Regulation (EC) No 2965/94 setting up a Translation Centre for bodies of the European Union

Source: OJ L 314, 7.12.1994, p. 1, ELI <http://data.europa.eu/eli/reg/1994/2965/oj>, CELEX
31994R2965. Version used: the consolidated text 01994R2965-20031001 retrieved from CELLAR on
11 December 2026, which includes both amending acts recorded by CELLAR:

* Council Regulation (EC) No 2610/95 of 30 October 1995 (OJ L 268, 10.11.1995, p. 1);
* Council Regulation (EC) No 1645/2003 of 18 June 2003 (OJ L 245, 29.9.2003, p. 13), read in
  its original text on CELLAR in this run: it replaced Art. 8(3) (adding Art. 8(4)), point (b) of
  Art. 10(2) (deleting point (c)), Art. 13, Art. 14(2) to (10) and Art. 15, and inserted
  Art. 18a. Its Art. 2: entry into force on the first day of the month following publication,
  that is 1 October 2003, the date of the consolidated version. (Its footnote dates Regulation
  2610/95 "10.10.1995" and its recital (5) writes "2695/94"; both are slips: the consolidated
  text gives 10.11.1995.)

CELLAR records no later amendment, and no consolidated version after 1 October 2003. Regulation
(EC) No 920/2005 is not recorded by CELLAR as amending this Regulation, and is
not used here. Pending proposals were not checked against their text; none is modelled.
No judgment of the Court of Justice is linked to the act by CELLAR; none is cited.

## Checked figures and rules

* Art. 1: the Translation Centre for the bodies of the Union is established.
* Art. 2(1): the Centre "shall provide" translation services to seven listed agencies and offices
  (EEA, ETF, EMCDDA, EMEA, the health and safety agency, OHIM, Europol with the Europol Drugs
  Unit); cooperation arrangements are concluded with each. Art. 2(2): other agencies and offices
  set up by the Council have access on the basis of arrangements. Art. 2(3): institutions and
  bodies with their own translation service have access on a voluntary basis under arrangements.
  Art. 2(4): participation in the Interinstitutional Committee for Translation.
* Art. 3: legal personality and the most extensive legal capacity in all Member States.
* Art. 4(1): Management Board of one representative per Art. 2(1) body (Art. 2(2) bodies if their
  arrangement so provides), one per Member State, two from the Commission and one per voluntary
  Art. 2(3) partner. Art. 4(2): alternates. Art. 4(3): chaired by a Commission representative.
* Art. 5: members appointed for three years, renewable.
* Art. 6: meetings at least twice a year and when one third of the Art. 4(1)(a) members request
  it; decisions by a two-thirds majority; one vote per member; the Chairman does not vote.
* Art. 7: the Board adopts its Rules of Procedure.
* Art. 8: annual work programme on a draft by the Director; annual report transmitted by 15 June
  to the Parliament, the Council, the Commission, the Court of Auditors and the Art. 2 bodies.
* Art. 9: Director appointed by the Board on a proposal from the Commission for five years,
  renewable; legal representative; six listed responsibilities; accountable to the Board.
* Art. 10: calendar-year financial year; budget in balance; revenue from payments by the bodies
  served and by the collaborating institutions, and a Community subsidy; expenditure covers
  staff, administrative and infrastructure, and operation costs.
* Art. 11: a listed body with difficulties approaches the Centre; after three months without a
  solution it may send a substantiated communication to the Commission.
* Art. 12: Commission support and administrative services under arrangements, against
  reimbursement of costs.
* Art. 13: estimate forwarded to the Commission by 31 March of the preceding year; budget adopted
  by the Board, final after the general budget; opinion on property projects within six weeks.
* Art. 14: provisional accounts by 1 March (N + 1) to the Commission's accounting officer and by
  31 March to the Court of Auditors; final accounts by 1 July; reply to the Court by 30 September;
  discharge by the Parliament on a Council recommendation before 30 April of N + 2.
* Art. 15: financial rules may depart from Regulation 2343/2002 only where specifically required
  and with the Commission's prior consent.
* Art. 16: the Protocol on Privileges and Immunities applies.
* Art. 17: Staff Regulations apply; the Centre exercises the appointing authority powers;
  implementing provisions by the Board in agreement with the Commission.
* Art. 18: contractual liability under the law of the contract, Court of Justice only under an
  arbitration clause; non-contractual liability before the Court of Justice; personal liability
  of servants under their own rules.
* Art. 18a: Regulation 1049/2001 applies to documents held by the Centre (reusing
  `EuLaw.Institutions.AccessToDocuments`); practical arrangements within six months of
  1 October 2003; decisions under Art. 8 of 1049/2001 open a complaint to the Ombudsman and an
  action before the Court of Justice.
* Art. 19: review by the Council no later than three years after the end of the start-up period,
  which does not exceed three budgetary years.
* Art. 20: entry into force on the seventh day following publication: 14 December 1994.

## Not in the Regulation

* The seat: the Regulation does not fix it. Its first recital refers to the decision of
  29 October 1993 on the location of seats and to a declaration placing the Centre within the
  Commission's translation departments located in Luxembourg. No seat rule is modelled.
* Languages: only the joint Council and Commission Statement 2 (equal footing of the official
  languages), which is not an operative provision; not modelled.

## Assumptions

* Art. 2(1): "the European Police Office (Europol) and the Europol Drugs Unit" is one entry of
  the list, so the list has seven entries and gives seven Board seats.
* Art. 2(1): the duty to serve a listed body does not depend on the cooperation arrangement
  having been concluded; the arrangement only governs how they cooperate.
* Art. 2(2) is read literally: only agencies and offices "set up by the Council". Later bodies
  whose own founding acts require them to use the Centre are outside this model.
* Art. 6(2): "a two-thirds majority" is read as two thirds of the members entitled to vote (all
  members except the Chairman). The reading "two thirds of the votes cast" is given as
  `adoptedOfVotesCast`, with a counterexample showing the readings differ.
* Art. 6(1): a request by one third of the Art. 4(1)(a) members needs at least one requesting
  member.
* Art. 8(3): the report on the activities of year N is due by 15 June of year N + 1.
* Art. 11: the three months run from the day the body approached the Centre (Reg. 1182/71,
  `Period.lastDay`), and the communication is open from the day after the last day; the
  condition "before the review provided for in Article 19" is a Boolean input.
* Art. 14(10): "before 30 April" excludes 30 April itself.
* Art. 18a(2): six months from 1 October 2003 end on 1 April 2004 (Reg. 1182/71, Art. 3(2)(c)).
* Art. 19: the start-up period is counted in whole budgetary years from the first one; the review
  deadline is 31 December of the third year after the last of them.
* Amounts are in cents.

The last part of the module completes Arts. 1, 3, 7, 12, 15, 16 and 17.
-/

namespace EuLaw.Institutions.TranslationCentre

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 18a(2) and 20) -/

/-- Art. 20: the Regulation was published in OJ L 314 of 7 December 1994. -/
def published : Date := ⟨1994, 12, 7⟩

/-- Art. 20: entry into force on the seventh day following publication. -/
def inForce : Date := OfficialJournal.entryIntoForce published (some (.nthDayFollowing 7))

/-- Art. 20: the Regulation entered into force on 14 December 1994. -/
theorem inForce_eq : inForce = ⟨1994, 12, 14⟩ := by decide

/-- Art. 18a(2): Regulation 1645/2003 was published in OJ L 245 of 29 September 2003. -/
def amend2003Published : Date := ⟨2003, 9, 29⟩

/-- Art. 18a(2), with Art. 2 of Regulation 1645/2003: entry into force on the first day of the
    month following publication. -/
def amend2003InForce : Date := OfficialJournal.firstDayOfNthMonthFollowing amend2003Published 1

/-- Art. 18a(2): Regulation 1645/2003 entered into force on 1 October 2003. -/
theorem amend2003InForce_eq : amend2003InForce = ⟨2003, 10, 1⟩ := by decide

/-- Art. 18a(2): last day for the Board to adopt the practical arrangements implementing
    Regulation 1049/2001, six months from the entry into force of Regulation 1645/2003. -/
def practicalArrangementsDeadline : Date :=
  Date.ofDays (Period.lastDay amend2003InForce (.months 6))

/-- Art. 18a(2): the deadline was 1 April 2004, a working day (so Art. 3(4) of Regulation
    1182/71 does not move it). -/
theorem practicalArrangementsDeadline_eq :
    practicalArrangementsDeadline = ⟨2004, 4, 1⟩ ∧
    isWorkingDay [] (Period.lastDay amend2003InForce (.months 6)) = true := by decide

/-! ## Bodies served (Arts. 1 and 2) -/

/-- Art. 1: the Translation Centre for the bodies of the Union is established. -/
def established : Bool := true

/-- Art. 2(1): the agencies and offices listed, named as in the text. -/
inductive ListedBody where
  /-- European Environment Agency. -/
  | environmentAgency
  /-- European Training Foundation. -/
  | trainingFoundation
  /-- European Monitoring Centre for Drugs and Drug Addiction. -/
  | drugsMonitoringCentre
  /-- European Agency for the Evaluation of Medical Products (so in the consolidated text). -/
  | medicinesAgency
  /-- Agency for Health and Safety at Work. -/
  | healthSafetyAgency
  /-- Office for Harmonization in the Internal Market (trade marks, designs and models). -/
  | ohim
  /-- European Police Office (Europol) and the Europol Drugs Unit (one entry, see Assumptions). -/
  | europol
  deriving DecidableEq, Repr

/-- Art. 2(1): the list of agencies and offices, in the order of the text. -/
def listedBodies : List ListedBody :=
  [.environmentAgency, .trainingFoundation, .drugsMonitoringCentre, .medicinesAgency,
   .healthSafetyAgency, .ohim, .europol]

/-- Art. 2(1): the list has seven entries, each once. -/
theorem listedBodies_length : listedBodies.length = 7 ∧ listedBodies.Nodup := by decide

/-- Art. 2(1): every listed body is in the list. -/
theorem mem_listedBodies (b : ListedBody) : b ∈ listedBodies := by cases b <;> decide

/-- Art. 2: the kinds of body that may turn to the Centre. -/
inductive Body where
  /-- Art. 2(1): a listed agency or office. -/
  | listed (b : ListedBody)
  /-- Art. 2(2): another agency or office set up by the Council. -/
  | councilAgency
  /-- Art. 2(3): an institution or body of the Union with its own translation service. -/
  | withOwnService
  /-- Any other body: no access under this Regulation. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2: the basis on which a body uses the Centre. -/
inductive AccessBasis where
  /-- Art. 2(1): the Centre "shall provide" the services. -/
  | obligatory
  /-- Art. 2(2): access on the basis of arrangements with the Centre. -/
  | byArrangement
  /-- Art. 2(3): access on a voluntary basis under agreed arrangements. -/
  | voluntary
  /-- Not covered by Art. 2. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 2(1) to (3): the access basis of each kind of body. -/
def accessBasis : Body → AccessBasis
  | .listed _ => .obligatory
  | .councilAgency => .byArrangement
  | .withOwnService => .voluntary
  | .other => .none

/-- Art. 2(1) to (3): whether the Centre serves a body, given whether an arrangement with it
    has been concluded. -/
def served (b : Body) (arrangement : Bool) : Bool :=
  match accessBasis b with
  | .obligatory => true
  | .byArrangement | .voluntary => arrangement
  | .none => false

/-- Art. 2(1): a listed body is served whether or not the cooperation arrangement exists. -/
theorem listed_served (l : ListedBody) (a : Bool) : served (.listed l) a = true := rfl

/-- Art. 2(2) and 2(3): without an arrangement, only listed bodies are served. -/
theorem served_without_arrangement (b : Body) :
    served b false = true ↔ ∃ l, b = .listed l := by
  cases b <;> simp [served, accessBasis]

/-- Art. 2: an arrangement never removes access. -/
theorem served_mono (b : Body) (h : served b false = true) : served b true = true := by
  cases b <;> simp_all [served, accessBasis]

/-- Art. 2: a body outside Art. 2 is never served under this Regulation. -/
theorem other_not_served (a : Bool) : served .other a = false := rfl

/-- Art. 2(4): the Centre participates fully in the Interinstitutional Committee for
    Translation. -/
def participatesInICT : Bool := true

/-! ## Legal status (Arts. 3 and 16) -/

/-- Arts. 3 and 16: the legal status of the Centre. -/
structure LegalStatus where
  /-- Art. 3(1). -/
  legalPersonality : Bool
  /-- Art. 3(2): the most extensive legal capacity accorded to legal persons, in every Member
      State. -/
  fullCapacityInEveryMemberState : Bool
  /-- Art. 16: the Protocol on the Privileges and Immunities applies. -/
  privilegesProtocol : Bool
  deriving DecidableEq, Repr

/-- Arts. 3 and 16: the status the Regulation gives the Centre. -/
def legalStatus : LegalStatus := ⟨true, true, true⟩

/-! ## Management Board (Arts. 4 to 7) -/

/-- Art. 4(1): the variable parts of the composition of the Management Board. -/
structure Board where
  /-- Art. 4(1)(b): one representative per Member State. -/
  memberStates : Nat
  /-- Art. 4(1)(a), second part: Art. 2(2) bodies whose arrangement provides for a seat. -/
  arrangementBodiesRepresented : Nat
  /-- Art. 4(1)(d): institutions and bodies with their own translation service that concluded a
      voluntary agreement. -/
  voluntaryPartners : Nat
  deriving DecidableEq, Repr

/-- Art. 4(1)(c): two representatives of the Commission. -/
def commissionSeats : Nat := 2

/-- Art. 4(1)(a): the members representing agencies and offices (the seven listed bodies and the
    Art. 2(2) bodies represented). -/
def Board.agencyMembers (b : Board) : Nat := listedBodies.length + b.arrangementBodiesRepresented

/-- Art. 4(1): the number of members of the Board. -/
def Board.size (b : Board) : Nat :=
  b.agencyMembers + b.memberStates + commissionSeats + b.voluntaryPartners

/-- Art. 4(3) and Art. 6(3),(4): each member has one vote, except the Chairman, who is one of
    the Commission representatives and does not vote. -/
def Board.voters (b : Board) : Nat := b.size - 1

/-- Art. 6(2): a decision is adopted by a two-thirds majority of the members entitled to vote
    (see Assumptions). -/
def Board.adopted (b : Board) (inFavour : Nat) : Bool := 3 * inFavour ≥ 2 * b.voters

/-- Art. 6(2), alternative reading: two thirds of the votes cast. -/
def adoptedOfVotesCast (inFavour against : Nat) : Bool :=
  inFavour > 0 && 3 * inFavour ≥ 2 * (inFavour + against)

/-- Art. 6(2): more votes in favour never defeat a decision. -/
theorem adopted_mono (b : Board) {x y : Nat} (h : x ≤ y) (hx : b.adopted x = true) :
    b.adopted y = true := by
  simp only [Board.adopted, decide_eq_true_eq] at *; omega

/-- Art. 6(2): under the members reading, a decision adopted is also adopted under the
    votes-cast reading, whatever the abstentions. -/
theorem adopted_imp_votesCast (b : Board) (x y : Nat) (hv : x + y ≤ b.voters)
    (hpos : 0 < x) (h : b.adopted x = true) : adoptedOfVotesCast x y = true := by
  simp only [Board.adopted, adoptedOfVotesCast, decide_eq_true_eq, Bool.and_eq_true] at *
  omega

/-- Art. 6(2): the converse fails: with abstentions, two thirds of the votes cast need not be
    two thirds of the members. -/
theorem votesCast_not_imp_adopted :
    adoptedOfVotesCast 10 2 = true ∧ (Board.adopted ⟨27, 0, 0⟩ 10) = false := by decide

/-- Art. 4(1): the Board with 27 Member States and no further represented bodies has
    36 members and 35 votes. -/
theorem board27_size : (Board.size ⟨27, 0, 0⟩) = 36 ∧ (Board.voters ⟨27, 0, 0⟩) = 35 := by
  decide

/-- Art. 6(2): with 35 votes, 24 votes in favour are needed. -/
theorem board27_threshold (x : Nat) : Board.adopted ⟨27, 0, 0⟩ x = true ↔ x ≥ 24 := by
  show decide (3 * x ≥ 2 * 35) = true ↔ x ≥ 24
  rw [decide_eq_true_iff]; omega

/-- Arts. 4(1) and 6(2): no decision is adopted without at least 16 Member States, since the
    other members have only 8 votes. -/
theorem board27_memberStates (ms others : Nat) (hms : ms ≤ 27) (ho : others ≤ 8)
    (h : Board.adopted ⟨27, 0, 0⟩ (ms + others) = true) : ms ≥ 16 := by
  rw [board27_threshold] at h; omega

/-- Art. 4(1)(c) and 4(3): the Commission has two seats but, its representative chairing the
    Board, casts one vote. -/
theorem commission_one_vote : commissionSeats - 1 = 1 := rfl

/-- Art. 5: members of the Board are appointed for three years. -/
def memberTermEnd (appointed : Date) : Date := appointed.addMonths 36

/-- Art. 5(2): the appointment of Board members is renewable. -/
def memberRenewable : Bool := true

/-- Art. 6(1): the Board meets at least twice a year. -/
def meetingsSufficient (meetingsInYear : Nat) : Bool := meetingsInYear ≥ 2

/-- Art. 6(1): the Chairman must call a meeting at the request of at least one third of the
    Art. 4(1)(a) members. -/
def Board.requestTriggersMeeting (b : Board) (requesting : Nat) : Bool :=
  requesting > 0 && 3 * requesting ≥ b.agencyMembers

/-- Art. 6(1): with only the seven listed bodies represented, three of them can require a
    meeting and two cannot. -/
theorem three_agencies_trigger :
    Board.requestTriggersMeeting ⟨27, 0, 0⟩ 3 = true ∧
    Board.requestTriggersMeeting ⟨27, 0, 0⟩ 2 = false := by decide

/-- Art. 6(1): the request threshold is monotone in the number of requesting members. -/
theorem requestTriggers_mono (b : Board) {x y : Nat} (h : x ≤ y)
    (hx : b.requestTriggersMeeting x = true) : b.requestTriggersMeeting y = true := by
  simp only [Board.requestTriggersMeeting, Bool.and_eq_true, decide_eq_true_eq] at *; omega

/-- Art. 7: the Board adopts its own Rules of Procedure (a decision under Art. 6(2)). -/
def rulesOfProcedureAdoptedByBoard : Bool := true

/-! ## Work programme, annual report and Director (Arts. 8 and 9) -/

/-- Art. 8(1),(2): the work programme, and any adaptation, is adopted by the Board on a draft
    prepared by the Director. -/
def workProgrammeValid (draftByDirector adoptedByBoard : Bool) : Bool :=
  draftByDirector && adoptedByBoard

/-- Art. 8(3): the recipients of the annual report. -/
inductive ReportRecipient where
  | parliament | council | commission | courtOfAuditors
  /-- The bodies referred to in Art. 2. -/
  | art2Bodies
  deriving DecidableEq, Repr

/-- Art. 8(3): the annual report goes to all five recipients. -/
def reportRecipients : List ReportRecipient :=
  [.parliament, .council, .commission, .courtOfAuditors, .art2Bodies]

/-- Art. 8(3): the report on year `n` is transmitted by 15 June of year `n + 1`. -/
def annualReportDeadline (n : Nat) : Date := ⟨n + 1, 6, 15⟩

/-- Art. 9(1): the appointment of the Director. -/
structure DirectorAppointment where
  /-- Proposal from the Commission. -/
  proposedByCommission : Bool
  /-- Appointment by the Management Board (by a two-thirds majority, Art. 6(2)). -/
  appointedByBoard : Bool
  /-- Date of appointment. -/
  date : Date
  deriving DecidableEq, Repr

/-- Art. 9(1): the appointment is valid only on a Commission proposal and by the Board. -/
def DirectorAppointment.valid (a : DirectorAppointment) : Bool :=
  a.proposedByCommission && a.appointedByBoard

/-- Art. 9(1): the Director is appointed for five years. -/
def DirectorAppointment.termEnd (a : DirectorAppointment) : Date := a.date.addMonths 60

/-- Art. 9(1): the appointment is renewable. -/
def directorRenewable : Bool := true

/-- Art. 9(2): the responsibilities of the Director. -/
inductive DirectorTask where
  | workProgrammeAndBoardDecisions | dayToDayAdministration | centreTasks
  | budgetImplementation | staffMatters | boardMeetingPreparation
  deriving DecidableEq, Repr

/-- Art. 9(2): the six responsibilities listed. -/
def directorTasks : List DirectorTask :=
  [.workProgrammeAndBoardDecisions, .dayToDayAdministration, .centreTasks,
   .budgetImplementation, .staffMatters, .boardMeetingPreparation]

/-- Art. 9(2): every responsibility is in the list. -/
theorem mem_directorTasks (t : DirectorTask) : t ∈ directorTasks := by cases t <;> decide

/-- Art. 9(2),(3): the Director is the legal representative of the Centre and is accountable
    to the Board. -/
def directorLegalRepresentative : Bool := true

/-! ## Budget (Arts. 10, 12 and 13) -/

/-- Art. 10(2)(b) and 10(3): the budget of a financial year, in cents. -/
structure Budget where
  /-- Art. 10(2)(b): payments by the bodies for which the Centre works. -/
  paymentsBodies : Nat
  /-- Art. 10(2)(b): payments by the institutions and organs with which collaboration was
      agreed, interinstitutional activities included. -/
  paymentsCollaboration : Nat
  /-- Art. 10(2)(b) and 13(6): the Community subsidy authorised by the budgetary authority. -/
  subsidy : Nat
  /-- Art. 10(3): staff remuneration. -/
  staff : Nat
  /-- Art. 10(3): administrative and infrastructure expenses. -/
  administrative : Nat
  /-- Art. 10(3): operation costs. -/
  operation : Nat
  deriving DecidableEq, Repr

/-- Art. 10(2)(b): total revenue. -/
def Budget.revenue (b : Budget) : Nat := b.paymentsBodies + b.paymentsCollaboration + b.subsidy

/-- Art. 10(2)(b): revenue from payments for work performed. -/
def Budget.payments (b : Budget) : Nat := b.paymentsBodies + b.paymentsCollaboration

/-- Art. 10(3): total expenditure. -/
def Budget.expenditure (b : Budget) : Nat := b.staff + b.administrative + b.operation

/-- Arts. 10(2)(a) and 13(2): revenue and expenditure are in balance. -/
def Budget.balanced (b : Budget) : Bool := b.revenue == b.expenditure

/-- Arts. 10(2)(a) and 13(2): a balanced budget has exactly the subsidy that covers what
    payments do not. -/
theorem balanced_iff (b : Budget) :
    b.balanced = true ↔ b.payments ≤ b.expenditure ∧ b.subsidy = b.expenditure - b.payments := by
  simp only [Budget.balanced, Budget.revenue, Budget.payments, beq_iff_eq]; omega

/-- Arts. 10(2)(a) and 13(2): payments above expenditure cannot be balanced by any subsidy. -/
theorem surplus_not_balanced (b : Budget) (h : b.payments > b.expenditure) :
    b.balanced = false := by
  cases hb : b.balanced
  · rfl
  · have := (balanced_iff b).1 hb; omega

/-- Art. 10(1) and 13(1): the financial year is the calendar year `n`. -/
def financialYearStart (n : Nat) : Date := ⟨n, 1, 1⟩

/-- Art. 13(3): the estimate for financial year `n` is forwarded to the Commission by 31 March of
    year `n - 1`. -/
def estimateDeadline (n : Nat) : Date := ⟨n - 1, 3, 31⟩

/-- Art. 13(7): the budget adopted by the Board becomes final once the general budget of the
    Union is finally adopted. -/
def budgetFinal (adoptedByBoard generalBudgetAdopted : Bool) : Bool :=
  adoptedByBoard && generalBudgetAdopted

/-- Art. 13(8): last day for a branch of the budgetary authority to forward its opinion on a
    project with significant financial implications, six weeks after notification (Reg.
    1182/71). -/
def projectOpinionDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.weeks 6)

/-- Art. 13(8): the opinion period is never shorter than 42 days. -/
theorem projectOpinionDeadline_ge (hol : List Date) (notified : Date) :
    notified.toDays + 42 ≤ projectOpinionDeadline hol notified :=
  lastDay_le_periodEnd hol notified (.weeks 6)

/-- Art. 12: the assistance the Commission provides. -/
inductive Assistance where
  /-- Art. 12(1): terminology, databases, documentation, machine translation, training, records
      of freelance translators. -/
  | supportService
  /-- Art. 12(1): secondment of officials to posts at the Centre. -/
  | secondment
  /-- Art. 12(2): payment of salaries, health insurance, pension schemes, social services. -/
  | basicAdministration
  deriving DecidableEq, Repr

/-- Art. 12: the Commission provides its assistance only on the basis of an arrangement with the
    Centre, and always against reimbursement of costs: the result is the amount the Centre owes
    for assistance costing `cost`, or `none` without an arrangement. -/
def assistanceCharge (_a : Assistance) (arrangement : Bool) (cost : Nat) : Option Nat :=
  if arrangement then some cost else none

/-- Art. 12: assistance is never free. -/
theorem assistance_reimbursed (a : Assistance) (cost : Nat) :
    assistanceCharge a true cost = some cost := rfl

/-! ## Accounts and discharge (Art. 14) -/

/-- Art. 14(2): provisional accounts to the Commission's accounting officer by 1 March. -/
def provisionalToCommission (n : Nat) : Date := ⟨n + 1, 3, 1⟩

/-- Art. 14(3): provisional accounts to the Court of Auditors by 31 March. -/
def provisionalToCourt (n : Nat) : Date := ⟨n + 1, 3, 31⟩

/-- Art. 14(6): final accounts, with the Board's opinion, to the Parliament, the Council and the
    Court of Auditors by 1 July. -/
def finalAccounts (n : Nat) : Date := ⟨n + 1, 7, 1⟩

/-- Art. 14(8): the Director's reply to the Court's observations by 30 September. -/
def replyToCourt (n : Nat) : Date := ⟨n + 1, 9, 30⟩

/-- Art. 14(10): the discharge for year `n` is given before 30 April of year `n + 2`. -/
def dischargeLimit (n : Nat) : Date := ⟨n + 2, 4, 30⟩

/-- Art. 14(10): the discharge is given by the Parliament, on a recommendation of the Council
    acting by a qualified majority, before 30 April of year `n + 2`. -/
def dischargeValid (n : Nat) (councilRecommendation : Bool) (day : Date) : Bool :=
  councilRecommendation && decide (day < dischargeLimit n)

/-- Helper for Art. 14: dates of the form used by Art. 14 are valid. -/
theorem valid_date (y m d : Nat) (hy : 1 ≤ y) (hm1 : 1 ≤ m) (hm2 : m ≤ 12) (hd1 : 1 ≤ d)
    (hd : d ≤ daysInMonth y m) : (⟨y, m, d⟩ : Date).Valid :=
  ⟨hy, hm1, hm2, hd1, hd⟩

/-- Helper for Art. 14: comparison of valid dates through their keys. -/
theorem lt_of_key {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a.key < b.key) : a < b :=
  Date.toDays_lt_of_key_lt ha hb h

/-- Art. 14: for every financial year, the deadlines follow each other in the order of the
    text: 1 March, 31 March, 1 July, 30 September, then 30 April of year `n + 2`. -/
theorem accounts_in_order (n : Nat) :
    provisionalToCommission n < provisionalToCourt n ∧
    provisionalToCourt n < finalAccounts n ∧
    finalAccounts n < replyToCourt n ∧
    replyToCourt n < dischargeLimit n := by
  have v1 := valid_date (n + 1) 3 1 (by omega) (by decide) (by decide) (by decide)
    (by simp [daysInMonth])
  have v2 := valid_date (n + 1) 3 31 (by omega) (by decide) (by decide) (by decide)
    (by simp [daysInMonth])
  have v3 := valid_date (n + 1) 7 1 (by omega) (by decide) (by decide) (by decide)
    (by simp [daysInMonth])
  have v4 := valid_date (n + 1) 9 30 (by omega) (by decide) (by decide) (by decide)
    (by simp [daysInMonth])
  have v5 := valid_date (n + 2) 4 30 (by omega) (by decide) (by decide) (by decide)
    (by simp [daysInMonth])
  refine ⟨lt_of_key v1 v2 ?_, lt_of_key v2 v3 ?_, lt_of_key v3 v4 ?_, lt_of_key v4 v5 ?_⟩ <;>
    simp only [Date.key, provisionalToCommission, provisionalToCourt, finalAccounts, replyToCourt,
      dischargeLimit] <;> omega

/-- Arts. 13(3) and 14: the estimate for a year is due before its accounts. -/
theorem estimate_before_accounts (n : Nat) (hn : 2 ≤ n) :
    estimateDeadline n < provisionalToCommission n := by
  have v1 := valid_date (n - 1) 3 31 (by omega) (by decide) (by decide) (by decide)
    (by simp [daysInMonth])
  have v2 := valid_date (n + 1) 3 1 (by omega) (by decide) (by decide) (by decide)
    (by simp [daysInMonth])
  exact lt_of_key v1 v2 (by simp only [Date.key, estimateDeadline, provisionalToCommission]; omega)

/-- Art. 14(10): a discharge on 30 April of year `n + 2` is late. -/
theorem discharge_30April_late (n : Nat) (r : Bool) :
    dischargeValid n r ⟨n + 2, 4, 30⟩ = false := by
  have h : ¬ ((⟨n + 2, 4, 30⟩ : Date) < dischargeLimit n) := fun h => Nat.lt_irrefl _ h
  simp [dischargeValid, h]

/-- Art. 15: the Centre's financial rules may depart from the framework Financial Regulation
    2343/2002 only where specifically required for its operation and with the Commission's prior
    consent; they are adopted by the Board after consulting the Commission. -/
def financialRulesLawful (commissionConsulted departs specificallyRequired priorConsent : Bool) :
    Bool :=
  commissionConsulted && (!departs || (specificallyRequired && priorConsent))

/-- Art. 15: a departure without the Commission's prior consent is unlawful. -/
theorem departure_needs_consent (c r : Bool) : financialRulesLawful c true r false = false := by
  cases c <;> cases r <;> rfl

/-! ## Difficulties with the services (Art. 11) -/

/-- Art. 11(2): a listed body that approached the Centre on `approached` and found no solution
    may send a substantiated communication to the Commission once three months have run, before
    the review provided for in Art. 19. -/
def mayReferToCommission (b : Body) (reviewHeld solutionFound : Bool) (approached today : Date) :
    Bool :=
  (match b with | .listed _ => true | _ => false) && !reviewHeld && !solutionFound &&
    decide (Period.lastDay approached (.months 3) < today.toDays)

/-- Art. 11: only the Art. 2(1) bodies have this procedure. -/
theorem refer_only_listed (r s : Bool) (a t : Date) :
    mayReferToCommission .councilAgency r s a t = false := rfl

/-- Art. 11(2): waiting longer never removes the right to refer. -/
theorem refer_mono (b : Body) (r s : Bool) (a : Date) {t u : Date} (htu : t ≤ u)
    (h : mayReferToCommission b r s a t = true) : mayReferToCommission b r s a u = true := by
  have htu' : t.toDays ≤ u.toDays := htu
  simp only [mayReferToCommission, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨h.1, Nat.lt_of_lt_of_le h.2 htu'⟩

/-! ## Staff and liability (Arts. 17 and 18) -/

/-- Art. 17(3): implementing provisions are adopted by the Board in agreement with the
    Commission. -/
def staffProvisionsValid (adoptedByBoard commissionAgrees : Bool) : Bool :=
  adoptedByBoard && commissionAgrees

/-- Art. 17(1),(2): the Staff Regulations apply and the Centre exercises the appointing
    authority powers. -/
def staffRegulationsApply : Bool := true

/-- Art. 18: the kinds of liability. -/
inductive Liability where
  /-- Art. 18(1): contractual liability, with or without an arbitration clause. -/
  | contractual (arbitrationClause : Bool)
  /-- Art. 18(2): non-contractual liability for damage caused by servants in performance of
      their duties. -/
  | nonContractual
  /-- Art. 18(3): personal liability of servants. -/
  | personal
  deriving DecidableEq, Repr

/-- Art. 18: the applicable law. -/
inductive GoverningLaw where
  /-- Art. 18(1): the law applicable to the contract. -/
  | lawOfContract
  /-- Art. 18(2): the general principles common to the laws of the Member States. -/
  | commonPrinciples
  /-- Art. 18(3): the provisions applying to the servants. -/
  | servantRules
  deriving DecidableEq, Repr

/-- Art. 18: the law governing each kind of liability. -/
def governingLaw : Liability → GoverningLaw
  | .contractual _ => .lawOfContract
  | .nonContractual => .commonPrinciples
  | .personal => .servantRules

/-- Art. 18(1),(2): the Court of Justice has jurisdiction under an arbitration clause and for
    non-contractual liability. -/
def courtOfJusticeJurisdiction : Liability → Bool
  | .contractual clause => clause
  | .nonContractual => true
  | .personal => false

/-- Art. 18(1): without an arbitration clause, the Court of Justice has no contractual
    jurisdiction under this Regulation. -/
theorem no_clause_no_court : courtOfJusticeJurisdiction (.contractual false) = false := rfl

/-! ## Access to documents (Art. 18a) -/

/-- Art. 18a(1): Regulation 1049/2001 applies to documents held by the Centre. -/
def access1049Applies : Bool := true

/-- Art. 18a(1) with Art. 7(1),(3) of Regulation 1049/2001: the Centre's last day to reply to an
    initial application (reused from `AccessToDocuments`). -/
def initialReplyDeadline (hol : List Date) (registered : Date)
    (ext : Option AccessToDocuments.Extension) : Nat :=
  AccessToDocuments.replyDeadline hol registered ext

/-- Art. 18a(1): the Centre replies within 30 working days at most. -/
theorem initialReplyDeadline_le (hol : List Date) (r : Date)
    (ext : Option AccessToDocuments.Extension) :
    initialReplyDeadline hol r ext ≤ AccessToDocuments.addWorkingDays hol r.toDays 30 :=
  AccessToDocuments.replyDeadline_le_30 hol r ext

/-- Art. 18a(3): the remedies against a decision under Art. 8 of Regulation 1049/2001. -/
inductive Remedy where
  /-- Complaint to the Ombudsman (Art. 195 EC, now Art. 228 TFEU). -/
  | ombudsmanComplaint
  /-- Action before the Court of Justice (Art. 230 EC, now Art. 263 TFEU). -/
  | courtAction
  deriving DecidableEq, Repr

/-- Art. 18a(3): after the confirmatory stage, a total or partial refusal, or a deemed refusal,
    opens both remedies; full access opens none. -/
def remedies (s : AccessToDocuments.FinalStatus) : List Remedy :=
  if s.remediesAvailable then [.ombudsmanComplaint, .courtAction] else []

/-- Art. 18a(3) with Art. 8(3) of Regulation 1049/2001: silence on a confirmatory application
    opens both remedies. -/
theorem silence_opens_remedies :
    remedies .deemedRefusal = [.ombudsmanComplaint, .courtAction] := rfl

/-- Art. 18a(3): no remedy is needed after full access. -/
theorem full_access_no_remedy : remedies .fullyGranted = [] := rfl

/-! ## Review (Art. 19) -/

/-- Art. 19: the latest date for the review, given the first budgetary year of the start-up
    period and its length in budgetary years (at most three; `none` if the length is outside
    1 to 3). -/
def latestReview (firstYear startUpYears : Nat) : Option Date :=
  if 1 ≤ startUpYears ∧ startUpYears ≤ 3 then some ⟨firstYear + startUpYears + 2, 12, 31⟩
  else none

/-- Art. 19: the review is due at the latest five years after the end of the first budgetary
    year. -/
theorem latestReview_bound (y k : Nat) (d : Date) (h : latestReview y k = some d) :
    d.year ≤ y + 5 := by
  unfold latestReview at h
  split at h
  · cases h; simp only; omega
  · cases h

/-- Art. 19: a start-up period of four budgetary years is not allowed. -/
theorem startUp_four_excluded (y : Nat) : latestReview y 4 = none := rfl

/-! ## Remaining rules on the Centre (Arts. 1, 3, 7, 12, 15, 16 and 17) -/

/-- Arts. 1 and 3(1): a body can bear rights and duties of its own once it is established with
    legal personality. -/
def canActInOwnName (isEstablished personality : Bool) : Bool := isEstablished && personality

/-- Arts. 1 and 3(1): the Centre can. -/
theorem centre_acts_in_own_name : canActInOwnName established true = true := by decide

/-- Art. 3(2): the legal capacity of the Centre in a Member State: the most extensive one its law
    accords to a legal person, among the capacities it knows (each a list of acts). -/
def capacityIn (nationalCapacities : List (List String)) : List String :=
  nationalCapacities.foldl (fun best c => if best.length < c.length then c else best) []

/-- Art. 3(2): with a law that gives associations fewer acts than companies, the Centre has the
    capacity of companies. -/
theorem capacity_example :
    capacityIn [["contract"], ["contract", "acquire property", "be a party to proceedings"]] =
      ["contract", "acquire property", "be a party to proceedings"] := by decide

/-- Art. 7: whose decision the Rules of Procedure are: the Board alone, without the agreement of
    the Commission that Art. 17(3) requires for staff provisions. -/
def rulesOfProcedureValid (adoptedByBoard _commissionAgrees : Bool) : Bool := adoptedByBoard

/-- Arts. 7 and 17(3): the two instruments differ on the agreement of the Commission. -/
theorem agreement_only_for_staff :
    rulesOfProcedureValid true false = true ∧ staffProvisionsValid true false = false := by decide

/-- Art. 12: the services of each kind of assistance, as listed. -/
def assistanceServices : Assistance → List String
  | .supportService =>
      ["terminology", "data bases", "documentation", "machine translation", "training",
       "records of freelance translators"]
  | .secondment => ["secondment of officials to posts at the Centre"]
  | .basicAdministration =>
      ["payment of salaries", "health insurance", "pension schemes", "social services"]

/-- Art. 15, as replaced by Regulation (EC) No 1645/2003: rules in line with the framework
    Financial Regulation need only the consultation of the Commission. -/
theorem no_departure_no_consent (r p : Bool) : financialRulesLawful true false r p = true := by
  cases r <;> cases p <;> rfl

/-- Arts. 16 and 17(1): the regimes that apply to the Centre and to its staff. -/
def applicableRegimes : List (Nat × String) :=
  [(16, "Protocol on the Privileges and Immunities of the European Communities"),
   (17, "rules and regulations applying to officials and other servants")]

/-- Art. 17(2): who appoints a member of staff: the Centre, for its own staff; seconded officials
    (Art. 12(1)) stay under the appointing authority of their institution. -/
def appointingAuthority (staffOfTheCentre : Bool) (homeInstitution : String) : String :=
  if staffOfTheCentre then "Translation Centre" else homeInstitution

/-- Art. 17(3): what the implementing provisions must ensure, inter alia: the confidentiality of
    certain work. -/
def staffProvisionsSufficient (adoptedByBoard commissionAgrees ensureConfidentiality : Bool) :
    Bool :=
  staffProvisionsValid adoptedByBoard commissionAgrees && ensureConfidentiality

/-- Art. 17(3): provisions silent on confidential work are insufficient. -/
theorem confidentiality_needed (b c : Bool) : staffProvisionsSufficient b c false = false := by
  simp [staffProvisionsSufficient]

end EuLaw.Institutions.TranslationCentre
