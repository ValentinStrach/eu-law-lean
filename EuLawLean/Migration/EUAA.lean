import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Competition.MergerProcedure

/-!
# Regulation (EU) 2021/2303: the European Union Agency for Asylum (EUAA)

Regulation (EU) 2021/2303 of the European Parliament and of the Council of 15 December 2021 on
the European Union Agency for Asylum and repealing Regulation (EU) No 439/2010, OJ L 468,
30.12.2021, p. 1, ELI <http://data.europa.eu/eli/reg/2021/2303/oj>, CELEX 32021R2303.

## Version used

The text as published (CELEX 32021R2303). CELLAR records no amending act and no corrigendum, and
links no judgment of the Court of Justice to the act; none is cited. Pending proposals were not
checked against their text; none is modelled.

Ireland and Denmark are not bound (recitals 62 and 63); Denmark is invited to the Management
Board without a vote (recital 64, Art. 44(6)). The participation of Iceland, Liechtenstein,
Norway and Switzerland (Art. 34) depends on arrangements and is not modelled.

The date on which Regulation (EU) No 604/2013 (Dublin III) "is replaced" (Art. 73, second
paragraph) is a parameter (`replaced : Option Date`): the replacing act and its dates were not
read in this run, so no date is asserted.

## Checked figures and rules

* Art. 2(1): the tasks, points (a) to (s) (19 tasks); point (q) applies from 31 December 2023
  (Art. 73).
* Art. 14(5) and (7): short-notice visits only for the purposes of Art. 15(2), notified 72 hours
  in advance.
* Art. 15(1): each Member State monitored at least once in every 5-year period. Art. 15(3):
  1 month for comments on the findings. Art. 15(4): 1 month for comments on the draft
  recommendations, 15 days in the cases of Art. 15(2); adoption by two-thirds of the members of
  the Management Board with the right to vote. Art. 15(5): Commission recommendations where the
  measures are not implemented within the time limit with serious consequences for the CEAS.
  Art. 15(7): a proposal for a Council implementing act under Art. 22(1) after non-compliance.
* Art. 16(1): the five bases of assistance, points (a) to (e). Art. 16(4): evaluation reports
  within 60 days of the end of the measures.
* Art. 17(5): decision within 3 working days of receipt (points (a) to (c)) or of the agreement
  (point (d)); 5 working days where experts are sent under Art. 17(4).
* Art. 18(1): operational plan agreed within 10 working days of the decision (point (a)),
  5 working days of the decision (point (b)), 5 working days of the agreement (point (d)); no
  period for point (c). Art. 18(2): contents, points (a) to (n). Art. 18(6): grounds for
  suspension or termination.
* Art. 19(6) and Annex I: asylum reserve pool of a minimum of 500 experts, by Member State
  (total 500); profiles decided by three-fourths. Art. 19(8): partial temporary exemption by
  three-fourths.
* Art. 20(2): Member States asked to deploy their experts within 10 working days. Art. 20(3):
  reserve pool deployed within 7 working days of the plan, for Art. 16(1)(b), (d) and Art. 22.
  Art. 20(4): the host Member State does not deploy its own fixed contribution. Art. 20(5):
  deployment of no less than 45 days unless a shorter duration is required.
* Art. 22(1): the Council (not the Commission), on a proposal of the Commission under
  Art. 15(7), may adopt an implementing act where the system is rendered ineffective with
  serious consequences for the CEAS and (a) disproportionate pressure without sufficient action
  or (b) non-compliance with the Commission recommendations of Art. 15(5). Art. 22(2): practical
  details within 3 working days of the Council decision, plan agreed within 3 working days of
  its submission. Art. 22(5): no exceptional situation may be invoked.
* Art. 40: one representative per Member State and two of the Commission with a vote; the UNHCR
  without a vote; 4-year renewable term. Art. 41(1)(a): budget by two-thirds; Art. 41(1)(b):
  annual activity report by 1 July. Art. 41(3): the Executive Board takes no decision requiring
  two-thirds or three-fourths. Art. 42(1): programming document by 30 November by two-thirds.
  Art. 43: Chairperson and Deputy elected by two-thirds, 4 years renewable once, ending with
  membership. Art. 44(4): at least two ordinary meetings a year; meetings at the request of
  one-third of the members. Art. 45(1) to (4): absolute majority of the members with the right
  to vote unless otherwise provided; the Executive Director does not vote.
* Art. 46: at least three candidates proposed by the Commission (46(2)); 5-year term (46(4));
  one extension of no more than 5 years on a Commission proposal (46(5)); no new selection after
  an extension (46(7)); removal only on a Commission proposal (46(8)); appointment, extension
  and removal by two-thirds (46(9)); information of the Parliament and the Council where the
  appointee is not the Parliament's preferred candidate (46(3)). Art. 48(2): Deputy Executive
  Director on a proposal of at least three candidates by the Executive Director, Art. 46(9)
  applying mutatis mutandis.
* Art. 49(1) and (5): the fundamental rights officer, appointed by the Management Board from
  candidates proposed by the Executive Director, consulted on operational plans, evaluations,
  the code of conduct and the curriculum. Art. 18(6)(c) requires consulting the officer.
* Art. 51(2) to (9): who may complain, admissibility, registration and forwarding, information
  of the complainant, follow-up by the Executive Director or the home Member State, removal of
  experts.
* Art. 70(1) and (2): report 3 months after the replacement of Regulation 604/2013; external
  evaluation by 20 January 2025 and every 5 years; continuation considered at every second
  evaluation (Art. 70(4)).
* Art. 73: entry into force on the twentieth day after publication (19 January 2022); Art. 2(1)
  point (q), Art. 14 and Art. 15(1) to (3) apply from 31 December 2023; Art. 15(4) to (8) and
  Art. 22 from the replacement of Regulation 604/2013, but not before 31 December 2023.

## Assumptions

* "A majority of two-thirds (three-fourths) of its members with the right to vote" means at
  least two-thirds (three-fourths) of all those members, rounded up; "absolute majority" means
  more than half of them (Art. 45(1)). The members with the right to vote are the 25 bound
  Member States and the two Commission representatives, 27 in all (Art. 40(1)); alternates vote
  in the absence of members (Art. 45(2)).
* Art. 44(4): "one-third of its members" is counted on a number of members given as input.
* Art. 14(7): "72 hours in advance" is read as at least 72 hours before the visit.
* Art. 15(1): the 5-year periods are read as every window of five consecutive calendar years
  starting from 2024, the first full year after 31 December 2023.
