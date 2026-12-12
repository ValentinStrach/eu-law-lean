import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Social.SocialSecurity

/-!
# Regulation (EU) 2019/1149 establishing a European Labour Authority

Source: Regulation (EU) 2019/1149 of the European Parliament and of the Council of 20 June 2019
establishing a European Labour Authority, amending Regulations (EC) No 883/2004, (EU) No 492/2011,
and (EU) 2016/589 and repealing Decision (EU) 2016/344, OJ L 186, 11.7.2019, p. 21,
ELI <http://data.europa.eu/eli/reg/2019/1149/oj>, CELEX 32019R1149.
Version used: the original text `32019R1149`, retrieved from CELLAR on 11 December 2026
(<http://publications.europa.eu/resource/celex/32019R1149>). CELLAR records no amending act and
no corrigendum, so the original text is the text in force.

## Checked figures and rules

* Art. 1(4): the nine Union acts (a) to (i) in the scope, with their future amendments; Art. 1(5):
  cooperation in tackling undeclared work; Art. 1(2): any further binding act conferring tasks.
* Art. 2: four objectives (a) to (d). Art. 4: seven tasks (a) to (g), each carried out "in
  accordance with" Arts. 5 and 6, 7, 8 and 9, 10, 11, 12 and 13 respectively.
* Art. 6: the Authority manages the European Coordination Office of EURES; the technical
  operation and development of the EURES portal stay with the Commission.
* Art. 7(1): points (a), (b) and (d) on request of one or more Member States; (c) and (e) without;
  Art. 7(1)(e): report to the Commission twice a year on unresolved requests.
* Art. 8(2): concerted inspections take place in two or more Member States simultaneously, each
  authority in its own territory; joint inspections take place in one Member State with the
  participation of the authorities of one or more others. Art. 8(3): prior agreement of all
  participating Member States; if some do not participate, the inspection is carried out only in
  the participating ones. Art. 8(4): a non-participating Member State informs the Authority and
  the others of its reasons without undue delay.
* Art. 9(5): staff of the Authority assist with the prior agreement of the Member State on whose
  territory they assist. Art. 9(6): the inspecting authority reports to the Authority "at the
  latest six months after the end of the inspection". Art. 9(8): reports to the Management Board
  twice a year.
* Art. 12(3): the Platform on undeclared work has one senior representative per Member State,
  one Commission representative and at most four cross-industry social partner representatives,
  equally split. Art. 12(4): at most 14 sectoral social partner observers, equally split.
* Art. 13: mediation of disputes between two or more Member States on individual cases;
  launched where direct contact fails, on request of a party or suggested by the Authority, only
  with the agreement of all parties (13(2)); first stage before a mediator (13(3)); if no
  solution, second stage before the Mediation Board, again with the agreement of all parties
  (13(4)), whose experts come from Member States not party to the dispute (13(5)); time limit
  for refusing to participate set by the rules of procedure (13(7)); inadmissible while court
  proceedings are pending and suspended if they start (13(9)); social security issues referred to
  the Administrative Commission on request of any party, or on request of the Administrative
  Commission with the parties' agreement (13(11), and Art. 74a(2) of Regulation 883/2004 as
  inserted by Art. 45); follow-up report "within three months of the adoption of the non-binding
  opinion" (13(12)); report to the Commission twice a year (13(13)).
* Art. 17(1): Management Board of one member from each Member State, two Commission members, one
  independent expert appointed by the European Parliament and four cross-industry social partner
  members, equally split; only the first two groups vote (29 voting members of 34). Art. 17(5):
  four-year renewable term.
* Art. 18(1)(b) and (t), 19(1), 31(8): two-thirds of the members with the right to vote for the
  budget, the single programming document, the Chairperson and Deputy Chairperson, and the
  appointment, extension or removal of the Executive Director; Art. 19(1): if the first vote
  fails, a second vote by simple majority of the voting members. Art. 21(1): otherwise a
  majority of the members with the right to vote. Art. 19(2): Chairperson's term of three years,
  renewable once, ending with membership of the Board.
* Art. 20(4): at least two ordinary meetings a year; further meetings at the request of the
  Chairperson, the Commission or at least one third of the members.
* Art. 23(3) and (4): Stakeholder Group of two Commission and ten social partner representatives,
  equally split, meeting at least twice a year.
* Arts. 18(1)(c), 24(2), 25(3) and 28: the yearly calendar (draft single programming document by
  30 November and forwarded by 31 January; draft estimate by 31 January; provisional accounts by
  1 March of N + 1; report on budgetary and financial management by 31 March; final accounts and
  annual activity report by 1 July; reply to the Court of Auditors by 30 September; link to the
  final accounts in the Official Journal by 15 November; discharge before 15 May of N + 2).
* Art. 31(4) to (6): Executive Director's term of five years, extendable once by no more than
  five years; after an extension, no further selection procedure for the same post.
* Art. 32(1): one National Liaison Officer per Member State.
* Art. 36(1): rules on access to documents within six months of the Management Board's first
  meeting; Art. 37(1): accession to the OLAF Interinstitutional Agreement within six months of
  becoming operational.
* Art. 40(1): evaluation by 1 August 2024 and every five years thereafter.
* Art. 43(1) and 44(1): headquarters agreement and operational capacity by 1 August 2021.
* Art. 46(2): Arts. 29 to 34 of Regulation 492/2011 deleted, and Art. 48: Decision 2016/344
  repealed, with effect on the date the Authority becomes operational.
* Art. 49: entry into force on the twentieth day following publication (OJ L 186, 11.7.2019),
  that is 31 July 2019.

