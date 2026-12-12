import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Fisheries.Control

/-!
# Regulation (EU) 2019/473: European Fisheries Control Agency (codification)

Regulation (EU) 2019/473 of the European Parliament and of the Council of 19 March 2019 on the
European Fisheries Control Agency (codification) (OJ L 83, 25.3.2019, p. 18), ELI
<http://data.europa.eu/eli/reg/2019/473/oj>.

Source: consolidated version 02019R0473-20240109 (9 January 2024), retrieved from CELLAR on
11 December 2026. The only amending act recorded by CELLAR is M1, Regulation (EU) 2023/2842
(OJ L, 20.12.2023), which amended the Control Regulation 1224/2009 and, as regards this
Regulation, Art. 1, Art. 2(a) and inserted Art. 2(aa), points (e), (f), (k) and (l) of Art. 3,
Art. 17, Art. 19, Art. 24(3), Art. 25, Art. 32(2)(b), (c) and (i), Art. 33(1), Art. 35, Art. 38(3)(a),
Art. 44(1) and Art. 48 (the passages marked M1 in the consolidated text). It is included in the
version used; no later amending act is recorded. Regulation 2023/2842 entered into force on
9 January 2024 (the twentieth day after publication on 20 December 2023).
Pending proposals were not checked against their text; none is modelled. No judgment of the
Court of Justice is linked to the act by CELLAR; none was read or is relied on.

Units: dates are `EuLaw.Time.Date`; periods follow Regulation 1182/71 (`Reg1182_71.periodEnd`);
working days use `Institutions.AccessToDocuments.addWorkingDays`; shares in the interest of a
Member State (Art. 13(2)) are in basis points; amounts in cents.

Reuse: the entry into force of Regulation 2023/2842 is checked against
`Fisheries.Control.Milestone.entryIntoForce` (`amendment2023_matches_control`). `Fisheries.Control`
does not model Art. 79 (Union inspectors) or Art. 95 (specific control and inspection
programmes) of Regulation 1224/2009, to which Arts. 2, 10 and 19 refer, so those references stay
as Boolean inputs; entry into force uses `Institutions.OfficialJournal.entryIntoForce`.

## Checked figures and rules

* Art. 1: the Agency ensures a high, uniform and effective level of control, inspection and
  compliance with the CFP rules, including its external dimension; qualitative.
* Art. 2: definitions; (c) a joint deployment plan sets out operational arrangements for the
  deployment of available means of control and inspection; (d) international and (e) specific
  control and inspection programmes (the latter under Art. 95 of Regulation 1224/2009);
  (g) Union inspectors are those listed under Art. 79 of Regulation 1224/2009.
* Art. 3: the mission has twelve points, (a) to (l); point (j) is cooperation with the European
  Border and Coast Guard Agency and the European Maritime Safety Agency on coast guard functions.
* Art. 4(1): at the Commission's request the Agency shall (a) assist in relations with third
  countries and regional fisheries organisations and (b) cooperate with those organisations;
  Art. 4(2): it may, at the Commission's request, cooperate with third countries; Art. 4(3): it
  may carry out tasks under international fisheries agreements on behalf of Member States.
* Art. 5: operational coordination covers all CFP activities; joint deployment plans
  (para. 2); operational plans with the Member States concerned (para. 3).
* Art. 6: contractual services to Member States only at their request.
* Art. 7: ten assistance tasks (a) to (j); (c) joint procurement and (h) compliance assistance at
  the request of Member States; (g) common inspection methodologies at the request of the
  Commission or of Member States.
* Art. 8(1): five means of support to national coast guard functions, (a) to (e); (e) capacity
  sharing needs the agreement of the competent authorities of the Member States concerned.
  Art. 8(2): the working arrangement is approved by the boards of the three agencies.
* Art. 9(1): joint deployment plans for international programmes at the Commission's request;
  Art. 10(1): for specific programmes under Art. 95 of Regulation 1224/2009, always.
* Art. 11: six content requirements (a) to (f) of each joint deployment plan.
* Art. 12(1): each year before 15 October, notification of the means available in the following
  year. Art. 12(2): no later than one month from the notification of the Decision establishing a
  programme, notification of the means intended for it.
* Art. 13(1): the Executive Director establishes a draft plan within three months of receipt of
  the Art. 12(2) notifications. Art. 13(2): the interest of a Member State is assessed on four
  criteria, (a) waters, (b) landings, (c) vessels, (d) quota or catch, weighted per plan.
  Art. 13(3): insufficient means are notified promptly. Art. 13(4): if no objection within
  fifteen working days of notification of the draft, the Executive Director adopts the plan.
  Art. 13(5): on an objection, referral to the Commission, which adopts it under Art. 47(2) of
  Regulation 1380/2013. Art. 13(6): annual review.
* Art. 14(3): command and control of committed means remain with the competent national
  authorities. Art. 14(4): requirements laid down by the Executive Director stay within the plan.
* Art. 15: annual assessment of each plan.
* Art. 16: two or more Member States may request coordination for a fishery or area not subject
  to a control and inspection programme.
* Art. 17(6): personal data stored no longer than necessary and in any event no longer than five
  years from receipt. Art. 17(7): by derogation, for (a) participation in or coordination of
  control and inspections or (b) enquiries on complaints, infringements and proceedings, no
  longer than until the end of those proceedings and enquiries; data kept longer are anonymised.
* Art. 19: Agency officials may be assigned as Union inspectors under Art. 79 of Regulation
  1224/2009.
* Art. 22(1): the Commission, on its own initiative or at the request of at least two Member
  States, identifies a serious risk to the CFP that cannot be managed by existing means and
  notifies the Agency. Art. 22(2): the Agency, on notification or on its own initiative, sets up
  an emergency unit immediately. Art. 23: tasks of the unit (qualitative).
* Art. 24(1): the multiannual work programme covers a five-year period.
* Art. 27(4): the seat of the Agency is in Vigo, Spain.
* Art. 32(2)(b): general report for the previous year adopted by 1 July each year; (c) single
  programming document adopted by 30 November each year; (d) final budget adopted before the
  beginning of the financial year.
* Art. 33(1): one member per Member State, six representatives of the Commission and one of the
  European Parliament, each with an alternate; only Member State and Commission representatives
  vote. Art. 33(3): five-year terms, renewable.
* Art. 34: Chair elected from among the Commission representatives, Deputy Chair from among the
  members; terms of three years, renewable once, ending when membership ends.