* Art. 15(4): the 15-day period applies to monitoring exercises initiated under Art. 15(2).
* Art. 16(4), 15(3) and 15(4): periods in days and months are computed with Regulation
  1182/71 (`EuLaw.Time.Reg1182_71.periodEnd`); working-day periods with `addWorkingDays`.
* Art. 20(2): the request is sent the day the plan is agreed ("as soon as") and the 10 working
  days run from it. Art. 22(2): the plan is submitted at the latest on the day the practical
  details are due ("in parallel").
* Art. 22(1): a Commission proposal "under Article 15(7)" is required in both cases (a) and (b),
  as the text says; whether it was made is an input.
* Art. 51: experts not employed by the Agency (Art. 19(1)(d)) and deployed by it are treated as
  experts "deployed by the Agency" (Art. 51(9)) and followed up by the Executive Director; the
  information of national fundamental rights bodies (Art. 51(4)(e)) is not modelled.
* Qualitative conditions (disproportionate pressure, serious consequences, substantiation) are
  Boolean inputs.

Not modelled: Arts. 1, 3 to 13 (information, training, country guidance), 21 (migration
management support teams), 23 to 39 (equipment, liability, costs, data protection, external
cooperation), 47, 50, 52 to 69 (budget, staff, transparency), 71 and 72.
-/

namespace EuLaw.Migration.EUAA

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions
open EuLaw.Competition.MergerProcedure (addWorkingDays addWorkingDays_add addWorkingDays_mono_days
  addWorkingDays_mono_start add_le_addWorkingDays)

/-! ## Dates (Art. 73, Art. 70) -/

/-- Art. 73: publication in OJ L 468 of 30 December 2021. -/
def published : Date := ⟨2021, 12, 30⟩

/-- Art. 73, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 73: the Regulation entered into force on 19 January 2022. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2022, 1, 19⟩ := by decide

/-- Art. 73, second paragraph: Art. 2(1)(q), Art. 14 and Art. 15(1) to (3) apply from
    31 December 2023. -/
def monitoringStart : Date := ⟨2023, 12, 31⟩

/-- Art. 73, second paragraph: Art. 15(4) to (8) and Art. 22 apply from the replacement of
    Regulation (EU) No 604/2013, or from 31 December 2023 if it is replaced before; `none` while
    it is not replaced. -/
def followUpStart (replaced : Option Date) : Option Date :=
  replaced.map (fun r => if r < monitoringStart then monitoringStart else r)

/-- Art. 73: groups of provisions with a deferred date of application. -/
inductive Provision where
  /-- Art. 2(1), point (q), Art. 14 and Art. 15(1), (2) and (3). -/
  | monitoring
  /-- Art. 15(4) to (8) and Art. 22. -/
  | followUp
  /-- Every other provision. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 73: whether a group of provisions applies on day `d`. -/
def applies (replaced : Option Date) (p : Provision) (d : Date) : Bool :=
  match p with
  | .monitoring => decide (monitoringStart ≤ d)
  | .followUp =>
    match followUpStart replaced with
    | none => false
    | some s => decide (s ≤ d)
  | .other => decide (entryIntoForce ≤ d)

/-- Art. 73: the follow-up provisions never apply before the monitoring provisions. -/
theorem followUp_implies_monitoring (replaced : Option Date) (d : Date)
    (h : applies replaced .followUp d = true) : applies replaced .monitoring d = true := by
  cases replaced with
  | none => simp [applies, followUpStart] at h
  | some r =>
    simp only [applies, followUpStart, Option.map, decide_eq_true_eq] at h ⊢
    by_cases hr : r < monitoringStart
    · simp only [hr, ite_true] at h; exact h
    · simp only [hr, ite_false] at h
      show monitoringStart.toDays ≤ d.toDays
      have h1 : ¬ r.toDays < monitoringStart.toDays := hr
      have h2 : r.toDays ≤ d.toDays := h
      omega

/-- Art. 70(1): the Commission reports three months after the replacement of Regulation (EU)
    No 604/2013. -/
def reviewReportDue (replaced : Date) : Date := replaced.addMonths 3

/-- Art. 70(2): the `k`-th independent external evaluation (`k = 0` the first) is commissioned
    by 20 January 2025 plus five years per evaluation. -/
def evaluationDue (k : Nat) : Date := ⟨2025 + 5 * k, 1, 20⟩

/-- Art. 70(4): continuation of the Agency is considered on every second evaluation (the second,
    the fourth, ...; `k` counts from 0). -/
def continuationConsidered (k : Nat) : Bool := k % 2 == 1

/-- Art. 41(1)(b): the consolidated annual activity report is sent by 1 July each year. -/
def activityReportDeadline (y : Nat) : Date := ⟨y, 7, 1⟩

/-- Art. 42(1), second subparagraph: the programming document is adopted by 30 November each
    year. -/
def programmingDeadline (y : Nat) : Date := ⟨y, 11, 30⟩

/-! ## Art. 2: tasks -/

/-- Art. 2(1), points (a) to (s): the tasks of the Agency. -/
inductive Task where
  /-- Art. 2(1)(a): practical cooperation and information exchange. -/
  | practicalCooperation
  /-- Art. 2(1)(b): information on the situation of asylum and the CEAS. -/
  | informationAnalysis
  /-- Art. 2(1)(c): support to Member States under the CEAS. -/
  | supportCEAS
  /-- Art. 2(1)(d): training and the European asylum curriculum. -/
  | training
  /-- Art. 2(1)(e): reports on third countries and countries of origin. -/
  | countryReports
  /-- Art. 2(1)(f): European networks on third-country information. -/
  | coiNetworks
  /-- Art. 2(1)(g): common analysis and guidance notes. -/
  | commonAnalysis
  /-- Art. 2(1)(h): the safe country concepts. -/
  | safeCountryConcepts
  /-- Art. 2(1)(i): operational and technical assistance. -/
  | operationalAssistance
  /-- Art. 2(1)(j): support under Regulation (EU) No 604/2013. -/
  | dublinSupport
  /-- Art. 2(1)(k): relocation or transfer within the Union. -/
  | relocation
  /-- Art. 2(1)(l): asylum support teams. -/
  | asylumSupportTeams
  /-- Art. 2(1)(m): the asylum reserve pool. -/
  | reservePool
  /-- Art. 2(1)(n): technical equipment and reserve pool experts. -/
  | equipment
  /-- Art. 2(1)(o): operational standards, indicators, guidelines and best practices. -/
  | operationalStandards
  /-- Art. 2(1)(p): liaison officers to Member States. -/
  | liaisonOfficers
  /-- Art. 2(1)(q): the monitoring of the CEAS. -/
  | monitoring
  /-- Art. 2(1)(r): the external dimension of the CEAS. -/
  | externalDimension
  /-- Art. 2(1)(s): resettlement. -/
  | resettlement
  deriving DecidableEq, Repr