## Seat

The Regulation does not name the seat: Art. 43 only refers to "the Member State where the seat
is located". The seat in Bratislava was set by Decision (EU) 2019/1199 of the Representatives of
the Governments of the Member States of 13 June 2019 (Art. 1: "The [ELA] shall have its seat in
Bratislava", as quoted in para. 16 of the judgment below). In Case C-743/19 *Parliament v
Council*, judgment of 14 July 2022 (Grand Chamber), read on CELLAR in this run, the Court held
that this decision is an act of a political nature without binding legal effects, taken by the
Member States collectively (para. 91), and dismissed the action for annulment (ruling, point 1).

## Assumptions

* Qualitative conditions are Boolean inputs: whether a case is an individual case of application
  of Union law in a covered area, whether direct contact solved it, whether the first stage found
  a solution, whether court proceedings are pending.
* Art. 13(5) says the Mediation Board "shall agree on a non-binding opinion": the second stage is
  modelled as always ending with an opinion.
* Art. 13(2): a request by a party and a suggestion by the Authority lead to the same procedure
  once all parties agree; the trigger is therefore not modelled.
* Art. 9(5): the prior agreement of the territorial Member State is read as covering every form
  of assistance by staff (observing, logistics, participation).
* Art. 20(4): "one-third of its members" counts all 34 members, voting or not.
* Arts. 9(6), 13(12), 36(1) and 37(1): the periods are computed under Regulation 1182/71
  (Art. 3), with the list of public holidays as a parameter (Art. 2(1) of that Regulation: those
  of the Member State or institution where the action is to be taken).
* Art. 31: the Executive Director's terms are computed with calendar months, not Regulation
  1182/71, because they are terms of office, not time limits for an action.
* `Dispute.parties` and `Proposal.concerned` are taken to list distinct Member States; the
  model does not check for duplicates.
* Art. 13(7): the rules of procedure set the period for giving reasons for not participating;
  it is modelled as running from the invitation to participate, with the period as a parameter.
* The "majority of members with the right to vote" of Arts. 18, 19, 21 and 31(8) counts all
  voting members, present or not (an absent member's alternate may vote, Art. 21(2)).

No other judgment of the Court of Justice is relied on. Pending proposals were not checked
against their text; none is modelled.

Not modelled: Art. 3 (legal status), Art. 5 (information duties), Art. 10 (analyses and peer
reviews), Art. 11 (capacity building), Arts. 14 and 15 (cooperation, interoperability), Art. 16
(structure, working groups), Art. 22
(Executive Director's responsibilities), Arts. 26, 27 and 29 (budget structure and financial
rules), Arts. 30, 33 to 35, 38, 39, 41 and 42 (staff, privileges, languages, security,
liability, Ombudsman, third countries), Art. 47 (amendments to Regulation 2016/589) and the Annex.
-/

namespace EuLaw.Social.ELA

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- Art. 17(1)(a) and 32(1): the States, reusing the type of the social security coordination
    module (Member States, EEA EFTA States and Switzerland). -/
abbrev MemberState := EuLaw.Social.SocialSecurity.MemberState

/-- Art. 17(1)(a), 12(3)(a) and 32(1): the 27 Member States of the Union. -/
def memberStates : List MemberState :=
  [.AT, .BE, .BG, .HR, .CY, .CZ, .DK, .EE, .FI, .FR, .DE, .EL, .HU, .IE, .IT, .LV, .LT, .LU,
   .MT, .NL, .PL, .PT, .RO, .SK, .SI, .ES, .SE]

/-- Art. 12(4)(c): the third countries in the European Economic Area. -/
def eeaThirdCountries : List MemberState := [.IS, .LI, .NO]

/-- Art. 17(1)(a): whether a State is a Member State of the Union. -/
def isMemberState (m : MemberState) : Bool := memberStates.contains m

/-- Helper for Art. 17(1)(a): there are 27 Member States. -/
theorem memberStates_length : memberStates.length = 27 := rfl

/-- Helper for Art. 12(4)(c): the EEA third countries are not Member States. -/
theorem eea_not_memberStates : eeaThirdCountries.all (fun m => !isMemberState m) = true := by
  decide

/-! ## Scope, objectives and tasks (Arts. 1, 2 and 4) -/

/-- Art. 1(4): the Union acts within the scope of activities of the Authority. -/
inductive CoveredAct where
  /-- Art. 1(4)(a): Posting of Workers Directive 96/71/EC. -/
  | dir96_71
  /-- Art. 1(4)(b): Enforcement Directive 2014/67/EU. -/
  | dir2014_67
  /-- Art. 1(4)(c): Regulations 883/2004 and 987/2009 and the older coordination acts. -/
  | socialSecurityCoordination
  /-- Art. 1(4)(d): Regulation 492/2011 on freedom of movement for workers. -/
  | reg492_2011
  /-- Art. 1(4)(e): Directive 2014/54/EU. -/
  | dir2014_54
  /-- Art. 1(4)(f): EURES Regulation 2016/589. -/
  | reg2016_589
  /-- Art. 1(4)(g): driving times Regulation 561/2006. -/
  | reg561_2006
  /-- Art. 1(4)(h): road transport enforcement Directive 2006/22/EC. -/
  | dir2006_22
  /-- Art. 1(4)(i): road transport operator Regulation 1071/2009. -/
  | reg1071_2009
  deriving DecidableEq, Repr

/-- Art. 1(4): the list (a) to (i). -/
def coveredActs : List CoveredAct :=
  [.dir96_71, .dir2014_67, .socialSecurityCoordination, .reg492_2011, .dir2014_54,
   .reg2016_589, .reg561_2006, .dir2006_22, .reg1071_2009]

/-- Art. 1(4): the list is complete. -/
theorem coveredActs_complete (a : CoveredAct) : a ∈ coveredActs := by
  cases a <;> decide

/-- Art. 1(2), (4) and (5): an area in which the Authority might act. -/
inductive Area where
  /-- Art. 1(4): a listed act, with its amendments and the acts based on it. -/
  | act (a : CoveredAct)
  /-- Art. 1(5): cooperation between Member States to tackle undeclared work. -/
  | undeclaredWork
  /-- Art. 1(2): any further legally binding Union act, in scope if it confers tasks on the
      Authority. -/
  | furtherAct (confersTasks : Bool)
  deriving DecidableEq, Repr

/-- Art. 1(2), (4) and (5): whether the area is within the scope of the Authority. -/
def Area.inScope : Area → Bool
  | .act _ => true
  | .undeclaredWork => true
  | .furtherAct c => c

/-- Art. 2: the objectives (a) to (d). -/
inductive Objective where
  /-- Art. 2(a): access to information on rights and obligations in labour mobility. -/
  | information
  /-- Art. 2(b): cooperation in enforcement, including concerted and joint inspections. -/
  | enforcementCooperation
  /-- Art. 2(c): mediation of cross-border disputes between Member States. -/
  | mediation
  /-- Art. 2(d): cooperation in tackling undeclared work. -/
  | undeclaredWork
  deriving DecidableEq, Repr

/-- Art. 2: the list (a) to (d). -/
def objectives : List Objective := [.information, .enforcementCooperation, .mediation, .undeclaredWork]

/-- Art. 4: the tasks (a) to (g). -/
inductive Task where
  /-- Art. 4(a): information and coordination of EURES. -/
  | informationAndEures
  /-- Art. 4(b): cooperation and exchange of information. -/
  | cooperation
  /-- Art. 4(c): concerted and joint inspections. -/
  | inspections
  /-- Art. 4(d): analyses and risk assessment. -/
  | analysis
  /-- Art. 4(e): capacity building. -/
  | capacityBuilding
  /-- Art. 4(f): tackling undeclared work. -/
  | undeclaredWork
  /-- Art. 4(g): mediation between Member States. -/
  | mediation
  deriving DecidableEq, Repr

/-- Art. 4: the list (a) to (g). -/
def tasks : List Task :=
  [.informationAndEures, .cooperation, .inspections, .analysis, .capacityBuilding,
   .undeclaredWork, .mediation]

/-- Art. 4: the point of Art. 4 for each task. -/
def Task.point : Task → Char
  | .informationAndEures => 'a' | .cooperation => 'b' | .inspections => 'c' | .analysis => 'd'
  | .capacityBuilding => 'e' | .undeclaredWork => 'f' | .mediation => 'g'

/-- Art. 4: the articles "in accordance with" which each task is carried out. -/
def Task.articles : Task → List Nat
  | .informationAndEures => [5, 6] | .cooperation => [7] | .inspections => [8, 9]
  | .analysis => [10] | .capacityBuilding => [11] | .undeclaredWork => [12] | .mediation => [13]

/-- Art. 4: the list of tasks is complete. -/
theorem tasks_complete (t : Task) : t ∈ tasks := by
  cases t <;> decide

/-- Art. 4: every task is carried out under an article of Chapter II (Arts. 5 to 13). -/
theorem task_articles_chapterII (t : Task) : t.articles.all (fun n => 5 ≤ n && n ≤ 13) = true := by
  cases t <;> decide

/-- Art. 6: the activities of the European Coordination Office of EURES. -/
inductive EuresFunction where
  /-- Art. 6, second paragraph: responsibilities under Art. 8 of Regulation 2016/589. -/
  | coordinationOffice
  /-- Art. 6, second paragraph: technical operation and development of the EURES portal and
      related IT services. -/
  | portalTechnicalOperation
  deriving DecidableEq, Repr

/-- Art. 6: who manages an EURES activity. -/
inductive Manager where
  /-- The Authority. -/
  | authority
  /-- The Commission. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 6: the Authority manages the European Coordination Office, except the technical
    operation of the portal, which the Commission keeps. -/
def EuresFunction.manager : EuresFunction → Manager
  | .coordinationOffice => .authority
  | .portalTechnicalOperation => .commission

/-! ## Cooperation and exchange of information (Art. 7) -/

/-- Art. 7(1): the activities (a) to (e). -/
inductive Art7Activity where
  /-- Art. 7(1)(a): identifying contact points. -/
  | contactPoints
  /-- Art. 7(1)(b): follow-up of requests, logistical and technical support. -/
  | followUpSupport
  /-- Art. 7(1)(c): best practices. -/
  | bestPractices
  /-- Art. 7(1)(d): cross-border enforcement of penalties and fines. -/
  | crossBorderEnforcement
  /-- Art. 7(1)(e): twice-yearly report on unresolved requests. -/
  | reportUnresolved
  deriving DecidableEq, Repr

/-- Art. 7(1): whether the activity is carried out only on request of one or more Member
    States (points (a), (b) and (d)). -/
def Art7Activity.onRequest : Art7Activity → Bool
  | .contactPoints | .followUpSupport | .crossBorderEnforcement => true
  | .bestPractices | .reportUnresolved => false

/-- Art. 7(1)(e), 9(8), 13(13): the reports due twice a year. -/
inductive HalfYearlyReport where
  /-- Art. 7(1)(e): unresolved requests, to the Commission. -/
  | unresolvedRequests
  /-- Art. 9(8): inspections, to the Management Board. -/
  | inspections
  /-- Art. 13(13): mediation cases, to the Commission. -/
  | mediation
  deriving DecidableEq, Repr

/-- Art. 7(1)(e), 9(8), 13(13): each of these reports is made twice a year. -/
def HalfYearlyReport.perYear (_ : HalfYearlyReport) : Nat := 2

/-! ## Concerted and joint inspections (Arts. 8 and 9) -/

/-- Art. 8(2): the two kinds of inspection. -/
inductive InspectionKind where
  /-- Art. 8(2)(a): in two or more Member States simultaneously, each authority in its own
      territory. -/
  | concerted
  /-- Art. 8(2)(b): in one Member State with the participation of authorities of one or more
      other Member States. -/
  | joint
  deriving DecidableEq, Repr

/-- Art. 8(1) and (3): a proposed inspection and the Member States' answers. -/
structure Proposal where
  /-- Art. 8(2). -/
  kind : InspectionKind
  /-- Art. 8(1): the Member States concerned. -/
  concerned : List MemberState
  /-- Art. 8(2)(b): for a joint inspection, the Member State where it takes place. -/
  host : MemberState
  /-- Art. 8(3): prior agreement, notified via the National Liaison Officers. -/
  agrees : MemberState → Bool

/-- Art. 8(3): the participating Member States, those concerned that agreed. -/
def Proposal.participants (p : Proposal) : List MemberState := p.concerned.filter p.agrees

/-- Art. 8(2) and 8(3), third subparagraph: the Member States in whose territory the
    inspection takes place, only participating ones. -/
def Proposal.territories (p : Proposal) : List MemberState :=
  match p.kind with
  | .concerted => p.participants
  | .joint => p.participants.filter (· == p.host)

/-- Art. 8(2) and (3): whether the inspection can go ahead: a concerted inspection needs two or
    more participating Member States; a joint one needs the host and at least one other. -/
def Proposal.goesAhead (p : Proposal) : Bool :=
  match p.kind with
  | .concerted => decide (2 ≤ p.participants.length)
  | .joint => p.participants.contains p.host && p.participants.any (· != p.host)

/-- Art. 8(4): a concerned Member State that does not participate must inform the Authority
    and the other Member States of its reasons without undue delay. -/
def Proposal.mustGiveReasons (p : Proposal) (m : MemberState) : Bool :=
  p.concerned.contains m && !p.agrees m

/-- Art. 8(3): an inspection takes place only in the territory of a Member State that agreed. -/
theorem territories_agreed (p : Proposal) {m : MemberState} (h : m ∈ p.territories) :
    p.agrees m = true := by
  unfold Proposal.territories Proposal.participants at h
  cases hk : p.kind <;> simp only [hk, List.mem_filter] at h
  · exact h.2
  · exact h.1.2

/-- Art. 8(3), third subparagraph: a non-participating Member State is never inspected. -/
theorem refuser_not_inspected (p : Proposal) {m : MemberState} (h : p.agrees m = false) :
    m ∉ p.territories := by
  intro hm
  have := territories_agreed p hm
  simp_all

/-- Art. 9(5): staff of the Authority may assist (as observers, with logistics or by
    participating) only with the prior agreement of the Member State on whose territory they
    assist. -/
def staffMayAssist (p : Proposal) (territory : MemberState) (territoryAgrees : Bool) : Bool :=
  p.territories.contains territory && territoryAgrees

/-- Art. 9(6): day number of the last day for the inspecting authority's report, at the latest
    six months after the end of the inspection, under Art. 3 of Regulation 1182/71. -/
def inspectionReportDeadline (hol : List Date) (inspectionEnd : Date) : Nat :=
  periodEnd hol inspectionEnd (.months 6)

/-- Art. 9(6): whether a report submitted on `submitted` is on time. -/
def inspectionReportOnTime (hol : List Date) (inspectionEnd submitted : Date) : Bool :=
  decide (submitted.toDays ≤ inspectionReportDeadline hol inspectionEnd)

/-- Art. 9(6): the deadline is never earlier than six calendar months after the end. -/
theorem inspectionReport_after_six_months (hol : List Date) (e : Date) :
    (e.addMonths 6).toDays ≤ inspectionReportDeadline hol e :=
  lastDay_le_periodEnd hol e (.months 6)

/-- Art. 9(6): a later end of inspection never brings the deadline forward. -/
theorem inspectionReport_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) : inspectionReportDeadline hol a ≤ inspectionReportDeadline hol b :=
  periodEnd_mono ha hb h hol (.months 6)

/-! ## Mediation (Art. 13) -/

/-- Art. 13(1), (2), (9) and (11): a dispute between Member States. -/
structure Dispute where
  /-- Art. 13(1): the Member States that are party to the dispute. -/
  parties : List MemberState
  /-- Art. 13(1): it concerns individual cases of application of Union law. -/
  individualCase : Bool
  /-- Art. 13(1): in areas covered by the Regulation. -/
  coveredArea : Bool
  /-- Art. 13(9): court proceedings at national or Union level are ongoing. -/
  courtProceedingsPending : Bool
  /-- Art. 13(2): solved by direct contact and dialogue. -/
  solvedByDirectContact : Bool
  /-- Art. 13(11): it relates, fully or in part, to social security. -/
  socialSecurity : Bool

/-- Art. 13(1) and (9): admissibility: two or more Member States, an individual case in a
    covered area and no ongoing court proceedings. -/
def Dispute.admissible (d : Dispute) : Bool :=
  decide (2 ≤ d.parties.length) && d.individualCase && d.coveredArea && !d.courtProceedingsPending

/-- Art. 13(2) to (5), (7) and (9): the course of a mediation. -/
structure Mediation where
  /-- The dispute. -/
  dispute : Dispute
  /-- Art. 13(2) and (7): agreement of each party to mediation (first stage). -/
  agreeFirst : MemberState → Bool
  /-- Art. 13(3): the first stage found a solution (opinion by common agreement). -/
  firstStageSolution : Bool
  /-- Art. 13(4) and (7): agreement of each party to the second stage. -/
  agreeSecond : MemberState → Bool
  /-- Art. 13(9), second sentence: court proceedings initiated during the mediation. -/
  courtDuringMediation : Bool

/-- Art. 13: the possible outcomes. -/
inductive Outcome where
  /-- Art. 13(1) and (9): not admissible. -/
  | notAdmissible
  /-- Art. 13(2): solved by direct contact, or a party did not agree. -/
  | notLaunched
  /-- Art. 13(9): suspended because court proceedings were initiated. -/
  | suspended
  /-- Art. 13(3): non-binding opinion of the first stage. -/
  | firstStageOpinion
  /-- Art. 13(4): no solution at the first stage and no agreement to the second stage. -/
  | noSecondStage
  /-- Art. 13(5): non-binding opinion of the Mediation Board. -/
  | secondStageOpinion
  deriving DecidableEq, Repr

/-- Art. 13: whether the outcome is a non-binding opinion (Art. 13(1), (3) and (5)). -/
def Outcome.isOpinion : Outcome → Bool
  | .firstStageOpinion | .secondStageOpinion => true
  | _ => false

/-- Art. 13(1) to (5) and (9): the outcome of a mediation. -/
def Mediation.outcome (m : Mediation) : Outcome :=
  if !m.dispute.admissible then .notAdmissible
  else if m.dispute.solvedByDirectContact || !m.dispute.parties.all m.agreeFirst then .notLaunched
  else if m.courtDuringMediation then .suspended
  else if m.firstStageSolution then .firstStageOpinion
  else if m.dispute.parties.all m.agreeSecond then .secondStageOpinion
  else .noSecondStage

/-- Art. 13(2) and (7): an opinion is reached only if every party agreed to mediation. -/
theorem opinion_needs_agreement (m : Mediation) (h : m.outcome.isOpinion = true) :
    m.dispute.parties.all m.agreeFirst = true := by
  unfold Mediation.outcome at h
  by_cases h1 : m.dispute.admissible <;> by_cases h2 : m.dispute.solvedByDirectContact <;>
    by_cases h3 : m.dispute.parties.all m.agreeFirst <;> simp_all [Outcome.isOpinion]

/-- Art. 13(4): the Mediation Board gives an opinion only after the first stage failed and with
    every party's agreement to the second stage. -/
theorem secondStage_conditions (m : Mediation) (h : m.outcome = .secondStageOpinion) :
    m.firstStageSolution = false ∧ m.dispute.parties.all m.agreeSecond = true := by
  unfold Mediation.outcome at h
  by_cases h1 : m.dispute.admissible <;> by_cases h2 : m.dispute.solvedByDirectContact <;>
    by_cases h3 : m.dispute.parties.all m.agreeFirst <;> by_cases h4 : m.courtDuringMediation <;>
    by_cases h5 : m.firstStageSolution <;> by_cases h6 : m.dispute.parties.all m.agreeSecond <;>
    simp_all

/-- Art. 13(9): a case with ongoing court proceedings is not admissible. -/
theorem pending_court_inadmissible (m : Mediation) (h : m.dispute.courtProceedingsPending = true) :
    m.outcome = .notAdmissible := by
  simp [Mediation.outcome, Dispute.admissible, h]

/-- Art. 13(1): a "dispute" with a single Member State is not admissible. -/
theorem single_party_inadmissible (m : Mediation) (h : m.dispute.parties.length < 2) :
    m.outcome = .notAdmissible := by
  have : ¬ (2 ≤ m.dispute.parties.length) := by omega
  simp [Mediation.outcome, Dispute.admissible, this]

/-- Art. 13(5): a valid Mediation Board has at least one expert, none from a Member State party
    to the dispute. -/
def boardValid (parties board : List MemberState) : Bool :=
  !board.isEmpty && board.all (fun e => !parties.contains e)

/-- Art. 13(5): no party to the dispute sits on a valid Mediation Board. -/
theorem party_not_on_board {parties board : List MemberState} (h : boardValid parties board = true)
    {m : MemberState} (hm : m ∈ parties) : m ∉ board := by
  intro hb
  simp only [boardValid, Bool.and_eq_true, List.all_eq_true] at h
  have := h.2 m hb
  simp_all

/-- Art. 13(11), third and fourth subparagraphs, and Art. 74a(2) of Regulation 883/2004: the
    social security issue is referred to the Administrative Commission on request of any party,
    or on request of the Administrative Commission with the agreement of the parties. -/
def referredToAdministrativeCommission (d : Dispute) (partyRequest adminCommissionRequest
    partiesAgree : Bool) : Bool :=
  d.socialSecurity && (partyRequest || (adminCommissionRequest && partiesAgree))

/-- Art. 13(11), first subparagraph: the Authority informs the Administrative Commission when the
    dispute relates, fully or in part, to social security. -/
def informAdministrativeCommission (d : Dispute) : Bool := d.socialSecurity

/-- Art. 13(7): day number of the last day for a party to give reasons for not participating,
    within the period `p` set by the rules of procedure (Art. 13(6)). -/
def nonParticipationDeadline (hol : List Date) (invitation : Date) (p : Period) : Nat :=
  periodEnd hol invitation p

/-- Art. 13(12): day number of the last day for the parties' follow-up report, within three
    months of the adoption of the non-binding opinion. -/
def followUpDeadline (hol : List Date) (opinionAdopted : Date) : Nat :=
  periodEnd hol opinionAdopted (.months 3)

/-- Art. 13(12): the follow-up deadline is never earlier than three calendar months. -/
theorem followUp_after_three_months (hol : List Date) (d : Date) :
    (d.addMonths 3).toDays ≤ followUpDeadline hol d :=
  lastDay_le_periodEnd hol d (.months 3)

/-! ## Management Board (Arts. 17 to 21) -/

/-- Art. 17(1)(d) and 23(4): the two sides of the social partners. -/
inductive Side where
  /-- Trade union organisations. -/
  | tradeUnion
  /-- Employer organisations. -/
  | employer
  deriving DecidableEq, Repr

/-- Art. 17(1): a seat on the Management Board. -/
inductive BoardMember where
  /-- Art. 17(1)(a): the member from a Member State. -/
  | memberState (m : MemberState)
  /-- Art. 17(1)(b): one of the two Commission members. -/
  | commission (i : Fin 2)
  /-- Art. 17(1)(c): the independent expert appointed by the European Parliament. -/
  | parliamentExpert
  /-- Art. 17(1)(d): one of the four social partner members, two per side. -/
  | socialPartner (s : Side) (i : Fin 2)
  deriving DecidableEq, Repr

/-- Art. 17(1), second subparagraph: only members under points (a) and (b) vote. -/
def BoardMember.votes : BoardMember → Bool
  | .memberState _ | .commission _ => true
  | .parliamentExpert | .socialPartner _ _ => false

/-- Art. 17(1): the composition of the Management Board. -/
def boardMembers : List BoardMember :=
  memberStates.map .memberState ++
    [.commission 0, .commission 1, .parliamentExpert,
     .socialPartner .tradeUnion 0, .socialPartner .tradeUnion 1,
     .socialPartner .employer 0, .socialPartner .employer 1]

/-- Art. 17(1): 34 members. -/
theorem boardMembers_length : boardMembers.length = 34 := rfl

/-- Art. 17(1): the number of members with the right to vote. -/
def votingMembers : Nat := (boardMembers.filter BoardMember.votes).length

/-- Art. 17(1): 29 members with the right to vote (27 Member States and two Commission). -/
theorem votingMembers_eq : votingMembers = 29 := by decide

/-- Art. 17(1)(d): equal representation of trade unions and employers. -/
theorem socialPartners_balanced :
    (boardMembers.filter (fun b => b == .socialPartner .tradeUnion 0 ||
      b == .socialPartner .tradeUnion 1)).length =
    (boardMembers.filter (fun b => b == .socialPartner .employer 0 ||
      b == .socialPartner .employer 1)).length := by decide

/-- Arts. 18, 19 and 21: the majorities, always counted on the members with the right to vote. -/
inductive Majority where
  /-- Art. 21(1) and 19(1), second subparagraph: a majority of the voting members. -/
  | simple
  /-- Arts. 18(1)(b) and (t), 19(1) and 31(8): two-thirds of the voting members. -/
  | twoThirds
  deriving DecidableEq, Repr

/-- Arts. 18, 19 and 21: whether `yes` votes reach the majority among `voting` members. -/
def Majority.reached (voting yes : Nat) : Majority → Bool
  | .simple => decide (voting < 2 * yes)
  | .twoThirds => decide (2 * voting ≤ 3 * yes)

/-- Arts. 18, 19, 21 and 31: the kinds of decision of the Management Board. -/
inductive BoardDecision where
  /-- Art. 18(1)(b): the annual budget. -/
  | budget
  /-- Art. 18(1)(t): the single programming document. -/
  | singleProgrammingDocument
  /-- Art. 31(8): appointment, extension or removal of the Executive Director. -/
  | executiveDirector
  /-- Art. 21(1): any other decision. -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 18(1)(b) and (t), 21(1) and 31(8): the majority each decision needs. -/
def BoardDecision.majority : BoardDecision → Majority
  | .budget | .singleProgrammingDocument | .executiveDirector => .twoThirds
  | .other => .simple

/-- Arts. 18, 21 and 31(8): whether a decision is adopted with `yes` votes. -/
def adopted (d : BoardDecision) (yes : Nat) : Bool := d.majority.reached votingMembers yes

/-- Arts. 18, 19 and 21: more votes in favour never lose a vote. -/
theorem reached_mono (k : Majority) {v a b : Nat} (hab : a ≤ b) (h : k.reached v a = true) :
    k.reached v b = true := by
  cases k <;> simp only [Majority.reached, decide_eq_true_eq] at h ⊢ <;> omega

/-- Arts. 18, 19 and 21: a two-thirds majority is also a simple majority. -/
theorem twoThirds_simple {v y : Nat} (hv : 0 < v) (h : Majority.twoThirds.reached v y = true) :
    Majority.simple.reached v y = true := by
  simp only [Majority.reached, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 21(1): 15 votes adopt an ordinary decision, 14 do not. -/
theorem ordinary_threshold : adopted .other 15 = true ∧ adopted .other 14 = false := by decide

/-- Arts. 18(1)(b) and 31(8): 20 votes adopt the budget, 19 do not. -/
theorem twoThirds_threshold : adopted .budget 20 = true ∧ adopted .budget 19 = false := by decide

/-- Art. 21(1): the majority is of members, not of votes cast: 14 votes out of 14 present do
    not suffice. -/
theorem unanimity_of_present_insufficient : adopted .other 14 = false := by decide

/-- Art. 19(1): the result of the election of the Chairperson or Deputy Chairperson. -/
inductive ChairElection where
  /-- First vote: two-thirds of the voting members. -/
  | firstVote
  /-- Second vote: simple majority of the voting members. -/
  | secondVote
  /-- Not elected. -/
  | notElected
  deriving DecidableEq, Repr

/-- Art. 19(1): election by two-thirds at the first vote, otherwise by a majority of the voting
    members at a second vote. -/
def chairElection (firstYes secondYes : Nat) : ChairElection :=
  if Majority.twoThirds.reached votingMembers firstYes then .firstVote
  else if Majority.simple.reached votingMembers secondYes then .secondVote
  else .notElected

/-- Art. 19(2): the Chairperson's term of office, three years, ending earlier if membership of
    the Management Board ends. -/
def chairTermEnd (start : Date) (membershipEnd : Option Date) : Date :=
  match membershipEnd with
  | some e => if e < start.addMonths 36 then e else start.addMonths 36
  | none => start.addMonths 36

/-- Art. 19(2): the Chairperson's term "may be renewed once". -/
def chairMayRenew (renewals : Nat) : Bool := renewals == 0

/-- Art. 17(5): term of office of members and alternates, in years (renewable). -/
def memberTermYears : Nat := 4

/-- Art. 20(4): whether a meeting must be convened besides the ordinary ones: at the request of
    the Chairperson, the Commission or at least one third of the members. -/
def extraMeeting (byChair byCommission : Bool) (requesting : Nat) : Bool :=
  byChair || byCommission || decide (boardMembers.length ≤ 3 * requesting)

/-- Art. 20(4): 12 members can request a meeting, 11 cannot. -/
theorem extraMeeting_threshold : extraMeeting false false 12 = true ∧
    extraMeeting false false 11 = false := by decide

/-- Art. 20(4): at least two ordinary meetings a year. -/
def ordinaryMeetingsSufficient (meetings : Nat) : Bool := decide (2 ≤ meetings)

/-! ## Executive Director (Art. 31) -/

/-- Art. 31(4): the end of the five-year term from appointment. -/
def edTermEnd (appointment : Date) : Date := appointment.addMonths (12 * 5)

/-- Art. 31(5): an extension is valid if it is the first and lasts no more than five years. -/
def extensionValid (years priorExtensions : Nat) : Bool :=
  priorExtensions == 0 && decide (0 < years) && decide (years ≤ 5)

/-- Art. 31(4) and (5): the end of the overall period with an extension of `years`. -/
def edOverallEnd (appointment : Date) (years : Nat) : Date :=
  appointment.addMonths (12 * (5 + years))

/-- Art. 31(6): an Executive Director whose term was extended may not take part in another
    selection procedure for the post. -/
def mayReapply (extended : Bool) : Bool := !extended

/-- Art. 31(4) and (5): the overall period never exceeds ten years. -/
theorem edOverall_le_ten (y p : Nat) (h : extensionValid y p = true) : 5 + y ≤ 10 := by
  simp only [extensionValid, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at h
  omega

/-- Art. 31(5): there is no second extension. -/
theorem no_second_extension (y : Nat) : extensionValid y 1 = false := by
  simp [extensionValid]

/-- Art. 31(4): the term ends no earlier than the appointment. -/
theorem appointment_le_edTermEnd {d : Date} (hd : d.Valid) : d ≤ edTermEnd d :=
  Date.toDays_le_addMonths hd _

/-! ## Platform, Stakeholder Group and National Liaison Officers (Arts. 12, 23 and 32) -/

/-- Art. 12(3)(a) and 32(1): each Member State has exactly one representative, and nobody else
    does. -/
def onePerMemberState (l : List MemberState) : Bool :=
  memberStates.all (fun m => l.count m == 1) && l.all isMemberState

/-- Art. 12(3) and (4): the composition of the Platform on undeclared work. -/
structure Platform where
  /-- Art. 12(3)(a): senior representatives, by Member State. -/
  seniorRepresentatives : List MemberState
  /-- Art. 12(3)(b): Commission representatives. -/
  commissionRepresentatives : Nat
  /-- Art. 12(3)(c): cross-industry trade union representatives. -/
  unionRepresentatives : Nat
  /-- Art. 12(3)(c): cross-industry employer representatives. -/
  employerRepresentatives : Nat
  /-- Art. 12(4)(a): sectoral trade union observers. -/
  sectoralUnionObservers : Nat
  /-- Art. 12(4)(a): sectoral employer observers. -/
  sectoralEmployerObservers : Nat

/-- Art. 12(3) and (4)(a): whether the composition complies. -/
def Platform.valid (p : Platform) : Bool :=
  onePerMemberState p.seniorRepresentatives && p.commissionRepresentatives == 1 &&
  p.unionRepresentatives == p.employerRepresentatives &&
  decide (p.unionRepresentatives + p.employerRepresentatives ≤ 4) &&
  p.sectoralUnionObservers == p.sectoralEmployerObservers &&
  decide (p.sectoralUnionObservers + p.sectoralEmployerObservers ≤ 14)

/-- Art. 23(4): the Stakeholder Group has two Commission representatives and ten social partner
    representatives (five per side). -/
def stakeholderGroupSize : Nat := 2 + 5 + 5

/-- Art. 23(3): the Stakeholder Group meets at least twice a year. -/
def stakeholderMeetingsSufficient (meetings : Nat) : Bool := decide (2 ≤ meetings)

/-- Art. 32(1): one National Liaison Officer per Member State. -/
def liaisonOfficersValid (nlos : List MemberState) : Bool := onePerMemberState nlos

/-! ## Yearly calendar (Arts. 18(1)(c), 24, 25 and 28) -/

/-- Art. 24(2): adoption of the draft single programming document by 30 November of year `y`. -/
def spdDraftAdoption (y : Nat) : Date := ⟨y, 11, 30⟩

/-- Art. 24(2): forwarding to Parliament, Council and Commission by 31 January of year `y + 1`. -/
def spdForwarding (y : Nat) : Date := ⟨y + 1, 1, 31⟩

/-- Art. 25(3): draft estimate sent to the Commission by 31 January of year `y`. -/
def draftEstimate (y : Nat) : Date := ⟨y, 1, 31⟩

/-- Art. 28(1) and (2): provisional accounts and consolidation information for year `n` by
    1 March of `n + 1`. -/
def provisionalAccounts (n : Nat) : Date := ⟨n + 1, 3, 1⟩

/-- Art. 28(3): report on budgetary and financial management by 31 March of `n + 1`. -/
def budgetReport (n : Nat) : Date := ⟨n + 1, 3, 31⟩

/-- Art. 28(6): final accounts by 1 July of `n + 1`; also the date of Art. 18(1)(c) for the
    consolidated annual activity report. -/
def finalAccounts (n : Nat) : Date := ⟨n + 1, 7, 1⟩

/-- Art. 28(8): reply to the Court of Auditors by 30 September of `n + 1`. -/
def replyToAuditors (n : Nat) : Date := ⟨n + 1, 9, 30⟩

/-- Art. 28(7): link to the final accounts in the Official Journal by 15 November of `n + 1`. -/
def ojLink (n : Nat) : Date := ⟨n + 1, 11, 15⟩

/-- Art. 28(10): discharge "before 15 May of year N + 2": the last day is 14 May. -/
def dischargeLastDay (n : Nat) : Date := ⟨n + 2, 5, 14⟩

/-- Art. 28: the steps for year `n` in chronological order (by calendar key, year, month,
    day). -/
theorem accounts_in_order (n : Nat) :
    (provisionalAccounts n).key < (budgetReport n).key ∧
    (budgetReport n).key < (finalAccounts n).key ∧
    (finalAccounts n).key < (replyToAuditors n).key ∧
    (replyToAuditors n).key < (ojLink n).key ∧
    (ojLink n).key < (dischargeLastDay n).key := by
  simp only [provisionalAccounts, budgetReport, finalAccounts, replyToAuditors, ojLink,
    dischargeLastDay, Date.key]
  omega

/-- Art. 24(2): the draft is forwarded after its adoption. -/
theorem spd_in_order (y : Nat) : (spdDraftAdoption y).key < (spdForwarding y).key := by
  simp only [spdDraftAdoption, spdForwarding, Date.key]
  omega

/-! ## Dates (Arts. 36, 37, 40, 43, 44, 46, 48 and 49) -/

/-- Art. 49: publication in OJ L 186, 11.7.2019. -/
def publication : Date := ⟨2019, 7, 11⟩

/-- Art. 49: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce publication (some .twentiethDay)

/-- Art. 49: 31 July 2019. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2019, 7, 31⟩ := by decide

/-- Art. 44(1) and 43(1): operational, and headquarters agreement concluded, by 1 August 2021. -/
def operationalBy : Date := ⟨2021, 8, 1⟩

/-- Art. 46(2): the articles of Regulation 492/2011 deleted on the date the Authority becomes
    operational. -/
def reg492DeletedArticles : List Nat := [29, 30, 31, 32, 33, 34]

/-- Art. 46(2) and 48: the deletion and the repeal of Decision 2016/344 take effect on the date
    the Authority actually becomes operational, at the latest the date of Art. 44(1). -/
def repealDate (operational : Date) : Date := operational

/-- Art. 40(1): the `k`-th evaluation (from 0) is due by 1 August of 2024 + 5k. -/
def evaluationDeadline (k : Nat) : Date := ⟨2024 + 5 * k, 8, 1⟩

/-- Art. 40(1): evaluations are five years apart and in order. -/
theorem evaluation_in_order (k : Nat) :
    (evaluationDeadline k).key < (evaluationDeadline (k + 1)).key ∧
    (evaluationDeadline (k + 1)).year = (evaluationDeadline k).year + 5 := by
  simp only [evaluationDeadline, Date.key]
  omega

/-- Art. 36(1): day number of the last day for the rules on access to documents, within six
    months of the first meeting of the Management Board. -/
def accessRulesDeadline (hol : List Date) (firstMeeting : Date) : Nat :=
  periodEnd hol firstMeeting (.months 6)

/-- Art. 37(1): day number of the last day for accession to the Interinstitutional Agreement on
    OLAF investigations, within six months of becoming operational. -/
def olafAccessionDeadline (hol : List Date) (operational : Date) : Nat :=
  periodEnd hol operational (.months 6)

/-- Art. 43: the host Member State. The Regulation does not name it; Decision (EU) 2019/1199 of
    the Representatives of the Governments of the Member States puts the seat in Bratislava, a
    political act without binding legal effects under EU law (Case C-743/19, para. 91). -/
def hostMemberStatePerDecision2019_1199 : MemberState := .SK

/-- Art. 43 and Decision 2019/1199: the host is a Member State. -/
theorem host_isMemberState : isMemberState hostMemberStatePerDecision2019_1199 = true := by decide

end EuLaw.Social.ELA