* Art. 35(2): the Executive Director and the Advisory Board representative take part without a
  vote. Art. 35(3): an ordinary meeting at least once a year; other meetings on the Chair's
  initiative or at the request of the Commission or of one third of the Member States
  represented.
* Art. 36: decisions by an absolute majority of votes, one vote per member, alternate votes in
  the member's absence.
* Art. 37: a member with a conflict of interests on an item is not entitled to vote on it.
* Art. 38(3)(a): the draft single programming document is sent to the Parliament, the Council
  and the Commission by 31 January of each year.
* Art. 39(1): appointment from a list of at least two candidates proposed by the Commission,
  after publication in the Official Journal. Art. 39(2): dismissal deliberated at the request of
  the Commission or of one third of the members. Art. 39(3): both by a two-thirds majority of
  members. Art. 39(4): five-year term, extendable once for five years on a Commission proposal
  approved by a two-thirds majority of members.
* Art. 40: one Advisory Board representative per Advisory Council (Art. 43 of Regulation
  1380/2013); members of the Advisory Board are not members of the Administrative Board; it
  meets at least once a year.
* Art. 41(2): practical arrangements for Regulation 1049/2001 within six months of the Board's
  first meeting.
* Art. 44(1): five sources of revenue (a) to (e); Art. 44(4): revenue and expenditure in balance;
  Art. 44(6): statement of estimates to the Commission by 31 March; Art. 44(12): opinion of a
  branch of the budgetary authority within six weeks of notification of the project.
* Art. 45: provisional accounts to the Commission's accounting officer by 1 March (para. 2), to
  the Court of Auditors by 31 March (para. 3); final accounts by 1 July (para. 6); reply to the
  Court of Auditors by 30 September (para. 9); discharge before 30 April of the second
  following year (para. 11).
* Art. 48(1): evaluation by the Commission at regular intervals and at least every five years.
* Art. 49: Regulation (EC) No 768/2005 is repealed.
* Art. 50: entry into force on the twentieth day following publication: 14 April 2019.

## Assumptions

* Art. 12(1) "before 15 October" is strict: 14 October is the last day. Art. 32(2)(d) "before the
  beginning of the financial year" is strict, as is Art. 45(11) "before 30 April". "By" a date
  includes that date.
* Programming year: the draft single programming document sent by 31 January of year `y`
  (Art. 38(3)(a)), the statement of estimates by 31 March of year `y` (Art. 44(6)) and the
  document adopted by 30 November of year `y` (Art. 32(2)(c)) concern the following year
  `y + 1`. The reply to the Court of Auditors (Art. 45(9)) is due by 30 September of the year
  after the financial year.
* Art. 36(1) "absolute majority of votes" is read as more than half of the members with a right
  to vote (Member States and Commission), not of the votes cast; the Art. 39(3) and (4)
  "two-thirds majority of members" and the Art. 39(2) "one third of its members" use the same
  base. With 27 Member States that base is 33; with all 34 members it would be 34 (see
  `twoThirds_base_matters`). A member excluded under Art. 37 still counts in the base.
* Art. 13(4): an objection counts only if raised on or after the notification and within the
  fifteen working days (Reg 1182/71: the day of notification is not counted); a late objection
  does not prevent adoption by the Executive Director.
* Art. 13(2): the per-plan weighting is modelled as a weighted sum of the four shares; the
  Regulation fixes no formula.
* Art. 17(6) and (7): the five years are counted with `Period.lastDay` (no Art. 3(4) Reg 1182/71
  extension, as this is a maximum storage period, not a period for doing an act); under the
  derogation, while the proceedings or control activity are not finished there is no fixed
  limit, only necessity.
* Art. 34(2): the three-year term of the Chair runs to the same calendar day three years later.
* Art. 39(4): the five-year term runs to the same calendar day five years later; it may be
  extended only once.
* The number of Member States is a parameter; `euMemberStates` is 27.
-/

namespace EuLaw.Fisheries.EFCA

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Art. 50) -/

/-- Art. 50: date of adoption, 19 March 2019. -/
def adoption : Date := ⟨2019, 3, 19⟩

/-- Art. 50: date of publication, OJ L 83, 25 March 2019. -/
def publication : Date := ⟨2019, 3, 25⟩

/-- Art. 50: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 50: the Regulation entered into force on 14 April 2019. -/
theorem inForce_eq : inForce = ⟨2019, 4, 14⟩ := by decide

/-- Amending act M1 (Arts. 17, 19, 35 and 48 as replaced): Regulation (EU) 2023/2842,
    published on 20 December 2023, entered into force on the twentieth day following. -/
def amendment2023InForce : Date :=
  Institutions.OfficialJournal.entryIntoForce ⟨2023, 12, 20⟩ none

/-- Arts. 17, 19, 35 and 48 as replaced by M1: Regulation 2023/2842 entered into force on
    9 January 2024, the date of the consolidated version used. -/
theorem amendment2023InForce_eq : amendment2023InForce = ⟨2024, 1, 9⟩ := by decide

/-- Arts. 17, 19, 35 and 48 as replaced by M1: the same date as the entry-into-force milestone
    of Regulation 2023/2842 in `Fisheries.Control`. -/
theorem amendment2023_matches_control :
    amendment2023InForce = Control.Milestone.date .entryIntoForce := by decide

/-- Art. 49: the Regulation repealed and replaced (codification). -/
def repealedAct : String := "Regulation (EC) No 768/2005"

/-- Art. 27(4): the seat of the Agency. -/
def seat : String := "Vigo, Spain"

/-! ## Mission and tasks (Arts. 1 to 8) -/

/-- Art. 3: the twelve points of the Agency's mission. -/
inductive Mission where
  /-- Art. 3(a): coordinate control and inspection by Member States. -/
  | coordinateControl
  /-- Art. 3(b): coordinate deployment of pooled national means. -/
  | coordinateDeployment
  /-- Art. 3(c): assist reporting to the Commission and third parties. -/
  | assistReporting
  /-- Art. 3(d): assist Member States with their CFP tasks and obligations. -/
  | assistObligations
  /-- Art. 3(e): assist harmonised application of CFP rules. -/
  | harmonisation
  /-- Art. 3(f): research and development of control techniques and pilot projects. -/
  | research
  /-- Art. 3(g): coordination of training of inspectors. -/
  | training
  /-- Art. 3(h): coordinate operations against IUU fishing. -/
  | iuu
  /-- Art. 3(i): uniform implementation of the control system. -/
  | uniformControlSystem
  /-- Art. 3(j): coast guard functions with the EBCGA and EMSA. -/
  | coastGuard
  /-- Art. 3(k): cooperation with other decentralised agencies. -/
  | otherAgencies
  /-- Art. 3(l): assist the Commission in tasks under Union legislative acts. -/
  | assistCommission
  deriving DecidableEq, Repr