/-- Art. 2(1): the point of each task. -/
def Task.point : Task → String
  | .practicalCooperation => "a" | .informationAnalysis => "b" | .supportCEAS => "c"
  | .training => "d" | .countryReports => "e" | .coiNetworks => "f" | .commonAnalysis => "g"
  | .safeCountryConcepts => "h" | .operationalAssistance => "i" | .dublinSupport => "j"
  | .relocation => "k" | .asylumSupportTeams => "l" | .reservePool => "m" | .equipment => "n"
  | .operationalStandards => "o" | .liaisonOfficers => "p" | .monitoring => "q"
  | .externalDimension => "r" | .resettlement => "s"

/-- Art. 2(1): all tasks, in the order of the points. -/
def allTasks : List Task :=
  [.practicalCooperation, .informationAnalysis, .supportCEAS, .training, .countryReports,
   .coiNetworks, .commonAnalysis, .safeCountryConcepts, .operationalAssistance, .dublinSupport,
   .relocation, .asylumSupportTeams, .reservePool, .equipment, .operationalStandards,
   .liaisonOfficers, .monitoring, .externalDimension, .resettlement]

/-- Art. 2(1): nineteen tasks, points (a) to (s). -/
theorem allTasks_length : allTasks.length = 19 := by decide

/-- Art. 2(1): every task is listed. -/
theorem allTasks_complete (t : Task) : t ∈ allTasks := by cases t <;> decide

/-- Art. 2(1) with Art. 73: the tasks applicable on day `d` (point (q) from 31 December
    2023). -/
def tasksAt (d : Date) : List Task :=
  allTasks.filter (fun t => t != .monitoring || decide (monitoringStart ≤ d))

/-! ## Member States bound and Annex I -/

/-- Recitals 62 and 63: Ireland and Denmark are not bound by the Regulation. -/
def bound : MemberState → Bool
  | .ireland | .denmark => false
  | _ => true

/-- Recitals 62 and 63: the Member States bound. -/
def boundStates : List MemberState := allStates.filter bound

/-- Recitals 62 and 63: 25 Member States are bound. -/
theorem boundStates_length : boundStates.length = 25 := by decide

/-- Art. 19(6) and Annex I: number of experts each Member State makes available to the asylum
    reserve pool (0 for the Member States not bound). -/
def reserveContribution : MemberState → Nat
  | .belgium => 15 | .bulgaria => 8 | .czechia => 8 | .germany => 86 | .estonia => 6
  | .greece => 25 | .spain => 46 | .france => 80 | .croatia => 5 | .italy => 40 | .cyprus => 3
  | .latvia => 5 | .lithuania => 6 | .luxembourg => 4 | .hungary => 10 | .malta => 4
  | .netherlands => 24 | .austria => 15 | .poland => 40 | .portugal => 7 | .romania => 20
  | .slovenia => 5 | .slovakia => 10 | .finland => 9 | .sweden => 19
  | .denmark => 0 | .ireland => 0

/-- Art. 19(6): the asylum reserve pool has a minimum of 500 experts. -/
def reservePoolMinimum : Nat := 500

/-- Annex I: sum of the contributions of a list of Member States. -/
def contributionOf (l : List MemberState) : Nat := (l.map reserveContribution).foldr (· + ·) 0

/-- Annex I: the contributions add up to the minimum of Art. 19(6), 500 experts. -/
theorem annexI_total : contributionOf allStates = reservePoolMinimum := by decide

/-- Annex I: only Member States bound contribute. -/
theorem unbound_contributes_nothing (s : MemberState) (h : bound s = false) :
    reserveContribution s = 0 := by
  cases s <;> first | rfl | (simp [bound] at h)

/-- Annex I: every Member State bound contributes at least three experts (Cyprus). -/
theorem bound_contributes (s : MemberState) (h : bound s = true) :
    3 ≤ reserveContribution s := by
  cases s <;> simp [bound, reserveContribution] at h ⊢

/-- Annex I, counterexample: contributions are not proportional to population; the
    Netherlands, more populous than Greece, contributes fewer experts. -/
theorem annexI_not_by_population :
    population2026 .greece < population2026 .netherlands ∧
      reserveContribution .netherlands < reserveContribution .greece := by decide

/-- Art. 20(4): reserve pool experts available for a deployment in `host`, which does not deploy
    its own fixed contribution. -/
def availableReserve (host : MemberState) : Nat :=
  contributionOf allStates - reserveContribution host

/-- Art. 19(8) and Art. 22(5): the contribution a Member State owes for a deployment, given the
    part from which the Management Board temporarily exempted it; under Art. 22 no exemption
    may be invoked. -/
def owedContribution (underArt22 : Bool) (s : MemberState) (exemptedPart : Nat) : Nat :=
  if underArt22 then reserveContribution s else reserveContribution s - exemptedPart

/-- Art. 22(5): under a Council decision the full Annex I contribution is owed. -/
theorem art22_full_contribution (s : MemberState) (e : Nat) :
    owedContribution true s e = reserveContribution s := rfl

/-- Art. 19(8): an exemption never raises the contribution. -/
theorem owed_le (b : Bool) (s : MemberState) (e : Nat) :
    owedContribution b s e ≤ reserveContribution s := by
  cases b <;> simp [owedContribution]

/-! ## Management Board (Arts. 40 to 46) -/

/-- Art. 40(1) and (2), Art. 44(2) and (6): participants in the Management Board. -/
inductive Participant where
  /-- Art. 40(1): the representative of a Member State (Denmark: Art. 44(6)). -/
  | memberState (s : MemberState)
  /-- Art. 40(1): one of the two Commission representatives. -/
  | commission
  /-- Art. 40(2): the representative of the UNHCR. -/
  | unhcr
  /-- Art. 44(2) and Art. 45(4): the Executive Director. -/
  | executiveDirector
  deriving DecidableEq, Repr

/-- Art. 40(1) and (2), Art. 45(4): who has the right to vote. -/
def Participant.votes : Participant → Bool
  | .memberState s => bound s
  | .commission => true
  | .unhcr => false
  | .executiveDirector => false

