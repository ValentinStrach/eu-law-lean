import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Agricultural advisory services in Italy: Council Regulation (EEC) No 270/79

Source: Council Regulation (EEC) No 270/79 of 6 February 1979 on the development of
agricultural advisory services in Italy, OJ L 38, 14.2.1979, p. 6, ELI
<http://data.europa.eu/eli/reg/1979/270/oj>, consolidated version
01979R0270-19950101, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: a common measure under Art. 6 of Regulation 729/70, financed by the Guidance
  Section of the EAGGF, for permanent agricultural information and guidance to Italian
  farmers.
* Art. 2: the outline plan of advisory work, drawn up by Italy, covering the training of
  advisers and their use, reviewed at least once every four years.
* Art. 3: the information the plan contains, notably the numbers of advisers trained each
  year and the three kinds of staff (advisory service leaders, general advisers,
  specialist advisers).
* Art. 4: the Commission approves the plan.
* Art. 6 and Art. 7: the training courses and the candidates' qualifications.
* Art. 11: the standard amount per adviser trained, installed or newly installed, 12 500
  ECU; the reimbursement rate, 50 % for the Mezzogiorno and 40 % for the rest; the Fund
  aid for at most six years of work; at least 60 % of the trained advisers working in the
  Mezzogiorno.
* Art. 12: the reimbursement applications cover a calendar year's expenditure and are
  submitted before 1 July of the following year.
* Art. 13: the Commission's report to the Parliament and Council before 1 August each
  year.
* Art. 15: entry into force on the third day following publication.

Assumptions: amounts in ECU, rates in whole percents.

The last part of the module covers the inter-regional body (Art. 5), the use of the advisers and
its yearly notification (Art. 8), duration and cost (Art. 10) and the committee procedure
(Art. 14), on the consolidated text. Outside the model: the Annex.
-/

namespace EuLaw.Agriculture.AdvisoryServices

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Rates and amounts (Art. 11) -/

/-- The reimbursement rate, 50 % in the Mezzogiorno, 40 % elsewhere. -/
def ratePct (mezzogiorno : Bool) : Nat := if mezzogiorno then 50 else 40

/-- The two rates. -/
theorem rates : ratePct true = 50 ∧ ratePct false = 40 := ⟨rfl, rfl⟩

/-- The Mezzogiorno rate is ten points higher. -/
theorem mezzogiorno_higher : ratePct false + 10 = ratePct true := by decide

/-- The standard amount per adviser, 12 500 ECU. -/
def standardEcu : Nat := 12500

/-- The Fund aid per adviser in the Mezzogiorno, 6 250 ECU. -/
theorem aid_mezzogiorno : standardEcu * ratePct true / 100 = 6250 := by decide

/-- Elsewhere, 5 000 ECU. -/
theorem aid_others : standardEcu * ratePct false / 100 = 5000 := by decide

/-- The Mezzogiorno aid is 25 % higher than the other. -/
theorem quarter_more : standardEcu * ratePct false / 100 * 125 / 100 = 6250 := by decide

/-- The Fund aid extends over at most six years of work. -/
def withinMaxYears (years : Nat) : Bool := decide (years ≤ 6)

/-- Six years are within. -/
theorem six_within : withinMaxYears 6 = true := by decide

/-- Seven are not. -/
theorem seven_outside : withinMaxYears 7 = false := by decide

/-- At least 60 % of the trained advisers work in the Mezzogiorno, in basis points. -/
def mezzogiornoShareOk (shareBp : Nat) : Bool := decide (6000 ≤ shareBp)

/-- Exactly 60 % is enough. -/
theorem share_60 : mezzogiornoShareOk 6000 = true := by decide

/-- 59,99 % is not. -/
theorem share_5999 : mezzogiornoShareOk 5999 = false := by decide

/-- Art. 2(2): the outline plan is reviewed at least every four years. -/
def reviewOk (yearsSinceReview : Nat) : Bool := decide (yearsSinceReview ≤ 4)

/-- Four years, still in time. -/
theorem review_at_4 : reviewOk 4 = true := by decide

/-- Five years, overdue. -/
theorem review_at_5 : reviewOk 5 = false := by decide

/-! ## The three kinds of staff (Art. 3) -/