/-- Art. 3: every point of the mission. -/
def allMissions : List Mission :=
  [.coordinateControl, .coordinateDeployment, .assistReporting, .assistObligations,
   .harmonisation, .research, .training, .iuu, .uniformControlSystem, .coastGuard,
   .otherAgencies, .assistCommission]

/-- Art. 3: the list is complete. -/
theorem allMissions_complete (m : Mission) : m ∈ allMissions := by
  cases m <;> decide

/-- Art. 3: twelve distinct points. -/
theorem allMissions_length : allMissions.length = 12 ∧ allMissions.Nodup := by decide

/-- Art. 3(e), (f), (k), (l): the points marked as inserted or replaced by Regulation
    2023/2842 (M1) in the consolidated text. -/
def Mission.amendedBy2023_2842 : Mission → Bool
  | .harmonisation | .research | .otherAgencies | .assistCommission => true
  | _ => false

/-- Art. 4: tasks relating to the international obligations of the Union. -/
inductive InternationalTask where
  /-- Art. 4(1)(a): assist relations with third countries and regional organisations. -/
  | assistRelations
  /-- Art. 4(1)(b): cooperate with regional fisheries organisations. -/
  | cooperateRegionalOrganisations
  /-- Art. 4(2): cooperate with the authorities of third countries. -/
  | cooperateThirdCountries
  /-- Art. 4(3): tasks under international fisheries agreements on behalf of Member States. -/
  | agreementTasks
  deriving DecidableEq, Repr

/-- Art. 4: whether the task requires a request of the Commission (paras. 1 and 2). -/
def InternationalTask.needsCommissionRequest : InternationalTask → Bool
  | .agreementTasks => false
  | _ => true

/-- Art. 4: whether the Agency is obliged ("shall", para. 1) or only empowered ("may",
    paras. 2 and 3). -/
def InternationalTask.obligatory : InternationalTask → Bool
  | .assistRelations | .cooperateRegionalOrganisations => true
  | _ => false

/-- Art. 4: the Agency may (or must) act on an international task. -/
def mayActInternationally (t : InternationalTask) (commissionRequest : Bool) : Bool :=
  !t.needsCommissionRequest || commissionRequest

/-- Art. 4(1): an obligatory task always needs a Commission request. -/
theorem obligatory_needs_request (t : InternationalTask) (h : t.obligatory = true) :
    t.needsCommissionRequest = true := by
  cases t <;> simp_all [InternationalTask.obligatory, InternationalTask.needsCommissionRequest]

/-- Art. 6: contractual services are provided to Member States only at their request. -/
def mayProvideContractualServices (memberStateRequest : Bool) : Bool := memberStateRequest

/-- Art. 7: who may request an assistance task. -/
inductive Requester where
  /-- A Member State. -/
  | memberState
  /-- The Commission. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 7: the ten assistance tasks, points (a) to (j). -/
inductive AssistanceTask where
  /-- Art. 7(a): core curriculum for training instructors. -/
  | instructorCurriculum
  /-- Art. 7(b): core curriculum for Union inspectors. -/
  | unionInspectorCurriculum
  /-- Art. 7(c): joint procurement and joint pilot projects. -/
  | jointProcurement
  /-- Art. 7(d): joint operational procedures. -/
  | jointProcedures
  /-- Art. 7(e): criteria for exchange of means. -/
  | exchangeCriteria
  /-- Art. 7(f): risk analysis. -/
  | riskAnalysis
  /-- Art. 7(g): common inspection methodologies. -/
  | inspectionMethodologies
  /-- Art. 7(h): assistance with Union and international obligations. -/
  | complianceAssistance
  /-- Art. 7(i): uniform risk management methodologies. -/
  | riskManagement
  /-- Art. 7(j): sampling plan standards. -/
  | samplingPlans
  deriving DecidableEq, Repr

/-- Art. 7: requesters on whose request the task is performed (empty: the Agency acts of its
    own motion). -/
def AssistanceTask.requesters : AssistanceTask → List Requester
  | .jointProcurement => [.memberState]
  | .inspectionMethodologies => [.commission, .memberState]
  | .complianceAssistance => [.memberState]
  | _ => []

/-- Art. 7: the Agency may perform the task given the requests made. -/
def mayAssist (t : AssistanceTask) (requests : List Requester) : Bool :=
  t.requesters.isEmpty || t.requesters.any (fun r => requests.contains r)

/-- Art. 7(c): a Commission request alone does not trigger joint procurement. -/
theorem procurement_needs_memberState : mayAssist .jointProcurement [.commission] = false := by
  decide

/-- Art. 8(1): the five means of support to national coast guard functions. -/
inductive CoastGuardSupport where
  /-- Art. 8(1)(a): sharing, fusing and analysing information. -/
  | information
  /-- Art. 8(1)(b): surveillance and communication services. -/
  | surveillance
  /-- Art. 8(1)(c): capacity building. -/
  | capacityBuilding
  /-- Art. 8(1)(d): exchange of information and analysis of risks. -/
  | riskAnalysis
  /-- Art. 8(1)(e): capacity sharing and multipurpose operations. -/
  | capacitySharing
  deriving DecidableEq, Repr

/-- Art. 8(1): capacity sharing (point (e)) requires coordination by the agencies and the
    agreement of the competent authorities of the Member States concerned. -/
def mayProvideCoastGuardSupport (s : CoastGuardSupport) (coordinated agreedByMemberStates : Bool) :
    Bool :=
  match s with
  | .capacitySharing => coordinated && agreedByMemberStates
  | _ => true

/-- Art. 8(2): the working arrangement is approved by the Administrative Board of the Agency, the
    Management Board of the EBCGA and the Administrative Board of EMSA. -/
def workingArrangementApproved (efca ebcga emsa : Bool) : Bool := efca && ebcga && emsa

/-! ## Joint deployment plans (Arts. 9 to 16) -/

/-- Art. 2(d), (e): the control and inspection programmes on which a joint deployment plan is
    based. -/