/-- Art. 40(1): the members with the right to vote, one per Member State bound plus two
    Commission representatives. -/
def votingMembers : Nat := boundStates.length + 2

/-- Art. 40(1): 27 members with the right to vote. -/
theorem votingMembers_eq : votingMembers = 27 := by decide

/-- Arts. 15(4), 19(6), 19(8), 41(1)(a), 42(1), 43(1), 45(1), 46(9): the majorities. -/
inductive Majority where
  /-- Art. 45(1): absolute majority of the members with the right to vote. -/
  | absolute
  /-- E.g. Art. 15(4) and 46(9): two-thirds of the members with the right to vote. -/
  | twoThirds
  /-- Art. 19(6) and (8): three-fourths of the members with the right to vote. -/
  | threeFourths
  deriving DecidableEq, Repr

/-- Art. 45(1) and the special majorities: number of favourable votes needed out of `n` members
    with the right to vote (more than half; two-thirds and three-fourths rounded up). -/
def Majority.required : Majority → Nat → Nat
  | .absolute, n => n / 2 + 1
  | .twoThirds, n => (2 * n + 2) / 3
  | .threeFourths, n => (3 * n + 3) / 4

/-- Art. 45: whether `votesFor` favourable votes out of `n` members carry majority `m`. -/
def passes (m : Majority) (n votesFor : Nat) : Bool := decide (m.required n ≤ votesFor)

/-- Art. 45(1), 15(4), 19(6): 14, 18 and 21 votes out of 27. -/
theorem required_27 :
    Majority.absolute.required votingMembers = 14 ∧ Majority.twoThirds.required votingMembers = 18
      ∧ Majority.threeFourths.required votingMembers = 21 := by decide

/-- Art. 45: more votes never defeat a decision. -/
theorem passes_mono {m : Majority} {n v w : Nat} (h : passes m n v = true) (hvw : v ≤ w) :
    passes m n w = true := by
  unfold passes at h ⊢
  exact decide_eq_true (Nat.le_trans (of_decide_eq_true h) hvw)

/-- Arts. 15(4) and 19(6): three-fourths is at least two-thirds. -/
theorem twoThirds_le_threeFourths (n : Nat) :
    Majority.twoThirds.required n ≤ Majority.threeFourths.required n := by
  simp only [Majority.required]; omega

/-- Art. 45(1): two-thirds is at least an absolute majority (with at least one member). -/
theorem absolute_le_twoThirds {n : Nat} (h : 1 ≤ n) :
    Majority.absolute.required n ≤ Majority.twoThirds.required n := by
  simp only [Majority.required]; omega

/-- Arts. 19(6) and 45: a three-fourths vote also carries an absolute majority. -/
theorem threeFourths_passes_absolute {n v : Nat} (hn : 1 ≤ n)
    (h : passes .threeFourths n v = true) : passes .absolute n v = true := by
  unfold passes at h ⊢
  have h1 := of_decide_eq_true h
  simp only [Majority.required] at h1 ⊢
  exact decide_eq_true (by omega)

/-- Arts. 15(4) and 19(6) to (8), 20(4), 41 to 43, 46, 48 and 49: decisions of the Management
    Board. -/
inductive Decision where
  /-- Art. 14(2): the common methodology of the monitoring mechanism. -/
  | monitoringMethodology
  /-- Art. 15(1): the monitoring programme. -/
  | monitoringProgramme
  /-- Art. 15(4): the recommendations after a monitoring exercise. -/
  | monitoringRecommendations
  /-- Art. 19(2): profiles and number of experts for asylum support teams. -/
  | supportTeamProfiles
  /-- Art. 19(6): profiles of the experts of the asylum reserve pool. -/
  | reservePoolProfiles
  /-- Art. 19(8): temporary exemption from part of the Annex I contribution. -/
  | reservePoolExemption
  /-- Art. 20(4): filling a shortage in the asylum reserve pool. -/
  | reserveShortage
  /-- Art. 41(1)(a): the annual budget. -/
  | budget
  /-- Art. 42(1): the programming document. -/
  | programmingDocument
  /-- Art. 43(1): election of the Chairperson or the Deputy Chairperson. -/
  | chairElection
  /-- Art. 46(9): appointment, extension or removal of the Executive Director. -/
  | executiveDirector
  /-- Art. 48(2) with Art. 46(9): the same for the Deputy Executive Director. -/
  | deputyExecutiveDirector
  /-- Art. 49(1): appointment of the fundamental rights officer. -/
  | fundamentalRightsOfficer
  deriving DecidableEq, Repr

/-- Art. 45(1) ("unless otherwise provided") and the special majorities. -/
def Decision.majority : Decision → Majority
  | .monitoringRecommendations => .twoThirds
  | .reservePoolProfiles => .threeFourths
  | .reservePoolExemption => .threeFourths
  | .budget => .twoThirds
  | .programmingDocument => .twoThirds
  | .chairElection => .twoThirds
  | .executiveDirector => .twoThirds
  | .deputyExecutiveDirector => .twoThirds
  | _ => .absolute

/-- Art. 45: whether the decision is adopted with `votesFor` of the 27 voting members. -/
def adopted (d : Decision) (votesFor : Nat) : Bool := passes d.majority votingMembers votesFor

/-- Art. 41(3): the Executive Board may not take, nor receive by delegation, decisions requiring
    two-thirds or three-fourths. -/
def executiveBoardMay (d : Decision) : Bool := d.majority == .absolute

/-- Art. 41(3): the Executive Board can never adopt monitoring recommendations. -/
theorem executiveBoard_no_recommendations : executiveBoardMay .monitoringRecommendations = false :=
  rfl

/-- Art. 44(4): an extra meeting may be requested by one-third of the `members`. -/
def meetingRequested (members requesting : Nat) : Bool := decide (members ≤ 3 * requesting)

/-- Art. 44(4): at least two ordinary meetings a year. -/
def ordinaryMeetingsOk (meetings : Nat) : Bool := decide (2 ≤ meetings)

/-- Art. 40(5): the 4-year term of a member, renewable. -/
def memberTermEnd (start : Date) : Date := start.addMonths 48

/-- Art. 43(2): the term of the Chairperson or Deputy Chairperson, 4 years, ending earlier with
    the membership of the Management Board. -/
def chairTermEnd (start : Date) (membershipEnds : Option Date) : Date :=
  match membershipEnds with
  | none => start.addMonths 48
  | some e => if e < start.addMonths 48 then e else start.addMonths 48