/-- The three kinds of advisory staff named. -/
def adviserKinds : List String :=
  ["advisory service leaders", "general advisers", "specialist advisers"]

/-- Three. -/
theorem adviser_kind_count : adviserKinds.length = 3 := rfl

/-- They are distinct. -/
theorem adviser_kinds_distinct : adviserKinds.eraseDups.length = 3 := by decide

/-! ## Dates (Arts. 12, 13 and 15) -/

/-- Art. 12: the reimbursement application for a year's expenditure is due by 1 July of
    the following year. -/
def reimbursementDeadline (year : Nat) : Date := ⟨year + 1, 7, 1⟩

/-- Art. 12: for the 1994 expenditure, 1 July 1995. -/
theorem reimbursement_1994 : reimbursementDeadline 1994 = ⟨1995, 7, 1⟩ := by decide

/-- Art. 13: the annual report before 1 August. -/
def reportDeadline (year : Nat) : Date := ⟨year, 8, 1⟩

/-- Arts. 12 and 13: the report of the year after comes one month after the reimbursement
    deadline. -/
theorem report_one_month_later :
    (reportDeadline 1995).toDays = (reimbursementDeadline 1994).toDays + 31 := by decide

/-- Art. 15: publication in the Official Journal on 14 February 1979. -/
def published : Date := ⟨1979, 2, 14⟩

/-- Art. 15: entry on the third day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 15: entered into force on 17 February 1979. -/
theorem entry_eq : entryDate = ⟨1979, 2, 17⟩ := by decide

/-- The Regulation of 6 February 1979 was adopted eight days before its publication. -/
def adopted : Date := ⟨1979, 2, 6⟩

/-- Eight days. -/
theorem eight_days : published.toDays - adopted.toDays = 8 := by decide

/-! ## The inter-regional body, the use of the advisers, the cost and the committee
    (Arts. 5, 8, 10 and 14) -/

/-- Art. 5(1): the functions of the inter-regional body, points (a) to (d). -/
inductive BodyFunction where
  /-- Point (a): basic and advanced training of leaders, general and specialist advisers. -/
  | training
  /-- Point (b): training programmes, with research and advisory staff and universities. -/
  | trainingProgrammes
  /-- Point (c): periodic seminars of advisers and teaching staff. -/
  | seminars
  /-- Point (d): study of advisory techniques and training requirements. -/
  | advisoryTechniques
  deriving DecidableEq, Repr

/-- Art. 5(1): the four functions of the text; "in particular" leaves room for others. -/
def bodyFunctions : List BodyFunction :=
  [.training, .trainingProgrammes, .seminars, .advisoryTechniques]

/-- Art. 5(1): the list is complete. -/
theorem all_functions (f : BodyFunction) : f ∈ bodyFunctions := by cases f <;> decide

/-- Art. 5(2): the teaching staff: a permanent staff qualified in the fields of Art. 7(1), and
    temporary staff only where necessary and only for special subjects. -/
def staffOk (permanentQualified temporaryUsed necessary specialSubject : Bool) : Bool :=
  permanentQualified && (!temporaryUsed || (necessary && specialSubject))

/-- Art. 5(2): temporary teachers never replace the permanent staff. -/
theorem permanent_staff_needed (t n s : Bool) : staffOk false t n s = false := rfl

/-- Art. 8(3): the two items of the notification Italy makes, where appropriate every year. -/
structure AdviserNotification where
  /-- First indent: action to keep the advisers wholly on advice, without administrative or other
      unrelated work. -/
  exclusiveAdviceAction : Bool
  /-- Second indent: advisers trained that year in each area: general, specialist, managers. -/
  distribution : List (String × Nat × Nat × Nat)
  deriving DecidableEq, Repr

/-- Art. 8(2) and (3): the advisers of a year, all areas and all three kinds together. -/
def AdviserNotification.total (n : AdviserNotification) : Nat :=
  (n.distribution.map (fun (_, g, s, m) => g + s + m)).sum

/-- Art. 8(1) to (3): the notification is complete and its figures reach the 60 % share of the
    Mezzogiorno. -/
