import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.Voting
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Digital.OpenInternet

/-!
# Regulation (EU) 2018/1971 establishing BEREC and the BEREC Office

Regulation (EU) 2018/1971 of the European Parliament and of the Council of 11 December 2018
establishing the Body of European Regulators for Electronic Communications (BEREC) and the Agency
for Support for BEREC (BEREC Office), amending Regulation (EU) 2015/2120 and repealing Regulation
(EC) No 1211/2009. Source: OJ L 321, 17.12.2018, p. 1, ELI
<http://data.europa.eu/eli/reg/2018/1971/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32018R1971>, text retrieved from
CELLAR on 11 December 2026.

## Legal status at 11 December 2026

* In force, never amended: CELLAR records no amending act and no corrigendum, so the version used
  is the original text `32018R1971`; Arts. 1 to 52 are all in force. Pending proposals were not
  checked against their text; none is modelled.
* Art. 52: entry into force on the third day following publication (17 December 2018), i.e.
  20 December 2018, the date also named in Art. 49(2) and (5).
* References to Regulation (EU) No 531/2012 (roaming) are kept as written in the text.

## Corrections to the brief

* Voting is in Art. 12, not Art. 8 (Art. 8 is the independence of the Board of Regulators). The
  default is the reverse of the brief: decisions are taken by a simple majority of the members;
  a two-thirds majority of the members is required only for the opinions of Art. 4(1)(c)(ii)
  (draft national measures, Arts. 32, 33 and 68 of the Code) and (v) (Union-wide termination
  rates) and the guidelines of Art. 4(1)(d)(i) to (iv), (vi), (vii) and (x). Two-thirds is also
  required for the rules of procedure (Art. 9(h)) and the appointment of the Chair and Vice-Chairs
  (Art. 10(1)). Art. 12(1), third subparagraph: by simple majority and case by case, the Board may
  decide to adopt an opinion under Art. 4(1)(c)(ii) by simple majority when it relates to draft
  measures under Art. 76(2) of the Code that lead to the Art. 33(5) procedure.
