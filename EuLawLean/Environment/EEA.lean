import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.FundamentalRightsAgency

/-!
# Regulation (EC) No 401/2009 on the European Environment Agency and the European Environment
  Information and Observation Network (codified version)

Source: consolidated version 02009R0401-20260101 (CELLAR,
<http://publications.europa.eu/resource/celex/02009R0401-20260101>), ELI
<http://data.europa.eu/eli/reg/2009/401/oj>, OJ L 126, 21.5.2009, p. 13. The Regulation codifies
Council Regulation (EEC) No 1210/90, which it repeals (Art. 20). CELLAR records two amending acts,
both included in the consolidation:
* Regulation (EU) 2021/1119 (European Climate Law, OJ L 243, 9.7.2021, marker M1): it inserted
  Art. 10a (European Scientific Advisory Board on Climate Change) and Art. 11(5).
* Regulation (EU) 2025/2457 of 26 November 2025 (OJ L, 2025/2457, 12.12.2025, marker M2): it
  inserted Art. 2(p) (assessment methodologies for chemicals) and Art. 15(4) (absent from the
  codified text, whose correlation table in Annex III ends Art. 15 at paragraph 3), and replaced
  Art. 15(1) (cooperation with the European Chemicals Agency, the European Food Safety Authority
  and the European Medicines Agency).
No later amending act is recorded. Pending proposals were not checked against their text; none is
modelled. No judgment of the Court of Justice is linked to the act by CELLAR; none is cited.

The Treaty articles are cited as the Regulation writes them (Arts. 195, 230, 272 and 300 EC).

Checked figures and rules:
* Art. 1: the objective, objective, reliable and comparable information (1(2)(a)) and technical
  and scientific support (1(2)(b)).
* Art. 2: sixteen tasks, points (a) to (p); point (p) added by Regulation 2025/2457. Advice to a
  Member State (2(d)) only on its request, consistent with the annual work programme and without
  endangering the other tasks; peer reviews only at the specific request of the Member State. The
  report on the state of the environment every five years (2(h)).
* Art. 3: three points of view (3(1)) and eight priority areas of work (3(2)(a) to (h)).
* Art. 4: the Network comprises the main component elements of the national networks, the
  national focal points and the topic centres (4(1)). A national focal point "may" be designated
  (4(3)): no designation deadline. Topic-centre candidates "may" be identified by 30 April 1994
  (4(4)), a date carried over from Regulation 1210/90 and spent before this Regulation entered
  into force. Topic centres are designated by the Management Board for a period not exceeding the
  duration of the multiannual work programme, renewable (4(5)).
* Art. 5: a Member State may require arrangements with national bodies to be made in agreement
  with its national focal point.
* Art. 6: Regulation 1049/2001 applies; decisions under its Art. 8 may be the subject of a
  complaint to the Ombudsman or of an action before the Court of Justice.
* Art. 8: the Management Board has one representative per Member State, two Commission
  representatives, two scientific personalities designated by the European Parliament and,
  possibly, one representative of each other participating country (8(1)); chairman elected for
  three years, one vote per member (8(2)); every decision of the Board needs a two-thirds majority
  of the members of the Board (8(3)); multiannual and annual work programmes on a draft of the
  Executive Director, after consulting the scientific committee and receiving the Commission's
  opinion (8(4), 8(5)); annual report forwarded by 15 June (8(6)).
* Art. 9: Executive Director appointed by the Management Board on a proposal from the Commission
  for five years, renewable; responsibilities (a) to (e); opinion of the scientific committee for
  the recruitment of scientific staff; accountable to the Board.
* Art. 10: scientific committee members designated by the Board for four years, renewable once;
  opinions published.
* Art. 10a: Advisory Board of 15 senior scientific experts, at most two of the same Member State
  nationality, designated by the Board for four years renewable once after an open, fair and
  transparent selection on criteria (a) to (d); chairperson elected for four years.
* Art. 11: the financial year is the calendar year, the budget is in balance, revenue is the
  Union subsidy, payments for services and other resources; the budget includes the Advisory
  Board's expenditure (11(5)).
* Art. 12: statement of estimates forwarded to the Commission by 31 March for the following
  financial year (12(1)); budget final once the general budget is finally adopted (12(5));
  opinion of a branch of the budgetary authority within six weeks of notification (12(6)).
* Art. 13: provisional accounts by 1 March, forwarded to the Court of Auditors by 31 March, final
  accounts by 1 July, reply to the Court of Auditors by 30 September; discharge by the European
  Parliament on a recommendation of the Council acting by a qualified majority, before 30 April
  of year N + 2 (13(10)).
* Art. 14: financial rules may not depart from Regulation 2343/2002 unless specifically required
  and with the Commission's prior consent.
* Art. 15: the partners of 15(1) and 15(2) (the Agency "shall" cooperate), third-country
  institutions under 15(3) ("may").
* Art. 17: staff implementing rules adopted in agreement with the Commission.
* Art. 18: contractual liability under the law of the contract, Court of Justice only under an
  arbitration clause; non-contractual liability under the general principles, Court of Justice.
* Art. 19: the Agency is open to non-member countries sharing the concern for its objectives,
  under agreements concluded following the procedure of Art. 300 EC.
* Art. 20: references to Regulation 1210/90 are read as references to this Regulation.
* Art. 21: entry into force on the twentieth day following publication on 21 May 2009, so
  10 June 2009 (computed with `Institutions.OfficialJournal.entryIntoForce`).

Differences from the figures given with the task:
* Art. 4 sets no deadline for designating national focal points: designation is optional
  ("may", 4(3)). The only date in Art. 4 is 30 April 1994 (4(4)), for identifying institutions
  that could become topic centres.
* The two-thirds majority of Art. 8(3) is not limited to the work programme and the Executive
  Director: it applies to every decision of the Management Board, and is two thirds of the
  members of the Board, not of those present or voting.
* The five-year term is the Executive Director's (Art. 9(1), renewable). The chairman of the Board
  serves three years (8(2)); members of the scientific committee (10(2)) and of the Advisory Board
  (10a(3)) four years, renewable once.
* The budget is in Arts. 11 to 14; Art. 15 is cooperation; Arts. 16 to 18 are privileges, staff
  and liability; participation of third countries is Art. 19 (with 8(1) for their seats).

Not modelled: Art. 2 tasks beyond their list and 2(d) and 2(h); Arts. 3(3), 4(2), 4(6) and 4(7)
duties, Art. 5 contracts, Art. 6 access procedure (Regulation 1049/2001), Art. 7 legal
personality, Art. 8(7) evaluation information, Art. 12(2) to (4) steps of the Commission and the
budgetary authority, Art. 13(9) information for discharge, Art. 16 privileges, Annex I (JRC and
Eurostat cooperation) and the correlation tables of Annexes II and III.

Assumptions:
* Every act of the Management Board under this Regulation is a "decision" under Art. 8(3): the
  election of the chairman and of the bureau (8(2)), designations (4(5), 10(2), 10a(3)) and the
  appointment of the Executive Director (9(1)). The majority within the bureau is not set.
* A member absent without an alternate (8(1)) counts as not in favour (`Vote.abstain`), since the
  base is "the members of the Board".
* Whether the representatives of other participating countries (8(1)) vote and count in the base
  depends on "the relevant provisions", that is the Art. 19 agreements, which are not in this
  Regulation. Both readings are modelled (`Reading`); they agree when no such representative sits.
* With no member (`n = 0`) no decision is adopted, although `3 * 0 ≥ 2 * 0`.
* Silence on renewal limits (chairman of the Board, Executive Director "renewable", chairperson
  of the Advisory Board) means no limit. A term runs to the same calendar day after its years.
* Art. 2(h) "every five years" counts from the year of the previous report.
* Art. 4(5): a designation complies when its length does not exceed that of the multiannual work
  programme; lying within the programme's period is a stronger condition (`Span.within`).
* Art. 8(6) concerns the report on year N and the 15 June of year N + 1; Art. 12(1) the statement
  for financial year N, due 31 March of year N - 1; Art. 13(2), (3), (6) and (8) dates fall in
  year N + 1 for financial year N.
* Art. 12(6): the six weeks follow Regulation 1182/71 (rollover to the next working day).
* Art. 13(10): Art. 238(2) TFEU (reinforced qualified majority where the Council does not act on
  a Commission proposal) may or may not apply to the Council's recommendation; it is a parameter.
* Art. 10a(2): each member is counted under one nationality, the one recorded for the selection.
  The cap concerns Member State nationalities only; the text sets none for other nationalities.
* The participating countries, their number and the population figures used in the tests are
  illustrations, not taken from this Regulation.
-/

namespace EuLaw.Environment.EEA

open EuLaw.Time

/-! ## Dates (Arts. 4(4) and 21) -/

/-- Title and Art. 21: adoption on 23 April 2009. -/
def adoption : Date := ⟨2009, 4, 23⟩

/-- Art. 21: publication in OJ L 126 of 21 May 2009. -/
def publication : Date := ⟨2009, 5, 21⟩

/-- Art. 21: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce publication (some .twentiethDay)

/-- Art. 21: the Regulation entered into force on 10 June 2009. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2009, 6, 10⟩ := by decide

/-- Art. 4(4): the date by which Member States may identify topic-centre candidates. -/
def topicCentreIdentificationDate : Date := ⟨1994, 4, 30⟩

/-- Art. 4(3): national focal points "may" be designated; the Regulation sets no deadline. -/
def focalPointDesignationDeadline : Option Date := none

/-- Art. 4(3): there is no deadline for designating a national focal point. -/
theorem focalPoint_no_deadline : focalPointDesignationDeadline = none := rfl

/-- Art. 4(4): whether an identification on date `d` falls within the window. -/
def identificationWindowOpen (d : Date) : Bool := decide (d ≤ topicCentreIdentificationDate)

/-- Art. 4(4) and Art. 21: the 1994 date is spent; it precedes the entry into force. -/
theorem identificationDate_before_entryIntoForce :
    topicCentreIdentificationDate < entryIntoForce := by decide

/-- Art. 4(4): from the entry into force of this Regulation the window is closed. -/
theorem identificationWindow_closed {d : Date} (h : entryIntoForce ≤ d) :
    identificationWindowOpen d = false := by
  have h1 : topicCentreIdentificationDate.toDays < entryIntoForce.toDays :=
    identificationDate_before_entryIntoForce
  have h2 : entryIntoForce.toDays ≤ d.toDays := h
  have h3 : ¬ d ≤ topicCentreIdentificationDate := by
    show ¬ d.toDays ≤ topicCentreIdentificationDate.toDays
    omega
  simp only [identificationWindowOpen]
  exact decide_eq_false h3

/-! ## Objective and tasks (Arts. 1 and 2) -/

/-- Art. 1(2): what the Agency and the Network provide to the Union and the Member States. -/
inductive Objective where
  /-- Art. 1(2)(a): objective, reliable and comparable information at European level. -/
  | information
  /-- Art. 1(2)(b): the necessary technical and scientific support. -/
  | support
  deriving DecidableEq, Repr

/-- Art. 2: the tasks of the Agency. -/
inductive Task where
  /-- Art. 2(a): establish and coordinate the Network; collect, process and analyse data. -/
  | network
  /-- Art. 2(b): objective information for environmental policies. -/
  | policyInformation
  /-- Art. 2(c): support for reporting requirements. -/
  | reportingSupport
  /-- Art. 2(d): advice to Member States on monitoring systems. -/
  | monitoringAdvice
  /-- Art. 2(e): data on the state of the environment, expert reports, reference centre. -/
  | stateData
  /-- Art. 2(f): comparability of data and harmonisation of measurement methods. -/
  | comparability
  /-- Art. 2(g): incorporation into international monitoring programmes. -/
  | international
  /-- Art. 2(h): the five-yearly report on the state of the environment. -/
  | stateReport
  /-- Art. 2(i): environmental forecasting techniques. -/
  | forecasting
  /-- Art. 2(j): methods of assessing the cost of environmental damage and policies. -/
  | damageCosts
  /-- Art. 2(k): exchange of information on the best technologies available. -/
  | bestTechnologies
  /-- Art. 2(l): cooperation with the bodies and programmes of Art. 15. -/
  | cooperation
  /-- Art. 2(m): dissemination of environmental information to the public. -/
  | dissemination
  /-- Art. 2(n): exchange on environmental assessment methodologies. -/
  | assessmentMethods
  /-- Art. 2(o): diffusion of the results of environmental research. -/
  | research
  /-- Art. 2(p), added by Regulation 2025/2457: assessment methodologies for chemicals. -/
  | chemicals
  deriving DecidableEq, Repr

/-- Art. 2: the point of the Article listing the task. -/
def Task.point : Task → Char
  | .network => 'a' | .policyInformation => 'b' | .reportingSupport => 'c'
  | .monitoringAdvice => 'd' | .stateData => 'e' | .comparability => 'f'
  | .international => 'g' | .stateReport => 'h' | .forecasting => 'i'
  | .damageCosts => 'j' | .bestTechnologies => 'k' | .cooperation => 'l'
  | .dissemination => 'm' | .assessmentMethods => 'n' | .research => 'o'
  | .chemicals => 'p'

/-- Art. 2: the tasks in the order of the Article. -/
def allTasks : List Task :=
  [.network, .policyInformation, .reportingSupport, .monitoringAdvice, .stateData,
   .comparability, .international, .stateReport, .forecasting, .damageCosts,
   .bestTechnologies, .cooperation, .dissemination, .assessmentMethods, .research, .chemicals]

/-- Art. 2: the list is complete. -/
theorem allTasks_complete (t : Task) : t ∈ allTasks := by
  cases t <;> simp [allTasks]

/-- Art. 2: sixteen tasks, points (a) to (p), each once. -/
theorem allTasks_length : allTasks.length = 16 ∧ allTasks.Nodup := by decide

/-- Art. 2: the tasks added by Regulation 2025/2457 (only point (p)). -/
def Task.addedBy2025_2457 : Task → Bool
  | .chemicals => true
  | _ => false

/-- Art. 2(d): a request for advice from a Member State. -/
structure AdviceRequest where
  /-- Art. 2(d): the Member State has requested the advice. -/
  requested : Bool
  /-- Art. 2(d): the advice is consistent with the Agency's annual work programme. -/
  consistentWithProgramme : Bool
  /-- Art. 2(d): the advice would endanger the fulfilment of the other tasks. -/
  endangersOtherTasks : Bool
  /-- Art. 2(d): the advice includes a peer review by experts. -/
  peerReview : Bool
  /-- Art. 2(d): the Member State specifically requested the peer review. -/
  peerReviewRequested : Bool
  deriving DecidableEq, Repr

/-- Art. 2(d): whether the Agency may give the advice. -/
def mayAdvise (r : AdviceRequest) : Bool :=
  r.requested && r.consistentWithProgramme && !r.endangersOtherTasks &&
    (!r.peerReview || r.peerReviewRequested)

/-- Art. 2(d): no advice without a request of the Member State. -/
theorem no_advice_without_request (r : AdviceRequest) (h : r.requested = false) :
    mayAdvise r = false := by
  simp [mayAdvise, h]

/-- Art. 2(d): no advice that endangers the other tasks. -/
theorem no_advice_endangering (r : AdviceRequest) (h : r.endangersOtherTasks = true) :
    mayAdvise r = false := by
  simp [mayAdvise, h]

/-- Art. 2(h): the year of the next report on the state of the environment. -/
def nextStateReportYear (lastYear : Nat) : Nat := lastYear + 5

/-! ## Areas of activity (Art. 3) -/

/-- Art. 3(1): the points of view from which the state of the environment is described. -/
inductive Viewpoint where
  /-- Art. 3(1)(a): quality of the environment. -/
  | quality
  /-- Art. 3(1)(b): pressures on the environment. -/
  | pressures
  /-- Art. 3(1)(c): sensitivity of the environment. -/
  | sensitivity
  deriving DecidableEq, Repr

/-- Art. 3(2): the priority areas of work. -/
inductive PriorityArea where
  /-- Art. 3(2)(a): air quality and atmospheric emissions. -/
  | air
  /-- Art. 3(2)(b): water quality, pollutants and water resources. -/
  | water
  /-- Art. 3(2)(c): soil, fauna and flora, biotopes. -/
  | soilAndNature
  /-- Art. 3(2)(d): land use and natural resources. -/
  | landUse
  /-- Art. 3(2)(e): waste management. -/
  | waste
  /-- Art. 3(2)(f): noise emissions. -/
  | noise
  /-- Art. 3(2)(g): chemical substances hazardous for the environment. -/
  | chemicals
  /-- Art. 3(2)(h): coastal and marine protection. -/
  | coastalMarine
  deriving DecidableEq, Repr

/-- Art. 3(2): the priority areas in the order of the Article. -/
def allPriorityAreas : List PriorityArea :=
  [.air, .water, .soilAndNature, .landUse, .waste, .noise, .chemicals, .coastalMarine]

/-- Art. 3(2): the list is complete. -/
theorem allPriorityAreas_complete (a : PriorityArea) : a ∈ allPriorityAreas := by
  cases a <;> simp [allPriorityAreas]

/-- Art. 3(2): eight priority areas, each once. -/
theorem allPriorityAreas_length : allPriorityAreas.length = 8 ∧ allPriorityAreas.Nodup := by
  decide

/-! ## The Network (Arts. 4 and 5) -/

/-- Art. 4(1): the components of the Network. -/
inductive Component where
  /-- Art. 4(1)(a): main component elements of the national information networks. -/
  | nationalNetworkElements
  /-- Art. 4(1)(b) and 4(3): national focal points. -/
  | nationalFocalPoint
  /-- Art. 4(1)(c), 4(4) and 4(5): topic centres. -/
  | topicCentre
  deriving DecidableEq, Repr

/-- Art. 4(1): the Network. -/
def networkComponents : List Component :=
  [.nationalNetworkElements, .nationalFocalPoint, .topicCentre]

/-- Art. 4(5): a period of time, by its first and last days. -/
structure Span where
  /-- First day. -/
  start : Date
  /-- Last day. -/
  finish : Date
  deriving DecidableEq, Repr

/-- Art. 4(5): length of a span in days. -/
def Span.length (s : Span) : Nat := s.finish.toDays - s.start.toDays

/-- Art. 4(5): whether `inner` lies within `outer`. -/
def Span.within (inner outer : Span) : Bool :=
  decide (outer.start ≤ inner.start) && decide (inner.finish ≤ outer.finish)

/-- Art. 4(5): a designation within the programme's period is never longer than the programme. -/
theorem Span.length_le_of_within {i o : Span} (h : i.within o = true) : i.length ≤ o.length := by
  simp only [Span.within, Bool.and_eq_true, decide_eq_true_eq] at h
  have h1 : o.start.toDays ≤ i.start.toDays := h.1
  have h2 : i.finish.toDays ≤ o.finish.toDays := h.2
  unfold Span.length
  omega

/-- Art. 4(5): a topic-centre designation, decided by the Management Board, for a period not
exceeding the duration of the multiannual work programme. Each designation may be renewed, so
earlier designations are irrelevant. -/
def topicCentreDesignationValid (programme designation : Span) (boardDecided : Bool) : Bool :=
  boardDecided && decide (designation.length ≤ programme.length)

/-- Art. 5, second paragraph: whether an arrangement with a national body needs the agreement of
the national focal point (only if the Member State so provides). -/
def needsFocalPointAgreement (memberStateSoProvides nationalBody : Bool) : Bool :=
  memberStateSoProvides && nationalBody

/-! ## Access to documents (Art. 6) -/

/-- Art. 6(2): remedies against decisions under Art. 8 of Regulation 1049/2001. -/
inductive Remedy where
  /-- Art. 6(2): complaint to the European Ombudsman (Art. 195 EC). -/
  | ombudsman
  /-- Art. 6(2): action before the Court of Justice (Art. 230 EC). -/
  | courtAction
  deriving DecidableEq, Repr

/-- Art. 6(2): both remedies are available. -/
def remedies : List Remedy := [.ombudsman, .courtAction]

/-! ## Management Board: composition and voting (Art. 8) -/

/-- Art. 8(1): representatives of the Commission. -/
def commissionRepresentatives : Nat := 2

/-- Art. 8(1), second subparagraph: scientific personalities designated by the Parliament. -/
def parliamentScientists : Nat := 2

/-- Art. 8(1): the composition of the Management Board. -/
structure BoardComposition where
  /-- Art. 8(1): one representative of each Member State. -/
  memberStates : Nat
  /-- Art. 8(1) and Art. 19: one representative of each other participating country. -/
  otherCountries : Nat
  deriving DecidableEq, Repr

/-- Art. 8(1): the number of members of the Board. -/
def BoardComposition.members (c : BoardComposition) : Nat :=
  c.memberStates + commissionRepresentatives + parliamentScientists + c.otherCountries

/-- Art. 8(1) and (2): the two readings on the representatives of other countries. -/
inductive Reading where
  /-- They are members with a vote and count in the base of Art. 8(3). -/
  | otherCountriesVote
  /-- They sit without a vote and do not count in the base. -/
  | otherCountriesDoNotVote
  deriving DecidableEq, Repr

/-- Art. 8(3): the base of the two-thirds majority under a reading. -/
def BoardComposition.base (c : BoardComposition) : Reading → Nat
  | .otherCountriesVote => c.members
  | .otherCountriesDoNotVote => c.memberStates + commissionRepresentatives + parliamentScientists

/-- Art. 8(1): a Board of 27 Member States without other countries. -/
def eu27 : BoardComposition := ⟨27, 0⟩

/-- Art. 8(1): 27 + 2 + 2 = 31 members. -/
theorem eu27_members : eu27.members = 31 := rfl

/-- Art. 8(3): two-thirds majority of `n` members with `yes` in favour, using the two-thirds test
of `Institutions.FundamentalRightsAgency.passes`; a Board without members adopts nothing. -/
def twoThirds (n yes : Nat) : Bool :=
  decide (1 ≤ n) && Institutions.FundamentalRightsAgency.passes .twoThirds n yes false

/-- Art. 8(3): the two-thirds test in arithmetic form. -/
theorem twoThirds_iff (n yes : Nat) : twoThirds n yes = true ↔ 1 ≤ n ∧ 3 * yes ≥ 2 * n := by
  simp only [twoThirds, Bool.and_eq_true, decide_eq_true_eq,
    Institutions.FundamentalRightsAgency.passes_twoThirds_iff]

/-- Art. 8(3): without the guard `1 ≤ n`, the shared test would pass with no member at all. -/
theorem shared_test_vacuous :
    Institutions.FundamentalRightsAgency.passes .twoThirds 0 0 false = true := rfl

/-- Art. 8(3): the smallest number of votes in favour, two thirds of `n` rounded up. -/
def minYes (n : Nat) : Nat := (2 * n + 2) / 3

/-- Art. 8(3): adoption iff at least `minYes n` members are in favour. -/
theorem twoThirds_iff_minYes {n yes : Nat} (hn : 1 ≤ n) :
    twoThirds n yes = true ↔ minYes n ≤ yes := by
  rw [twoThirds_iff]
  unfold minYes
  constructor
  · intro h; omega
  · intro h; omega

/-- Art. 8(3): the smallest number of members not in favour (against, abstaining or absent)
that prevents adoption. -/
def blockingMinority (n : Nat) : Nat := n + 1 - minYes n

/-- Art. 8(3): a blocking minority defeats the decision. -/
theorem blocked {n yes others : Nat} (hn : 1 ≤ n) (hsum : yes + others = n)
    (hb : blockingMinority n ≤ others) : twoThirds n yes = false := by
  cases h : twoThirds n yes with
  | false => rfl
  | true =>
    rw [twoThirds_iff_minYes hn] at h
    unfold blockingMinority at hb
    omega

/-- Art. 8(3): more members in favour never defeats a decision. -/
theorem twoThirds_mono {n yes yes' : Nat} (h : yes ≤ yes') (hp : twoThirds n yes = true) :
    twoThirds n yes' = true := by
  rw [twoThirds_iff] at hp ⊢
  omega

/-- Art. 8(3): two contrary motions supported by disjoint groups cannot both be adopted
(from `Institutions.FundamentalRightsAgency.no_contrary_twoThirds`). -/
theorem no_contrary {n a b : Nat} (hab : a + b ≤ n) (ha : twoThirds n a = true)
    (hb : twoThirds n b = true) : False := by
  rw [twoThirds_iff] at ha hb
  exact Institutions.FundamentalRightsAgency.no_contrary_twoThirds ha.1 hab ⟨ha.2, hb.2⟩

/-- Art. 8(3): with 31 members, 21 votes in favour are needed. -/
theorem eu27_minYes : minYes eu27.members = 21 := rfl

/-- Art. 8(1): the seat of a member of the Board. -/
inductive Seat where
  /-- Art. 8(1): representative of a Member State. -/
  | memberState
  /-- Art. 8(1): representative of the Commission. -/
  | commission
  /-- Art. 8(1), second subparagraph: scientific personality designated by the Parliament. -/
  | parliament
  /-- Art. 8(1) and Art. 19: representative of another participating country. -/
  | otherCountry
  deriving DecidableEq, Repr

/-- Art. 8(2) and (3): whether the seat votes and counts in the base under a reading. -/
def Seat.counts (r : Reading) : Seat → Bool
  | .otherCountry => decide (r = .otherCountriesVote)
  | _ => true

/-- Art. 8(3): a ballot of the Board, one entry per member; an absent member without alternate
is recorded as abstaining. -/
abbrev BoardBallot := List (Seat × Institutions.Vote)

/-- Art. 8(3): members counted in the base. -/
def votingMembers (r : Reading) : BoardBallot → Nat
  | [] => 0
  | (s, _) :: b => (if s.counts r then 1 else 0) + votingMembers r b

/-- Art. 8(3): counted members in favour. -/
def yesVotes (r : Reading) : BoardBallot → Nat
  | [] => 0
  | (s, v) :: b => (if s.counts r && decide (v = .inFavour) then 1 else 0) + yesVotes r b

/-- Art. 8(1): number of seats of a kind in a ballot. -/
def seatCount (s : Seat) : BoardBallot → Nat
  | [] => 0
  | (s', _) :: b => (if s' = s then 1 else 0) + seatCount s b

/-- Art. 8(1): the ballot lists exactly the members of the composition. -/
def ballotFits (c : BoardComposition) (b : BoardBallot) : Bool :=
  seatCount .memberState b == c.memberStates && seatCount .commission b == commissionRepresentatives
    && seatCount .parliament b == parliamentScientists && seatCount .otherCountry b == c.otherCountries

/-- Art. 8(3): whether the Board adopts the decision. -/
def boardAdopts (r : Reading) (b : BoardBallot) : Bool :=
  twoThirds (votingMembers r b) (yesVotes r b)

/-- Helper for Art. 8(3): without representatives of other countries the counts do not depend on
the reading. -/
theorem readings_agree_counts (b : BoardBallot) (h : ∀ x ∈ b, x.1 ≠ .otherCountry) :
    votingMembers .otherCountriesVote b = votingMembers .otherCountriesDoNotVote b ∧
    yesVotes .otherCountriesVote b = yesVotes .otherCountriesDoNotVote b := by
  induction b with
  | nil => exact ⟨rfl, rfl⟩
  | cons x b ih =>
    obtain ⟨s, v⟩ := x
    have hs : s ≠ .otherCountry := h (s, v) (by simp)
    have ih' := ih (fun y hy => h y (by simp [hy]))
    cases s <;> simp [votingMembers, yesVotes, Seat.counts, ih'.1, ih'.2] at hs ⊢

/-- Art. 8(3): the readings agree when no representative of another country sits. -/
theorem readings_agree (b : BoardBallot) (h : ∀ x ∈ b, x.1 ≠ .otherCountry) :
    boardAdopts .otherCountriesVote b = boardAdopts .otherCountriesDoNotVote b := by
  unfold boardAdopts
  rw [(readings_agree_counts b h).1, (readings_agree_counts b h).2]

/-- Art. 8(3): the readings can differ when another country's representative votes against. -/
theorem readings_differ :
    ∃ b : BoardBallot, boardAdopts .otherCountriesVote b ≠ boardAdopts .otherCountriesDoNotVote b :=
  ⟨[(.memberState, .inFavour), (.otherCountry, .against)], by decide⟩

/-- Arts. 4, 8, 9, 10, 10a, 12, 13, 14 and 17: the decisions of the Management Board. -/
inductive Decision where
  /-- Art. 8(2): rules of procedure. -/
  | rulesOfProcedure
  /-- Art. 8(2): election of the chairman. -/
  | chair
  /-- Art. 8(2): election of the bureau and the rules on delegation. -/
  | bureau
  /-- Art. 8(4): multiannual work programme. -/
  | multiannualProgramme
  /-- Art. 8(5): annual work programme. -/
  | annualProgramme
  /-- Art. 8(5): adjustment of the annual work programme in the course of the year. -/
  | programmeAdjustment
  /-- Art. 8(6): annual report. -/
  | annualReport
  /-- Art. 4(5): designation of topic centres. -/
  | topicCentres
  /-- Art. 4(7): changes to the component elements of the Network. -/
  | networkChanges
  /-- Art. 9(1): appointment of the Executive Director. -/
  | executiveDirector
  /-- Art. 10(2): designation of members of the scientific committee. -/
  | scientificCommittee
  /-- Art. 10a(3): designation of members of the Advisory Board. -/
  | advisoryBoard
  /-- Art. 12(1): statement of estimates. -/
  | statementOfEstimates
  /-- Art. 12(5): adoption of the budget. -/
  | budget
  /-- Art. 13(5): opinion on the final accounts. -/
  | finalAccountsOpinion
  /-- Art. 14: financial rules. -/
  | financialRules
  /-- Art. 17: implementing rules for staff. -/
  | staffRules
  deriving DecidableEq, Repr

/-- Art. 8(3): the majority required, two thirds of the members for every decision. -/
def requiredMajority (_ : Decision) : Institutions.FundamentalRightsAgency.Majority := .twoThirds

/-- Art. 8(3): no decision of the Board needs less than two thirds. -/
theorem requiredMajority_twoThirds (d : Decision) : requiredMajority d = .twoThirds := rfl

/-- Arts. 8(4), 8(5), 9(1), 10a(3), 12(1), 14 and 17: the procedural steps before the vote. -/
structure Steps where
  /-- Arts. 8(4), 8(5) and 12(1): draft submitted by the Executive Director. -/
  directorDraft : Bool
  /-- Arts. 8(4) and 8(5): scientific committee consulted. -/
  scientificCommitteeConsulted : Bool
  /-- Arts. 8(4) and 8(5): Commission's opinion received. -/
  commissionOpinion : Bool
  /-- Art. 9(1): proposal from the Commission. -/
  commissionProposal : Bool
  /-- Art. 14: Commission consulted. -/
  commissionConsulted : Bool
  /-- Art. 17: agreement of the Commission. -/
  commissionAgreement : Bool
  /-- Art. 10a(3): open, fair and transparent selection procedure. -/
  openSelection : Bool
  deriving DecidableEq, Repr

/-- Arts. 8(4), 8(5), 9(1), 10a(3), 12(1), 14 and 17: whether the steps for the decision are met. -/
def stepsMet : Decision → Steps → Bool
  | .multiannualProgramme, s | .annualProgramme, s | .programmeAdjustment, s =>
    s.directorDraft && s.scientificCommitteeConsulted && s.commissionOpinion
  | .executiveDirector, s => s.commissionProposal
  | .statementOfEstimates, s => s.directorDraft
  | .financialRules, s => s.commissionConsulted
  | .staffRules, s => s.commissionAgreement
  | .advisoryBoard, s => s.openSelection
  | _, _ => true

/-- Art. 8(3) with the steps: whether the decision is validly taken. -/
def decisionValid (r : Reading) (d : Decision) (s : Steps) (b : BoardBallot) : Bool :=
  stepsMet d s && boardAdopts r b

/-- Art. 9(1): no appointment of the Executive Director without a Commission proposal, whatever
the vote. -/
theorem director_needs_proposal (r : Reading) (s : Steps) (b : BoardBallot)
    (h : s.commissionProposal = false) : decisionValid r .executiveDirector s b = false := by
  simp [decisionValid, stepsMet, h]

/-- Art. 8(4): no multiannual work programme without consulting the scientific committee. -/
theorem programme_needs_committee (r : Reading) (s : Steps) (b : BoardBallot)
    (h : s.scientificCommitteeConsulted = false) :
    decisionValid r .multiannualProgramme s b = false := by
  simp [decisionValid, stepsMet, h]

/-- Art. 10(1): decisions on which the scientific committee must give its opinion. -/
def committeeOpinionRequired : Decision → Bool
  | .multiannualProgramme | .annualProgramme | .programmeAdjustment => true
  | _ => false

/-- Art. 10(1): where the opinion is required, a valid decision has it. -/
theorem valid_has_opinion (r : Reading) (d : Decision) (s : Steps) (b : BoardBallot)
    (hd : committeeOpinionRequired d = true) (hv : decisionValid r d s b = true) :
    s.scientificCommitteeConsulted = true := by
  cases d <;> simp_all [committeeOpinionRequired, decisionValid, stepsMet]

/-! ## Terms of office (Arts. 8(2), 9(1), 10(2), 10a(3) and 10a(4)) -/

/-- Arts. 8 to 10a: the offices with a term. -/
inductive Office where
  /-- Art. 8(2): chairman of the Management Board. -/
  | boardChair
  /-- Art. 9(1): Executive Director. -/
  | executiveDirector
  /-- Art. 10(2): member of the scientific committee. -/
  | scientificCommitteeMember
  /-- Art. 10a(3): member of the Advisory Board. -/
  | advisoryBoardMember
  /-- Art. 10a(4): chairperson of the Advisory Board. -/
  | advisoryBoardChair
  deriving DecidableEq, Repr

/-- Arts. 8(2), 9(1), 10(2), 10a(3) and 10a(4): length of a term in years. -/
def Office.termYears : Office → Nat
  | .boardChair => 3
  | .executiveDirector => 5
  | .scientificCommitteeMember => 4
  | .advisoryBoardMember => 4
  | .advisoryBoardChair => 4

/-- Arts. 10(2) and 10a(3): at most two terms ("renewable once"); `none` where the text sets no
limit. -/
def Office.maxTerms : Office → Option Nat
  | .scientificCommitteeMember => some 2
  | .advisoryBoardMember => some 2
  | _ => none

/-- Arts. 9(1), 10(2) and 10a(3): whether a person who has served `served` terms may start
another. -/
def Office.mayStartTerm (o : Office) (served : Nat) : Bool :=
  match o.maxTerms with
  | none => true
  | some k => decide (served < k)

/-- Arts. 10(2) and 10a(3): maximum years in office, where limited. -/
def Office.maxYears (o : Office) : Option Nat := o.maxTerms.map (· * o.termYears)

/-- Arts. 8(2) to 10a: end of a term starting on `start`. -/
def Office.termEnd (o : Office) (start : Date) : Date := start.addMonths (12 * o.termYears)

/-- Art. 10(2): at most eight years on the scientific committee. -/
theorem scientificCommittee_maxYears : Office.scientificCommitteeMember.maxYears = some 8 := rfl

/-- Art. 10(2): no third term on the scientific committee. -/
theorem scientificCommittee_no_third {n : Nat} (h : 2 ≤ n) :
    Office.scientificCommitteeMember.mayStartTerm n = false := by
  simp [Office.mayStartTerm, Office.maxTerms]
  omega

/-- Art. 9(1): the Executive Director's term is renewable without limit. -/
theorem director_renewable (n : Nat) : Office.executiveDirector.mayStartTerm n = true := rfl

/-! ## Executive Director and scientific committee (Arts. 9 and 10) -/

/-- Art. 9(1): the responsibilities of the Executive Director. -/
inductive Responsibility where
  /-- Art. 9(1)(a): preparation and execution of the Board's decisions and programmes. -/
  | execution
  /-- Art. 9(1)(b): day-to-day administration. -/
  | administration
  /-- Art. 9(1)(c): the tasks of Arts. 12 and 13. -/
  | budgetTasks
  /-- Art. 9(1)(d): the reports of Art. 2(h). -/
  | reports
  /-- Art. 9(1)(e): staff matters and the tasks of Art. 8(4) and (5). -/
  | staffAndProgrammes
  deriving DecidableEq, Repr

/-- Art. 9(1): who answers for a task. The Executive Director prepares and publishes the
Art. 2(h) report. -/
def stateReportResponsibility : Responsibility := .reports

/-- Art. 9(1), last subparagraph: recruitment of staff is lawful only with the scientific
committee's opinion where the staff is scientific. -/
def recruitmentLawful (scientificStaff committeeOpinion : Bool) : Bool :=
  !scientificStaff || committeeOpinion

/-! ## European Scientific Advisory Board on Climate Change (Art. 10a) -/

/-- Art. 10a(2): number of members. -/
def advisoryBoardSize : Nat := 15

/-- Art. 10a(2): maximum number of members of the same Member State nationality. -/
def maxPerNationality : Nat := 2

/-- Art. 10a(2) and (3): a candidate for the Advisory Board. -/
structure Expert where
  /-- Art. 10a(2): the nationality recorded for the selection. -/
  nationality : String
  /-- Art. 10a(2): whether that nationality is of a Member State (only those are capped). -/
  memberStateNational : Bool
  /-- Art. 10a(3)(a): scientific excellence. -/
  excellence : Bool
  /-- Art. 10a(3)(b): experience in scientific assessments and advice. -/
  assessmentExperience : Bool
  /-- Art. 10a(3)(c): broad expertise in climate, environment or relevant sciences. -/
  broadExpertise : Bool
  /-- Art. 10a(3)(d): inter-disciplinary international professional experience. -/
  interdisciplinary : Bool
  /-- Art. 10a(2) and (4): independence beyond doubt. -/
  independent : Bool
  deriving DecidableEq, Repr

/-- Art. 10a(2) and (3): the candidate meets every criterion. -/
def Expert.meetsCriteria (e : Expert) : Bool :=
  e.excellence && e.assessmentExperience && e.broadExpertise && e.interdisciplinary && e.independent

/-- Art. 10a(2): members of a given nationality. -/
def nationalityCount (ms : List Expert) (n : String) : Nat :=
  (ms.filter (fun e => e.nationality == n)).length

/-- Art. 10a(2): the cap of two applies to "the nationality of the same Member State" only. -/
def Expert.withinCap (ms : List Expert) (e : Expert) : Bool :=
  !e.memberStateNational || decide (nationalityCount ms e.nationality ≤ maxPerNationality)

/-- Art. 10a(2) and (3): a validly composed Advisory Board. -/
def advisoryBoardValid (ms : List Expert) (openSelection : Bool) : Bool :=
  openSelection && decide (ms.length = advisoryBoardSize) &&
    ms.all (fun e => e.meetsCriteria && e.withinCap ms)

/-- Art. 10a(2): a valid Advisory Board has exactly 15 members. -/
theorem advisoryBoard_size {ms : List Expert} {s : Bool} (h : advisoryBoardValid ms s = true) :
    ms.length = 15 := by
  simp only [advisoryBoardValid, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-- Art. 10a(3): no valid Advisory Board without an open, fair and transparent selection. -/
theorem advisoryBoard_needs_selection (ms : List Expert) :
    advisoryBoardValid ms false = false := by
  simp [advisoryBoardValid]

/-! ## Budget (Arts. 11 and 12) -/

/-- Art. 11(1): the financial year is the calendar year. -/
def financialYear (y : Nat) : Span := ⟨⟨y, 1, 1⟩, ⟨y, 12, 31⟩⟩

/-- Art. 11: the Agency's budget, amounts in cents. -/
structure Budget where
  /-- Art. 11(3): the Union subsidy. -/
  subsidy : Nat
  /-- Art. 11(3): payments for services rendered. -/
  services : Nat
  /-- Art. 11(3): other resources ("without prejudice to other resources"). -/
  otherRevenue : Nat
  /-- Art. 11(4) and (5): total expenditure. -/
  expenditure : Nat
  /-- Art. 11(5): expenditure relating to the Advisory Board, part of the total. -/
  advisoryBoardExpenditure : Nat
  deriving DecidableEq, Repr

/-- Art. 11(3): total revenue. -/
def Budget.revenue (b : Budget) : Nat := b.subsidy + b.services + b.otherRevenue

/-- Art. 11(2) and (5): revenue and expenditure in balance, the Advisory Board included. -/
def Budget.wellFormed (b : Budget) : Bool :=
  b.revenue == b.expenditure && decide (b.advisoryBoardExpenditure ≤ b.expenditure)

/-- Art. 12(1): the statement of estimates for financial year `fy` is due by 31 March of the
preceding year. -/
def estimatesDeadline (fy : Nat) : Date := ⟨fy - 1, 3, 31⟩

/-- Art. 12(5): the budget becomes final once adopted by the Board and the general budget is
finally adopted. -/
def budgetFinal (adoptedByBoard generalBudgetAdopted : Bool) : Bool :=
  adoptedByBoard && generalBudgetAdopted

/-- Art. 12(6): the last day for a branch of the budgetary authority to forward its opinion, six
weeks after notification of the project (Regulation 1182/71). -/
def opinionDeadline (hol : List Date) (notification : Date) : Date :=
  Reg1182_71.periodEndDate hol notification (.weeks 6)

/-- Art. 12(6): whether the opinion forwarded on `delivered` is in time. -/
def opinionInTime (hol : List Date) (notification delivered : Date) : Bool :=
  decide (delivered.toDays ≤ Reg1182_71.periodEnd hol notification (.weeks 6))

/-- Art. 12(6): the branch always has at least 42 days. -/
theorem opinion_at_least_42_days (hol : List Date) (notification : Date) :
    notification.toDays + 42 ≤ Reg1182_71.periodEnd hol notification (.weeks 6) := by
  have h := Reg1182_71.lastDay_le_periodEnd hol notification (.weeks 6)
  simp only [Reg1182_71.Period.lastDay] at h
  omega

/-! ## Accounts and discharge (Art. 13) -/

/-- Art. 13(2): provisional accounts to the Commission's accounting officer by 1 March. -/
def provisionalAccountsDeadline (n : Nat) : Date := ⟨n + 1, 3, 1⟩

/-- Art. 13(3): provisional accounts to the Court of Auditors by 31 March. -/
def courtOfAuditorsDeadline (n : Nat) : Date := ⟨n + 1, 3, 31⟩

/-- Art. 8(6): annual report on year `n` forwarded by 15 June. -/
def annualReportDeadline (n : Nat) : Date := ⟨n + 1, 6, 15⟩

/-- Art. 13(6): final accounts forwarded by 1 July. -/
def finalAccountsDeadline (n : Nat) : Date := ⟨n + 1, 7, 1⟩

/-- Art. 13(8): reply to the Court of Auditors' observations by 30 September. -/
def replyDeadline (n : Nat) : Date := ⟨n + 1, 9, 30⟩

/-- Art. 13(10): discharge must be given before 30 April of year N + 2. -/
def dischargeLimit (n : Nat) : Date := ⟨n + 2, 4, 30⟩

/-- Art. 13(10): whether a discharge decision on `d` is in time ("before", so strictly). -/
def dischargeInTime (n : Nat) (d : Date) : Bool := decide (d < dischargeLimit n)

/-- Art. 13(10): the Council's recommendation by a qualified majority (Art. 16(4) TEU, or
Art. 238(2) TFEU if `reinforced`), computed with `Institutions.Adopted`. -/
def councilRecommends (reinforced : Bool) (b : Institutions.Ballot) : Bool :=
  decide (Institutions.Adopted (if reinforced then .reinforcedQmv else .qmv) true b)

/-- Art. 13(10): a discharge for year `n` given on `d` after the Council's recommendation. -/
def dischargeValid (n : Nat) (reinforced : Bool) (council : Institutions.Ballot) (d : Date) :
    Bool :=
  councilRecommends reinforced council && dischargeInTime n d

/-- Helper for Art. 13: chronological order on valid dates follows from the order of keys. -/
theorem lt_of_key {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a.key < b.key) : a < b :=
  Date.toDays_lt_of_key_lt ha hb h

/-- Arts. 8(6) and 13: the annual cycle for financial year `n` is in chronological order. -/
theorem annual_cycle_ordered (n : Nat) :
    provisionalAccountsDeadline n < courtOfAuditorsDeadline n ∧
    courtOfAuditorsDeadline n < annualReportDeadline n ∧
    annualReportDeadline n < finalAccountsDeadline n ∧
    finalAccountsDeadline n < replyDeadline n ∧
    replyDeadline n < dischargeLimit n := by
  have v1 : (provisionalAccountsDeadline n).Valid := by
    simp [Date.Valid, daysInMonth, provisionalAccountsDeadline]
  have v2 : (courtOfAuditorsDeadline n).Valid := by
    simp [Date.Valid, daysInMonth, courtOfAuditorsDeadline]
  have v3 : (annualReportDeadline n).Valid := by
    simp [Date.Valid, daysInMonth, annualReportDeadline]
  have v4 : (finalAccountsDeadline n).Valid := by
    simp [Date.Valid, daysInMonth, finalAccountsDeadline]
  have v5 : (replyDeadline n).Valid := by
    simp [Date.Valid, daysInMonth, replyDeadline]
  have v6 : (dischargeLimit n).Valid := by
    simp [Date.Valid, daysInMonth, dischargeLimit]
  refine ⟨lt_of_key v1 v2 ?_, lt_of_key v2 v3 ?_, lt_of_key v3 v4 ?_, lt_of_key v4 v5 ?_,
    lt_of_key v5 v6 ?_⟩ <;>
  simp only [Date.key, provisionalAccountsDeadline, courtOfAuditorsDeadline, annualReportDeadline,
    finalAccountsDeadline, replyDeadline, dischargeLimit] <;>
  omega

/-- Art. 14: the financial rules may depart from Regulation 2343/2002 only where specifically
required for the Agency's operation and with the Commission's prior consent. -/
def financialRulesLawful (departs specificallyRequired commissionConsent : Bool) : Bool :=
  !departs || (specificallyRequired && commissionConsent)

/-! ## Cooperation (Art. 15) -/

/-- Art. 15: cooperation partners. -/
inductive Partner where
  /-- Art. 15(1): the Commission. -/
  | commission
  /-- Art. 15(1) and Annex I, Part A: the Joint Research Centre. -/
  | jrc
  /-- Art. 15(1) and Annex I, Part B: Eurostat. -/
  | eurostat
  /-- Art. 15(1), as replaced by Regulation 2025/2457: the European Chemicals Agency. -/
  | echa
  /-- Art. 15(1), as replaced by Regulation 2025/2457: the European Food Safety Authority. -/
  | efsa
  /-- Art. 15(1), as replaced by Regulation 2025/2457: the European Medicines Agency. -/
  | ema
  /-- Art. 15(1): the Union's environmental research and development programmes. -/
  | researchProgrammes
  /-- Art. 15(2): the European Space Agency. -/
  | esa
  /-- Art. 15(2): the OECD. -/
  | oecd
  /-- Art. 15(2): the Council of Europe. -/
  | councilOfEurope
  /-- Art. 15(2): the International Energy Agency. -/
  | iea
  /-- Art. 15(2): the United Nations and its specialised agencies (UNEP, WMO, IAEA). -/
  | unitedNations
  /-- Art. 15(3): institutions in non-member countries. -/
  | thirdCountryInstitution
  deriving DecidableEq, Repr

/-- Art. 15(1) to (3): whether the Agency "shall" cooperate (paragraphs 1 and 2) or "may"
(paragraph 3). -/
def Partner.mandatory : Partner → Bool
  | .thirdCountryInstitution => false
  | _ => true

/-- Art. 15(1), fourth subparagraph: partners with which cooperation concerns data, information
and methodologies on chemicals. -/
def Partner.chemicalsCooperation : Partner → Bool
  | .echa | .efsa | .ema => true
  | _ => false

/-! ## Liability and staff (Arts. 17 and 18) -/

/-- Art. 18: kinds of liability. -/
inductive Liability where
  /-- Art. 18(1): contractual liability of the Agency. -/
  | contractual
  /-- Art. 18(2): non-contractual liability of the Agency. -/
  | nonContractual
  /-- Art. 18(3): personal liability of servants towards the Agency. -/
  | servantPersonal
  deriving DecidableEq, Repr

/-- Art. 18: whether Art. 18 itself gives the Court of Justice jurisdiction. -/
def courtJurisdiction (l : Liability) (arbitrationClause : Bool) : Bool :=
  match l with
  | .contractual => arbitrationClause
  | .nonContractual => true
  | .servantPersonal => false

/-! ## Participation of non-member countries (Arts. 8(1) and 19) -/

/-- Art. 19: a country, for participation in the Agency. -/
structure Country where
  /-- A Member State of the Union. -/
  memberState : Bool
  /-- Art. 19: shares the concern for the objectives of the Agency. -/
  sharesConcern : Bool
  /-- Art. 19: an agreement concluded with the Union following the Art. 300 EC procedure. -/
  agreement : Bool
  deriving DecidableEq, Repr

/-- Art. 19: whether a non-member country participates in the Agency. -/
def Country.participatesAsOther (c : Country) : Bool :=
  !c.memberState && c.sharesConcern && c.agreement

/-- Art. 8(1): at most one representative on the Board for each participating country. -/
def Country.boardSeats (c : Country) : Nat :=
  if c.memberState || c.participatesAsOther then 1 else 0

/-- Art. 19: no participation without an agreement. -/
theorem no_participation_without_agreement (c : Country) (h : c.agreement = false) :
    c.participatesAsOther = false := by
  simp [Country.participatesAsOther, h]

/-- Arts. 8(1) and 19: the composition of the Board from a list of countries. -/
def compositionOf (cs : List Country) : BoardComposition :=
  ⟨(cs.filter (·.memberState)).length, (cs.filter (·.participatesAsOther)).length⟩

/-! ## Repeal (Art. 20) -/

/-- Art. 20: the acts concerned by the repeal. -/
inductive Act where
  /-- Regulation (EEC) No 1210/90, repealed. -/
  | reg1210_90
  /-- This Regulation. -/
  | reg401_2009
  /-- Any other act. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 20, second paragraph: references to the repealed Regulation are read as references to
this Regulation. -/
def readReference : Act → Act
  | .reg1210_90 => .reg401_2009
  | a => a

/-- Art. 20: after the rule no reference points to the repealed Regulation. -/
theorem readReference_ne (a : Act) : readReference a ≠ .reg1210_90 := by
  cases a <;> simp [readReference]

end EuLaw.Environment.EEA