inductive Programme where
  /-- Art. 2(d): international control and inspection programme. -/
  | international
  /-- Art. 2(e): specific control and inspection programme (Art. 95 of Reg 1224/2009). -/
  | specific
  deriving DecidableEq, Repr

/-- Arts. 9(1) and 10(1): the Agency establishes a joint deployment plan for an international
    programme at the Commission's request, and for a specific programme in every case. -/
def establishesPlan (p : Programme) (commissionRequest : Bool) : Bool :=
  match p with
  | .international => commissionRequest
  | .specific => true

/-- Art. 10(1): a specific programme is always implemented through a joint deployment plan. -/
theorem specific_always_plan (r : Bool) : establishesPlan .specific r = true := rfl

/-- Art. 11: the content requirements of a joint deployment plan. -/
structure PlanContent where
  /-- Art. 11(a): fulfils the requirements of the programme. -/
  fulfilsProgramme : Bool
  /-- Art. 11(b): applies the Commission's criteria, benchmarks, priorities and procedures. -/
  appliesCriteria : Bool
  /-- Art. 11(c): matches notified national means with needs. -/
  matchesMeans : Bool
  /-- Art. 11(d): organises human and material resources by period and zone. -/
  organisesResources : Bool
  /-- Art. 11(e): takes account of other plans and regional or local constraints. -/
  accountsForOtherPlans : Bool
  /-- Art. 11(f): lays down conditions for entry into another Member State's waters. -/
  entryConditions : Bool
  deriving DecidableEq, Repr

/-- Art. 11: a plan meets all six content requirements. -/
def PlanContent.complete (c : PlanContent) : Bool :=
  c.fulfilsProgramme && c.appliesCriteria && c.matchesMeans && c.organisesResources &&
    c.accountsForOtherPlans && c.entryConditions

/-- Art. 12(2): last day for notifying the means intended for a programme: one month from the
    notification of the Decision establishing it. -/
def meansForProgrammeDeadline (hol : List Date) (decisionNotified : Date) : Nat :=
  periodEnd hol decisionNotified (.months 1)

/-- Art. 13(1): last day for the draft plan: three months from receipt of the Art. 12(2)
    notifications. -/
def draftPlanDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 3)

/-- Art. 13(1): the draft plan deadline is no earlier than three calendar months after
    receipt. -/
theorem draftPlanDeadline_ge (hol : List Date) (r : Date) :
    (r.addMonths 3).toDays ≤ draftPlanDeadline hol r :=
  lastDay_le_periodEnd hol r (.months 3)

/-- Art. 13(2): shares of a Member State in the fishery, in basis points: (a) waters, (b)
    landings, (c) vessels, (d) quota or, without quota, catch. -/
structure Interest where
  /-- Art. 13(2)(a): share of the waters covered by the plan (zero if none). -/
  waters : Nat
  /-- Art. 13(2)(b): share of landings on its territory. -/
  landings : Nat
  /-- Art. 13(2)(c): share of vessels flying its flag. -/
  vessels : Nat
  /-- Art. 13(2)(d): share of quota, or of catch in the absence of a quota. -/
  quotaOrCatch : Nat
  deriving DecidableEq, Repr

/-- Art. 13(2), second subparagraph: the relative weighting of the four criteria, specific to
    each plan. -/
structure Weights where
  /-- Weight of Art. 13(2)(a). -/
  waters : Nat
  /-- Weight of Art. 13(2)(b). -/
  landings : Nat
  /-- Weight of Art. 13(2)(c). -/
  vessels : Nat
  /-- Weight of Art. 13(2)(d). -/
  quotaOrCatch : Nat
  deriving DecidableEq, Repr

/-- Art. 13(2): the weighted interest of a Member State (assumption: weighted sum). -/
def interestScore (w : Weights) (i : Interest) : Nat :=
  w.waters * i.waters + w.landings * i.landings + w.vessels * i.vessels +
    w.quotaOrCatch * i.quotaOrCatch

/-- Art. 13(2): a Member State with larger shares on every criterion has at least the same
    interest, whatever the weighting. -/
theorem interestScore_mono (w : Weights) {a b : Interest} (h1 : a.waters ≤ b.waters)
    (h2 : a.landings ≤ b.landings) (h3 : a.vessels ≤ b.vessels)
    (h4 : a.quotaOrCatch ≤ b.quotaOrCatch) : interestScore w a ≤ interestScore w b := by
  unfold interestScore
  exact Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.mul_le_mul (Nat.le_refl _) h1)
    (Nat.mul_le_mul (Nat.le_refl _) h2)) (Nat.mul_le_mul (Nat.le_refl _) h3))
    (Nat.mul_le_mul (Nat.le_refl _) h4)

/-- Art. 13(2): counterexample: the ranking of two Member States depends on the weighting chosen
    for the plan (a coastal State with no fleet against a flag State with no waters). -/
theorem ranking_depends_on_weights :
    interestScore ⟨3, 1, 1, 1⟩ ⟨8000, 0, 0, 0⟩ > interestScore ⟨3, 1, 1, 1⟩ ⟨0, 2000, 2000, 2000⟩ ∧
    interestScore ⟨1, 1, 1, 1⟩ ⟨8000, 0, 0, 0⟩ < interestScore ⟨1, 1, 1, 1⟩ ⟨0, 3000, 3000, 3000⟩ := by
  decide

/-- Art. 13(3): the Executive Director must notify a shortfall of means. -/
def mustNotifyShortfall (available required : Nat) : Bool := decide (available < required)

/-- Art. 13(4): last day for an objection: fifteen working days after notification of the draft
    plan. -/
def objectionDeadline (hol : List Date) (notified : Date) : Nat :=
  Institutions.AccessToDocuments.addWorkingDays hol notified.toDays 15

/-- Art. 13(4): an objection raised within the fifteen working days (assumption: not before the
    notification). -/
def timelyObjection (hol : List Date) (notified o : Date) : Bool :=
  decide (notified.toDays ≤ o.toDays ∧ o.toDays ≤ objectionDeadline hol notified)

/-- Art. 13(4) and (5): who adopts the joint deployment plan. -/
inductive Adopter where
  /-- Art. 13(4): the Executive Director, absent objection. -/
  | executiveDirector
  /-- Art. 13(5): the Commission, under Art. 47(2) of Regulation 1380/2013. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 13(4) and (5): the adopter given the dates of the objections raised by the Member
    States concerned or the Commission. -/
def adopter (hol : List Date) (notified : Date) (objections : List Date) : Adopter :=
  if objections.any (timelyObjection hol notified) then .commission else .executiveDirector

