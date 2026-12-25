import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Food.GeneralFoodLaw
import EuLawLean.Food.GMFoodFeed
import EuLawLean.Food.CommonAuthorisation
import EuLawLean.Food.FoodContactMaterials

/-!
# Transparency Regulation, Regulation (EU) 2019/1381

Regulation (EU) 2019/1381 of the European Parliament and of the Council of 20 June 2019 on the
transparency and sustainability of the EU risk assessment in the food chain and amending
Regulations (EC) No 178/2002, (EC) No 1829/2003, (EC) No 1831/2003, (EC) No 2065/2003,
(EC) No 1935/2004, (EC) No 1331/2008, (EC) No 1107/2009, (EU) 2015/2283 and Directive
2001/18/EC, OJ L 231, 6.9.2019, p. 1, ELI <http://data.europa.eu/eli/reg/2019/1381/oj>,
CELEX 32019R1381.

## Version used

The original text (32019R1381), read on EUR-Lex on 25 December 2026: status "In force", no
consolidated version (it is an amending act). Its amendments are part of the consolidated texts
of the amended acts (for Regulation 178/2002: 02002R0178-20260101, see `GeneralFoodLaw`).

This is an amending act. The module models what its articles do: the provisions it inserts into
Regulation (EC) No 178/2002 (Art. 1) and the parallel confidentiality rules it writes into the
eight sectoral acts (Arts. 2 to 9), as rules in their own right, cited both by the article of
2019/1381 and by the article of the amended act. The other modules of this library are reused
and linked: `GeneralFoodLaw` models Arts. 2, 3, 7, 14, 18, 19 and 50 of Regulation 178/2002,
none of which Art. 1 amends (theorem `generalFoodLaw_untouched`), so it already reflects the
amended version and nothing is duplicated here. `CommonAuthorisation` (Art. 12 of 1331/2008),
`FoodContactMaterials` (Art. 20(2) of 1935/2004) and `GMFoodFeed` (30-day comment period of
1829/2003) model some of the amended sectoral provisions: agreement is proved below.

## Checked figures and rules

* Art. 1(1): Art. 6(4) of 178/2002, risk communication follows Arts. 8a and 8b.
* Art. 1(2): Art. 8a, nine objectives (a) to (i); Art. 8b, five general principles (a) to (e);
  Art. 8c(1), general plan adopted by implementing acts under Art. 58(2) after consulting the
  Authority; Art. 8c(2), four contents (a) to (d).
* Art. 1(4): Art. 25(1), (1a) of 178/2002: one member and one alternate per Member State; two
  members and two alternates of the Commission; two members of the European Parliament (no
  alternates); four members and four alternates for civil society and food chain interests (one
  each for consumers, environmental NGOs, farmers and industry), all with the right to vote; the
  Commission list has more names than posts; the European Parliament has at most three months
  from receipt of the list to give its views. Art. 25(2): four-year terms, renewable, the civil
  society members only once. Art. 25(5): the Board acts by a majority of its members.
* Art. 1(5): Art. 28(5) of 178/2002: five-year renewable terms; Art. 28(5a)(a): draft list of
  at least twice the number of posts; Art. 28(5f): at most 21 members per Scientific Panel.