/-- Art. 43(2): the term is renewable once: a renewal is possible after one term only. -/
def chairMayRenew (termsServed : Nat) : Bool := termsServed == 1

/-! ## Executive Director (Arts. 46 and 48) -/

/-- Art. 46(2), (3) and (9): an appointment of the Executive Director. -/
structure Appointment where
  /-- Art. 46(2): number of candidates proposed by the Commission. -/
  candidates : Nat
  /-- Art. 46(2) and (3): the appointee is on the Commission's list. -/
  onList : Bool
  /-- Art. 46(3): the candidates made a statement before the Parliament's committee. -/
  heardByParliament : Bool
  /-- Art. 46(9): favourable votes in the Management Board. -/
  votesFor : Nat
  deriving DecidableEq, Repr

/-- Art. 46(2), (3) and (9): the appointment is valid. -/
def Appointment.valid (a : Appointment) : Bool :=
  decide (3 ≤ a.candidates) && a.onList && a.heardByParliament && adopted .executiveDirector a.votesFor

/-- Art. 46(3), fourth subparagraph: the Management Board must explain in writing to the
    Parliament and the Council when it appoints another than the preferred candidate. -/
def mustExplain (appointee : Nat) (preferred : Option Nat) : Bool :=
  match preferred with
  | some p => appointee != p
  | none => false

/-- Art. 46(4): the term of office is 5 years. -/
def edTermMonths : Nat := 60

/-- Art. 46(5) and (9): an extension is possible once, for no more than 5 years, on a Commission
    proposal, by two-thirds. -/
def mayExtend (alreadyExtended commissionProposal : Bool) (months votesFor : Nat) : Bool :=
  !alreadyExtended && commissionProposal && decide (months ≤ 60) &&
    adopted .executiveDirector votesFor

/-- Art. 46(4) and (5): the end of the term with an extension of `ext` months. -/
def edTermEnd (start : Date) (ext : Nat) : Date := start.addMonths (edTermMonths + ext)