/-- Art. 13(4): without objection the Executive Director adopts the plan. -/
theorem adopter_no_objection (hol : List Date) (n : Date) :
    adopter hol n [] = .executiveDirector := rfl

/-- Art. 13(5): a timely objection cannot be undone by further objections. -/
theorem adopter_objection_sticks (hol : List Date) (n o : Date) (objs : List Date)
    (h : adopter hol n objs = .commission) : adopter hol n (o :: objs) = .commission := by
  unfold adopter at *
  rw [List.any_cons]
  by_cases hc : objs.any (timelyObjection hol n) = true
  · simp [hc]
  · simp [hc] at h

/-- Art. 13(4): the period lasts at least fifteen calendar days. -/
theorem objectionDeadline_ge (hol : List Date) (n : Date) :
    n.toDays + 15 ≤ objectionDeadline hol n :=
  Institutions.AccessToDocuments.le_addWorkingDays hol n.toDays 15

/-- Art. 13(4): an objection on the last working day still counts. -/
theorem objection_on_last_day (hol : List Date) (n : Date) :
    timelyObjection hol n (Date.ofDays (objectionDeadline hol n)) = true := by
  have h1 := (Date.ofDays_spec (objectionDeadline hol n)).2
  have h2 := objectionDeadline_ge hol n
  unfold timelyObjection
  rw [h1]
  simp only [decide_eq_true_eq]
  omega

/-- Art. 14(3): the authority with command and control of committed means. -/
inductive Command where
  /-- The competent national authorities, under national law. -/
  | nationalAuthorities
  /-- The Agency. -/
  | agency
  deriving DecidableEq, Repr

/-- Art. 14(3): command and control remain with the competent national authorities. -/
def commandOfCommittedMeans : Command := .nationalAuthorities

/-- Art. 14(4): requirements laid down by the Executive Director are valid only within the
    limits of the plan. -/
def requirementsValid (withinPlanLimits : Bool) : Bool := withinPlanLimits

/-- Arts. 13(6) and 15: the plan is reviewed and assessed every year (interval in years). -/
def reviewIntervalYears : Nat := 1

/-- Art. 16: two or more Member States may request coordination for a fishery or area not
    subject to a control and inspection programme. -/
def mayRequestCoordination (requestingStates : Nat) (coveredByProgramme : Bool) : Bool :=
  decide (2 ≤ requestingStates) && !coveredByProgramme

/-- Art. 16: a single Member State cannot trigger Art. 16 coordination. -/
theorem single_state_no_coordination (c : Bool) : mayRequestCoordination 1 c = false := by
  simp [mayRequestCoordination]

/-! ## Personal data (Art. 17) and Union inspectors (Art. 19) -/

/-- Art. 17(5) to (7): purposes for which personal data are stored. -/
inductive StoragePurpose where
  /-- Art. 17(5), (6): the mission and tasks of Chapter II in general. -/
  | missionTasks
  /-- Art. 17(7)(a): participation in, or coordination of, control and inspections. -/
  | controlAndInspection
  /-- Art. 17(7)(b): enquiries on complaints, infringements and proceedings. -/
  | proceedings
  deriving DecidableEq, Repr

/-- Art. 17(7): purposes under the derogation. -/
def StoragePurpose.derogation : StoragePurpose → Bool
  | .missionTasks => false
  | _ => true

/-- Art. 17(6) and (7): last day (day number) on which identifiable data may be stored, if a
    fixed limit applies: five years from receipt, or under the derogation the end of the
    proceedings and enquiries (`none` while they continue). -/
def storageLimit (received : Date) (p : StoragePurpose) (activityEnd : Option Date) :
    Option Nat :=
  if p.derogation then activityEnd.map Date.toDays else some (Period.lastDay received (.years 5))

/-- Art. 17(6) and (7): identifiable data may be stored on day `d` only while necessary and
    within the limit; otherwise they are deleted or, if retained, anonymised. -/
def mayStoreIdentifiable (received : Date) (p : StoragePurpose) (activityEnd : Option Date)
    (necessary : Bool) (d : Date) : Bool :=
  necessary &&
    match storageLimit received p activityEnd with
    | none => true
    | some l => decide (d.toDays ≤ l)

/-- Art. 17(7), third subparagraph: data retained beyond the limit are anonymised. -/
def mustAnonymiseIfRetained (received : Date) (p : StoragePurpose) (activityEnd : Option Date)
    (necessary : Bool) (d : Date) : Bool :=
  !mayStoreIdentifiable received p activityEnd necessary d

/-- Art. 17(6): outside the derogation, never more than five years from receipt. -/
theorem general_five_years (r d : Date) (e : Option Date) (n : Bool)
    (h : mayStoreIdentifiable r .missionTasks e n d = true) :
    d.toDays ≤ (r.addMonths 60).toDays := by
  simp [mayStoreIdentifiable, storageLimit, StoragePurpose.derogation, Period.lastDay] at h
  exact h.2

/-- Art. 17(5): data that are no longer necessary may not be stored in identifiable form. -/
theorem not_necessary_no_storage (r d : Date) (p : StoragePurpose) (e : Option Date) :
    mayStoreIdentifiable r p e false d = false := rfl