def AdviserNotification.ok (n : AdviserNotification) (inMezzogiorno : Nat) : Bool :=
  n.exclusiveAdviceAction && !n.distribution.isEmpty &&
    decide (60 * n.total ≤ 100 * inMezzogiorno)

/-- Art. 8(3): 100 advisers notified in two areas, 60 of them in the Mezzogiorno. -/
theorem notification_example :
    AdviserNotification.ok ⟨true, [("Puglia", 40, 15, 5), ("Veneto", 25, 10, 5)]⟩ 60 = true ∧
      AdviserNotification.ok ⟨true, [("Puglia", 40, 15, 5), ("Veneto", 25, 10, 5)]⟩ 59 = false := by
  decide

/-- Art. 8(4): the Commission gives its opinion on the notified action under the procedure of
    Art. 14. -/
def opinionProcedureArticle : Nat := 14

/-- Art. 8(2): at least 60 % of the advisers trained under Art. 7(1) are used in the
    Mezzogiorno: the smallest number that satisfies the rule. -/
def mezzogiornoMinimum (trained : Nat) : Nat := (trained * 60 + 99) / 100

/-- Art. 8(2): the minimum reaches 60 %, and one adviser fewer does not. -/
theorem mezzogiorno_minimum (n : Nat) :
    60 * n ≤ 100 * mezzogiornoMinimum n ∧
      (0 < n → 100 * (mezzogiornoMinimum n - 1) < 60 * n) := by
  unfold mezzogiornoMinimum
  omega

/-- Art. 10(1): the common measure lasts 12 years from the date on which the Regulation
    applies. -/
def measureEnd (application : Date) : Date := application.addMonths 144

/-- Art. 10(2): the total estimated cost to the Fund, in European units of account. -/
def estimatedCostEua : Nat := 66000000

/-- Art. 10(1) and (2): 66 million over 12 years is an average of 5,5 million a year. -/
theorem average_cost : estimatedCostEua / 12 = 5500000 := by decide

/-- Art. 14(2), consolidated text: the majority of Art. 148(2) of the Treaty for decisions on a
    proposal from the Commission: 62 of the 87 weighted votes of the fifteen Member States of
    1995 (41 votes in the original text of 1979). The chairman does not vote. -/
def committeeMajority : Nat := 62

/-- Art. 14(2): the weighted votes from 1 January 1995. -/
def totalVotes : Nat := 87

/-- Art. 14(2): two opposite opinions can never both reach the majority. -/
theorem no_two_majorities (f a : Nat) (h : f + a ≤ totalVotes) :
    ¬ (committeeMajority ≤ f ∧ committeeMajority ≤ a) := by
  simp only [totalVotes, committeeMajority] at *
  omega

/-- Art. 14(2): what the committee did within the time limit set by its chairman. -/
inductive CommitteeOpinion where
  | favourable
  | unfavourable
  | none
  deriving DecidableEq, Repr

/-- Art. 14(2): the opinion, from the votes for and against the draft. -/
def committeeOpinion (votesFor votesAgainst : Nat) : CommitteeOpinion :=
  if committeeMajority ≤ votesFor then .favourable
  else if committeeMajority ≤ votesAgainst then .unfavourable
  else .none

/-- Art. 14(3): the Commission adopts its measures at once in every case; they are communicated
    to the Council only when they are not in accordance with an opinion delivered. -/
def communicatedToCouncil : CommitteeOpinion → Bool
  | .unfavourable => true
  | _ => false

/-- Art. 14(3): how long the Commission may defer, and the Council may decide otherwise: one
    month from the communication. -/
def councilDeadline (communication : Date) : Date := communication.addMonths 1

/-- Art. 14(3): the measures in force once the Council's month is over. -/
def finalMeasure {α : Type} (commission : α) (o : CommitteeOpinion) (council : Option α) : α :=
  if communicatedToCouncil o then council.getD commission else commission

/-- Art. 14(3): management committee procedure: without an adverse opinion, or without a Council
    decision, the measures of the Commission stand. -/
theorem commission_measure_stands {α : Type} (c : α) (d : Option α) :
    finalMeasure c .favourable d = c ∧ finalMeasure c .none d = c ∧
      finalMeasure c .unfavourable none = c := ⟨rfl, rfl, rfl⟩

end EuLaw.Agriculture.AdvisoryServices