/-- Art. 46(4) and (5): an Executive Director serves at most 10 years. -/
theorem edTotal_le (ext v : Nat) (h : mayExtend false true ext v = true) :
    edTermMonths + ext ≤ 120 := by
  simp only [mayExtend, Bool.not_false, Bool.true_and, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [edTermMonths]; omega

/-- Art. 46(7): an Executive Director whose term was extended may not take part in another
    selection procedure for the same post. -/
def mayReapply (extended : Bool) : Bool := !extended

/-- Art. 46(8) and (9): removal only on a Commission proposal, by two-thirds. -/
def mayRemove (commissionProposal : Bool) (votesFor : Nat) : Bool :=
  commissionProposal && adopted .executiveDirector votesFor

/-- Art. 46(8): no removal without a Commission proposal, whatever the vote. -/
theorem no_removal_without_proposal (v : Nat) : mayRemove false v = false := rfl

/-- Art. 48(2): the Deputy Executive Director is appointed on a proposal of at least three
    candidates by the Executive Director, by two-thirds (Art. 46(9) mutatis mutandis). -/
def deputyAppointmentValid (candidates votesFor : Nat) : Bool :=
  decide (3 ≤ candidates) && adopted .deputyExecutiveDirector votesFor

/-! ## Monitoring mechanism (Arts. 14 and 15) -/

/-- Art. 14(5) and (7): a short-notice visit is lawful only for the purposes of Art. 15(2) and
    when notified at least 72 hours before (times in hours). -/
def shortNoticeLawful (forArt15_2 : Bool) (noticeHour visitHour : Nat) : Bool :=
  forArt15_2 && decide (noticeHour + 72 ≤ visitHour)

/-- Art. 15(1): every window of five consecutive years from 2024 ending by `upTo` contains a
    year in which the Member State was monitored. -/
def monitoredEveryFiveYears (years : List Nat) (upTo : Nat) : Bool :=
  (List.range' 2024 (upTo - 2027)).all (fun w => years.any (fun m => decide (w ≤ m ∧ m ≤ w + 4)))

/-- Art. 15(3): last day for comments on the findings, 1 month from receipt. -/
def findingsCommentsEnd (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 1)

/-- Art. 15(4), first subparagraph: last day for comments on the draft recommendations, 1 month
    from receipt, 15 days where the exercise was initiated under Art. 15(2). -/
def draftCommentsEnd (hol : List Date) (receipt : Date) (art15_2 : Bool) : Nat :=
  periodEnd hol receipt (if art15_2 then .days 15 else .months 1)

/-- Art. 15(4), second subparagraph: the recommendations are adopted by two-thirds. -/
def recommendationsAdopted (votesFor : Nat) : Bool := adopted .monitoringRecommendations votesFor

/-- Art. 15(4): 18 of the 27 votes suffice, 17 do not. -/
theorem recommendations_threshold :
    recommendationsAdopted 18 = true ∧ recommendationsAdopted 17 = false := by decide

/-- Art. 15(5): the Commission adopts recommendations where the Member State did not implement
    the measures in time with serious consequences for the CEAS (from the date of Art. 73). -/
def commissionRecommendations (replaced : Option Date) (d : Date)
    (implementedInTime seriousConsequences : Bool) : Bool :=
  applies replaced .followUp d && !implementedInTime && seriousConsequences

/-- Art. 15(7): the Commission may propose a Council implementing act under Art. 22(1) where the
    Commission recommendations were not complied with after their time limit. -/
def councilProposalPossible (replaced : Option Date) (d : Date)
    (commissionRecsIssued compliedInTime : Bool) : Bool :=
  applies replaced .followUp d && commissionRecsIssued && !compliedInTime

/-! ## Operational and technical assistance (Arts. 16 to 20) -/

/-- Art. 16(1), points (a) to (e): bases of operational and technical assistance. -/
inductive Basis where
  /-- Art. 16(1)(a): request for the implementation of obligations under the CEAS. -/
  | requestCEAS
  /-- Art. 16(1)(b): request under disproportionate pressure. -/
  | requestPressure
  /-- Art. 16(1)(c): migration management support teams (Art. 21). -/
  | migrationManagement
  /-- Art. 16(1)(d): own initiative with the agreement of the Member State. -/
  | ownInitiative
  /-- Art. 16(1)(e): assistance under a Council decision under Art. 22. -/
  | councilDecision
  deriving DecidableEq, Repr

/-- Art. 19(6) and Art. 20(3): the asylum reserve pool is deployed for Art. 16(1)(b), (d) and
    Art. 22. -/
def Basis.usesReservePool : Basis → Bool
  | .requestPressure | .ownInitiative | .councilDecision => true
  | _ => false

/-- Art. 17(5): working days for the decision, 3, or 5 where experts are sent under
    Art. 17(4). -/
def decisionPeriod : Bool → Nat
  | false => 3
  | true => 5

/-- Art. 17(5): last day of the decision, counted from receipt of the request (Art. 16(1)(a) to
    (c)) or from the agreement of the Member State (Art. 16(1)(d)). -/
def decisionDay (hol : List Date) (start : Nat) (expertsSent : Bool) : Nat :=
  addWorkingDays hol start (decisionPeriod expertsSent)

/-- Art. 17(5) does not cover Art. 22 assistance, which follows Art. 22(2). -/
def decisionApplies : Basis → Bool
  | .councilDecision => false
  | _ => true

/-- Art. 18(1) and Art. 22(2): working days for agreeing the operational plan, from the decision
    (points (a) and (b)), the agreement of the Member State (point (c) of Art. 18(1)) or the
    submission of the plan (Art. 22(2)); no period for Art. 16(1)(c). -/
def planPeriod : Basis → Option Nat
  | .requestCEAS => some 10
  | .requestPressure => some 5
  | .migrationManagement => none
  | .ownInitiative => some 5
  | .councilDecision => some 3

/-- Art. 18(1) and Art. 22(2): last day for agreeing the operational plan. -/
def planDay (hol : List Date) (b : Basis) (start : Nat) : Option Nat :=
  (planPeriod b).map (addWorkingDays hol start)

/-- Art. 18(1): pressure cases have a shorter period than ordinary requests. -/
theorem planPeriod_pressure_lt :
    (planPeriod .requestPressure).getD 0 < (planPeriod .requestCEAS).getD 0 := by
  decide

/-- Art. 20(2): last day for the deployment of national experts, 10 working days from the
    request. -/
def nationalDeploymentDay (hol : List Date) (request : Nat) : Nat := addWorkingDays hol request 10

/-- Art. 20(3): last day for the deployment of the asylum reserve pool, 7 working days from the
    agreement on the operational plan. -/
def reserveDeploymentDay (hol : List Date) (planAgreed : Nat) : Nat :=
  addWorkingDays hol planAgreed 7

/-- Arts. 17(5), 18(1)(b) and 20(3): under disproportionate pressure, at the latest the reserve
    pool is deployed 15 working days after receipt of the request. -/
theorem pressure_chain (hol : List Date) (r : Nat) :
    reserveDeploymentDay hol (addWorkingDays hol (decisionDay hol r false) 5) =
      addWorkingDays hol r 15 := by
  show addWorkingDays hol (addWorkingDays hol (addWorkingDays hol r 3) 5) 7 = _
  rw [← addWorkingDays_add hol r 3 5, ← addWorkingDays_add hol r (3 + 5) 7]

/-- Arts. 17(4) and (5), 18(1)(b), 20(3): with an assessment by Agency experts, 17 working
    days. -/
theorem pressure_chain_experts (hol : List Date) (r : Nat) :
    reserveDeploymentDay hol (addWorkingDays hol (decisionDay hol r true) 5) =
      addWorkingDays hol r 17 := by
  show addWorkingDays hol (addWorkingDays hol (addWorkingDays hol r 5) 5) 7 = _
  rw [← addWorkingDays_add hol r 5 5, ← addWorkingDays_add hol r (5 + 5) 7]

/-- Arts. 17(5), 18(1)(a) and 20(2): for an ordinary request, national experts are deployed at
    the latest 23 working days after receipt. -/
theorem ceas_chain (hol : List Date) (r : Nat) :
    nationalDeploymentDay hol (addWorkingDays hol (decisionDay hol r false) 10) =
      addWorkingDays hol r 23 := by
  show addWorkingDays hol (addWorkingDays hol (addWorkingDays hol r 3) 10) 10 = _
  rw [← addWorkingDays_add hol r 3 10, ← addWorkingDays_add hol r (3 + 10) 10]

/-- Arts. 18(1)(c) and 20(3): on the Agency's initiative, the reserve pool is deployed at the
    latest 12 working days after the agreement of the Member State. -/
theorem ownInitiative_chain (hol : List Date) (a : Nat) :
    reserveDeploymentDay hol (addWorkingDays hol a 5) = addWorkingDays hol a 12 := by
  show addWorkingDays hol (addWorkingDays hol a 5) 7 = _
  rw [← addWorkingDays_add hol a 5 7]

/-- Arts. 17(5)(b) and 18(1)(c): both periods run from the agreement; the decision is due no
    later than the plan. -/
theorem ownInitiative_decision_le_plan (hol : List Date) (a : Nat) (e : Bool) :
    decisionDay hol a e ≤ addWorkingDays hol a 5 := by
  cases e <;> exact addWorkingDays_mono_days hol a (by decide)

/-- Art. 22(2): last day for determining the practical details, 3 working days from the Council
    decision. -/
def art22DetailsDay (hol : List Date) (adoption : Nat) : Nat := addWorkingDays hol adoption 3

/-- Art. 22(2): last day for agreeing the operational plan, 3 working days from its
    submission. -/
def art22PlanDay (hol : List Date) (submission : Nat) : Nat := addWorkingDays hol submission 3

/-- Art. 22(2) and (3) with Art. 20(3): if the plan is submitted on the last day for the details,
    the reserve pool is deployed at the latest 13 working days after the Council decision. -/
theorem art22_chain (hol : List Date) (c : Nat) :
    reserveDeploymentDay hol (art22PlanDay hol (art22DetailsDay hol c)) =
      addWorkingDays hol c 13 := by
  show addWorkingDays hol (addWorkingDays hol (addWorkingDays hol c 3) 3) 7 = _
  rw [← addWorkingDays_add hol c 3 3, ← addWorkingDays_add hol c (3 + 3) 7]

/-- Art. 20(3): a later plan never gives an earlier reserve deployment deadline. -/
theorem reserveDeployment_mono (hol : List Date) {p q : Nat} (h : p ≤ q) :
    reserveDeploymentDay hol p ≤ reserveDeploymentDay hol q :=
  addWorkingDays_mono_start hol h 7

/-- Art. 20(3): the reserve pool is deployed at least 7 days after the plan. -/
theorem reserveDeployment_after (hol : List Date) (p : Nat) :
    p + 7 ≤ reserveDeploymentDay hol p :=
  add_le_addWorkingDays hol p 7

/-- Art. 20(5): minimum duration of a deployment, 45 days unless the assistance is required for
    a shorter duration. -/
def minDeployment (required : Nat) : Nat := min 45 required

/-- Art. 20(5): the duration set by the home Member State complies. -/
def durationOk (days required : Nat) : Bool := decide (minDeployment required ≤ days)

/-- Art. 20(5): 45 days always comply. -/
theorem durationOk_45 (r : Nat) : durationOk 45 r = true := by
  unfold durationOk minDeployment
  exact decide_eq_true (Nat.min_le_left 45 r)

/-- Art. 16(4): last day for the evaluation reports, 60 days from the end of the measures. -/
def evaluationReportEnd (hol : List Date) (endOfMeasures : Date) : Nat :=
  periodEnd hol endOfMeasures (.days 60)

/-- Art. 18(2), points (a) to (n): contents of an operational plan. -/
inductive PlanElement where
  /-- Art. 18(2)(a): situation, modus operandi and objectives. -/
  | situation
  /-- Art. 18(2)(b): foreseeable duration. -/
  | duration
  /-- Art. 18(2)(c): location. -/
  | location
  /-- Art. 18(2)(d): logistical arrangements. -/
  | logistics
  /-- Art. 18(2)(e): tasks and responsibilities, including fundamental rights. -/
  | tasks
  /-- Art. 18(2)(f): instructions, databases and equipment. -/
  | instructions
  /-- Art. 18(2)(g): composition of the teams. -/
  | composition
  /-- Art. 18(2)(h): technical equipment. -/
  | technicalEquipment
  /-- Art. 18(2)(i): capacity building. -/
  | capacityBuilding
  /-- Art. 18(2)(j): tasks regarding applications, applicable law and liability. -/
  | applications
  /-- Art. 18(2)(k): reporting and evaluation scheme. -/
  | reporting
  /-- Art. 18(2)(l): cooperation with third countries and other bodies, where appropriate. -/
  | cooperation
  /-- Art. 18(2)(m): referral of vulnerable persons. -/
  | referral
  /-- Art. 18(2)(n): practical arrangements for the complaints mechanism of Art. 51. -/
  | complaints
  deriving DecidableEq, Repr

/-- Art. 18(2): the elements a plan must contain; point (l) only "where appropriate". -/
def requiredElements (cooperationAppropriate : Bool) : List PlanElement :=
  [.situation, .duration, .location, .logistics, .tasks, .instructions, .composition,
   .technicalEquipment, .capacityBuilding, .applications, .reporting] ++
  (if cooperationAppropriate then [.cooperation] else []) ++ [.referral, .complaints]

/-- Art. 18(2): the plan contains every required element. -/
def planComplete (cooperationAppropriate : Bool) (els : List PlanElement) : Bool :=
  (requiredElements cooperationAppropriate).all (fun e => els.contains e)

/-- Art. 18(6): grounds on which the Executive Director suspends or terminates a deployment. -/
structure SuspensionFacts where
  /-- Art. 18(6)(a): the conditions of Art. 16(2) are no longer fulfilled. -/
  conditionsGone : Bool
  /-- Art. 18(6)(b): the host Member State does not respect the plan. -/
  planNotRespected : Bool
  /-- Art. 18(6)(c): serious or persisting violations of fundamental rights or international
      protection obligations by the host Member State. -/
  seriousViolations : Bool
  /-- Art. 18(6)(c): the fundamental rights officer was consulted. -/
  froConsulted : Bool
  deriving DecidableEq, Repr

/-- Art. 18(6): the deployment must be suspended or terminated. -/
def mustSuspend (s : SuspensionFacts) : Bool :=
  s.conditionsGone || s.planNotRespected || (s.seriousViolations && s.froConsulted)

/-! ## Art. 22: Council intervention -/

/-- Art. 22(1): the facts for a Council implementing decision. -/
structure Art22Facts where
  /-- Art. 22(1): the system is rendered ineffective with serious consequences for the CEAS. -/
  ineffectiveSerious : Bool
  /-- Art. 22(1)(a): disproportionate pressure placing an exceptionally heavy and urgent demand. -/
  disproportionatePressure : Bool
  /-- Art. 22(1)(a): the Member State does not take sufficient action (including no request
      and no agreement under Art. 16(1)(a) to (d)). -/
  insufficientAction : Bool
  /-- Art. 22(1)(b): non-compliance with the Commission recommendations of Art. 15(5). -/
  ignoresCommissionRecs : Bool
  /-- Art. 22(1) with Art. 15(7): the Commission made a proposal. -/
  commissionProposal : Bool
  deriving DecidableEq, Repr

/-- Art. 22(1) with Art. 73: the Council may adopt the implementing decision. -/
def councilMayAdopt (replaced : Option Date) (d : Date) (f : Art22Facts) : Bool :=
  f.ineffectiveSerious && ((f.disproportionatePressure && f.insufficientAction) ||
    f.ignoresCommissionRecs) && f.commissionProposal && applies replaced .followUp d

/-- Art. 22(1): no Council decision without serious consequences for the CEAS. -/
theorem council_needs_serious (r : Option Date) (d : Date) (f : Art22Facts)
    (h : councilMayAdopt r d f = true) : f.ineffectiveSerious = true := by
  cases hs : f.ineffectiveSerious
  · simp [councilMayAdopt, hs] at h
  · rfl

/-- Art. 22(1): no Council decision without a Commission proposal. -/
theorem council_needs_proposal (r : Option Date) (d : Date) (f : Art22Facts)
    (h : councilMayAdopt r d f = true) : f.commissionProposal = true := by
  cases hs : f.commissionProposal
  · simp [councilMayAdopt, hs] at h
  · rfl

/-- Art. 73: Art. 22 does not apply while Regulation (EU) No 604/2013 is not replaced. -/
theorem council_not_before_replacement (d : Date) (f : Art22Facts) :
    councilMayAdopt none d f = false := by
  simp [councilMayAdopt, applies, followUpStart]

/-- Art. 22(1), non-vacuity: with a (hypothetical) replacement on 12 June 2026, pressure without
    sufficient action and a Commission proposal allow a Council decision. -/
theorem council_nonvacuous :
    ∃ f, councilMayAdopt (some ⟨2026, 6, 12⟩) ⟨2027, 2, 1⟩ f = true :=
  ⟨⟨true, true, true, false, true⟩, by decide⟩

/-- Art. 22(1)(a), counterexample: disproportionate pressure alone is not enough when the Member
    State takes sufficient action and complies with the Commission recommendations. -/
theorem pressure_alone_insufficient :
    councilMayAdopt (some ⟨2026, 6, 12⟩) ⟨2027, 2, 1⟩ ⟨true, true, false, false, true⟩ = false := by
  decide

/-! ## Fundamental rights officer and complaints (Arts. 49 and 51) -/

/-- Art. 49(5): matters on which the fundamental rights officer is consulted. -/
inductive FROConsultation where
  /-- Art. 49(5) and Art. 18: operational plans. -/
  | operationalPlan
  /-- Art. 49(5) and Art. 16(4): evaluation of operational and technical assistance. -/
  | evaluation
  /-- Art. 49(5) and Art. 58: the code of conduct. -/
  | codeOfConduct
  /-- Art. 49(5) and Art. 8(3): the European asylum curriculum. -/
  | curriculum
  deriving DecidableEq, Repr

/-- Art. 49(1) and Art. 45(1): the fundamental rights officer is appointed from candidates
    proposed by the Executive Director, by an absolute majority. -/
def froAppointmentValid (proposedByED : Bool) (votesFor : Nat) : Bool :=
  proposedByED && adopted .fundamentalRightsOfficer votesFor

/-- Art. 19(1) and Art. 51: the kind of expert a complaint concerns. -/
inductive ExpertKind where
  /-- Art. 19(1)(a): a member of the Agency's own staff. -/
  | agencyStaff
  /-- Art. 19(1)(b): an expert from a Member State. -/
  | memberStateExpert
  /-- Art. 19(1)(c): an expert seconded by a Member State to the Agency. -/
  | seconded
  /-- Art. 19(1)(d): another expert not employed by the Agency. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 51(3): grounds of inadmissibility of a complaint. -/
inductive Defect where
  | anonymous | abusive | malicious | frivolous | vexatious | hypothetical | inaccurate
  deriving DecidableEq, Repr

/-- Art. 51(2) and (3): a complaint. -/
structure Complaint where
  /-- Art. 51(2): the person concerned is directly affected (filed by that person or a party
      representing that person). -/
  directlyAffected : Bool
  /-- Art. 51(2): the complaint concerns the actions of an expert in an asylum support team. -/
  supportTeamExpert : Bool
  /-- Art. 51(2): submitted in writing. -/
  inWriting : Bool
  /-- Art. 51(3): substantiated and involving concrete fundamental rights violations. -/
  substantiated : Bool
  /-- Art. 51(3): the complaint challenges a national decision on an individual application. -/
  challengesNationalDecision : Bool
  /-- Art. 51(3): other grounds of inadmissibility present. -/
  defects : List Defect
  /-- Art. 51(6), (8) and (9): the expert concerned. -/
  expert : ExpertKind
  deriving DecidableEq, Repr

/-- Art. 51(2): who may complain, and how. -/
def Complaint.receivable (c : Complaint) : Bool :=
  c.directlyAffected && c.supportTeamExpert && c.inWriting

/-- Art. 51(3): admissibility. -/
def Complaint.admissible (c : Complaint) : Bool :=
  c.receivable && c.substantiated && !c.challengesNationalDecision && c.defects.isEmpty

/-- Art. 51(3): a complaint against a national decision on an application is inadmissible. -/
theorem challenge_inadmissible (c : Complaint) (h : c.challengesNationalDecision = true) :
    c.admissible = false := by
  simp [Complaint.admissible, h]

/-- Art. 51(3): an anonymous (or otherwise defective) complaint is inadmissible. -/
theorem defect_inadmissible (c : Complaint) (d : Defect) (h : d ∈ c.defects) :
    c.admissible = false := by
  cases hd : c.defects with
  | nil => rw [hd] at h; cases h
  | cons x xs => simp [Complaint.admissible, hd]

/-- Art. 51(2) and (3), non-vacuity: a written, substantiated complaint by a person directly
    affected by a seconded expert is admissible. -/
theorem complaint_nonvacuous : ∃ c : Complaint, c.admissible = true :=
  ⟨⟨true, true, true, true, false, [], .seconded⟩, by decide⟩

/-- Art. 51(4) and (8): recipients of a registered complaint. -/
inductive Recipient where
  /-- Art. 51(4)(c): all registered complaints go to the Executive Director. -/
  | executiveDirector
  /-- Art. 51(4)(d): complaints concerning Member State experts go to the home Member State. -/
  | homeMemberState
  deriving DecidableEq, Repr

/-- Art. 51(8): experts for whom the home Member State is responsible, including seconded
    national experts. -/
def ExpertKind.national : ExpertKind → Bool
  | .memberStateExpert | .seconded => true
  | _ => false

/-- Art. 51(4)(b) to (d): where the fundamental rights officer forwards a complaint; nowhere if
    it is inadmissible. -/
def forwardedTo (c : Complaint) : List Recipient :=
  if c.admissible then
    .executiveDirector :: (if c.expert.national then [.homeMemberState] else [])
  else []

/-- Art. 51(4)(c): every admissible complaint reaches the Executive Director. -/
theorem admissible_reaches_ED (c : Complaint) (h : c.admissible = true) :
    Recipient.executiveDirector ∈ forwardedTo c := by
  simp [forwardedTo, h]

/-- Art. 51(5): what the complainant is told. -/
inductive Notice where
  /-- Art. 51(5): registration, assessment initiated, response to follow. -/
  | registered
  /-- Art. 51(5): reasons for inadmissibility and, where possible, other options. -/
  | inadmissibleWithReasons
  deriving DecidableEq, Repr

/-- Art. 51(5): the notice to the complainant. -/
def notice (c : Complaint) : Notice :=
  if c.admissible then .registered else .inadmissibleWithReasons

/-- Art. 51(6) and (8): who ensures follow-up of a registered complaint. -/
def followUpBy (k : ExpertKind) : Recipient :=
  if k.national then .homeMemberState else .executiveDirector

/-- Art. 51(9): action where the expert is found to have violated fundamental rights. -/
inductive Removal where
  /-- Art. 51(9), first sentence: the Executive Director requests the Member State to remove
      the expert immediately. -/
  | requestMemberState
  /-- Art. 51(9), second sentence: the Executive Director removes the expert. -/
  | removeDirectly
  deriving DecidableEq, Repr

/-- Art. 51(9): the removal route. -/
def removal (k : ExpertKind) : Removal :=
  if k.national then .requestMemberState else .removeDirectly

end EuLaw.Migration.EUAA
