import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.Comitology
import EuLawLean.Institutions.OfficialJournal

/-!
# Executive agencies: Council Regulation (EC) No 58/2003

Council Regulation (EC) No 58/2003 of 19 December 2002 laying down the statute for executive
agencies to be entrusted with certain tasks in the management of Community programmes
(OJ L 11, 16.1.2003, p. 1, CELEX 32003R0058, ELI <http://data.europa.eu/eli/reg/2003/58/oj>).
Version used: the text as published, retrieved from CELLAR; CELLAR records no amending act and no
corrigendum, so it is the text in force. Its references to the EC Treaty, to Regulation
1605/2002 and to Decision 1999/468/EC are read as they stand; the dates it states (Arts. 9, 13, 14)
are modelled as written.

## Checked figures and rules

* Art. 1: the Commission, under its own control and responsibility, may entrust executive agencies
  with tasks in the management of Community programmes.
* Art. 3(1): set-up decided by the Commission after a prior cost-benefit analysis; the Commission
  determines the lifetime of the agency. Art. 3(2): extension for a period not exceeding the one
  originally provided for, renewable; winding-up where the agency is no longer required or no
  longer complies with sound financial management; two liquidators; these decisions are based on
  the cost-benefit analysis. Art. 3(3): procedure of Art. 24(2). Art. 3(4): the budgetary
  authority is informed when a programme is adopted.
* Art. 5(1): the agency is located where the Commission and its departments are located.
* Art. 6(1): any task required to implement a programme may be entrusted, except tasks requiring
  discretionary powers in translating political choices into action. Art. 6(2): project
  management, budget implementation (contracts and grants), gathering information.
* Art. 7: managed by a Steering Committee and a director.
* Art. 8(1): five members appointed by the Commission. Art. 8(2): term of two years in principle,
  renewable; members stay in office after expiry until renewed or replaced. Art. 8(4): at least
  four meetings a year; convened at the request of at least a simple majority of members.
  Art. 8(5): each member may represent only one other member. Art. 8(6): simple majority of votes,
  casting vote of the chair.
* Art. 9(2): annual work programme adopted no later than the beginning of each year. Art. 9(7):
  annual activity report no later than 31 March; Commission summary to the budgetary authority
  no later than 15 June.
* Art. 10(1): the director is an official appointed by the Commission. Art. 10(2): four years in
  principle, renewable; early removal by the Commission after the opinion of the Steering
  Committee.
* Art. 12(1): the financial year is the calendar year. Art. 12(2): revenue and expenditure in
  balance. Art. 12(3): revenue includes a subsidy entered in the general budget.
* Art. 13(2): draft operating budget adopted by the Steering Committee no later than 1 March for
  the following financial year.
* Art. 14(2)(a): provisional accounts by 1 March; Art. 14(2)(b): final accounts by 1 July of the
  following year; Art. 14(3): discharge by the European Parliament no later than 29 April of
  year n+2.
* Art. 18(1): seconded officials (in positions of responsibility), temporary staff recruited
  directly, other servants on renewable contracts. Art. 18(2): the institution of origin does not
  fill posts vacated by secondment; the posts concerned do not exceed the number necessary.
* Art. 22(1): referral to the Commission within one month of the day the party learnt of the act;
  Commission decision within two months of the date proceedings were instituted; failure to reply
  is an implicit rejection. Art. 22(2): review on the Commission's own initiative, decision within
  two months. Art. 22(3): suspension, interim measures; final decision upholds the act or requires
  its modification in whole or in part. Art. 22(5): action for annulment against the explicit or
  implicit rejection.
* Art. 23(1): special access-to-documents rules within six months of the setting-up.
* Art. 24(2): Arts. 5 and 7 of Decision 1999/468/EC (regulatory procedure). Under Art. 13(1)(c) of
  Regulation (EU) No 182/2011 (see `EuLaw.Institutions.Comitology`) this is now the examination
  procedure with Art. 5(4)(b) deemed to apply: no opinion bars adoption.
* Art. 25(1) and (2): external evaluation of the first three years, repeated every three years.
  Art. 25(4): winding-up if the existence of the agency is no longer justified.
* Art. 26: annual activity report first for 2003; Art. 14(2)(b) deadline first for 2005; for
  earlier years, final accounts by 15 September.
* Art. 27: entry into force on the 10th day following publication (16 January 2003), that is
  26 January 2003.

## Assumptions

* Periods of Art. 22 and Art. 23(1) are computed under Regulation 1182/71 (the day of the event
  does not count; the period is extended to the next working day of the Commission), with the
  Commission's holidays as a parameter.
* A referral made after the one-month period is treated as out of time (inadmissible); the
  Regulation does not state the consequence expressly.
* The date "on which proceedings were instituted" is the date of the referral.
* Art. 22(2) is garbled in the English text ("within two months of the day on which that review,
  after having heard..."); it is read as two months from the day the review was opened.
* An explicit decision given after the two-month period does not undo the implicit rejection
  already deemed to have occurred; only a decision within the period counts as an explicit
  decision in `status`.
* Art. 8(4) "by at least a simple majority" of members is read as more than half of the five
  members, that is three. Art. 8(6) "simple majority of votes" is read as more votes in favour than
  against among the votes cast (in person or by proxy).
* Terms "in principle" (Arts. 8(2), 10(2)) are modelled as the standard term, with a Boolean for a
  different term justified by the length of the programme.
* Art. 5(1): the Commission's places of work under the seats Protocol are Brussels and
  Luxembourg.
* Art. 9(7) reports on the previous financial year; the 15 September deadline of Art. 26(c) falls
  in the year following the financial year.
* Art. 3(1) only requires a "prior cost-benefit analysis"; `maySetUp` also requires that it be
  favourable to the set-up, reading the analysis as the basis of the decision (Art. 3(2) last
  sentence).
* Art. 3(2): each extension and each renewal is capped by the lifetime originally provided for.
* Art. 10(2) has no holdover clause like Art. 8(2); the director's office is read as ending at the
  end of the term unless renewed.
* Art. 18(2) "subject to permanent activities" is read as an exception allowing the institution of
  origin to fill the vacated post.
* Art. 22(5): a decision requiring the act to be modified in part is not treated as a rejection of
  the appeal; only an implicit rejection or a decision upholding the act is.
* Qualitative duties (cost-benefit factors, sound financial management, the political-discretion
  test of Art. 6(1)) are Boolean inputs.

Not modelled: Arts. 1, 2, 4, 7, 11, 15 to 17, 19 to 21 (aim, definitions, legal status,
structure, director's tasks, financial rules, privileges, supervision, liability) beyond the
docstrings above; Art. 8(3); Art. 22(3) first sentence (suspension, interim measures) and
Art. 22(4); Art. 24(2) second subparagraph (three-month period of Art. 5(6) of Decision
1999/468/EC).
-/

namespace EuLaw.Institutions.ExecutiveAgencies

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

/-! ## Adoption and entry into force (Art. 27) -/

/-- Art. 27, closing formula: adopted at Brussels on 19 December 2002. -/
def adopted : Date := ⟨2002, 12, 19⟩

/-- Art. 27: published in OJ L 11 of 16 January 2003. -/
def published : Date := ⟨2003, 1, 16⟩

/-- Art. 27: entry into force on the 10th day following publication. -/
def inForce : Date :=
  OfficialJournal.entryIntoForce published (some (.nthDayFollowing 10))

/-! ## Set-up, lifetime and winding-up (Art. 3, Art. 25(4)) -/

/-- Art. 3(1): factors of the cost-benefit analysis, reduced to whether the analysis was carried
out before the decision and whether it supports outsourcing. -/
structure CostBenefit where
  /-- The analysis was carried out before the decision (Art. 3(1): "prior"). -/
  prior : Bool
  /-- The analysis, weighing the Art. 3(1) factors, supports the decision. -/
  favourable : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the Commission may set up an executive agency only after a prior, favourable
cost-benefit analysis, with a lifetime it determines (in months, positive). -/
def maySetUp (cba : CostBenefit) (lifetimeMonths : Nat) : Bool :=
  cba.prior && cba.favourable && lifetimeMonths > 0

/-- Art. 3(2) first sentence: an extension may not exceed the lifetime originally provided for. -/
def extensionLawful (originalMonths extMonths : Nat) : Bool := extMonths ≤ originalMonths

/-- Art. 3(2): every extension and renewal is lawful. -/
def allExtensionsLawful (originalMonths : Nat) : List Nat → Bool
  | [] => true
  | e :: es => extensionLawful originalMonths e && allExtensionsLawful originalMonths es

/-- Art. 3(2): sum of the extensions granted. -/
def extensionsTotal : List Nat → Nat
  | [] => 0
  | e :: es => e + extensionsTotal es

/-- Art. 3(1) and (2): total lifetime after the original period and its extensions. -/
def totalLifetime (originalMonths : Nat) (exts : List Nat) : Nat :=
  originalMonths + extensionsTotal exts

/-- Art. 3(2) third sentence and Art. 25(4): the Commission shall wind the agency up where it no
longer requires its services, where its existence no longer complies with sound financial
management, or where after an evaluation its existence is no longer justified. -/
def mustWindUp (noLongerRequired notSoundManagement evaluationNegative : Bool) : Bool :=
  noLongerRequired || notSoundManagement || evaluationNegative

/-- Art. 3(2): the Commission appoints two liquidators. -/
def liquidators : Nat := 2

/-- Art. 3(3) and Art. 24(2): decisions under Art. 3(1) and (2) follow Arts. 5 and 7 of Decision
1999/468/EC, now (Art. 13(1)(c) of Regulation 182/2011) the examination procedure in which "no
opinion" bars adoption. -/
def committeeContext : Comitology.Context := { noOpinionBars := true }

/-! ## Seat (Art. 5) -/

/-- Art. 5(1): candidate locations of an executive agency. -/
inductive Seat where
  | brussels
  | luxembourg
  | other
  deriving DecidableEq, Repr

/-- Art. 5(1): the agency is located where the Commission and its departments are located
(Brussels or Luxembourg, under the seats Protocol). -/
def seatLawful : Seat → Bool
  | .brussels | .luxembourg => true
  | .other => false

/-! ## Tasks (Art. 6) -/

/-- Art. 6(2): kinds of tasks; `other` covers any other task required to implement a programme
(Art. 6(1)). -/
inductive TaskKind where
  /-- Art. 6(2)(a): managing phases of specific projects and the related checks. -/
  | projectManagement
  /-- Art. 6(2)(b): budget implementation, award of contracts and grants. -/
  | budgetImplementation
  /-- Art. 6(2)(c): gathering, analysing and transmitting information to the Commission. -/
  | informationGathering
  /-- Art. 6(1): any other task required to implement a Community programme. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(1): a task proposed for entrustment. -/
structure Task where
  /-- Kind of task (Art. 6(2)). -/
  kind : TaskKind
  /-- The task requires discretionary powers in translating political choices into action. -/
  politicalDiscretion : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): a task may be entrusted unless it requires discretionary powers in translating
political choices into action, whatever its kind. -/
def entrustable (t : Task) : Bool := !t.politicalDiscretion

/-! ## Steering Committee (Arts. 8 and 9) and director (Art. 10) -/

/-- Art. 8(1): the Steering Committee has five members. -/
def steeringMembers : Nat := 5

/-- Art. 8(2): standard term of a Steering Committee member, in months (two years). -/
def steeringTermMonths : Nat := 24

/-- Art. 10(2): standard term of the director, in months (four years). -/
def directorTermMonths : Nat := 48

/-- Arts. 8(2) and 10(2): a term is lawful if it is the standard term or a different term
justified by the length of time fixed for implementing the programme ("in principle"). -/
def termLawful (standard months : Nat) (justifiedByProgramme : Bool) : Bool :=
  months == standard || justifiedByProgramme

/-- Art. 8(1): a composition of the Steering Committee is lawful with exactly five members, all
appointed by the Commission. -/
def compositionLawful (members : Nat) (allAppointedByCommission : Bool) : Bool :=
  members == steeringMembers && allAppointedByCommission

/-- Art. 8(2) last sentence: a member appointed on `start` stays in office, even after the expiry
of the term, until renewed or replaced (`replacedOn`). -/
def memberInOffice (start : Date) (replacedOn : Option Date) (d : Date) : Bool :=
  decide (start ≤ d) &&
    match replacedOn with
    | none => true
    | some r => decide (d < r)

/-- Art. 10(2): the director holds office from `start` for `months` months, unless renewed
(not modelled here: a renewal is a new appointment) or removed earlier (`removedOn`). No rule
extends the director's office beyond the term. -/
def directorInOffice (start : Date) (months : Nat) (removedOn : Option Date) (d : Date) : Bool :=
  decide (start ≤ d) && decide (d < start.addMonths months) &&
    match removedOn with
    | none => true
    | some r => decide (d < r)

/-- Art. 10(2) last sentence: early removal requires the prior opinion of the Steering Committee. -/
def removalLawful (steeringOpinionReceived : Bool) : Bool := steeringOpinionReceived

/-- Art. 8(4): the Steering Committee meets at least four times a year. -/
def meetingsSufficient (meetingsInYear : Nat) : Bool := meetingsInYear ≥ 4

/-- Art. 8(4): members may convene a meeting by at least a simple majority of the five members. -/
def membersMayConvene (requesting : Nat) : Bool := 2 * requesting > steeringMembers

/-- Art. 8(5): each member may represent only one other member. -/
def proxiesLawful (proxiesHeld : List Nat) : Bool := proxiesHeld.all (· ≤ 1)

/-- Art. 8(6): a decision is adopted by a simple majority of votes; in a tie the chair has the
casting vote. -/
def steeringAdopts (yes no : Nat) (chairInFavour : Bool) : Bool :=
  decide (yes > no) || (decide (yes = no) && chairInFavour)

/-! ## Annual calendar (Arts. 9, 13, 14 and 26) -/

/-- Art. 9(2): annual work programme for year `y` adopted no later than the beginning of `y`. -/
def workProgrammeDeadline (y : Nat) : Date := ⟨y, 1, 1⟩

/-- Art. 13(2): draft operating budget for financial year `y` adopted no later than 1 March of the
previous year. -/
def draftBudgetDeadline (y : Nat) : Date := ⟨y - 1, 3, 1⟩

/-- Art. 9(7) first subparagraph: annual activity report on year `y`, no later than 31 March of
the following year. -/
def activityReportDeadline (y : Nat) : Date := ⟨y + 1, 3, 31⟩

/-- Art. 9(7) second subparagraph: the Commission's summary of the reports on year `y`, no later
than 15 June of the following year. -/
def summaryDeadline (y : Nat) : Date := ⟨y + 1, 6, 15⟩

/-- Art. 26(a): the activity report is due for the first time for the 2003 financial year. -/
def activityReportDue (y : Nat) : Bool := y ≥ 2003

/-- Art. 14(2)(a): provisional accounts for year `y`, by 1 March of the following year. -/
def provisionalAccountsDeadline (y : Nat) : Date := ⟨y + 1, 3, 1⟩

/-- Art. 14(2)(b) and Art. 26(b), (c): final accounts for year `y`, by 1 July of the following year
from the 2005 financial year, by 15 September for earlier years. -/
def finalAccountsDeadline (y : Nat) : Date :=
  if y ≥ 2005 then ⟨y + 1, 7, 1⟩ else ⟨y + 1, 9, 15⟩

/-- Art. 14(3): discharge for year `y` no later than 29 April of year `y + 2`. -/
def dischargeDeadline (y : Nat) : Date := ⟨y + 2, 4, 29⟩

/-! ## Operating budget (Art. 12) -/

/-- Art. 12: an operating budget, amounts in cents. -/
structure OperatingBudget where
  /-- Art. 12(3): subsidy entered in the general budget of the Union. -/
  subsidy : Nat
  /-- Art. 12(3): other revenue determined by the budgetary authority. -/
  otherRevenue : Nat
  /-- Expenditure forecast. -/
  expenditure : Nat
  deriving DecidableEq, Repr

/-- Art. 12(2): revenue and expenditure are in balance. -/
def OperatingBudget.balanced (b : OperatingBudget) : Bool :=
  b.subsidy + b.otherRevenue == b.expenditure

/-! ## Staff (Art. 18) -/

/-- Art. 18(1): categories of staff of an executive agency. -/
inductive StaffCategory where
  /-- Officials seconded as temporary staff by the institutions. -/
  | secondedOfficial
  /-- Other temporary staff recruited directly by the agency. -/
  | temporaryStaff
  /-- Other servants recruited on renewable contracts. -/
  | contractStaff
  deriving DecidableEq, Repr

/-- Art. 18(1): seconded officials are posted to positions of responsibility. -/
def postingLawful (c : StaffCategory) (positionOfResponsibility : Bool) : Bool :=
  c != .secondedOfficial || positionOfResponsibility

/-- Art. 18(2) second subparagraph: the posts concerned do not exceed the number necessary for
the tasks conferred on the agency. -/
def postsWithinNeed (posts necessary : Nat) : Bool := posts ≤ necessary

/-- Art. 18(2)(a): the institution of origin may not fill a post vacated by a secondment while the
secondment lasts (save for permanent activities). -/
def mayFillVacatedPost (secondmentOngoing permanentActivity : Bool) : Bool :=
  !secondmentOngoing || permanentActivity

/-! ## Legality review by the Commission (Art. 22) -/

/-- Art. 22(1): an administrative referral of an act of the agency. -/
structure Referral where
  /-- The day on which the interested party or Member State learnt of the act. -/
  learnt : Date
  /-- The day the act was referred to the Commission (proceedings instituted). -/
  referred : Date
  /-- The day of the Commission's explicit decision, if any. -/
  decided : Option Date
  deriving DecidableEq, Repr

/-- Art. 22(1) second subparagraph: last day (day number) to refer the act, one month from the
day the party learnt of it. -/
def referralDeadline (hol : List Date) (learnt : Date) : Nat := periodEnd hol learnt (.months 1)

/-- Art. 22(1) third subparagraph: last day (day number) for the Commission's decision, two months
from the institution of proceedings. -/
def decisionDeadline (hol : List Date) (referred : Date) : Nat := periodEnd hol referred (.months 2)

/-- Art. 22(2): last day for the decision on a review opened on the Commission's own initiative. -/
def ownInitiativeDeadline (hol : List Date) (opened : Date) : Nat :=
  periodEnd hol opened (.months 2)

/-- Art. 22(1): the referral is made within the one-month period. -/
def Referral.timely (hol : List Date) (r : Referral) : Bool :=
  decide (r.referred.toDays ≤ referralDeadline hol r.learnt)

/-- Art. 22(1): an explicit decision has been given within the two-month period, by `asOf`. -/
def Referral.decidedInTime (hol : List Date) (r : Referral) (asOf : Date) : Bool :=
  match r.decided with
  | none => false
  | some d => decide (d.toDays ≤ decisionDeadline hol r.referred) && decide (d ≤ asOf)

/-- Art. 22(1): state of the proceedings on a given day. -/
inductive Status where
  /-- Referral after the one-month period (assumption: inadmissible). -/
  | outOfTime
  /-- Within the two-month period, no decision yet. -/
  | pending
  /-- Explicit decision within the period. -/
  | decided
  /-- Art. 22(1) last sentence: no reply within two months, implicit rejection. -/
  | impliedRejection
  deriving DecidableEq, Repr

/-- Art. 22(1): status of a referral on day `asOf`. -/
def status (hol : List Date) (r : Referral) (asOf : Date) : Status :=
  if !r.timely hol then .outOfTime
  else if r.decidedInTime hol asOf then .decided
  else if asOf.toDays > decisionDeadline hol r.referred then .impliedRejection
  else .pending

/-- Art. 22(3) second sentence: content of the Commission's final decision. -/
inductive Decision where
  /-- The Commission upholds the agency's act (rejects the appeal). -/
  | uphold
  /-- The agency must modify the act in whole. -/
  | modifyWhole
  /-- The agency must modify the act in part. -/
  | modifyPart
  deriving DecidableEq, Repr

/-- Art. 22(5): an action for annulment lies against the Commission's explicit or implicit
decision rejecting the administrative appeal. -/
def annulmentActionLies (s : Status) (d : Option Decision) : Bool :=
  s == .impliedRejection || (s == .decided && d == some .uphold)

/-- Art. 23(1) second subparagraph: last day for the special access-to-documents rules, six
months after the setting-up of the agency. -/
def accessRulesDeadline (hol : List Date) (setUp : Date) : Nat := periodEnd hol setUp (.months 6)

/-- Art. 25(1) and (2): the end of the `k`-th three-year period of operation covered by an
external evaluation (`k = 0`: the first three years). -/
def evaluationPeriodEnd (setUp : Date) (k : Nat) : Date := setUp.addMonths (36 * (k + 1))

/-! ## Theorems -/

/-- Art. 3(2): with lawful extensions only, the total lifetime is at most the original lifetime
times one plus the number of extensions. -/
theorem totalLifetime_le (o : Nat) (es : List Nat) (h : allExtensionsLawful o es = true) :
    totalLifetime o es ≤ (es.length + 1) * o := by
  unfold totalLifetime
  induction es with
  | nil => simp [extensionsTotal]
  | cons e es ih =>
    simp only [allExtensionsLawful, extensionLawful, Bool.and_eq_true, decide_eq_true_eq] at h
    have := ih h.2
    simp only [extensionsTotal, List.length_cons, Nat.succ_mul] at *
    generalize (es.length + 1) * o = k at *
    omega

/-- Art. 3(2): a single extension longer than the original lifetime is unlawful (counterexample to
"any extension may be granted"). -/
theorem extension_too_long : extensionLawful 60 61 = false := by decide

/-- Art. 3(3), Art. 24(2) and Art. 13(1)(c) of Regulation 182/2011: if the committee delivers no
opinion on a set-up, extension or winding-up decision, the Commission cannot adopt it. -/
theorem setUp_noOpinion_blocks (b : Ballot)
    (h : Comitology.examinationOpinion committeeContext.allParticipate b = .noOpinion) :
    (Comitology.examinationOutcome committeeContext b).rank = 0 :=
  Comitology.noOpinion_blocks_of_basicAct committeeContext b rfl h

/-- Art. 6(1): a task requiring political discretion is never entrustable, even if it is of a kind
listed in Art. 6(2). -/
theorem political_never_entrusted (k : TaskKind) : entrustable ⟨k, true⟩ = false := rfl

/-- Art. 6: every kind of task in Art. 6(2) may be entrusted when no political discretion is
involved. -/
theorem listed_entrustable (k : TaskKind) : entrustable ⟨k, false⟩ = true := rfl

/-- Arts. 8(2) and 10(2): the director's standard term is twice that of a Steering Committee
member. -/
theorem director_term_twice : directorTermMonths = 2 * steeringTermMonths := rfl

/-- Art. 8(2): a Steering Committee member not replaced is in office on every later day, however
long after the expiry of the term. -/
theorem member_continuity (start d : Date) (h : start ≤ d) : memberInOffice start none d = true := by
  simp [memberInOffice, h]

/-- Art. 10(2): the director is never in office after the term ends (no continuity clause), in
contrast with `member_continuity`. -/
theorem director_not_after_term (start : Date) (m : Nat) (r : Option Date) (d : Date)
    (h : start.addMonths m ≤ d) : directorInOffice start m r d = false := by
  have h' : ¬ d < start.addMonths m := fun hlt => by
    have h1 : (start.addMonths m).toDays ≤ d.toDays := h
    have h2 : d.toDays < (start.addMonths m).toDays := hlt
    omega
  simp [directorInOffice, h']

/-- Art. 8(4): with five members, a simple majority of members is three. -/
theorem convene_iff (n : Nat) : membersMayConvene n = true ↔ n ≥ 3 := by
  simp [membersMayConvene, steeringMembers]; omega

/-- Art. 8(6): adoption is monotone in the votes in favour. -/
theorem steeringAdopts_mono {yes yes' no : Nat} (c : Bool) (h : yes ≤ yes')
    (ha : steeringAdopts yes no c = true) : steeringAdopts yes' no c = true := by
  simp only [steeringAdopts, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at *
  by_cases he : yes' = no
  · rcases ha with ha | ⟨ha, hc⟩
    · omega
    · exact Or.inr ⟨he, hc⟩
  · rcases ha with ha | ⟨ha, _⟩ <;> left <;> omega

/-- Art. 8(6): in a tie the chair decides. -/
theorem tie_chair_decides (n : Nat) (c : Bool) : steeringAdopts n n c = c := by
  cases c <;> simp [steeringAdopts]

/-- Art. 12: in a balanced budget the expenditure covers at least the subsidy. -/
theorem balanced_subsidy_le (b : OperatingBudget) (h : b.balanced = true) :
    b.subsidy ≤ b.expenditure := by
  simp [OperatingBudget.balanced] at h; omega

/-- Helper for Art. 22: a period of one month or more ends strictly after the event. -/
theorem event_lt_periodEnd_months (hol : List Date) (e : Date) (n : Nat) (hn : 1 ≤ n) :
    e.toDays < periodEnd hol e (.months n) := by
  have h1 := le_nextWorkingDay hol (e.toDays + 1)
  have h2 := le_nextWorkingDay hol (nextWorkingDay hol (e.toDays + 1) + 1)
  have h3 : secondWorkingDay hol e ≤ periodEnd hol e (.months n) := by
    unfold periodEnd
    split
    · exact Nat.le_max_right _ _
    · next hc => simp [Period.twoDaysOrMore] at hc; omega
  simp only [secondWorkingDay] at h3
  omega

/-- Art. 22(1): the one-month referral period ends strictly after the day the party learnt of
the act. -/
theorem learnt_lt_referralDeadline (hol : List Date) (l : Date) :
    l.toDays < referralDeadline hol l :=
  event_lt_periodEnd_months hol l 1 (Nat.le_refl 1)

/-- Art. 22(1): the two-month decision period ends strictly after the referral. -/
theorem referred_lt_decisionDeadline (hol : List Date) (r : Date) :
    r.toDays < decisionDeadline hol r :=
  event_lt_periodEnd_months hol r 2 (by decide)

/-- Art. 22(1): the time limits are ordered. For a timely referral, the Commission's deadline is
never later than two months from the last day of the referral period, the worst case. -/
theorem decisionDeadline_le_worstCase (hol : List Date) (r : Referral) (hv : r.referred.Valid)
    (ht : r.timely hol = true) :
    decisionDeadline hol r.referred ≤
      decisionDeadline hol (Date.ofDays (referralDeadline hol r.learnt)) := by
  have hs := Date.ofDays_spec (referralDeadline hol r.learnt)
  have hle : r.referred ≤ Date.ofDays (referralDeadline hol r.learnt) := by
    have : r.referred.toDays ≤ referralDeadline hol r.learnt := by
      simpa [Referral.timely] using ht
    show r.referred.toDays ≤ (Date.ofDays _).toDays
    rw [hs.2]; exact this
  exact periodEnd_mono hv hs.1 hle hol (.months 2)

/-- Art. 22(1) last sentence: a timely referral without a decision within two months is
impliedly rejected on any day after the period. -/
theorem implied_rejection (hol : List Date) (r : Referral) (asOf : Date)
    (ht : r.timely hol = true) (hd : r.decidedInTime hol asOf = false)
    (hlate : asOf.toDays > decisionDeadline hol r.referred) :
    status hol r asOf = .impliedRejection := by
  simp [status, ht, hd, hlate]

/-- Art. 22(1): no implied rejection while the two-month period runs. -/
theorem no_rejection_before_deadline (hol : List Date) (r : Referral) (asOf : Date)
    (h : asOf.toDays ≤ decisionDeadline hol r.referred) :
    status hol r asOf ≠ .impliedRejection := by
  unfold status
  split
  · simp
  · split
    · simp
    · split
      · omega
      · simp

/-- Art. 22(1) and (5): on the day after the period, a timely referral without an explicit
decision can always be taken to the Court. -/
theorem annulment_after_silence (hol : List Date) (r : Referral) (ht : r.timely hol = true)
    (hn : r.decided = none) :
    annulmentActionLies
      (status hol r (Date.ofDays (decisionDeadline hol r.referred + 1))) none = true := by
  have hs := (Date.ofDays_spec (decisionDeadline hol r.referred + 1)).2
  have hd : r.decidedInTime hol (Date.ofDays (decisionDeadline hol r.referred + 1)) = false := by
    simp [Referral.decidedInTime, hn]
  rw [implied_rejection hol r _ ht hd (by rw [hs]; omega)]
  rfl

/-- Art. 22(3) and (5): an explicit decision requiring the act to be modified in whole is not a
rejection of the appeal and gives the applicant no annulment action under Art. 22(5)
(counterexample to "every decision can be challenged under Art. 22(5)"). -/
theorem modification_not_rejection : annulmentActionLies .decided (some .modifyWhole) = false :=
  rfl

/-- Art. 22(1): the time limits are ordered: for a referral made after the party learnt of the
act, the Commission's deadline falls strictly after the day the party learnt of it. -/
theorem learnt_lt_decisionDeadline (hol : List Date) (r : Referral)
    (h : r.learnt.toDays ≤ r.referred.toDays) : r.learnt.toDays < decisionDeadline hol r.referred := by
  have := referred_lt_decisionDeadline hol r.referred
  omega

/-- Art. 22(1), non-vacuity witness: a referral made on time and left unanswered (learnt on Monday
2 March 2026, referred on Friday 27 March 2026, no holidays) is impliedly rejected on 1 June 2026. -/
theorem witness_implied_rejection :
    status [] ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 27⟩, none⟩ ⟨2026, 6, 1⟩ = .impliedRejection := by decide

/-- Art. 8(1), non-vacuity witness: a lawful Steering Committee composition exists. -/
theorem witness_composition : compositionLawful 5 true = true := rfl

/-- Art. 14 and Art. 26: for every financial year from 2005, provisional accounts precede final
accounts, which precede the discharge. -/
theorem accounts_ordered (y : Nat) (hy : 2005 ≤ y) :
    provisionalAccountsDeadline y < finalAccountsDeadline y ∧
      finalAccountsDeadline y < dischargeDeadline y := by
  simp only [finalAccountsDeadline, eq_true hy, ite_true, provisionalAccountsDeadline, dischargeDeadline]
  constructor
  · exact Date.toDays_lt_of_key_lt
      (by refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [daysInMonth])
      (by refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [daysInMonth])
      (by simp only [Date.key]; omega)
  · exact Date.toDays_lt_of_key_lt
      (by refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [daysInMonth])
      (by refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [daysInMonth])
      (by simp only [Date.key]; omega)

/-- Art. 9(7): the activity report on a year precedes the Commission's summary of it. -/
theorem report_before_summary (y : Nat) :
    activityReportDeadline y < summaryDeadline y := by
  unfold activityReportDeadline summaryDeadline
  exact Date.toDays_lt_of_key_lt
    (by refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [daysInMonth])
    (by refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [daysInMonth])
    (by simp only [Date.key]; omega)

end EuLaw.Institutions.ExecutiveAgencies