/-- Art. 17(6) and (7): if data may be stored on a day, they may be stored on any earlier day. -/
theorem mayStore_earlier (r d d' : Date) (p : StoragePurpose) (e : Option Date) (n : Bool)
    (h : mayStoreIdentifiable r p e n d = true) (hd : d'.toDays ≤ d.toDays) :
    mayStoreIdentifiable r p e n d' = true := by
  unfold mayStoreIdentifiable at *
  cases hl : storageLimit r p e with
  | none => simp_all
  | some l =>
    simp only [hl, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
    exact ⟨h.1, by omega⟩

/-- Art. 17(7): counterexample: under the derogation, data on ongoing proceedings may be kept
    beyond five years. -/
theorem derogation_beyond_five_years :
    mayStoreIdentifiable ⟨2020, 1, 10⟩ .proceedings none true ⟨2026, 6, 1⟩ = true ∧
    mayStoreIdentifiable ⟨2020, 1, 10⟩ .missionTasks none true ⟨2026, 6, 1⟩ = false := by
  decide

/-- Art. 19: officials of the Agency may be assigned as Union inspectors (Art. 79 of Regulation
    1224/2009). -/
def mayBeUnionInspector (agencyOfficial assignedUnderArt79 : Bool) : Bool :=
  agencyOfficial && assignedUnderArt79

/-! ## Emergencies (Arts. 22 and 23) -/

/-- Art. 22(1): the Commission identifies a serious risk on its own initiative or at the request
    of at least two Member States. -/
def commissionMayIdentify (ownInitiative : Bool) (requestingStates : Nat) : Bool :=
  ownInitiative || decide (2 ≤ requestingStates)

/-- Art. 22(1): the Agency is notified when a direct, indirect or potential serious risk to the
    CFP is identified that existing means cannot prevent, eliminate, reduce or adequately
    manage. -/
def agencyNotified (identified seriousRisk manageableByExistingMeans : Bool) : Bool :=
  identified && seriousRisk && !manageableByExistingMeans

/-- Art. 22(2): the Agency sets up an emergency unit immediately on notification or on its own
    initiative. -/
def emergencyUnitSetUp (notified agencyOwnInitiative : Bool) : Bool :=
  notified || agencyOwnInitiative

/-- Art. 22(1): a request of one Member State alone is not enough for the Commission to act. -/
theorem one_state_not_enough : commissionMayIdentify false 1 = false := rfl

/-- Art. 22(1): a risk that existing means can manage does not trigger notification. -/
theorem manageable_no_notification (i s : Bool) : agencyNotified i s true = false := by
  cases i <;> cases s <;> rfl

/-! ## Programming (Art. 24) and the Administrative Board (Arts. 32 to 37) -/

/-- Art. 24(1): the multiannual work programme covers five years. -/
def multiannualPeriodYears : Nat := 5

/-- Assumption: the number of Member States (each appoints one member, Art. 33(1)). -/
def euMemberStates : Nat := 27

/-- Art. 33(1): Commission representatives on the Administrative Board. -/
def commissionRepresentatives : Nat := 6

/-- Art. 33(1): European Parliament representatives on the Administrative Board. -/
def parliamentRepresentatives : Nat := 1

/-- Art. 33(1): the kinds of member of the Administrative Board. -/
inductive MemberKind where
  /-- A representative of a Member State. -/
  | memberState
  /-- A representative of the Commission. -/
  | commission
  /-- The representative of the European Parliament. -/
  | parliament
  deriving DecidableEq, Repr

/-- Art. 33(1): only Member State and Commission representatives vote. -/
def MemberKind.votes : MemberKind → Bool
  | .parliament => false
  | _ => true

/-- Art. 34(1): the Chair is elected from among the Commission representatives. -/
def MemberKind.mayChair : MemberKind → Bool
  | .commission => true
  | _ => false

/-- Art. 34(1): the Deputy Chair is elected from among all members. -/
def MemberKind.mayBeDeputyChair (_ : MemberKind) : Bool := true

/-- Art. 33(1): number of members for `ms` Member States. -/
def boardMembers (ms : Nat) : Nat := ms + commissionRepresentatives + parliamentRepresentatives

/-- Art. 33(1): number of members with a vote for `ms` Member States. -/
def votingMembers (ms : Nat) : Nat := ms + commissionRepresentatives

/-- Art. 33(1): 34 members, 33 with a vote, with 27 Member States. -/
theorem board_eu27 : boardMembers euMemberStates = 34 ∧ votingMembers euMemberStates = 33 := by
  decide

/-- Art. 33(1): each member has an alternate, so the Board has as many alternates as members. -/
def boardAlternates (ms : Nat) : Nat := boardMembers ms

/-- Art. 33(3): term of office of a member, in years (renewable without limit). -/
def memberTermYears : Nat := 5

/-- Art. 34(2): term of office of the Chair and Deputy Chair, in years. -/
def chairTermYears : Nat := 3

/-- Art. 34(2): the terms are renewable once, so at most six years in office. -/
def chairMaxYears : Nat := chairTermYears * 2

/-- Art. 34(2): end of the Chair's (or Deputy Chair's) term: three years after election, or
    earlier when the holder ceases to be a member of the Board. -/
def chairTermEnd (elected membershipEnd : Date) : Date :=
  if (elected.addMonths 36).toDays ≤ membershipEnd.toDays then elected.addMonths 36
  else membershipEnd

/-- Art. 34(2): the term never outlasts membership of the Board. -/
theorem chairTermEnd_le_membership (e m : Date) : (chairTermEnd e m).toDays ≤ m.toDays := by
  unfold chairTermEnd
  split <;> omega

/-- Art. 34(2): the term may be renewed only once. -/
def mayRenewChair (renewalsSoFar : Nat) : Bool := decide (renewalsSoFar < 1)

/-- Art. 35(3): a meeting other than the ordinary one is held on the Chair's initiative or at the
    request of the Commission or of one third of the Member States represented. -/
def extraordinaryMeeting (chairInitiative commissionRequest : Bool)
    (requestingStates statesRepresented : Nat) : Bool :=
  chairInitiative || commissionRequest || decide (statesRepresented ≤ 3 * requestingStates)

/-- Art. 35(3): nine of 27 Member States can convene a meeting; eight cannot. -/
theorem nine_states_convene :
    extraordinaryMeeting false false 9 27 = true ∧ extraordinaryMeeting false false 8 27 = false := by
  decide

/-- Art. 35(3): at least one ordinary meeting per year. -/
def ordinaryMeetingsHeld (perYear : Nat) : Bool := decide (1 ≤ perYear)

/-- Art. 36(1) (assumption: base = members with a vote): absolute majority. -/
def absoluteMajority (inFavour base : Nat) : Bool := decide (base < 2 * inFavour)

/-- Art. 39(3) and (4) (assumption: base = members with a vote): two-thirds majority of
    members. -/
def twoThirds (inFavour base : Nat) : Bool := decide (2 * base ≤ 3 * inFavour)

/-- Art. 37: a member may vote on an item if its kind has a vote and it has no conflict of
    interests on that item; Art. 36(2): an alternate votes in the member's absence. -/
def mayVote (k : MemberKind) (conflictOnItem : Bool) : Bool := k.votes && !conflictOnItem

/-- Art. 33(1): the Parliament's representative never votes. -/
theorem parliament_never_votes (c : Bool) : mayVote .parliament c = false := rfl

/-- Art. 37: a conflicted member does not vote. -/
theorem conflict_no_vote (k : MemberKind) : mayVote k true = false := by
  cases k <;> rfl

/-- Art. 36(1): 17 of 33 is an absolute majority; 16 is not. -/
theorem majority_eu27 :
    absoluteMajority 17 (votingMembers euMemberStates) = true ∧
    absoluteMajority 16 (votingMembers euMemberStates) = false := by decide

/-- Art. 36(1) and Art. 39(3): the Member States alone can reach a two-thirds majority; the six
    Commission votes alone cannot reach an absolute majority. -/
theorem states_alone_suffice :
    twoThirds euMemberStates (votingMembers euMemberStates) = true ∧
    absoluteMajority commissionRepresentatives (votingMembers euMemberStates) = false := by
  decide

/-- Art. 39(3): the reading of "members" matters: 22 votes are two thirds of 33 voting members
    but not of all 34 members. -/
theorem twoThirds_base_matters :
    twoThirds 22 (votingMembers euMemberStates) = true ∧
    twoThirds 22 (boardMembers euMemberStates) = false := by decide

/-- Art. 39(3): a two-thirds majority is also an absolute majority (for a non-empty base). -/
theorem twoThirds_absolute (y b : Nat) (hb : 0 < b) (h : twoThirds y b = true) :
    absoluteMajority y b = true := by
  simp only [twoThirds, absoluteMajority, decide_eq_true_eq] at *
  omega

/-- Art. 39(3): more votes in favour never lose a two-thirds majority. -/
theorem twoThirds_mono {a b : Nat} (base : Nat) (hab : a ≤ b) (h : twoThirds a base = true) :
    twoThirds b base = true := by
  simp only [twoThirds, decide_eq_true_eq] at *
  omega

/-! ## Executive Director (Arts. 38 and 39) -/

/-- Art. 39(1): the Commission's list has at least two candidates, after publication of the post
    in the Official Journal. -/
def validCandidateList (candidates : Nat) (publishedInOJ : Bool) : Bool :=
  decide (2 ≤ candidates) && publishedInOJ

/-- Art. 39(1) and (3): appointment by a two-thirds majority from a valid list. -/
def mayAppoint (candidates : Nat) (publishedInOJ : Bool) (inFavour ms : Nat) : Bool :=
  validCandidateList candidates publishedInOJ && twoThirds inFavour (votingMembers ms)

/-- Art. 39(2): the Board deliberates on dismissal at the request of the Commission or of one
    third of its members. -/
def dismissalOnAgenda (commissionRequest : Bool) (requestingMembers ms : Nat) : Bool :=
  commissionRequest || decide (votingMembers ms ≤ 3 * requestingMembers)

/-- Art. 39(2) and (3): dismissal requires the matter on the agenda and a two-thirds majority. -/
def mayDismiss (onAgenda : Bool) (inFavour ms : Nat) : Bool :=
  onAgenda && twoThirds inFavour (votingMembers ms)

/-- Art. 39(4): term of office of the Executive Director, in years. -/
def executiveDirectorTermYears : Nat := 5

/-- Art. 39(4): longest tenure: one term plus one extension of five years. -/
def executiveDirectorMaxYears : Nat := 2 * executiveDirectorTermYears

/-- Art. 39(4): the term may be extended once, on a Commission proposal approved by two
    thirds. -/
def mayExtend (alreadyExtended commissionProposal : Bool) (inFavour ms : Nat) : Bool :=
  !alreadyExtended && commissionProposal && twoThirds inFavour (votingMembers ms)

/-- Art. 39(4): end of the term, extended or not. -/
def executiveDirectorTermEnd (start : Date) (extended : Bool) : Date :=
  start.addMonths (if extended then 12 * 10 else 12 * 5)

/-- Art. 39(4): no second extension. -/
theorem no_second_extension (p : Bool) (y ms : Nat) : mayExtend true p y ms = false := rfl

/-- Art. 39(4): no extension without a Commission proposal, even unanimously. -/
theorem extension_needs_proposal (ms : Nat) :
    mayExtend false false (votingMembers ms) ms = false := by
  simp [mayExtend]

/-- Art. 39(1): a single candidate is never enough. -/
theorem single_candidate_invalid (p : Bool) (y ms : Nat) : mayAppoint 1 p y ms = false := by
  simp [mayAppoint, validCandidateList]

/-- Art. 39(4): the term ends no earlier than it starts. -/
theorem executiveDirectorTermEnd_ge {s : Date} (hs : s.Valid) (e : Bool) :
    s.toDays ≤ (executiveDirectorTermEnd s e).toDays :=
  Date.toDays_le_addMonths hs _

/-! ## Advisory Board (Art. 40) and transparency (Art. 41) -/

/-- Art. 40(1): one representative per Advisory Council (Art. 43 of Regulation 1380/2013). -/
def advisoryBoardSize (advisoryCouncils : Nat) : Nat := advisoryCouncils

/-- Art. 40(2): members of the Advisory Board are not members of the Administrative Board. -/
def mayJoinAdvisoryBoard (administrativeBoardMember : Bool) : Bool := !administrativeBoardMember

/-- Art. 40(4): the Advisory Board meets at least once per year. -/
def advisoryMeetingsSufficient (perYear : Nat) : Bool := decide (1 ≤ perYear)

/-- Art. 41(2): practical arrangements for Regulation 1049/2001 within six months of the first
    meeting of the Administrative Board (last day number). -/
def practicalArrangementsDeadline (hol : List Date) (firstMeeting : Date) : Nat :=
  periodEnd hol firstMeeting (.months 6)

/-! ## Annual calendar (Arts. 12, 32, 38, 44 and 45) -/

/-- Arts. 12, 32, 38, 44 and 45: a deadline; `strict` for "before", otherwise "by" (inclusive). -/
structure Deadline where
  /-- The date named in the article. -/
  date : Date
  /-- Whether the act must take place strictly before the date. -/
  strict : Bool
  deriving DecidableEq, Repr

/-- Arts. 12, 32, 38, 44 and 45: an act on day `d` meets the deadline. -/
def Deadline.met (dl : Deadline) (d : Date) : Bool :=
  if dl.strict then decide (d.toDays < dl.date.toDays) else decide (d.toDays ≤ dl.date.toDays)

/-- Helper for Arts. 12, 32, 38, 44 and 45: an earlier act also meets the deadline. -/
theorem Deadline.met_earlier (dl : Deadline) {d d' : Date} (h : dl.met d = true)
    (hd : d'.toDays ≤ d.toDays) : dl.met d' = true := by
  unfold Deadline.met at *
  cases hs : dl.strict <;> simp [hs] at h ⊢ <;> omega

/-- Art. 12(1): means for year `y + 1` notified before 15 October of year `y`. -/
def meansNotification (y : Nat) : Deadline := ⟨⟨y, 10, 15⟩, true⟩

/-- Art. 38(3)(a): draft single programming document sent by 31 January of year `y`. -/
def draftProgrammingDocument (y : Nat) : Deadline := ⟨⟨y, 1, 31⟩, false⟩

/-- Art. 44(6): statement of estimates to the Commission by 31 March of year `y`. -/
def statementOfEstimates (y : Nat) : Deadline := ⟨⟨y, 3, 31⟩, false⟩

/-- Art. 32(2)(c): single programming document adopted by 30 November of year `y`. -/
def programmingDocumentAdoption (y : Nat) : Deadline := ⟨⟨y, 11, 30⟩, false⟩

/-- Art. 32(2)(d): final budget for year `y + 1` adopted before 1 January of that year. -/
def finalBudget (y : Nat) : Deadline := ⟨⟨y + 1, 1, 1⟩, true⟩

/-- Art. 45(2): provisional accounts for financial year `n` by 1 March of year `n + 1`. -/
def provisionalAccounts (n : Nat) : Deadline := ⟨⟨n + 1, 3, 1⟩, false⟩

/-- Art. 45(3): provisional accounts to the Court of Auditors by 31 March of year `n + 1`. -/
def provisionalToAuditors (n : Nat) : Deadline := ⟨⟨n + 1, 3, 31⟩, false⟩

/-- Art. 32(2)(b): general report for year `n` adopted by 1 July of year `n + 1`. -/
def generalReport (n : Nat) : Deadline := ⟨⟨n + 1, 7, 1⟩, false⟩

/-- Art. 45(6): final accounts for year `n` by 1 July of year `n + 1`. -/
def finalAccounts (n : Nat) : Deadline := ⟨⟨n + 1, 7, 1⟩, false⟩

/-- Art. 45(9): reply to the Court of Auditors by 30 September (assumption: of year `n + 1`). -/
def replyToAuditors (n : Nat) : Deadline := ⟨⟨n + 1, 9, 30⟩, false⟩

/-- Art. 45(11): discharge for year `n` before 30 April of year `n + 2`. -/
def discharge (n : Nat) : Deadline := ⟨⟨n + 2, 4, 30⟩, true⟩

/-- Arts. 38(3)(a), 44(6), 32(2)(c) and (d): the programming steps for year `y + 1` are in
    chronological order (by `Date.key`). -/
theorem programming_ordered (y : Nat) :
    (draftProgrammingDocument y).date.key < (statementOfEstimates y).date.key ∧
    (statementOfEstimates y).date.key < (programmingDocumentAdoption y).date.key ∧
    (programmingDocumentAdoption y).date.key < (finalBudget y).date.key := by
  simp only [draftProgrammingDocument, statementOfEstimates, programmingDocumentAdoption,
    finalBudget, Date.key]
  omega

/-- Art. 45(2), (3), (6), (9) and (11): the accounts and discharge steps for year `n` are in
    chronological order (by `Date.key`), after the end of the financial year. -/
theorem accounts_ordered (n : Nat) :
    (⟨n, 12, 31⟩ : Date).key < (provisionalAccounts n).date.key ∧
    (provisionalAccounts n).date.key < (provisionalToAuditors n).date.key ∧
    (provisionalToAuditors n).date.key < (finalAccounts n).date.key ∧
    (finalAccounts n).date.key < (replyToAuditors n).date.key ∧
    (replyToAuditors n).date.key < (discharge n).date.key := by
  simp only [provisionalAccounts, provisionalToAuditors, finalAccounts, replyToAuditors,
    discharge, Date.key]
  omega

/-- Arts. 32(2)(b) and 45(6): the general report and the final accounts share the 1 July
    deadline. -/
theorem report_and_accounts_same_day (n : Nat) : generalReport n = finalAccounts n := rfl

/-! ## Budget (Art. 44) and evaluation (Art. 48) -/

/-- Art. 44(1): the sources of revenue. -/
inductive RevenueSource where
  /-- Art. 44(1)(a): Union contribution. -/
  | unionContribution
  /-- Art. 44(1)(b): charges for contractual services under Art. 6. -/
  | contractualServices
  /-- Art. 44(1)(c): charges for publications, training and other services. -/
  | publicationsTraining
  /-- Art. 44(1)(d): charges for coast guard services to the EBCGA and EMSA under Art. 8. -/
  | coastGuardServices
  /-- Art. 44(1)(e): delegation agreements or ad hoc grants. -/
  | delegationAgreements
  deriving DecidableEq, Repr

/-- Art. 44(1): every source of revenue. -/
def allRevenueSources : List RevenueSource :=
  [.unionContribution, .contractualServices, .publicationsTraining, .coastGuardServices,
   .delegationAgreements]

/-- Art. 44(1): the list is complete. -/
theorem allRevenueSources_complete (s : RevenueSource) : s ∈ allRevenueSources := by
  cases s <;> decide

/-- Art. 44(4): revenue and expenditure (in cents) are in balance. -/
def balanced (revenue expenditure : Nat) : Bool := revenue == expenditure

/-- Art. 44(12): last day for a branch of the budgetary authority to deliver its opinion on a
    project: six weeks from the notification. -/
def projectOpinionDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.weeks 6)

/-- Art. 44(12): the opinion period is at least 42 calendar days. -/
theorem projectOpinionDeadline_ge (hol : List Date) (n : Date) :
    n.toDays + 42 ≤ projectOpinionDeadline hol n :=
  lastDay_le_periodEnd hol n (.weeks 6)

/-- Art. 48(1): the next evaluation is due at the latest five years after the previous one. -/
def evaluationDueBy (previous : Date) : Date := previous.addMonths 60

/-- Art. 48(1): an evaluation on `d` respects the five-year maximum interval. -/
def evaluationTimely (previous d : Date) : Bool :=
  decide (d.toDays ≤ (evaluationDueBy previous).toDays)

/-- Art. 48(1): "at regular intervals": an earlier evaluation is always timely. -/
theorem evaluation_earlier (p d d' : Date) (h : evaluationTimely p d = true)
    (hd : d'.toDays ≤ d.toDays) : evaluationTimely p d' = true := by
  simp only [evaluationTimely, decide_eq_true_eq] at *
  omega

end EuLaw.Fisheries.EFCA