* The Chair and Vice-Chairs are in Art. 10 (not Art. 9): at least two Vice-Chairs; the Chair's term
  is one year, renewable once (the brief's "one year" is confirmed, with the renewal).
* Legal personality and seat (Riga) are in Art. 2, not Arts. 13-14 (Art. 13 is the working
  groups, Art. 14 the Office's structure). The Management Board is in Arts. 15 to 19.
* The Director's responsibilities are in Art. 20; appointment and term are in Art. 32: five years
  (Art. 32(5)), extendable once for no more than five years (Art. 32(6)); appointment, extension
  and removal by a two-thirds majority of the Management Board's members (Art. 32(11)). Confirmed.
* Access to documents is Art. 36(1) (Regulation 1049/2001), not Art. 34 (privileges and
  immunities). Data protection is Regulation (EU) 2018/1725 (Art. 36(3)), not the GDPR.

## Checked figures and rules

* Art. 1: establishes BEREC and the BEREC Office, which replace and succeed the bodies of
  Regulation 1211/2009.
* Art. 2: the Office is a body of the Union with legal personality, represented by its Director,
  seated in Riga.
* Art. 4(1): regulatory tasks, points (a) to (o); point (c) opinions (i) to (viii) and point (d)
  guidelines (i) to (xiv) are enumerated. Art. 4(4): NRAs and the Commission take the utmost account
  of BEREC's acts; an NRA deviating from guidelines under point (e) gives reasons. Art. 4(5):
  consultation period not shorter than 30 days save in exceptional circumstances.
* Art. 6: BEREC comprises a Board of Regulators and working groups. Art. 14: the Office comprises a
  Management Board and a Director.
* Art. 7: one member per Member State, each with a vote, appointed by the NRA from among its head,
  a member of its collegiate body or the replacement of either; the alternate may also be NRA
  staff. Art. 7(4): the Commission participates without a vote.
* Art. 9(h) and (i): rules of procedure by two-thirds; working arrangements authorised with the
  Director.
* Art. 10: Chair and at least two Vice-Chairs appointed by two-thirds; one-year term renewable once.
* Arts. 11 and 18: at least two ordinary meetings a year; extraordinary meetings at the Chair's
  initiative, at the request of at least three members or of the Commission; the Director takes
  part without a vote (for the Management Board, except in Art. 32 deliberations).
* Art. 12: see above; Art. 12(2): one vote each; the alternate votes in the member's absence; if
  both are absent the vote may be delegated to another member; the Chair may delegate in any event.
* Art. 13(3): Commission experts do not participate in working groups for Art. 4(1)(c)(ii) tasks.
* Art. 15: the Management Board is the Board of Regulators' members plus one high-level Commission
  representative, all with a vote. Art. 16(1)(a) and (b): single programming document and annual
  budget by two-thirds; Art. 16(1)(c): consolidated annual activity report by 1 July.
* Art. 17: the Chair and Vice-Chairs of the Board of Regulators are Chairperson and Deputy
  Chairpersons, unless the Management Board elects others by two-thirds.
* Art. 19: simple majority of members unless otherwise provided; same delegation rules as Art. 12.
* Art. 21: outline of the annual work programme by 31 January of the preceding year, final
  programme by 31 December of that year. Art. 22: annual activity report transmitted by 15 June.
* Art. 23(1) and 24(2): draft single programming document and draft estimate by 31 January.
* Art. 25: budget balanced; revenue (a) Union contribution, (b) voluntary contributions of Member
  States or NRAs, (c) charges, (d) third-country contributions; expenditure staff, administrative
  and infrastructure, operational.
* Art. 28: provisional accounts by 1 March, report on budgetary and financial management by
  31 March, final accounts by 1 July, reply to the Court of Auditors by 30 September, publication
  in the OJ by 15 November, all of year N + 1; discharge before 15 May of year N + 2.
* Art. 32: see above; Art. 32(2) the list of candidates is not proposed by the Chairperson or a
  Deputy alone; Art. 32(4) statement before the competent EP committee; Art. 32(8) no new selection
  after an extended term; Art. 32(10) removal on a proposal from a member.
* Art. 35(1): working arrangements with prior Commission approval, creating no legal obligations;
  Art. 35(2): third-country regulators participate without a vote where the third country has an
  agreement with the Union to that effect.
* Art. 36: Regulation 1049/2001 applies to documents of BEREC and the Office; Regulation 2018/1725
  to personal data; detailed rules and data-protection measures by 21 June 2019.
* Art. 38(1): no disclosure to third parties of information subject to a reasoned request for
  confidential treatment, without prejudice to Arts. 36(1) and 40(2).
* Art. 41(3): information and communication system operational by 21 June 2020. Art. 43(1): OLAF
  accession by 21 June 2019. Art. 47(1): headquarters agreement by 21 December 2020.
* Art. 42(2): a member declaring an interest abstains from the discussion and the vote.
* Art. 48(1): evaluation by 21 December 2023 and every five years thereafter.
* Art. 49: the Administrative Manager acts as Director from 20 December 2018 (Art. 49(2)); a
  renewed term is possible, cumulative term at most 10 years (Art. 49(3)).
* Art. 50: amends Regulation 2015/2120 (Art. 5a caps EUR 0,19 per minute and EUR 0,06 per SMS from
  15 May 2019, expiry originally 14 May 2024); the amended text is modelled in `OpenInternet`,
  where the expiry has since been moved by later amendments.
* Art. 51: Regulation 1211/2009 repealed; references to it are read as references to this
  Regulation.

## Directive (EU) 2018/1972 (Code), Arts. 32 and 33 (opinions under Art. 4(1)(c)(ii))

Read from the CELLAR text of the Code (consolidated version 02018L1972-20241018) cached by the
preparation tooling for 32018L1972, not fetched again in this run:
* Art. 32(3): comments of NRAs, BEREC and the Commission within one month, not extendable.
* Art. 32(4): market definition or SMP designation: no adoption for a further two months where the
  Commission indicates a barrier or serious doubts; Art. 32(5): BEREC publishes an opinion on the
  Commission's reservations (no time limit of its own); Art. 32(6): Commission decision within the
  two months, taking utmost account of BEREC's opinion.
* Art. 33(1): remedies: Commission notification within the one-month period, then no adoption for
  a further three months following the notification. Art. 33(3): BEREC opinion within six weeks
  from the beginning of the three-month period. Art. 33(5): Commission recommendation or lifting of
  reservations within one month following the end of the three-month period; a withdrawal decision
  only for measures under Art. 61(3), second subparagraph, or Art. 76(2), where BEREC shares the
  serious doubts.

## Case law (operative part and cited paragraphs read on CELLAR in this run)

* C-632/20 P, Spain v Commission, 17 January 2023 (EU:C:2023:28): Kosovo may be treated as a
  "third country" under Art. 35(2) (paragraphs 50 to 53); the working arrangements for third-country
  participation are agreed by BEREC and the BEREC Office, with the Commission's prior approval,
  and authorised jointly by the Board of Regulators and the Director (Arts. 9(i) and 20(6)(m));
  the Commission cannot establish them unilaterally (paragraphs 116 to 124). The Commission
  Decision of 18 March 2019 was annulled for lack of competence.
* C-514/24, 12 March 2026: BEREC's guidelines are neither legislative nor regulatory acts; the
  acts of Art. 4(4) are not legally binding (paragraphs 41 to 43, citing C-632/20 P,
  paragraph 85).

## Arithmetic and rounding

"A majority of two thirds of the members" is read as at least two thirds of all members (not of
the votes cast): `3 * yes ≥ 2 * members`. "A simple majority of its members" is more than half of
all members: `2 * yes > members`. Amounts are in cents. Periods of the Code use
`Reg1182_71.periodEnd`.

## Assumptions

* Members not voting (absent and not represented, abstaining, or abstaining for a conflict of
  interest under Art. 42(2)) still count among "the members"; their vote counts as not in favour.
* Third-country regulators participating under Art. 35(2) and the Director are not members for
  the purpose of the majorities (they have no vote).
* Art. 12(2): a delegated vote counts as cast; the Chair may delegate even when present.
* The Code's Art. 32(4) two-month period is counted from the day the Commission indicates its
  reservations (an input).
* The Code's Art. 33(5) month is counted from the last day of the three-month period as shifted
  to a working day by Reg 1182/71 Art. 3(4).
* Art. 32(8): a Director whose term was not extended is not barred from a new selection.
* The qualitative duties (independence, transparency, merit-based selection) are Boolean inputs.
-/

namespace EuLaw.Digital.BEREC

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

/-! ## Timeline (Arts. 36, 41, 43, 47, 48, 49, 52) -/

/-- Art. 52: publication in OJ L 321 of 17 December 2018. -/
def published : Date := ⟨2018, 12, 17⟩

/-- Art. 52: entry into force on the third day following publication. -/
def entryIntoForce : Date := published.addDays 3

/-- Art. 49(2): date from which the Administrative Manager acts as Director. -/
def directorTransition : Date := ⟨2018, 12, 20⟩

/-- Art. 36(2) and (4), Art. 43(1): detailed rules on access to documents, data-protection
measures and OLAF accession by 21 June 2019. -/
def rulesDeadline : Date := ⟨2019, 6, 21⟩

/-- Art. 41(3): the information and communication system is operational by 21 June 2020. -/
def informationSystemDeadline : Date := ⟨2020, 6, 21⟩

/-- Art. 47(1): headquarters agreement concluded no later than 21 December 2020. -/
def headquartersAgreementDeadline : Date := ⟨2020, 12, 21⟩

/-- Art. 48(1): the `k`-th evaluation (from 0), by 21 December 2023 and every five years. -/
def evaluationDeadline (k : Nat) : Date := ⟨2023 + 5 * k, 12, 21⟩

/-- Art. 48(1): consecutive evaluations are five years apart. -/
theorem evaluation_five_years (k : Nat) :
    (evaluationDeadline (k + 1)).year = (evaluationDeadline k).year + 5 := by
  simp only [evaluationDeadline]; omega

/-! ## Arts. 1, 2, 6, 14, 51: bodies -/

/-- Art. 1(2) and Art. 51: the acts concerned. -/
inductive Act where
  /-- Regulation (EC) No 1211/2009, repealed. -/
  | reg1211_2009
  /-- This Regulation. -/
  | reg2018_1971
  deriving DecidableEq, Repr

/-- Art. 51, second paragraph: references to the repealed Regulation are read as references to
this Regulation. -/
def readReference : Act → Act
  | .reg1211_2009 => .reg2018_1971
  | .reg2018_1971 => .reg2018_1971

/-- Art. 51: after the reading rule, every reference is to this Regulation. -/
theorem readReference_current (a : Act) : readReference a = .reg2018_1971 := by
  cases a <;> rfl

/-- Art. 6 and Art. 14: the organs of BEREC and of the BEREC Office. -/
inductive Organ where
  /-- Art. 6(a): Board of Regulators. -/
  | boardOfRegulators
  /-- Art. 6(b): working groups. -/
  | workingGroups
  /-- Art. 14(a): Management Board of the Office. -/
  | managementBoard
  /-- Art. 14(b): Director of the Office. -/
  | director
  deriving DecidableEq, Repr

/-- Art. 6 and Art. 14: whether an organ belongs to BEREC (`true`) or to the BEREC Office. -/
def Organ.ofBerec : Organ → Bool
  | .boardOfRegulators | .workingGroups => true
  | .managementBoard | .director => false

/-- Art. 2(1): the BEREC Office has legal personality (BEREC itself is not given one). -/
def legalPersonality (berecOffice : Bool) : Bool := berecOffice

/-- Art. 2(5): seat of the BEREC Office. -/
def seat : String := "Riga"

/-- Art. 2(3) and Art. 20(5): the Office is represented by its Director. -/
def representative : Organ := .director

/-! ## Art. 4: regulatory tasks -/

/-- Art. 4(1): the regulatory tasks of BEREC, points (a) to (o). -/
inductive Task where
  /-- (a) assist and advise NRAs, Parliament, Council and Commission. -/
  | adviseInstitutions
  /-- (b) advise the Commission on legislative proposals. -/
  | adviseLegislation
  /-- (c) opinions. -/
  | opinions
  /-- (d) guidelines listed in the Code and the Regulations. -/
  | listedGuidelines
  /-- (e) other guidelines. -/
  | otherGuidelines
  /-- (f) Peer Review Forum (Art. 35 of the Code). -/
  | peerReviewForum
  /-- (g) radio spectrum competition issues (Art. 4 of the Code). -/
  | spectrum
  /-- (h) transnational markets and demand (Arts. 65 and 66 of the Code). -/
  | transnationalMarkets
  /-- (i) roaming monitoring (Regulation 531/2012, Arts. 16 and 19). -/
  | roamingMonitoring
  /-- (j) reports on technical matters. -/
  | reports
  /-- (k) recommendations, common positions, best practices. -/
  | recommendations
  /-- (l) databases (notifications, extraterritorial numbers, emergency E.164 numbers). -/
  | databases
  /-- (m) regulatory innovation. -/
  | innovation
  /-- (n) data collection modernisation. -/
  | dataCollection
  /-- (o) other tasks assigned by Union acts. -/
  | otherTasks
  deriving DecidableEq, Repr

/-- Art. 4(1)(c): the opinions, points (i) to (viii). -/
inductive OpinionKind where
  /-- (i) cross-border disputes, Art. 27 of the Code. -/
  | crossBorderDisputes
  /-- (ii) draft national measures, Arts. 32, 33 and 68 of the Code. -/
  | draftNationalMeasures
  /-- (iii) harmonisation, Arts. 38 and 93 of the Code. -/
  | harmonisation
  /-- (iv) end-to-end connectivity, Art. 61(2) of the Code. -/
  | endToEndConnectivity
  /-- (v) Union-wide voice termination rates, Art. 75 of the Code. -/
  | terminationRates
  /-- (vi) contract summary template, Art. 102 of the Code. -/
  | contractSummary
  /-- (vii) general authorisation, Art. 122(3) of the Code. -/
  | generalAuthorisation
  /-- (viii) market and technological developments, Art. 123(1) of the Code. -/
  | marketDevelopments
  /-- Other opinions (roaming Regulation and other acts). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4(1)(d): the listed guidelines, points (i) to (xiv). -/
inductive GuidelineKind where
  /-- (i) notification template, Art. 12 of the Code. -/
  | notificationTemplate
  /-- (ii) geographical surveys, Art. 22 of the Code. -/
  | geographicalSurveys
  /-- (iii) criteria for Art. 61(3) of the Code. -/
  | art61_3Criteria
  /-- (iv) network termination point, Art. 61(7) of the Code. -/
  | networkTerminationPoint
  /-- (v) transnational end-user demand, Art. 66 of the Code. -/
  | transnationalDemand
  /-- (vi) minimum criteria for a reference offer, Art. 69 of the Code. -/
  | referenceOffer
  /-- (vii) Art. 76(1) and Annex IV of the Code (co-investment). -/
  | coInvestment
  /-- (viii) very high capacity networks, Art. 82 of the Code. -/
  | veryHighCapacity
  /-- (ix) numbering resources, Art. 93 of the Code. -/
  | numbering
  /-- (x) quality of service, Art. 104 of the Code. -/
  | qualityOfService
  /-- (xi) public warning systems, Art. 110(2) of the Code. -/
  | publicWarning
  /-- (xii) wholesale roaming access, Art. 3(8) of Regulation 531/2012. -/
  | wholesaleRoaming
  /-- (xiii) open internet, Art. 5(3) of Regulation 2015/2120. -/
  | openInternet
  /-- (xiv) domestic charging model, Art. 5a(6) of Regulation 2015/2120. -/
  | domesticChargingModel
  deriving DecidableEq, Repr

/-- Art. 12(1), second subparagraph: opinions under Art. 4(1)(c)(ii) and (v) need two thirds. -/
def OpinionKind.twoThirds : OpinionKind → Bool
  | .draftNationalMeasures | .terminationRates => true
  | _ => false

/-- Art. 12(1), second subparagraph: guidelines under Art. 4(1)(d)(i) to (iv), (vi), (vii) and
(x) need two thirds. -/
def GuidelineKind.twoThirds : GuidelineKind → Bool
  | .notificationTemplate | .geographicalSurveys | .art61_3Criteria
  | .networkTerminationPoint | .referenceOffer | .coInvestment | .qualityOfService => true
  | _ => false

/-- Art. 4(4): the acts of BEREC addressed to NRAs and the Commission. -/
inductive BerecAct where
  /-- Opinion. -/
  | opinion
  /-- Guideline under Art. 4(1)(d). -/
  | guidelineD
  /-- Guideline under Art. 4(1)(e). -/
  | guidelineE
  /-- Recommendation. -/
  | recommendation
  /-- Common position. -/
  | commonPosition
  /-- Best practice. -/
  | bestPractice
  deriving DecidableEq, Repr

/-- Art. 4(4), first subparagraph: NRAs and the Commission take the utmost account of every act. -/
def BerecAct.utmostAccount (_ : BerecAct) : Bool := true

/-- Art. 4(4), second subparagraph: reasons are required for a deviation only from guidelines
under point (e). -/
def BerecAct.reasonsForDeviation : BerecAct → Bool
  | .guidelineE => true
  | _ => false

/-- Art. 4(4) as read in C-514/24, paragraph 43: BEREC's acts are not legally binding. -/
def BerecAct.legallyBinding (_ : BerecAct) : Bool := false

/-- Art. 4(4): no act of BEREC is both binding and merely to be taken into account. -/
theorem utmostAccount_not_binding (a : BerecAct) :
    a.utmostAccount = true ∧ a.legallyBinding = false := ⟨rfl, rfl⟩

/-- Art. 4(4): a deviation from a listed guideline (point (d)) needs no stated reasons under this
Regulation, unlike one from a point (e) guideline. -/
theorem deviation_reasons_only_e :
    BerecAct.reasonsForDeviation .guidelineD = false ∧
      BerecAct.reasonsForDeviation .guidelineE = true := ⟨rfl, rfl⟩

/-- Art. 4(5): the consultation period is at least 30 days, save in exceptional circumstances. -/
def consultationPeriodLawful (days : Nat) (exceptional : Bool) : Bool :=
  exceptional || decide (30 ≤ days)

/-- Art. 4(5) with Reg 1182/71: the earliest day on which a 30-day consultation may close. -/
def consultationEarliestClose (hol : List Date) (launch : Date) : Nat :=
  periodEnd hol launch (.days 30)

/-- Art. 4(5): the earliest close is at least 30 days after the launch. -/
theorem consultation_thirty_days (hol : List Date) (launch : Date) :
    launch.toDays + 30 ≤ consultationEarliestClose hol launch :=
  days_le_periodEnd hol launch 30

/-- Art. 4(5): the period is monotone: a longer period stays lawful. -/
theorem consultationPeriodLawful_mono {a b : Nat} (hab : a ≤ b) (e : Bool)
    (h : consultationPeriodLawful a e = true) : consultationPeriodLawful b e = true := by
  cases e
  · simp only [consultationPeriodLawful, Bool.false_or, decide_eq_true_eq] at *; omega
  · rfl

/-! ## Majorities (Arts. 9(h), 10(1), 12, 16, 17, 19, 32(11)) -/

/-- Arts. 12 and 19: the two majorities used by the Regulation, both of all the members. -/
inductive Majority where
  /-- A simple majority of the members: more than half of them. -/
  | simple
  /-- A majority of two thirds of the members. -/
  | twoThirds
  deriving DecidableEq, Repr

/-- Arts. 12(1) and 19(1): whether `yes` votes in favour out of `members` reach the majority. -/
def Majority.reached (m : Majority) (members yes : Nat) : Bool :=
  match m with
  | .simple => decide (members < 2 * yes)
  | .twoThirds => decide (2 * members ≤ 3 * yes)

/-- Arts. 12(1) and 19(1): the smallest number of votes in favour reaching the majority. -/
def Majority.minYes : Majority → Nat → Nat
  | .simple, n => n / 2 + 1
  | .twoThirds, n => (2 * n + 2) / 3

/-- Helper for Arts. 12 and 19: the majority is reached exactly from `minYes` votes. -/
theorem reached_iff_minYes (m : Majority) (n y : Nat) :
    m.reached n y = true ↔ m.minYes n ≤ y := by
  cases m <;> simp only [Majority.reached, Majority.minYes, decide_eq_true_eq] <;> omega

/-- Arts. 12 and 19: more votes in favour never lose a majority. -/
theorem reached_mono (m : Majority) (n : Nat) {y y' : Nat} (hy : y ≤ y')
    (h : m.reached n y = true) : m.reached n y' = true := by
  cases m <;> simp only [Majority.reached, decide_eq_true_eq] at * <;> omega

/-- Arts. 12 and 19: a two-thirds majority of the members is always a simple majority of them,
for a body with at least one member. -/
theorem twoThirds_simple {n y : Nat} (hn : 1 ≤ n) (h : Majority.twoThirds.reached n y = true) :
    Majority.simple.reached n y = true := by
  simp only [Majority.reached, decide_eq_true_eq] at *
  omega

/-- Counterexample for Art. 12: without the non-emptiness condition the implication fails
(zero votes out of zero members is "two thirds" but not "more than half"). -/
theorem twoThirds_simple_needs_members :
    Majority.twoThirds.reached 0 0 = true ∧ Majority.simple.reached 0 0 = false := by decide

/-- Counterexample for Art. 12: a simple majority is not a two-thirds majority (14 of 27). -/
theorem simple_not_twoThirds :
    Majority.simple.reached 27 14 = true ∧ Majority.twoThirds.reached 27 14 = false := by decide

/-- Arts. 12 and 19 applied to a ballot of `Institutions.Voting` (populations are ignored: each
member has one vote, Arts. 12(2) and 19(2)). -/
def ballotReached (m : Majority) (b : Ballot) : Bool := m.reached (members b) (yesCount b)

/-- Art. 12(1): the simple majority of the members is the Treaty notion of
`Institutions.SimpleMajority` (Art. 238(1) TFEU). -/
theorem ballot_simple_iff (b : Ballot) :
    ballotReached .simple b = true ↔ SimpleMajority b := by
  simp only [ballotReached, Majority.reached, SimpleMajority, decide_eq_true_eq]

/-- Arts. 12 and 19: on a ballot with at least one member, two thirds of the members is a
majority of the members. -/
theorem ballot_twoThirds_majority (b : Ballot) (hb : 1 ≤ members b)
    (h : ballotReached .twoThirds b = true) : SimpleMajority b :=
  (ballot_simple_iff b).mp (twoThirds_simple hb h)

/-- Arts. 12 and 19: monotonicity, reusing `Institutions.Improves`: members switching to a vote
in favour never make a decision fail. -/
theorem ballotReached_mono (m : Majority) {b b' : Ballot} (h : Improves b b')
    (hr : ballotReached m b = true) : ballotReached m b' = true := by
  have hm := h.members_eq
  have hy := h.yesCount_le
  unfold ballotReached at *
  rw [← hm]
  exact reached_mono m _ hy hr

/-! ## Arts. 7, 12(2), 19(2), 42(2): seats and votes -/

/-- Art. 7(1) and (2), Art. 15(1) and (2): the person an NRA may appoint. -/
inductive Appointee where
  /-- Head of the NRA. -/
  | head
  /-- Member of its collegiate body. -/
  | collegiateMember
  /-- Replacement of either. -/
  | replacement
  /-- Staff of the NRA. -/
  | staff
  deriving DecidableEq, Repr

/-- Art. 7(1), second subparagraph, and Art. 15(1): staff may not be appointed as member. -/
def Appointee.mayBeMember : Appointee → Bool
  | .staff => false
  | _ => true

/-- Art. 7(2) and Art. 15(2): any of the four may be appointed as alternate. -/
def Appointee.mayBeAlternate (_ : Appointee) : Bool := true

/-- Arts. 7, 11, 15, 18, 35(2): who takes part in the meetings. -/
inductive Participant where
  /-- A member appointed by an NRA (Art. 7(1), Art. 15(1)). -/
  | nraMember
  /-- The Commission (Art. 7(4); its representative under Art. 15(1)). -/
  | commission
  /-- The Director (Arts. 11(3), 18(2)). -/
  | director
  /-- A third-country regulator (Art. 35(2)). -/
  | thirdCountryRegulator
  /-- An invited observer (Arts. 11(4), 18(4)). -/
  | observer
  deriving DecidableEq, Repr

/-- Art. 7(1) and (4), Art. 11(3), Art. 35(2): only the NRA members vote in the Board of
Regulators. -/
def Participant.votesInBoardOfRegulators : Participant → Bool
  | .nraMember => true
  | _ => false

/-- Art. 15(1), Art. 18(2), Art. 35(2): NRA members and the Commission representative vote in
the Management Board. -/
def Participant.votesInManagementBoard : Participant → Bool
  | .nraMember | .commission => true
  | _ => false

/-- Art. 18(2): the Director takes part in the Management Board's deliberations except those
related to Art. 32. -/
def directorInManagementBoardDeliberation (aboutArt32 : Bool) : Bool := !aboutArt32

/-- Art. 7(4) and Art. 15(1): the Commission votes in the Management Board, not in the Board of
Regulators. -/
theorem commission_votes_only_in_managementBoard :
    Participant.votesInBoardOfRegulators .commission = false ∧
      Participant.votesInManagementBoard .commission = true := ⟨rfl, rfl⟩

/-- Art. 7(1): number of members of the Board of Regulators, one per Member State. -/
def boardOfRegulatorsSize (memberStates : Nat) : Nat := memberStates

/-- Art. 15(1): number of members of the Management Board: those of the Board of Regulators plus
one Commission representative. -/
def managementBoardSize (memberStates : Nat) : Nat := memberStates + 1

/-- Art. 7(1): 27 Member States. -/
def memberStates : Nat := 27

/-- Art. 12(2), Art. 19(2) and (3), Art. 42(2): one seat of a board at a vote. -/
structure Seat where
  /-- The member is present. -/
  memberPresent : Bool
  /-- The alternate is present. -/
  alternatePresent : Bool
  /-- The right to vote was delegated to another member. -/
  delegated : Bool
  /-- The seat is the Chair's (Chairperson's). -/
  isChair : Bool
  /-- An interest was declared on the agenda item (Art. 42(2)). -/
  conflictOfInterest : Bool
  /-- The vote cast by whoever exercises the seat. -/
  vote : Vote
  deriving Repr

/-- Art. 12(2) and Art. 19(2) and (3): the vote is exercised by the member, the alternate, or a
delegate. -/
def Seat.exercised (s : Seat) : Bool := s.memberPresent || s.alternatePresent || s.delegated

/-- Art. 12(2), second and third subparagraphs, and Art. 19(2) and (3): delegation only when
member and alternate are both absent, except for the Chair, who may delegate in any event. -/
def Seat.delegationLawful (s : Seat) : Bool :=
  !s.delegated || s.isChair || (!s.memberPresent && !s.alternatePresent)

/-- Art. 12(2) and Art. 42(2): the vote that counts; a seat not exercised, or whose holder
declared an interest, counts as an abstention. -/
def Seat.cast (s : Seat) : Vote :=
  if s.exercised && !s.conflictOfInterest then s.vote else .abstain

/-- Art. 12 and Art. 19: the ballot of the seats. -/
def ballotOf (seats : List Seat) : Ballot := seats.map fun s => (0, s.cast)

/-- Art. 12 and Art. 19: every seat counts among the members, voting or not. -/
theorem members_ballotOf (seats : List Seat) : members (ballotOf seats) = seats.length := by
  simp [members, ballotOf]

/-- Art. 12(2): a vote in favour requires that the seat is exercised. -/
theorem cast_inFavour_exercised {s : Seat} (h : s.cast = .inFavour) : s.exercised = true := by
  cases he : s.exercised <;> simp_all [Seat.cast]

/-- Art. 42(2): a member who declared an interest never counts in favour. -/
theorem conflict_not_inFavour {s : Seat} (hc : s.conflictOfInterest = true) :
    s.cast = .abstain := by
  simp [Seat.cast, hc]

/-! ## Board of Regulators decisions (Arts. 9, 10, 12) -/

/-- Arts. 4, 9, 10 and 12: decisions of the Board of Regulators. -/
inductive BoRDecision where
  /-- An opinion under Art. 4(1)(c). -/
  | opinion (k : OpinionKind)
  /-- A guideline under Art. 4(1)(d). -/
  | guideline (k : GuidelineKind)
  /-- A guideline under Art. 4(1)(e). -/
  | otherGuideline
  /-- The rules of procedure (Art. 9(h)). -/
  | rulesOfProcedure
  /-- Appointment of the Chair and Vice-Chairs (Art. 10(1)). -/
  | chairAppointment
  /-- Any other decision (Art. 12(1), first subparagraph). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 12(1), first and second subparagraphs, Art. 9(h) and Art. 10(1): the majority required
before the derogation of the third subparagraph. -/
def BoRDecision.baseMajority : BoRDecision → Majority
  | .opinion k => if k.twoThirds then .twoThirds else .simple
  | .guideline k => if k.twoThirds then .twoThirds else .simple
  | .otherGuideline => .simple
  | .rulesOfProcedure => .twoThirds
  | .chairAppointment => .twoThirds
  | .other => .simple

/-- Art. 12(1), third subparagraph: the conditions of the simple-majority derogation for
opinions under Art. 4(1)(c)(ii). -/
structure Art12Derogation where
  /-- The draft measure falls under Art. 76(2) of the Code. -/
  underArt76_2 : Bool
  /-- It leads to the launching of the procedure under Art. 33(5) of the Code. -/
  launchesArt33_5 : Bool
  /-- The Board decided, by simple majority and for this case, to use the simple majority. -/
  decidedCaseByCase : Bool
  deriving Repr

/-- Art. 12(1): the majority required for a decision, given the derogation decision if any. -/
def requiredMajority (d : BoRDecision) (der : Option Art12Derogation) : Majority :=
  match d, der with
  | .opinion .draftNationalMeasures, some x =>
      if x.underArt76_2 && x.launchesArt33_5 && x.decidedCaseByCase then .simple else .twoThirds
  | d, _ => d.baseMajority

/-- Art. 12(1): adoption by the Board of Regulators. -/
def boardAdopts (d : BoRDecision) (der : Option Art12Derogation) (b : Ballot) : Bool :=
  ballotReached (requiredMajority d der) b

/-- Art. 12(1): the derogation concerns only opinions under Art. 4(1)(c)(ii). -/
theorem derogation_only_cii (d : BoRDecision) (hd : d ≠ .opinion .draftNationalMeasures)
    (der : Option Art12Derogation) : requiredMajority d der = d.baseMajority := by
  unfold requiredMajority
  split <;> simp_all

/-- Art. 12(1): without the derogation, an opinion on a draft national measure needs two
thirds. -/
theorem cii_twoThirds : requiredMajority (.opinion .draftNationalMeasures) none = .twoThirds := rfl

/-- Art. 10(1) and Art. 9(h): the Chair and the rules of procedure need two thirds. -/
theorem chair_and_rules_twoThirds (der : Option Art12Derogation) :
    requiredMajority .chairAppointment der = .twoThirds ∧
      requiredMajority .rulesOfProcedure der = .twoThirds := by
  cases der <;> exact ⟨rfl, rfl⟩

/-- Art. 12(1): a two-thirds majority of the members always suffices, whatever the decision. -/
theorem twoThirds_suffices (d : BoRDecision) (der : Option Art12Derogation) (b : Ballot)
    (hb : 1 ≤ members b) (h : ballotReached .twoThirds b = true) : boardAdopts d der b = true := by
  unfold boardAdopts
  cases requiredMajority d der with
  | simple => exact twoThirds_simple hb h
  | twoThirds => exact h

/-- Art. 12(1): adoption is monotone in the votes in favour. -/
theorem boardAdopts_mono (d : BoRDecision) (der : Option Art12Derogation) {b b' : Ballot}
    (h : Improves b b') (ha : boardAdopts d der b = true) : boardAdopts d der b' = true :=
  ballotReached_mono _ h ha

/-- Art. 13(3), third subparagraph: Commission experts do not take part in working groups on
opinions under Art. 4(1)(c)(ii). -/
def commissionExpertsInWorkingGroup (k : OpinionKind) : Bool := k != .draftNationalMeasures

/-! ## Art. 10, Art. 17: Chair and Vice-Chairs -/

/-- Art. 10(1): at least two Vice-Chairs. -/
def viceChairsLawful (n : Nat) : Bool := decide (2 ≤ n)

/-- Art. 10(3): one-year term, renewable once: one or two consecutive terms. -/
def chairTermsLawful (consecutiveTerms : Nat) : Bool :=
  decide (1 ≤ consecutiveTerms) && decide (consecutiveTerms ≤ 2)

/-- Art. 10(3): end of `terms` consecutive one-year terms starting at `start`. -/
def chairTermEnd (start : Date) (terms : Nat) : Date := start.addMonths (12 * terms)

/-- Art. 10(3): a Chair serves at most 24 months in a row. -/
theorem chair_at_most_two_years (t : Nat) (h : chairTermsLawful t = true) : 12 * t ≤ 24 := by
  simp only [chairTermsLawful, Bool.and_eq_true, decide_eq_true_eq] at h; omega

/-- Art. 17(1): the Chairperson of the Management Board is the Chair of the Board of Regulators,
unless the Management Board elects another member by two thirds of its members. -/
def mbChairpersonIsBoRChair (electionBallot : Option Ballot) : Bool :=
  match electionBallot with
  | none => true
  | some b => !ballotReached .twoThirds b

/-! ## Arts. 11, 18: meetings -/

/-- Art. 11(2) and Art. 18(3): at least two ordinary meetings a year. -/
def ordinaryMeetingsLawful (n : Nat) : Bool := decide (2 ≤ n)

/-- Art. 11(2) and Art. 18(3): an extraordinary meeting is convened at the Chair's initiative, at
the request of at least three members, or at the Commission's request. -/
def extraordinaryMeetingDue (chairInitiative commissionRequest : Bool) (requestingMembers : Nat) :
    Bool :=
  chairInitiative || commissionRequest || decide (3 ≤ requestingMembers)

/-- Art. 11(2): the request threshold is monotone in the number of requesting members. -/
theorem extraordinary_mono (c k : Bool) {a b : Nat} (hab : a ≤ b)
    (h : extraordinaryMeetingDue c k a = true) : extraordinaryMeetingDue c k b = true := by
  cases c <;> cases k
  · simp only [extraordinaryMeetingDue, Bool.false_or, decide_eq_true_eq] at *; omega
  all_goals rfl

/-! ## Arts. 16, 17, 19, 32(11): Management Board decisions -/

/-- Arts. 16, 17, 19 and 32: decisions of the Management Board. -/
inductive MBDecision where
  /-- Single programming document (Art. 16(1)(a)). -/
  | singleProgrammingDocument
  /-- Annual budget (Art. 16(1)(b)). -/
  | annualBudget
  /-- Election of another Chairperson or Deputy (Art. 17(1), second subparagraph). -/
  | electOtherChairperson
  /-- Appointment of the Director (Art. 32(11)). -/
  | directorAppointment
  /-- Extension of the Director's term (Art. 32(11)). -/
  | directorExtension
  /-- Removal of the Director (Art. 32(11)). -/
  | directorRemoval
  /-- Any other decision (Art. 19(1)). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 19(1), with Arts. 16(1)(a) and (b), 17(1) and 32(11): the required majority. -/
def MBDecision.majority : MBDecision → Majority
  | .other => .simple
  | _ => .twoThirds

/-- Art. 19(1): adoption by the Management Board. -/
def mbAdopts (d : MBDecision) (b : Ballot) : Bool := ballotReached d.majority b

/-- Arts. 15(1) and 32(11): if all NRA members (at least two) vote in favour, the Commission
representative alone cannot block a two-thirds decision of the Management Board. -/
theorem commission_cannot_block (n : Nat) (hn : 2 ≤ n) :
    Majority.twoThirds.reached (managementBoardSize n) n = true := by
  simp only [Majority.reached, managementBoardSize]
  exact decide_eq_true (by omega)

/-! ## Art. 32: the Director -/

/-- Art. 32(5): initial term of five years, in months. -/
def initialTermMonths : Nat := 60

/-- Art. 32(5) and (6): a Director's mandate; `extensionMonths` is 0 if not extended. -/
structure DirectorMandate where
  /-- Start of the term. -/
  start : Date
  /-- Length of the single extension, in months. -/
  extensionMonths : Nat
  deriving Repr

/-- Art. 32(6): one extension, for no more than five years. -/
def DirectorMandate.lawful (m : DirectorMandate) : Bool := decide (m.extensionMonths ≤ 60)

/-- Art. 32(5) and (6): total tenure in months. -/
def DirectorMandate.tenureMonths (m : DirectorMandate) : Nat := initialTermMonths + m.extensionMonths

/-- Art. 32(5) and (6): the day the (possibly extended) term ends. -/
def DirectorMandate.termEnd (m : DirectorMandate) : Date := m.start.addMonths m.tenureMonths

/-- Art. 32(5) and (6): a lawful tenure lasts at most ten years. -/
theorem tenure_le_ten_years (m : DirectorMandate) (h : m.lawful = true) :
    m.tenureMonths ≤ 120 := by
  simp only [DirectorMandate.lawful, DirectorMandate.tenureMonths, initialTermMonths,
    decide_eq_true_eq] at *
  omega

/-- Art. 32(5): the term ends after it starts. -/
theorem start_le_termEnd (m : DirectorMandate) (hv : m.start.Valid) : m.start ≤ m.termEnd :=
  Date.toDays_le_addMonths hv _

/-- Art. 32(8): a Director whose term was extended takes part in no further selection for the
post. -/
def mayEnterNewSelection (extended : Bool) : Bool := !extended

/-- Art. 32(2) and (4): conditions of an appointment. -/
structure Selection where
  /-- Open and transparent selection on merit (Art. 32(2)). -/
  openSelection : Bool
  /-- The list of candidates was proposed by the Chairperson or a Deputy alone (Art. 32(2)). -/
  listByChairpersonAlone : Bool
  /-- The candidate was invited before the competent EP committee (Art. 32(4)). -/
  parliamentStatementInvited : Bool
  deriving Repr

/-- Art. 32(2), (4) and (11): lawful appointment of the Director. -/
def appointmentLawful (s : Selection) (b : Ballot) : Bool :=
  s.openSelection && !s.listByChairpersonAlone && s.parliamentStatementInvited &&
    mbAdopts .directorAppointment b

/-- Art. 32(5) to (7) and (11): lawful extension: assessment by the Chairperson, Parliament
informed, extension within five years, two-thirds vote. -/
def extensionLawful (assessmentDone parliamentInformed : Bool) (m : DirectorMandate) (b : Ballot) :
    Bool :=
  assessmentDone && parliamentInformed && m.lawful && mbAdopts .directorExtension b

/-- Art. 32(10) and (11): removal only on a decision of the Management Board, on a proposal from
a member, by two thirds. -/
def removalLawful (proposalFromMember : Bool) (b : Ballot) : Bool :=
  proposalFromMember && mbAdopts .directorRemoval b

/-- Art. 32(10): without a proposal from a member there is no removal, whatever the vote. -/
theorem no_removal_without_proposal (b : Ballot) : removalLawful false b = false := rfl

/-- Art. 32(9): if the term is not extended, the Director remains in office until the appointment
of a successor, upon a decision of the Management Board. -/
def remainsInOffice (extended caretakerDecision successorAppointed : Bool) : Bool :=
  !extended && caretakerDecision && !successorAppointed

/-- Art. 49(3): the cumulative term of the transitional Director is at most ten years. -/
def transitionalTenureLawful (months : Nat) : Bool := decide (months ≤ 120)

/-! ## Arts. 16(1)(c), 21 to 25, 28: programming, budget and accounts -/

/-- Art. 21(1): outline of the work programme for year `y`: by 31 January of year `y - 1`. -/
def workProgrammeOutlineDeadline (y : Nat) : Date := ⟨y - 1, 1, 31⟩

/-- Art. 21(1): final work programme for year `y`: by 31 December of year `y - 1`. -/
def workProgrammeFinalDeadline (y : Nat) : Date := ⟨y - 1, 12, 31⟩

/-- Art. 22(2): BEREC's annual activity report is transmitted by 15 June of year `y`. -/
def activityReportDeadline (y : Nat) : Date := ⟨y, 6, 15⟩

/-- Art. 23(1) and Art. 24(2): draft single programming document and draft estimate by
31 January of year `y`. -/
def draftProgrammingDeadline (y : Nat) : Date := ⟨y, 1, 31⟩

/-- Art. 16(1)(c): the consolidated annual activity report and its assessment by 1 July. -/
def consolidatedReportDeadline (y : Nat) : Date := ⟨y, 7, 1⟩

/-- Art. 28(1): provisional accounts for year `n` by 1 March of `n + 1`. -/
def provisionalAccountsDeadline (n : Nat) : Date := ⟨n + 1, 3, 1⟩

/-- Art. 28(2): report on budgetary and financial management by 31 March of `n + 1`. -/
def budgetReportDeadline (n : Nat) : Date := ⟨n + 1, 3, 31⟩

/-- Art. 28(5): final accounts with the Management Board's opinion by 1 July of `n + 1`. -/
def finalAccountsDeadline (n : Nat) : Date := ⟨n + 1, 7, 1⟩

/-- Art. 28(7): reply to the Court of Auditors by 30 September of `n + 1`. -/
def auditorsReplyDeadline (n : Nat) : Date := ⟨n + 1, 9, 30⟩

/-- Art. 28(6): publication of the final accounts in the OJ by 15 November of `n + 1`. -/
def accountsPublicationDeadline (n : Nat) : Date := ⟨n + 1, 11, 15⟩

/-- Art. 28(9): discharge "before 15 May of year N + 2". -/
def dischargeLimit (n : Nat) : Date := ⟨n + 2, 5, 15⟩

/-- Art. 28(9): a discharge given on `d` is timely if strictly before the limit. -/
def dischargeTimely (n : Nat) (d : Date) : Bool := decide (d < dischargeLimit n)

/-- Art. 21(1): the outline comes before the final work programme. -/
theorem workProgramme_order (y : Nat) :
    (workProgrammeOutlineDeadline y).key < (workProgrammeFinalDeadline y).key := by
  simp only [workProgrammeOutlineDeadline, workProgrammeFinalDeadline, Date.key]; omega

/-- Art. 28: the accounting deadlines of a financial year come in order (by date key). -/
theorem accounts_order (n : Nat) :
    (provisionalAccountsDeadline n).key < (budgetReportDeadline n).key ∧
    (budgetReportDeadline n).key < (finalAccountsDeadline n).key ∧
    (finalAccountsDeadline n).key < (auditorsReplyDeadline n).key ∧
    (auditorsReplyDeadline n).key < (accountsPublicationDeadline n).key ∧
    (accountsPublicationDeadline n).key < (dischargeLimit n).key := by
  simp only [provisionalAccountsDeadline, budgetReportDeadline, finalAccountsDeadline,
    auditorsReplyDeadline, accountsPublicationDeadline, dischargeLimit, Date.key]
  omega

/-- Art. 25(3): revenue of the Office, in cents. -/
structure Revenue where
  /-- (a) contribution from the Union. -/
  unionContribution : Nat
  /-- (b) voluntary contributions from Member States or NRAs. -/
  voluntaryContributions : Nat
  /-- (c) charges for publications and services. -/
  charges : Nat
  /-- (d) contributions from third countries or their regulators (Art. 35). -/
  thirdCountryContributions : Nat
  /-- Other resources ("without prejudice to other resources"). -/
  other : Nat
  deriving Repr

/-- Art. 25(4): expenditure of the Office, in cents. -/
structure Expenditure where
  /-- Staff remuneration. -/
  staff : Nat
  /-- Administrative and infrastructure expenses. -/
  administrative : Nat
  /-- Operational expenditure. -/
  operational : Nat
  deriving Repr

/-- Art. 25(3): total revenue. -/
def Revenue.total (r : Revenue) : Nat :=
  r.unionContribution + r.voluntaryContributions + r.charges + r.thirdCountryContributions + r.other

/-- Art. 25(4): total expenditure. -/
def Expenditure.total (e : Expenditure) : Nat := e.staff + e.administrative + e.operational

/-- Art. 25(2): the budget is balanced. -/
def budgetBalanced (r : Revenue) (e : Expenditure) : Bool := r.total == e.total

/-- Art. 25(2): in a balanced budget, operational expenditure never exceeds total revenue. -/
theorem operational_le_revenue (r : Revenue) (e : Expenditure) (h : budgetBalanced r e = true) :
    e.operational ≤ r.total := by
  simp only [budgetBalanced, beq_iff_eq, Expenditure.total] at h; omega

/-! ## Art. 4(1)(c)(ii) with Arts. 32 and 33 of the Code: time limits -/

/-- Code Art. 32(3): end of the one-month comment period from the notification of the draft. -/
def commentDeadline (hol : List Date) (notified : Date) : Nat := periodEnd hol notified (.months 1)

/-- Code Art. 32(4): end of the further two months during which the draft is not adopted,
counted from the Commission's indication of its reservations (assumption). -/
def art32StandstillEnd (hol : List Date) (reservations : Date) : Nat :=
  periodEnd hol reservations (.months 2)

/-- Code Art. 33(1): end of the three months following the Commission's notification. -/
def art33StandstillEnd (hol : List Date) (notification : Date) : Nat :=
  periodEnd hol notification (.months 3)

/-- Code Art. 33(3): BEREC's opinion is due within six weeks from the beginning of the
three-month period. -/
def art33OpinionDeadline (hol : List Date) (notification : Date) : Nat :=
  periodEnd hol notification (.weeks 6)

/-- Code Art. 33(5): the Commission acts within one month following the end of the three-month
period. -/
def art33CommissionDeadline (hol : List Date) (notification : Date) : Nat :=
  periodEnd hol (Date.ofDays (art33StandstillEnd hol notification)) (.months 1)

/-- Code Art. 33(1): the Commission notification must fall within the comment period. -/
def art33NotificationTimely (hol : List Date) (draftNotified commissionNotified : Date) : Bool :=
  decide (draftNotified.toDays ≤ commissionNotified.toDays) &&
    decide (commissionNotified.toDays ≤ commentDeadline hol draftNotified)

/-- Code Art. 33(3): the opinion is timely if adopted by the deadline. -/
def art33OpinionTimely (hol : List Date) (notification adopted : Date) : Bool :=
  decide (adopted.toDays ≤ art33OpinionDeadline hol notification)

/-- Code Art. 33(5)(c): a withdrawal decision only for measures under Art. 61(3), second
subparagraph, or Art. 76(2), and only where BEREC shares the Commission's serious doubts. -/
def commissionMayRequireWithdrawal (art61_3or76_2 berecSharesDoubts : Bool) : Bool :=
  art61_3or76_2 && berecSharesDoubts

/-- Code Art. 33(3): the opinion deadline falls on a working day (Reg 1182/71 Art. 3(4)). -/
theorem art33OpinionDeadline_isWorking (hol : List Date) (n : Date) :
    isWorkingDay hol (art33OpinionDeadline hol n) = true :=
  periodEnd_isWorking hol n _

/-- Code Art. 33(3): the opinion deadline is at least six weeks after the notification. -/
theorem art33Opinion_six_weeks (hol : List Date) (n : Date) :
    n.toDays + 42 ≤ art33OpinionDeadline hol n :=
  lastDay_le_periodEnd hol n (.weeks 6)

/-- Helper for Code Arts. 32 and 33: of two periods of two days or more, the one with the later
last day ends no earlier. -/
theorem periodEnd_le_of_lastDay_le (hol : List Date) (e : Date) {p q : Period}
    (hp : p.twoDaysOrMore = true) (hq : q.twoDaysOrMore = true)
    (h : p.lastDay e ≤ q.lastDay e) : periodEnd hol e p ≤ periodEnd hol e q := by
  unfold periodEnd
  simp only [hp, hq, ↓reduceIte]
  have := nextWorkingDay_mono hol h
  omega

/-- Code Art. 33(3) and (1): the opinion is due before the three months end, under the hypothesis
that three calendar months from the notification span at least 42 days (a hypothesis, not proved
here; the tests check it on examples). -/
theorem art33_opinion_le_standstill (hol : List Date) (n : Date)
    (h : n.toDays + 42 ≤ (n.addMonths 3).toDays) :
    art33OpinionDeadline hol n ≤ art33StandstillEnd hol n :=
  periodEnd_le_of_lastDay_le hol n rfl rfl h

/-- Code Art. 33(5): the Commission's month runs after the end of the three-month period. -/
theorem art33_standstill_le_commission (hol : List Date) (n : Date) :
    art33StandstillEnd hol n ≤ art33CommissionDeadline hol n := by
  unfold art33CommissionDeadline
  have h1 := lastDay_le_periodEnd hol (Date.ofDays (art33StandstillEnd hol n)) (.months 1)
  have h2 := Date.toDays_le_addMonths (Date.ofDays_valid (art33StandstillEnd hol n)) 1
  have h3 := (Date.ofDays_spec (art33StandstillEnd hol n)).2
  simp only [Period.lastDay] at h1
  omega

/-! ## Art. 35: cooperation and third-country participation (C-632/20 P) -/

/-- Art. 35(1): working arrangements require the Commission's prior approval. -/
def workingArrangementLawful (commissionPriorApproval : Bool) : Bool := commissionPriorApproval

/-- Art. 35(1), second subparagraph: working arrangements create no legal obligations. -/
def workingArrangementBinding : Bool := false

/-- Art. 35(2): a third country (or territory) whose regulator may participate. -/
structure ThirdCountry where
  /-- It has entered into an agreement with the Union to that effect. -/
  agreementToThatEffect : Bool
  /-- It is recognised as a State by all Member States. -/
  recognisedAsState : Bool
  deriving Repr

/-- Art. 35(2) as read in C-632/20 P, paragraphs 50 to 53: eligibility depends on the agreement,
not on recognition as a State (Kosovo). -/
def ThirdCountry.eligible (c : ThirdCountry) : Bool := c.agreementToThatEffect

/-- Art. 35(2), C-632/20 P: statehood is irrelevant to eligibility. -/
theorem eligible_regardless_of_statehood (c : ThirdCountry) :
    ({ c with recognisedAsState := false } : ThirdCountry).eligible = c.eligible := rfl

/-- Art. 35(2), second subparagraph, with Arts. 9(i) and 20(6)(m), as read in C-632/20 P,
paragraph 123: who establishes the working arrangements for participation. -/
structure ParticipationArrangement where
  /-- Agreed by BEREC and the BEREC Office with the third-country authority. -/
  agreedByBerecAndOffice : Bool
  /-- Prior approval by the Commission (Art. 35(1)). -/
  commissionPriorApproval : Bool
  /-- Authorised by the Board of Regulators (Art. 9(i)). -/
  authorisedByBoardOfRegulators : Bool
  /-- Authorised by the Director (Art. 20(6)(m)). -/
  authorisedByDirector : Bool
  deriving Repr

/-- Art. 35(2), C-632/20 P: the arrangement is validly established. -/
def ParticipationArrangement.valid (a : ParticipationArrangement) : Bool :=
  a.agreedByBerecAndOffice && a.commissionPriorApproval && a.authorisedByBoardOfRegulators &&
    a.authorisedByDirector

/-- Art. 35(2): lawful participation of a third-country regulator (without a vote). -/
def participationLawful (c : ThirdCountry) (a : ParticipationArrangement) : Bool :=
  c.eligible && a.valid

/-- Art. 35(2) and C-632/20 P: a Commission decision alone, as in the annulled Decision of
18 March 2019. -/
def commissionUnilateral : ParticipationArrangement :=
  { agreedByBerecAndOffice := false, commissionPriorApproval := true,
    authorisedByBoardOfRegulators := false, authorisedByDirector := false }

/-- Art. 35(2) as read in C-632/20 P, paragraphs 120 to 124: the Commission cannot establish the
participation arrangements unilaterally. -/
theorem commission_cannot_act_alone (c : ThirdCountry) :
    participationLawful c commissionUnilateral = false := by
  simp [participationLawful, ParticipationArrangement.valid, commissionUnilateral]

/-- Art. 35(2): a participating third-country regulator never votes. -/
theorem thirdCountry_no_vote :
    Participant.votesInBoardOfRegulators .thirdCountryRegulator = false ∧
      Participant.votesInManagementBoard .thirdCountryRegulator = false := ⟨rfl, rfl⟩

/-! ## Arts. 36, 38: access to documents, data protection, confidentiality -/

/-- Art. 36(1): Regulation 1049/2001 applies to documents of BEREC and the BEREC Office; the
reply to an initial application follows its Arts. 7 and 8 (`AccessToDocuments.replyDeadline`). -/
def accessReplyDeadline (hol : List Date) (registered : Date)
    (ext : Option AccessToDocuments.Extension) : Nat :=
  AccessToDocuments.replyDeadline hol registered ext

/-- Art. 36(1): the decision on a document follows Regulation 1049/2001
(`AccessToDocuments.decision`). -/
def accessDecision (d : AccessToDocuments.Document) : AccessToDocuments.Outcome :=
  AccessToDocuments.decision d

/-- Art. 36(1): the reply comes within at most 30 working days of registration. -/
theorem accessReply_le_30 (hol : List Date) (r : Date) (ext : Option AccessToDocuments.Extension) :
    accessReplyDeadline hol r ext ≤ AccessToDocuments.addWorkingDays hol r.toDays 30 :=
  AccessToDocuments.replyDeadline_le_30 hol r ext

/-- Art. 36(3): the data-protection law that may apply. -/
inductive DataProtectionLaw where
  /-- Regulation (EU) 2016/679 (GDPR), for Member State authorities. -/
  | gdpr
  /-- Regulation (EU) 2018/1725, for Union institutions and bodies. -/
  | euiRegulation
  deriving DecidableEq, Repr

/-- Art. 36(3): processing by BEREC and the BEREC Office is subject to Regulation 2018/1725. -/
def dataProtectionLaw : DataProtectionLaw := .euiRegulation

/-- Art. 38(1): disclosure to third parties of information under a reasoned confidentiality
request only where Regulation 1049/2001 (Art. 36(1)) or Art. 40(2) requires it. -/
def mayDisclose (confidentialityRequested grantedUnder1049 art40_2 : Bool) : Bool :=
  !confidentialityRequested || grantedUnder1049 || art40_2

/-! ## Art. 50: amendments to Regulation 2015/2120 -/

/-- Art. 50(4): the intra-EU caps of Art. 5a(1) of Regulation 2015/2120 apply from 15 May 2019,
as in `OpenInternet.capsFrom`. -/
def art50CapsFrom : Date := ⟨2019, 5, 15⟩

/-- Art. 50(4): EUR 0,19 per minute for calls, in cents. -/
def art50CallCapCents : Nat := 19

/-- Art. 50(4): EUR 0,06 per SMS message, in cents. -/
def art50SmsCapCents : Nat := 6

/-- Art. 50(6): Art. 5a was originally to expire on 14 May 2024. -/
def art50OriginalExpiry : Date := ⟨2024, 5, 14⟩

/-- Art. 50(4): same start date as the modelled Regulation 2015/2120. -/
theorem art50CapsFrom_eq : art50CapsFrom = OpenInternet.capsFrom := rfl

/-- Art. 50(6): the expiry was later moved beyond the original date (`OpenInternet.art5aExpiry`). -/
theorem art50_expiry_moved : art50OriginalExpiry.key < OpenInternet.art5aExpiry.key := by decide

end EuLaw.Digital.BEREC