* Art. 1(6): Art. 32a (pre-submission advice, non-committal, advising staff kept out of the
  preparatory work); Art. 32b (notification of studies by business operators and by
  laboratories; invalidity for unnotified or omitted studies unless validly justified;
  assessment of a resubmission starts six months after the notification or submission; the
  suspension of the time limits ends six months after the submission of all data; notified
  information is published only after an application and a disclosure decision); Art. 32c
  (consultation on renewal studies and on the non-confidential version; extension of at most
  seven weeks); Art. 32d (verification studies only in exceptional circumstances of serious
  controversies or conflicting results, at the Commission's request).
* Art. 1(7): Art. 38(1) of 178/2002, items (a) to (i), published without delay, except (c) for
  applications and (i), published once the application is valid or admissible; Art. 38(1a),
  undertakings before access to the data.
* Art. 1(8): Art. 39(2) of 178/2002, the four items (a) to (d), with the safety exception for
  (a) and (d); Art. 39(4)(a) urgent disclosure; Art. 39(4)(b) conclusions on foreseeable
  effects always public.
* Art. 1(9): Art. 39a (request with verifiable justification, confidential and non-confidential
  versions); Art. 39b (two weeks for views or withdrawal after notice of the intended
  disclosure; decision within 10 weeks of receipt of the request, without delay for
  supplementary data; disclosure at the earliest two weeks after notification of the decision;
  confirmatory application within two weeks, with suspensive effect; decision on it notified
  within three weeks of its submission; disclosure at the earliest two weeks after that
  notification); Art. 39c review before the output; Art. 39d(2), (3) no disclosure before a
  final decision, also after withdrawal; Art. 39e personal data; Art. 39f(2)(d) standard data
  formats.
* Art. 1(11), (12), (13): Art. 41(2) arrangements by 27 March 2020; Art. 61(2) evaluation by
  28 March 2026 and every five years thereafter; Art. 61a fact-finding missions by
  28 March 2025.
* Arts. 2 to 9: the extra confidential items of Art. 30(2) of 1829/2003 (only points (a) to (c)
  of Art. 39(2) apply), Art. 18(3) of 1831/2003, Art. 15 of 2065/2003 (no extra item), Art.
  20(2) of 1935/2004, Art. 12(3) of 1331/2008, Art. 63(2) of 1107/2009, Art. 23(4) of
  2015/2283 and Art. 25(3) of Directive 2001/18/EC (only points (a) to (c) of Art. 39(2)); who
  assesses the request; the 30-day public comment period of Arts. 6(7), 10(1), 18(7) and 22(1)
  of 1829/2003.
* Art. 10(1): not applicable to applications and requests submitted before 27 March 2021;
  Art. 10(2): Board terms in office on 30 June 2022 expire that day, new members start on
  1 July 2022; Art. 10(3): Scientific Committee and Panel terms in office on 30 June 2021 are
  prolonged until the new members start.
* Art. 11: entry into force on the twentieth day following publication (6 September 2019, so
  26 September 2019); application from 27 March 2021; points 4 and 5 of Art. 1 from
  1 July 2022.

## Assumptions

* Periods in weeks and months that end a time limit (Art. 25(1a) EP views, Art. 39b(1)(c),
  (d), (2)) are computed with Regulation 1182/71 (`Reg1182_71.periodEnd`, holidays as a
  parameter), as elsewhere in this library.
* Art. 39b(1)(e) and (2): "at the earliest two weeks after the notification" is read as: the
  information may be published from the day after the end of the two-week period computed under
  Regulation 1182/71. That period coincides with the period for the confirmatory application
  (or, after the confirmatory decision, gives the two weeks to seek interim relief under
  Art. 278 TFEU), so no publication can pre-empt a timely confirmatory application.
* Art. 32b(4), (5), (6): "six months after" an event is the same date six months later
  (`Date.addMonths 6`); this is the start of an assessment or the end of a suspension, not the
  expiry of a time limit for an act, so it is not moved off weekends.
* Art. 32b(6): the suspension runs from the day the Authority detects the omission; the
  Authority's time limit is pushed back by the number of days suspended.
* The legal qualifications (significant harm demonstrated, relevance to safety, relevant
  impurities, detection sequences, valid justification, serious controversy) are Boolean
  inputs. For each sectoral item that carries an exception ("except for ..."), the single flag
  `excepted` stands for that exception as worded in the item's docstring.
* Art. 39(4)(a) gives the Authority a discretion ("may disclose"): its exercise is an input.
* With 27 Member States (`memberStates27`) the Board has 35 voting members.

Not modelled: the content of the general plan (Art. 8c), the Advisory Forum and Executive
Director, the detail of the selection of Scientific Panel members beyond the list size and the
panel cap (Art. 28(5a) to (5g)), the database of studies as a system (Art. 32b(1), (8)), the
Article 38(1) website requirements, intellectual property and data exclusivity (Art. 38(1a)),
access to documents (Art. 41(1)), information systems (Art. 39g), the content of the standard
data formats (Art. 39f(1)), the review clause beyond its dates (Art. 61), the sectoral rules on
standard data formats and the summary of the dossier other than as a submission condition, the
detection methods of Art. 30(3) of 1829/2003, and the four-month objection period of Art. 15(2)
of 2015/2283.
-/

namespace EuLaw.Food.RiskAssessmentTransparency

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Arts. 10 and 11: entry into force, application and transition -/

/-- Art. 11: publication in OJ L 231 of 6 September 2019. -/
def published : Date := ⟨2019, 9, 6⟩

/-- Art. 11, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 11, second paragraph: general date of application, 27 March 2021. -/
def applicationDate : Date := ⟨2021, 3, 27⟩

/-- Art. 11, third paragraph: points 4 (Management Board) and 5 (Scientific Committee and
    Panels) of Art. 1 apply from 1 July 2022. -/
def governanceDate : Date := ⟨2022, 7, 1⟩

/-- The provisions of the act, by point of Art. 1 or by article. -/
inductive Provision where
  /-- Point `n` of Art. 1 (amendments to Regulation 178/2002), `n` from 1 to 13. -/
  | art1Point (n : Nat)
  /-- Article `n` of the act (Arts. 2 to 11). -/
  | article (n : Nat)
  deriving DecidableEq, Repr

/-- Art. 11, second and third paragraphs: the date from which a provision applies. -/
def appliesFrom : Provision → Date
  | .art1Point 4 | .art1Point 5 => governanceDate
  | _ => applicationDate

/-- Art. 10(1): the act applies only to applications and requests for scientific outputs
    submitted to the Authority on or after 27 March 2021. -/
def appliesToSubmission (submitted : Date) : Bool := decide (applicationDate ≤ submitted)

/-- Art. 10(2): the last day of office of the Management Board members in office on
    30 June 2022. -/
def oldBoardTermEnds : Date := ⟨2022, 6, 30⟩

/-- Art. 10(3): the reference date for the prolonged terms of the Scientific Committee and
    Panel members. -/
def panelReferenceDate : Date := ⟨2021, 6, 30⟩

/-- Art. 10(3): a member in office on 30 June 2021 stays in office on day `d` as long as the
    members appointed under the new procedure have not started their term (`newStart`). -/
def oldPanelMemberInOffice (newStart d : Date) : Bool :=
  decide (panelReferenceDate ≤ d) && decide (d < newStart)

/-- Art. 41(2) of 178/2002 (Art. 1(11)(b)): practical arrangements on access to documents by
    27 March 2020. -/
def accessArrangementsDeadline : Date := ⟨2020, 3, 27⟩

/-- Art. 61a of 178/2002 (Art. 1(13)): fact-finding missions by 28 March 2025. -/
def factFindingDeadline : Date := ⟨2025, 3, 28⟩

/-- Art. 61(2) of 178/2002 (Art. 1(12)): the `k`-th evaluation of the Authority (from 0), by
    28 March 2026 and every five years thereafter. -/
def evaluationDeadline (k : Nat) : Date := ⟨2026 + 5 * k, 3, 28⟩

/-- Art. 11: entry into force on 26 September 2019. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2019, 9, 26⟩ := by decide

/-- Arts. 10 and 11 and Art. 41(2): the dates are in order: entry into force, the access
    arrangements, general application, the old panels' reference date, the end of the old
    Board and the start of the new governance provisions. -/
theorem dates_ordered :
    entryIntoForce < accessArrangementsDeadline ∧ accessArrangementsDeadline < applicationDate ∧
      applicationDate < panelReferenceDate ∧ panelReferenceDate < oldBoardTermEnds ∧
      oldBoardTermEnds < governanceDate := by decide

/-- Art. 10(2) and Art. 11: the old Board ends the day before the new rules apply, so there is
    neither a gap nor an overlap. -/
theorem board_handover : oldBoardTermEnds.addDays 1 = governanceDate := by decide

/-- Art. 11: only points 4 and 5 of Art. 1 are deferred; the sectoral amendments apply from
    27 March 2021. -/
theorem sectoral_from_2021 (n : Nat) : appliesFrom (.article n) = applicationDate := rfl

/-- Art. 10(1): an application submitted on 26 March 2021 stays under the old rules; one
    submitted on 27 March 2021 is under the new ones. -/
theorem cutoff_boundary :
    appliesToSubmission ⟨2021, 3, 26⟩ = false ∧
      appliesToSubmission ⟨2021, 3, 27⟩ = true := by
  decide

/-- Art. 10(3): the old panel members stay in office until, and not on, the day the new
    members start. -/
theorem old_panel_until_new (newStart : Date) : oldPanelMemberInOffice newStart newStart = false :=
  by
  simp only [oldPanelMemberInOffice, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  exact Or.inr (Nat.lt_irrefl _)

/-! ## Link with `GeneralFoodLaw`: the amended articles of Regulation 178/2002 -/

/-- Art. 1, points (1) to (13): the articles of Regulation 178/2002 that the act amends,
    replaces or inserts. -/
def amendedArticles178 : List String :=
  ["6", "8a", "8b", "8c", "22", "25", "28", "32a", "32b", "32c", "32d", "38", "39", "39a",
    "39b", "39c", "39d", "39e", "39f", "39g", "40", "41", "61", "61a"]

/-- The articles of Regulation 178/2002 modelled in `EuLaw.Food.GeneralFoodLaw` (its module
    docstring: Arts. 2, 3, 7, 14, 18, 19 and 50). -/
def generalFoodLawArticles : List String := ["2", "3", "7", "14", "18", "19", "50"]

/-- Art. 1: none of the articles modelled in `GeneralFoodLaw` is touched by the Transparency
    Regulation, so that module already models the version as amended by it. -/
theorem generalFoodLaw_untouched :
    generalFoodLawArticles.all (fun a => !amendedArticles178.contains a) = true := by decide

/-- Art. 1(1) (Art. 6(4) of 178/2002): risk communication is a component of risk analysis
    (Art. 3(10)) and, after the amendment, is bound by Arts. 8a and 8b. A measure that
    `GeneralFoodLaw.measureBasis` grounds on risk analysis is therefore one for which the
    risk communication duties apply. -/
def riskCommunicationBinds (s : GeneralFoodLaw.ScientificSituation) : Bool :=
  GeneralFoodLaw.measureBasis s == .riskAnalysis

/-- Art. 6(4) with Art. 7 of 178/2002: no risk-analysis measure, hence no Art. 6(4) duty,
    without a prior assessment (reuses `GeneralFoodLaw.no_assessment_no_measure`). -/
theorem no_assessment_no_riskCommunication (s : GeneralFoodLaw.ScientificSituation)
    (h : s.assessed = false) : riskCommunicationBinds s = false := by
  simp [riskCommunicationBinds, GeneralFoodLaw.no_assessment_no_measure s h]

/-! ## Arts. 8a to 8c of 178/2002 (Art. 1(2)): risk communication -/

/-- Art. 8a(a) to (i): the objectives of risk communication. -/
inductive Objective where
  /-- (a) awareness and understanding, including divergences in scientific assessment. -/
  | awareness
  /-- (b) consistency, transparency and clarity of risk management decisions. -/
  | consistency
  /-- (c) a sound basis for understanding risk management decisions. -/
  | soundBasis
  /-- (d) effectiveness and efficiency of the risk analysis. -/
  | effectiveness
  /-- (e) public understanding of the risk analysis and of the roles. -/
  | publicUnderstanding
  /-- (f) involvement of consumers, businesses, academia and other interested parties. -/
  | involvement
  /-- (g) transparent exchange of information with interested parties. -/
  | exchange
  /-- (h) information to consumers about risk prevention strategies. -/
  | prevention
  /-- (i) fight against the dissemination of false information. -/
  | falseInformation
  deriving DecidableEq, Repr

/-- Art. 8a: all nine objectives. -/
def objectives : List Objective :=
  [.awareness, .consistency, .soundBasis, .effectiveness, .publicUnderstanding, .involvement,
    .exchange, .prevention, .falseInformation]

/-- Art. 8b(a) to (e): the general principles of risk communication. -/
inductive Principle where
  /-- (a) accurate, interactive and timely exchange, transparency, openness, responsiveness. -/
  | accurateExchange
  /-- (b) transparent information at each stage, from framing to decision. -/
  | eachStage
  /-- (c) account of risk perceptions. -/
  | perceptions
  /-- (d) understanding and dialogue. -/
  | dialogue
  /-- (e) clear and accessible, respecting confidentiality and personal data. -/
  | accessible
  deriving DecidableEq, Repr

/-- Art. 8b: all five principles. -/
def principles : List Principle :=
  [.accurateExchange, .eachStage, .perceptions, .dialogue, .accessible]

/-- Art. 8c(1): how the general plan is adopted. -/
structure PlanAdoption where
  /-- Adopted by the Commission by means of an implementing act. -/
  implementingAct : Bool
  /-- Adopted under the examination procedure of Art. 58(2). -/
  art58_2Procedure : Bool
  /-- The Authority was consulted in the preparation. -/
  authorityConsulted : Bool
  /-- Art. 8c(2)(a) to (d): the number of the four required contents the plan covers. -/
  contentsCovered : Nat
  deriving DecidableEq, Repr

/-- Art. 8c(1), (2): the plan is validly adopted with the right instrument, procedure and
    consultation, and covers the four contents (a) to (d). -/
def planValid (p : PlanAdoption) : Bool :=
  p.implementingAct && p.art58_2Procedure && p.authorityConsulted && p.contentsCovered == 4

/-- Arts. 8a and 8b: nine objectives and five principles. -/
theorem objectives_principles_count : objectives.length = 9 ∧ principles.length = 5 :=
  ⟨rfl, rfl⟩

/-- Art. 8c(1): a plan adopted without consulting the Authority is not validly adopted. -/
theorem plan_needs_consultation (p : PlanAdoption) (h : p.authorityConsulted = false) :
    planValid p = false := by
  simp [planValid, h]

/-! ## Art. 25 of 178/2002 (Art. 1(4)): the Management Board -/

/-- The number of Member States since 1 February 2020. -/
def memberStates27 : Nat := 27

/-- Art. 25(1), (1a): the voting members: one per Member State, two of the Commission, two of
    the European Parliament and four for civil society and food chain interests. -/
def boardMembers (ms : Nat) : Nat := ms + 2 + 2 + 4

/-- Art. 25(1), (1a): the alternate members: one per Member State, two of the Commission, none
    of the European Parliament and four for civil society. -/
def boardAlternates (ms : Nat) : Nat := ms + 2 + 0 + 4

/-- Art. 25(1a)(c): the four civil society and food chain interests. -/
inductive Interest where
  | consumers | environmentalNGOs | farmers | industry
  deriving DecidableEq, Repr

/-- The origin of a Board seat. -/
inductive Seat where
  /-- Art. 25(1): nominated by a Member State, appointed by the Council. -/
  | memberState
  /-- Art. 25(1a)(a): appointed by the Commission. -/
  | commission
  /-- Art. 25(1a)(b): appointed by the European Parliament. -/
  | parliament
  /-- Art. 25(1a)(c): appointed by the Council in consultation with the Parliament. -/
  | civilSociety (i : Interest)
  deriving DecidableEq, Repr

/-- Art. 25(2): the term of office in years. -/
def termYears : Nat := 4

/-- Art. 25(2): whether a member who has already served `terms` terms may be renewed: the
    civil society members only once (at most two terms), the others without limit. -/
def mayRenew : Seat → (terms : Nat) → Bool
  | .civilSociety _, terms => terms < 2
  | _, _ => true

/-- Art. 25(1a), second subparagraph: the Commission list has more names than posts. -/
def listValid (names posts : Nat) : Bool := decide (posts < names)

/-- Art. 25(1a), second subparagraph: the last day for the European Parliament's views, three
    months from receipt of the list. -/
def parliamentViewsDeadline (hol : List Date) (listReceived : Date) : Nat :=
  periodEnd hol listReceived (.months 3)

/-- Art. 25(5): the Board acts by a majority of its members (not of the votes cast);
    alternates vote for absent members. -/
def boardAdopts (yes members : Nat) : Bool := decide (members < 2 * yes)

/-- Art. 25(1), (1a): 35 voting members and 33 alternates with 27 Member States. -/
theorem board_size_27 : boardMembers memberStates27 = 35 ∧ boardAlternates memberStates27 = 33 :=
  ⟨rfl, rfl⟩

/-- Art. 25(1a): the Member State seats are a majority of the voting members whatever the
    number of Member States above eight. -/
theorem memberStates_majority (ms : Nat) (h : 8 < ms) : boardMembers ms < 2 * ms := by
  unfold boardMembers; omega

/-- Art. 25(5): with 35 members, 18 votes in favour are needed and 17 are not enough, however
    many members abstain or are absent. -/
theorem board_majority_35 : boardAdopts 18 35 = true ∧ boardAdopts 17 35 = false := by decide

/-- Art. 25(2): a civil society member can serve at most two terms; a Member State member can
    be renewed any number of times. -/
theorem civilSociety_two_terms (i : Interest) :
    mayRenew (.civilSociety i) 1 = true ∧ mayRenew (.civilSociety i) 2 = false ∧
      mayRenew .memberState 5 = true := by
  simp [mayRenew]

/-! ## Art. 28 of 178/2002 (Art. 1(5)): Scientific Committee and Panels -/

/-- Art. 28(5f): a Scientific Panel has at most 21 members. -/
def maxPanelMembers : Nat := 21

/-- Art. 28(5): the term of office of the scientific members, five years, renewable. -/
def scientificTermYears : Nat := 5

/-- Art. 28(5f) and (9)(b): a panel size within the cap. -/
def panelSizeValid (n : Nat) : Bool := decide (n ≤ maxPanelMembers)

/-- Art. 28(5a)(a): the draft list has at least twice as many candidates as posts. -/
def draftListValid (candidates posts : Nat) : Bool := decide (2 * posts ≤ candidates)

/-- Art. 28(5a)(a), (5f): filling a full panel of 21 needs a draft list of at least 42. -/
theorem full_panel_list : draftListValid 42 21 = true ∧ draftListValid 41 21 = false ∧
    panelSizeValid 21 = true ∧ panelSizeValid 22 = false := by decide

/-! ## Art. 32a of 178/2002 (Art. 1(6)): pre-submission advice -/

/-- Art. 32a(1): advice is available where Union law provides for a scientific output of the
    Authority, at the request of a potential applicant or notifier, before submission. -/
def adviceAvailable (scientificOutputProvided requested beforeSubmission : Bool) : Bool :=
  scientificOutputProvided && requested && beforeSubmission

/-- Art. 32a(1), third sentence: the staff who advised (`advisors`) are not involved in the
    preparatory scientific or technical work on that application (`preparers`). -/
def staffingCompliant (advisors preparers : List Nat) : Bool :=
  advisors.all (fun a => !preparers.contains a)

/-- Art. 32a(1): a staff member who advised and also prepares the assessment breaches the
    separation. -/
theorem advisor_cannot_prepare (a : Nat) (adv prep : List Nat) (ha : a ∈ adv) (hp : a ∈ prep) :
    staffingCompliant adv prep = false := by
  unfold staffingCompliant
  rw [Bool.eq_false_iff]
  intro h
  rw [List.all_eq_true] at h
  have := h a ha
  simp [hp] at this

/-! ## Art. 32b of 178/2002 (Art. 1(6)): notification of studies -/

/-- Art. 32b(2), (3): who must notify a study. -/
inductive Notifier where
  /-- Art. 32b(2): the business operator that commissioned or carried out the study. -/
  | businessOperator
  /-- Art. 32b(3), first subparagraph: a laboratory or testing facility in the Union. -/
  | unionLaboratory
  /-- Art. 32b(3), second subparagraph: a laboratory in a third country. -/
  | thirdCountryLaboratory
  deriving DecidableEq, Repr

/-- Art. 32b(2), (3): whether the notifier must notify; a third-country laboratory only insofar
    as an agreement or arrangement with that country provides (`agreement`). -/
def mustNotifyStudy (n : Notifier) (agreement : Bool) : Bool :=
  match n with
  | .businessOperator | .unionLaboratory => true
  | .thirdCountryLaboratory => agreement

/-- A study relevant to an application or notification. -/
structure Study where
  /-- Notified to the Authority under Art. 32b(2) or (3). -/
  notified : Bool
  /-- Included in (supporting) the application or notification. -/
  included : Bool
  /-- Art. 32b(4): valid justification for the non-notification. -/
  justifiedNonNotification : Bool := false
  /-- Art. 32b(5): valid justification for the non-inclusion. -/
  justifiedNonInclusion : Bool := false
  deriving DecidableEq, Repr

/-- Art. 32b(4): a supporting study that was not notified, without valid justification. -/
def Study.unnotifiedDefect (s : Study) : Bool :=
  s.included && !s.notified && !s.justifiedNonNotification

/-- Art. 32b(5): a notified study left out of the application, without valid justification. -/
def Study.omittedDefect (s : Study) : Bool :=
  s.notified && !s.included && !s.justifiedNonInclusion

/-- Art. 32b(4), (5): the application or notification is valid or admissible only if no study
    has either defect. -/
def admissible (studies : List Study) : Bool :=
  studies.all (fun s => !s.unnotifiedDefect && !s.omittedDefect)

/-- Art. 32b(4), third subparagraph, and (5), third subparagraph: the assessment of the
    validity of a resubmission starts six months after the notification (para. 4) or the
    submission (para. 5) of the studies. -/
def resubmissionAssessmentStart (studiesNotifiedOrSubmitted : Date) : Date :=
  studiesNotifiedOrSubmitted.addMonths 6

/-- Art. 32b(6): the suspension of the Authority's time limits ends six months after the
    submission of all data of the omitted studies. -/
def suspensionEnd (allDataSubmitted : Date) : Date := allDataSubmitted.addMonths 6

/-- Art. 32b(6): the Authority's deadline pushed back by the days of suspension, from the
    detection of the omission to the end of the suspension. -/
def suspendedDeadline (deadline detected allDataSubmitted : Date) : Date :=
  deadline.addDays ((suspensionEnd allDataSubmitted).toDays - detected.toDays)

/-- Art. 32b(7): notified information is made public only once a corresponding application was
    received and the Authority has decided on the disclosure of the accompanying studies. -/
def notifiedInfoPublic (applicationReceived disclosureDecided : Bool) : Bool :=
  applicationReceived && disclosureDecided

/-- Art. 32b(4), (5): a properly notified and included study never makes an application
    inadmissible, whatever the justifications. -/
theorem compliant_study_ok (s : Study) (hn : s.notified = true) (hi : s.included = true) :
    admissible [s] = true := by
  simp [admissible, Study.unnotifiedDefect, Study.omittedDefect, hn, hi]

/-- Art. 32b(4): one unjustified unnotified supporting study makes the application invalid,
    whatever the other studies. -/
theorem unnotified_invalid (s : Study) (rest : List Study) (hd : s.unnotifiedDefect = true) :
    admissible (s :: rest) = false := by
  simp [admissible, hd]

/-- Art. 32b(5): a study notified but deliberately dropped from the dossier makes the
    application invalid, unless validly justified. -/
theorem omitted_invalid :
    admissible [{ notified := true, included := false }] = false ∧
      admissible [{ notified := true, included := false, justifiedNonInclusion := true }] =
        true := by decide

/-- Art. 32b(7): no publication of notified information without an application. -/
theorem no_application_no_publication (d : Bool) : notifiedInfoPublic false d = false := rfl

/-! ## Art. 32c of 178/2002 (Art. 1(6)): consultation of third parties -/

/-- Art. 32c(2): the maximum extension of the Authority's time limits, seven weeks. -/
def maxConsultationExtensionWeeks : Nat := 7

/-- Art. 32c(2): an extension is allowed only in duly justified cases where the results of
    the consultation risk not being properly considered, and for at most seven weeks. -/
def extensionAllowed (dulyJustified riskNotConsidered : Bool) (weeks : Nat) : Bool :=
  dulyJustified && riskNotConsidered && decide (weeks ≤ maxConsultationExtensionWeeks)

/-- Art. 32c(2): the extended deadline of the scientific output. -/
def extendedOutputDeadline (deadline : Date) (weeks : Nat) : Date := deadline.addDays (7 * weeks)

/-- Art. 32c(1): the renewal consultation is launched once the potential renewal applicant has
    notified its intended studies, where Union law provides for renewal. -/
def renewalConsultation (renewable intendedStudiesNotified : Bool) : Bool :=
  renewable && intendedStudiesNotified

/-- Art. 32c(2): an allowed extension never adds more than 49 days. -/
theorem extension_at_most_49_days (deadline : Date) (j r : Bool) (w : Nat)
    (h : extensionAllowed j r w = true) :
    (extendedOutputDeadline deadline w).toDays ≤ deadline.toDays + 49 := by
  simp only [extensionAllowed, maxConsultationExtensionWeeks, Bool.and_eq_true] at h
  have hw : w ≤ 7 := of_decide_eq_true h.2
  unfold extendedOutputDeadline Date.addDays
  rw [Date.toDays_ofDays]
  omega

/-! ## Art. 32d of 178/2002 (Art. 1(6)): verification studies -/

/-- Art. 32d: who may ask the Authority to commission verification studies. -/
inductive Requester where
  | commission | memberState | parliament | applicant
  deriving DecidableEq, Repr

/-- Art. 32d: only the Commission, and only in exceptional circumstances of serious
    controversies or conflicting results. -/
def verificationStudyRequestable (r : Requester) (seriousControversy conflictingResults : Bool) :
    Bool :=
  r == .commission && (seriousControversy || conflictingResults)

/-- Art. 32d: without a serious controversy or conflicting results there is no verification
    study, even at the Commission's request. -/
theorem no_controversy_no_verification :
    verificationStudyRequestable .commission false false = false := rfl

/-! ## Art. 38 of 178/2002 (Art. 1(7)): transparency -/

/-- Art. 38(1)(a) to (i): what the Authority makes public. -/
inductive PublicItem where
  /-- (a) agendas, participant lists and minutes. -/
  | agendasMinutes
  /-- (b) scientific outputs, with minority opinions and consultation results. -/
  | scientificOutputs
  /-- (c) scientific data, studies and other information supporting applications or
      requests. -/
  | supportingData
  /-- (d) the information on which the scientific outputs are based. -/
  | basisOfOutputs
  /-- (e) declarations of interest. -/
  | declarationsOfInterest
  /-- (f) its scientific studies (Arts. 32 and 32d). -/
  | ownStudies
  /-- (g) the annual report. -/
  | annualReport
  /-- (h) refused or modified requests for opinions, with justifications. -/
  | refusedRequests
  /-- (i) a summary of pre-submission advice (Arts. 32a and 32c). -/
  | adviceSummary
  deriving DecidableEq, Repr

/-- Art. 38(1), second subparagraph: when an item is published. -/
inductive Timing where
  /-- Without delay. -/
  | withoutDelay
  /-- Without delay once the application has been considered valid or admissible. -/
  | onceValid
  deriving DecidableEq, Repr

/-- Art. 38(1), second subparagraph: point (c), as far as applications are concerned, and
    point (i) wait for the application to be valid or admissible. -/
def timing (i : PublicItem) (concernsApplication : Bool) : Timing :=
  match i with
  | .supportingData => if concernsApplication then .onceValid else .withoutDelay
  | .adviceSummary => .onceValid
  | _ => .withoutDelay

/-- Art. 38(1)(c), (d) and Arts. 39 to 39e: the items published subject to confidentiality and
    personal data protection. -/
def subjectToConfidentiality : PublicItem → Bool
  | .supportingData | .basisOfOutputs => true
  | _ => false

/-- Art. 38(1a): an undertaking or signed statement is required before access to the
    information in points (c), (d) and (i). -/
def undertakingRequired : PublicItem → Bool
  | .supportingData | .basisOfOutputs | .adviceSummary => true
  | _ => false

/-- Art. 38(1): data supporting a request of the Parliament, the Commission or a Member State
    are published without delay; for an application they wait for validity. -/
theorem supportingData_timing :
    timing .supportingData false = .withoutDelay ∧ timing .supportingData true = .onceValid :=
  ⟨rfl, rfl⟩

/-! ## Art. 39 of 178/2002 and the sectoral acts (Arts. 1(8), 2 to 9): what may be confidential -/

/-- Art. 39(2)(a) to (d) of 178/2002. -/
inductive Art39Item where
  /-- (a) manufacturing or production process, except information relevant to safety. -/
  | process
  /-- (b) commercial links between a producer or importer and the applicant. -/
  | commercialLinks
  /-- (c) commercial information revealing sourcing, market shares or business strategy. -/
  | commercialInfo
  /-- (d) quantitative composition, except information relevant to safety. -/
  | quantitativeComposition
  deriving DecidableEq, Repr

/-- The extra items written into the sectoral acts by Arts. 2 to 9. -/
inductive ExtraItem where
  /-- Art. 30(2)(a) of 1829/2003 and Art. 25(3)(b) of Directive 2001/18/EC: DNA sequence
      information, except sequences used for detection, identification and quantification of
      the transformation event. -/
  | dnaSequence
  /-- Art. 30(2)(b) of 1829/2003 and Art. 25(3)(c) of Directive 2001/18/EC: breeding patterns
      and strategies. -/
  | breedingPatterns
  /-- Art. 18(3)(a) of 1831/2003: the study plan for efficacy studies of a feed additive. -/
  | efficacyStudyPlan
  /-- Art. 18(3)(b) of 1831/2003: impurity specifications and in-house methods, except
      impurities that may have adverse effects on animal or human health or the
      environment. -/
  | feedImpuritySpec
  /-- Art. 20(2)(a) of 1935/2004: detailed descriptions of starting substances, compositions,
      manufacturing methods, impurities and migration results, except information relevant to
      safety. -/
  | fcmDetailedDescriptions
  /-- Art. 20(2)(b) of 1935/2004: trademark and tradename. -/
  | fcmTrademark
  /-- Art. 20(2)(c) of 1935/2004: information confidential under the Art. 5(1)(n) rules. -/
  | fcmSpecificRules
  /-- Art. 12(3)(a) of 1331/2008 and Art. 23(4)(a) of 2015/2283: starting substances and
      preparations and the composition of the products of intended use, except information
      relevant to safety. -/
  | startingSubstances
  /-- Art. 12(3)(b) of 1331/2008 and Art. 23(4)(b) of 2015/2283: variability and stability of
      production batches, except information relevant to safety. -/
  | batchVariability
  /-- Art. 63(2)(b) of 1107/2009: impurity specification of the active substance, except
      toxicologically, ecotoxicologically or environmentally relevant impurities. -/
  | ppImpuritySpec
  /-- Art. 63(2)(c) of 1107/2009: results of production batches including impurities. -/
  | ppBatchResults
  /-- Art. 63(2)(d) of 1107/2009: complete composition of a plant protection product. -/
  | ppComposition
  deriving DecidableEq, Repr

/-- An item of information for which confidentiality may be requested. -/
inductive Category where
  /-- An item of Art. 39(2) of 178/2002. -/
  | art39 (i : Art39Item)
  /-- An extra sectoral item. -/
  | extra (i : ExtraItem)
  /-- Anything else (for example toxicity study results). -/
  | other
  deriving DecidableEq, Repr

/-- The legal frameworks in which the Authority (or another body) handles confidentiality. -/
inductive Framework where
  /-- Regulation 178/2002 itself (requests for scientific outputs with no sectoral rule). -/
  | generalFoodLaw
  /-- Regulation 1829/2003, GM food and feed (Art. 2). -/
  | gmFoodFeed
  /-- Regulation 1831/2003, feed additives (Art. 3). -/
  | feedAdditives
  /-- Regulation 2065/2003, smoke flavourings (Art. 4). -/
  | smokeFlavourings
  /-- Regulation 1935/2004, food contact materials (Art. 5). -/
  | foodContact
  /-- Regulation 1331/2008, additives, enzymes, flavourings (Art. 6). -/
  | commonAuthorisation
  /-- Regulation 1107/2009, plant protection products (Art. 7). -/
  | plantProtection
  /-- Regulation 2015/2283, novel foods (Art. 8). -/
  | novelFoods
  /-- Directive 2001/18/EC, deliberate release of GMOs (Art. 9). -/
  | deliberateRelease
  deriving DecidableEq, Repr

/-- Art. 39(2) and the sectoral provisions: whether the Art. 39(2) item is available in the
    framework. Art. 30(2) of 1829/2003 and Art. 25(3)(a) of Directive 2001/18/EC take only
    points (a) to (c); the others take the whole of Art. 39(2). -/
def art39Available : Framework → Art39Item → Bool
  | .gmFoodFeed, .quantitativeComposition => false
  | .deliberateRelease, .quantitativeComposition => false
  | _, _ => true

/-- Arts. 2 to 9: the extra items available in each framework. -/
def extraItems : Framework → List ExtraItem
  | .generalFoodLaw => []
  | .gmFoodFeed => [.dnaSequence, .breedingPatterns]
  | .feedAdditives => [.efficacyStudyPlan, .feedImpuritySpec]
  | .smokeFlavourings => []
  | .foodContact => [.fcmDetailedDescriptions, .fcmTrademark, .fcmSpecificRules]
  | .commonAuthorisation => [.startingSubstances, .batchVariability]
  | .plantProtection => [.ppImpuritySpec, .ppBatchResults, .ppComposition]
  | .novelFoods => [.startingSubstances, .batchVariability]
  | .deliberateRelease => [.dnaSequence, .breedingPatterns]

/-- Whether the category carries an "except for ..." clause in its point. -/
def hasException : Category → Bool
  | .art39 .process | .art39 .quantitativeComposition => true
  | .extra .dnaSequence | .extra .feedImpuritySpec | .extra .fcmDetailedDescriptions
  | .extra .startingSubstances | .extra .batchVariability | .extra .ppImpuritySpec => true
  | _ => false

/-- Whether the category is listed in the framework at all. -/
def listed (f : Framework) : Category → Bool
  | .art39 i => art39Available f i
  | .extra i => (extraItems f).contains i
  | .other => false

/-- A piece of information covered by a confidentiality request. -/
structure Info where
  /-- The category it falls in. -/
  category : Category
  /-- Art. 39a(1): the request carries verifiable justification. -/
  verifiableJustification : Bool
  /-- Art. 39(2): disclosure is demonstrated to potentially harm the applicant's interests to a
      significant degree. -/
  significantHarm : Bool
  /-- The information falls within the "except for ..." clause of its point (relevance to
      safety, relevant impurities, detection sequences). -/
  excepted : Bool := false
  deriving DecidableEq, Repr

/-- Art. 39(2), (3), Art. 39a(1) and the sectoral provisions: confidential treatment may be
    granted. -/
def grantable (f : Framework) (i : Info) : Bool :=
  listed f i.category && i.verifiableJustification && i.significantHarm &&
    !(hasException i.category && i.excepted)

/-- Art. 39(4) of 178/2002 (and Art. 63(2b)(e) of 1107/2009, Art. 25(7) of Directive
    2001/18/EC): confidentiality granted is lifted by an urgent disclosure decided to protect
    health or the environment, and never covers conclusions of the scientific output on
    foreseeable effects. -/
def staysConfidential (granted urgentDisclosure inConclusions : Bool) : Bool :=
  granted && !urgentDisclosure && !inConclusions

/-- Art. 39(2): the list is closed: information outside the listed items (for example the
    results of toxicity studies) can never be confidential. -/
theorem other_never_confidential (f : Framework) (j h e : Bool) :
    grantable f ⟨.other, j, h, e⟩ = false := by
  simp [grantable, listed]

/-- Art. 39(2)(a), (d): information relevant to the assessment of safety is never confidential
    under the process or composition items, in any framework. -/
theorem safety_info_public (f : Framework) (i : Art39Item) (j h : Bool)
    (hi : i = .process ∨ i = .quantitativeComposition) :
    grantable f ⟨.art39 i, j, h, true⟩ = false := by
  rcases hi with rfl | rfl <;> simp [grantable, hasException]

/-- Art. 30(2) of 1829/2003 (Art. 2(10)) and Art. 25(3) of Directive 2001/18/EC (Art. 9(3)):
    the quantitative composition of a GMO application can never be confidential, unlike under
    the other frameworks. -/
theorem gm_composition_public (j h e : Bool) :
    grantable .gmFoodFeed ⟨.art39 .quantitativeComposition, j, h, e⟩ = false ∧
      grantable .deliberateRelease ⟨.art39 .quantitativeComposition, j, h, e⟩ = false ∧
      grantable .novelFoods ⟨.art39 .quantitativeComposition, true, true, false⟩ = true := by
  simp [grantable, listed, art39Available, hasException]

/-- Art. 39(2), Art. 39a(1): without verifiable justification, or without demonstrated
    significant harm, nothing is granted. -/
theorem needs_justification_and_harm (f : Framework) (i : Info)
    (h : i.verifiableJustification = false ∨ i.significantHarm = false) :
    grantable f i = false := by
  rcases h with h | h <;> simp [grantable, h]

/-- Art. 4 (Art. 15 of 2065/2003) adds no item: smoke flavourings use exactly the general
    list of Art. 39(2). -/
theorem smoke_equals_general (i : Info) :
    grantable .smokeFlavourings i = grantable .generalFoodLaw i := by
  cases i with
  | mk c j h e => cases c <;> rfl

/-- Art. 39(4)(b): conclusions on foreseeable effects are public even if granted. -/
theorem conclusions_public (g u : Bool) : staysConfidential g u true = false := by
  simp [staysConfidential]

/-! ### Who decides on the request -/

/-- The body that assesses the confidentiality request. -/
inductive Assessor where
  | authority | commission | memberState | competentAuthority
  deriving DecidableEq, Repr

/-- Arts. 2 to 9: the assessor. `opinionRequested`: the Authority's opinion is requested
    (Art. 12(2), (4) of 1331/2008; Art. 23(3), (5) of 2015/2283). `renewal`: the request is
    made in a renewal (Art. 16 of 1107/2009: the Authority) rather than in an approval
    application (Art. 7(3): the rapporteur Member State). Directive 2001/18/EC: the national
    competent authority (Art. 25(2)). -/
def assessor (f : Framework) (opinionRequested renewal : Bool) : Assessor :=
  match f with
  | .commonAuthorisation | .novelFoods => if opinionRequested then .authority else .commission
  | .plantProtection => if renewal then .authority else .memberState
  | .deliberateRelease => .competentAuthority
  | _ => .authority

/-- Art. 7(1)(b) (Art. 7(3) of 1107/2009): for a first approval of an active substance the
    rapporteur Member State decides, not the Authority. -/
theorem ppp_approval_memberState (o : Bool) : assessor .plantProtection o false = .memberState :=
  rfl

/-! ### Links with the sectoral modules -/

/-- Art. 6(3) (Art. 12(3) of 1331/2008): `CommonAuthorisation.confidential` agrees with
    `grantable` for the two extra items, for a request made upon submission. -/
theorem commonAuthorisation_agrees (r : CommonAuthorisation.ConfRequest)
    (hs : r.atSubmission = true) :
    (r.item = .startingSubstancesAndComposition →
      CommonAuthorisation.confidential r =
        grantable .commonAuthorisation
          ⟨.extra .startingSubstances, r.verifiableJustification, r.significantHarm,
            r.relevantToSafety⟩) ∧
    (r.item = .batchVariability →
      CommonAuthorisation.confidential r =
        grantable .commonAuthorisation
          ⟨.extra .batchVariability, r.verifiableJustification, r.significantHarm,
            r.relevantToSafety⟩) := by
  constructor <;> intro hi <;>
    simp [CommonAuthorisation.confidential, grantable, listed, extraItems, hasException, hs, hi,
      Bool.and_assoc]

/-- Art. 6(3) (Art. 12(3) of 1331/2008): for an Art. 39(2) item, `CommonAuthorisation` takes
    the outcome of Arts. 39 to 39e as an input (`art39Granted`); feeding it `grantable` gives
    the same answer. -/
theorem commonAuthorisation_art39 (r : CommonAuthorisation.ConfRequest) (i : Art39Item)
    (e : Bool) (hs : r.atSubmission = true) (hi : r.item = .art39_2Item)
    (hg : r.art39Granted = grantable .commonAuthorisation
      ⟨.art39 i, r.verifiableJustification, r.significantHarm, e⟩) :
    CommonAuthorisation.confidential r = grantable .commonAuthorisation
      ⟨.art39 i, r.verifiableJustification, r.significantHarm, e⟩ :=
  by
  simp only [CommonAuthorisation.confidential, hs, hi, hg, Bool.true_and]
  cases hj : r.verifiableJustification <;> simp [grantable]

/-- The `FoodContactMaterials` items as extra items of Art. 20(2) of 1935/2004. -/
def fcmItem : FoodContactMaterials.ConfidentialItem → ExtraItem
  | .detailedDescriptions => .fcmDetailedDescriptions
  | .trademark => .fcmTrademark
  | .specificRules => .fcmSpecificRules

/-- Art. 5(3) (Art. 20(2) of 1935/2004): `FoodContactMaterials.confidentialityGrantable` agrees
    with `grantable` given a verifiably justified request. -/
theorem foodContact_agrees (i : FoodContactMaterials.ConfidentialItem) (h s : Bool) :
    FoodContactMaterials.confidentialityGrantable i h s =
      grantable .foodContact ⟨.extra (fcmItem i), true, h, s⟩ := by
  cases i <;> cases h <;> cases s <;> rfl

/-! ## Art. 39a of 178/2002 (Art. 1(9)): the confidentiality request -/

/-- Art. 39a(1), (2): the form of a confidentiality request. -/
structure Request where
  /-- Art. 39a(1): verifiable justification of the significant harm. -/
  verifiableJustification : Bool
  /-- Art. 39a(2): a non-confidential version showing where information was deleted. -/
  nonConfidentialVersion : Bool
  /-- Art. 39a(2): a confidential version with the requested parts clearly marked. -/
  confidentialVersionMarked : Bool
  /-- Art. 39a(2): the grounds indicated for each piece of information. -/
  groundsIndicated : Bool
  /-- Art. 39f(2)(d): standard data formats have been adopted. -/
  formatsAdopted : Bool
  /-- Submitted in the standard data formats. -/
  inStandardFormat : Bool
  deriving DecidableEq, Repr

/-- Art. 39a(1), (2) and Art. 39f(2)(d): the request is complete, in the standard formats where
    they exist. -/
def Request.complete (r : Request) : Bool :=
  r.verifiableJustification && r.nonConfidentialVersion && r.confidentialVersionMarked &&
    r.groundsIndicated && (!r.formatsAdopted || r.inStandardFormat)

/-- Art. 39f(2)(d): before standard formats are adopted, any format is accepted. -/
theorem no_formats_any_format (r : Request) (h : r.formatsAdopted = false) :
    r.complete = (r.verifiableJustification && r.nonConfidentialVersion &&
      r.confidentialVersionMarked && r.groundsIndicated) := by
  simp [Request.complete, h]

/-! ## Arts. 39b to 39d of 178/2002 (Art. 1(9)): the decision and its time limits -/

/-- Art. 39b(1)(c): last day for the applicant's views or withdrawal, two weeks from
    notification of the Authority's intended disclosure. -/
def viewsDeadline (hol : List Date) (intentionNotified : Date) : Nat :=
  periodEnd hol intentionNotified (.weeks 2)

/-- Art. 39b(1)(d): last day for the reasoned decision, 10 weeks from receipt of the request
    for applications; `none` ("without delay") for supplementary data and information. -/
def decisionDeadline (hol : List Date) (requestReceived : Date) (supplementary : Bool) :
    Option Nat :=
  if supplementary then none else some (periodEnd hol requestReceived (.weeks 10))

/-- Art. 39b(2): last day for a confirmatory application, two weeks from notification of the
    decision. -/
def confirmatoryDeadline (hol : List Date) (decisionNotified : Date) : Nat :=
  periodEnd hol decisionNotified (.weeks 2)

/-- Art. 39b(2): last day for notifying the decision on the confirmatory application, three
    weeks from its submission. -/
def confirmatoryDecisionDeadline (hol : List Date) (confirmatorySubmitted : Date) : Nat :=
  periodEnd hol confirmatorySubmitted (.weeks 3)

/-- Art. 39b(1)(e), (2): the first day on which refused information may be published, after
    the two weeks following notification of a decision (see Assumptions). -/
def earliestPublication (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.weeks 2) + 1

/-- The course of a confidentiality case after the first decision. -/
structure Case where
  /-- Art. 39b(1)(d): date the decision was notified to the applicant. -/
  decisionNotified : Date
  /-- Art. 39b(2): date a confirmatory application was submitted, if any. -/
  confirmatory : Option Date := none
  /-- Art. 39b(2): date the decision on the confirmatory application was notified, if any. -/
  confirmatoryDecisionNotified : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 39b(1)(e), (2): the first day the refused information may be published, or `none`
    while a timely confirmatory application is pending (suspensive effect). A late
    confirmatory application has no effect. -/
def publicationDay (hol : List Date) (c : Case) : Option Nat :=
  match c.confirmatory with
  | none => some (earliestPublication hol c.decisionNotified)
  | some s =>
    if s.toDays ≤ confirmatoryDeadline hol c.decisionNotified then
      c.confirmatoryDecisionNotified.map (earliestPublication hol)
    else some (earliestPublication hol c.decisionNotified)

/-- Art. 39d(2), (3): whether information covered by a request may be published: only once a
    final decision has refused confidentiality (`finalDecision = some false`). Pending and
    withdrawn applications alike keep it unpublished. -/
def mayPublishRequested (finalDecision : Option Bool) (_withdrawn : Bool) : Bool :=
  finalDecision == some false

/-- Art. 39b(2): a timely confirmatory application not yet decided blocks any publication. -/
theorem confirmatory_suspends (hol : List Date) (c : Case) (s : Date)
    (hs : c.confirmatory = some s) (ht : s.toDays ≤ confirmatoryDeadline hol c.decisionNotified)
    (hp : c.confirmatoryDecisionNotified = none) : publicationDay hol c = none := by
  simp [publicationDay, hs, ht, hp]

/-- Art. 39b(1)(e), (2): publication always comes after the last day for a confirmatory
    application, so the applicant can never be overtaken by the disclosure. -/
theorem publication_after_confirmatory_window (hol : List Date) (d : Date) :
    confirmatoryDeadline hol d < earliestPublication hol d := by
  simp [confirmatoryDeadline, earliestPublication]

/-- Art. 39b(1)(e): publication comes at least 15 days after the notification of the decision
    (the two weeks, the day of notification not counting). -/
theorem publication_at_least_15_days (hol : List Date) (d : Date) :
    d.toDays + 15 ≤ earliestPublication hol d := by
  have := days_le_periodEnd hol d 14
  have h2 : (Period.weeks 2).lastDay d = (Period.days 14).lastDay d := rfl
  unfold earliestPublication
  have h3 : periodEnd hol d (.weeks 2) = periodEnd hol d (.days 14) := by
    simp [periodEnd, Period.twoDaysOrMore, h2]
  rw [h3]; omega

/-- Art. 39d(3): withdrawing the application before a final decision does not release the
    requested information. -/
theorem withdrawal_keeps_secret (w : Bool) : mayPublishRequested none w = false := rfl

/-- Art. 39d(3): withdrawal does not change the outcome either way. -/
theorem withdrawal_irrelevant (d : Option Bool) :
    mayPublishRequested d true = mayPublishRequested d false := rfl

/-! ## Art. 39e of 178/2002 (Art. 1(9)): personal data -/

/-- Art. 39e(1), (2): personal data in requests for scientific outputs. -/
inductive PersonalDatum where
  /-- (1)(a) name and address of the applicant. -/
  | applicantNameAddress
  /-- (1)(b) names of authors of published or publicly available studies. -/
  | publishedStudyAuthors
  /-- (1)(c) names of participants and observers in scientific meetings. -/
  | meetingParticipants
  /-- (2) names and addresses of persons involved in vertebrate testing or in obtaining
      toxicological information. -/
  | testingPersonnel
  deriving DecidableEq, Repr

/-- Art. 39e(1), (2): always public, except the testing personnel (unless the GDPR or
    Regulation 2018/1725 provides otherwise, `dataProtectionAllows`). -/
def personalDatumPublic (p : PersonalDatum) (dataProtectionAllows : Bool) : Bool :=
  match p with
  | .testingPersonnel => dataProtectionAllows
  | _ => true

/-! ## Arts. 2 to 9: sectoral time limits -/

/-- Art. 2(2), (3), (6), (7) (Arts. 6(7), 10(1), 18(7), 22(1) of 1829/2003): the public may
    comment to the Commission within 30 days of publication of the opinion. -/
def gmCommentDeadline (hol : List Date) (opinionPublished : Date) : Nat :=
  periodEnd hol opinionPublished (.days 30)

/-- Art. 2: the 30-day period is the one modelled in `GMFoodFeed.publicCommentDeadline`. -/
theorem gmComment_agrees (hol : List Date) (d : Date) :
    gmCommentDeadline hol d = GMFoodFeed.publicCommentDeadline hol d := rfl

end EuLaw.Food.RiskAssessmentTransparency
