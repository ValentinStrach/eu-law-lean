import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# The European Foundation for the Improvement of Living and Working Conditions
(Eurofound): Regulation (EU) 2019/127

Source: Regulation (EU) 2019/127 of the European Parliament and of the Council of
16 January 2019 establishing the European Foundation for the improvement of living and
working conditions (Eurofound), and repealing Council Regulation (EEC) No 1365/75,
OJ L 30, 31.1.2019, p. 74, ELI <http://data.europa.eu/eli/reg/2019/127/oj>, original text
(never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: establishment (headquarters in Dublin under Art. 31) and objectives: improving
  living and working conditions, contributing to the planning and design of better
  policies.
* Art. 2: the tasks over the policy areas, with dissemination.
* Art. 3: three management components: Management Board, Executive Board, Executive
  Director.
* Art. 4: the Management Board: one government, one employers' and one employees'
  representative per Member State, three Commission members and one independent expert
  appointed by the European Parliament; points (a) to (d) vote, the expert does not.
  At 27 Member States this is 85 members, 84 with the right to vote.
* Art. 5: the functions of the Management Board, with the qualified-majority exceptions
  of points (b) and (c).
* Art. 6: the Board delegates appointing-authority powers to the Executive Director and
  may suspend the delegation in exceptional circumstances.
* Art. 11: the Executive Director manages Eurofound, is independent and reports to the
  European Parliament.
* Art. 12: Advisory Committees for the quality of the research.
* Art. 13: the financial year is the calendar year and the budget is balanced; the Union
  contribution is its main revenue.
* Arts. 14 to 17: the budget cycle: provisional draft estimate, adoption by the Board,
  implementation by the Executive Director, accounts and discharge, financial rules.
* Art. 18: the Staff Regulations and the Conditions of Employment of Other Servants
  apply.
* Art. 7: the Chairperson and three Deputy Chairpersons, one from each of the government,
  employers, employees and Commission groups, elected by two thirds of the voting
  members, for one renewable year.
* Art. 8: one ordinary Management Board meeting a year; further meetings on the
  Chairperson's initiative, at the Commission's request or that of at least one third of
  the members; the Executive Director takes part without a vote.
* Art. 9: the default majority of the voting members, each having one vote; the
  qualified-majority exceptions are those of Art. 5(1)(b) and (c), Art. 7(1), second
  subparagraph, and Art. 19(7).
* Art. 10: the Executive Board of eight: the Chairperson, the three Deputy Chairpersons,
  the coordinators of the three groups and one Commission representative; two-year
  renewable term; three meetings a year.
* Art. 19: the Executive Director, a temporary agent, appointed from Commission-proposed
  candidates after an open procedure and a Parliament exchange, for five years with an
  assessment before the end.
* Art. 20: seconded national experts.
* Arts. 21 to 27: legal status, privileges (Protocol No 7), languages, transparency and
  data protection, fraud (OLAF), security, liability.
* Arts. 28 to 32: programming (single programming document), inquiries, cooperation with
  Member States, headquarters agreement.
* Arts. 33 to 36: transitional provisions, repeal of Regulation 1365/75, maintenance of
  internal rules.
* Art. 37: entry into force on the twentieth day following publication (OJ of
  31 January 2019, so 20 February 2019).

Assumptions: the voting figures are computed for 27 Member States. Not modelled: the
content of the financial and security rules.
-/

namespace EuLaw.Institutions.Eurofound

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Structure and composition (Arts. 3 and 4) -/

/-- Art. 3: the three management components. -/
inductive Component where
  | managementBoard
  | executiveBoard
  | executiveDirector
  deriving DecidableEq, Repr

/-- Art. 3: three components. -/
def components : List Component := [.managementBoard, .executiveBoard, .executiveDirector]

/-- Art. 3: three. -/
theorem component_count : components.length = 3 := rfl

/-- Art. 4: the three Member State groups, each with one member per State. -/
inductive StateGroup where
  | governments
  | employers
  | employees
  deriving DecidableEq, Repr

/-- Art. 4: three groups per Member State. -/
def stateGroups : List StateGroup := [.governments, .employers, .employees]

/-- Art. 4: three. -/
theorem state_group_count : stateGroups.length = 3 := rfl

/-- Art. 4: the size of the Management Board by number of Member States: three per
    State, three Commission members and one Parliament expert. -/
def boardMembers (states : Nat) : Nat := 3 * states + 3 + 1

/-- Art. 4: the voting members: the State members and the Commission members, not the
    Parliament expert. -/
def votingMembers (states : Nat) : Nat := 3 * states + 3

/-- Art. 4: with 27 Member States the Board has 85 members. -/
theorem board_of_27 : boardMembers 27 = 85 := by decide

/-- Art. 4: 84 of them vote. -/
theorem voting_of_27 : votingMembers 27 = 84 := by decide

/-- Art. 4: the Parliament expert is the only non-voting member. -/
theorem expert_alone_nonvoting (n : Nat) : boardMembers n = votingMembers n + 1 := by
  unfold boardMembers votingMembers
  omega

/-- Art. 4: the Board grows by three for each Member State. -/
theorem board_monotone (a b : Nat) (h : a ≤ b) : boardMembers a ≤ boardMembers b := by
  unfold boardMembers
  omega

/-! ## Voting arithmetics (Arts. 7, 8 and 9) -/

/-- Art. 9: the strict majority of the voting members. -/
def majorityNeeded (votes : Nat) : Nat := votes / 2 + 1

/-- Art. 7(1): two thirds of the voting members, rounded up. -/
def twoThirdsNeeded (votes : Nat) : Nat := (2 * votes + 2) / 3

/-- Art. 8: at least one third of the members to request a meeting, rounded up. -/
def thirdRequest (members : Nat) : Nat := (members + 2) / 3

/-- With 84 votes, a majority is 43. -/
theorem majority_84 : majorityNeeded 84 = 43 := by decide

/-- With 84 votes, two thirds are 56. -/
theorem two_thirds_84 : twoThirdsNeeded 84 = 56 := by decide

/-- With 84 members, a third is 28. -/
theorem third_84 : thirdRequest 84 = 28 := by decide

/-- Art. 7(1) against Art. 9: the two-thirds requirement of the election is at least the
    simple majority. -/
theorem majority_weaker (n : Nat) (h : 1 ≤ n) : majorityNeeded n ≤ twoThirdsNeeded n := by
  unfold majorityNeeded twoThirdsNeeded
  have hn : n = 2 * (n / 2) + n % 2 := by
    have := Nat.div_add_mod n 2
    omega
  have hr : n % 2 ≤ 1 := by
    have h2 : n % 2 < 2 := Nat.mod_lt n (Nat.zero_lt_succ 1)
    omega
  have hm : 2 * n + 2 = 3 * ((2 * n + 2) / 3) + (2 * n + 2) % 3 := by
    have := Nat.div_add_mod (2 * n + 2) 3
    omega
  have hr3 : (2 * n + 2) % 3 ≤ 2 := by
    have h3 : (2 * n + 2) % 3 < 3 := Nat.mod_lt _ (Nat.zero_lt_succ 2)
    omega
  omega

/-- At 84 votes the two-thirds threshold is strictly higher. -/
theorem two_thirds_strict_84 : majorityNeeded 84 < twoThirdsNeeded 84 := by decide

/-- Art. 9: a simple majority is a strict majority: 42 votes are not enough at 84. -/
theorem no_tie (n : Nat) : 2 * majorityNeeded n > n := by
  unfold majorityNeeded
  omega

/-- Art. 8: a third of the members requesting the meeting is a minority of the votes. -/
theorem third_is_minority (n : Nat) (h : 0 < n) : thirdRequest n ≤ majorityNeeded n := by
  unfold thirdRequest majorityNeeded
  have hn : n = 2 * (n / 2) + n % 2 := by
    have := Nat.div_add_mod n 2
    omega
  have hr : n % 2 ≤ 1 := by
    have h2 : n % 2 < 2 := Nat.mod_lt n (Nat.zero_lt_succ 1)
    omega
  have hm : n + 2 = 3 * ((n + 2) / 3) + (n + 2) % 3 := by
    have := Nat.div_add_mod (n + 2) 3
    omega
  have hr3 : (n + 2) % 3 ≤ 2 := by
    have h3 : (n + 2) % 3 < 3 := Nat.mod_lt _ (Nat.zero_lt_succ 2)
    omega
  omega

/-- Art. 9: the qualified-majority exceptions to the default majority, four of them. -/
def qualifiedExceptions : List String :=
  ["Art. 5(1)(b)", "Art. 5(1)(c)", "Art. 7(1), second subparagraph", "Art. 19(7)"]

/-- Art. 9: four exceptions. -/
theorem qualified_count : qualifiedExceptions.length = 4 := rfl

/-! ## Financial year (Art. 13) -/

/-- Art. 13(1): the financial year is the calendar year. -/
def financialYear (y : Nat) : Date × Date := (⟨y, 1, 1⟩, ⟨y, 12, 31⟩)

/-- Art. 13(1): the financial year 2026 runs 365 days from 1 January to 31 December
    (2026 is not a leap year). -/
theorem calendar_year_2026 : (financialYear 2026).1.toDays + 364 = (financialYear 2026).2.toDays :=
  by decide

/-- Art. 13(2): the budget is balanced when revenue equals expenditure. -/
def balanced (revenue expenditure : Nat) : Bool := revenue == expenditure

/-- Art. 13(2): a deficit is not balanced. -/
theorem deficit_not_balanced (r e : Nat) (h : r < e) : balanced r e = false := by
  unfold balanced
  simp
  omega

/-- Art. 13(2): equal revenue and expenditure is balanced. -/
theorem balanced_example : balanced 100 100 = true := rfl

/-! ## Offices and meetings (Arts. 7, 8 and 10) -/

/-- Art. 7(1): the offices of the Board, the Chairperson and three deputies. -/
def boardOffices : Nat := 4

/-- Art. 7(1): one office per group, Chairperson and deputies together. -/
theorem offices_match_groups : boardOffices = stateGroups.length + 1 := rfl

/-- Art. 7(2): the term of the offices, one renewable year. -/
def boardTermYears : Nat := 1

/-- Art. 8(3): the ordinary meetings of the Management Board in a year. -/
def boardMeetingsPerYear : Nat := 1

/-- Art. 10(6): the meetings of the Executive Board in a year. -/
def execMeetingsPerYear : Nat := 3

/-- Art. 10(6) against Art. 8(3): the Executive Board meets three times more often. -/
theorem exec_meets_more :
    boardMeetingsPerYear * 3 = execMeetingsPerYear := rfl

/-- Art. 10(4): the Executive Board: Chairperson, three Deputy Chairpersons, three
    coordinators and one Commission representative. -/
def execBoardSize : Nat := 1 + 3 + 3 + 1

/-- Art. 10(4): eight members. -/
theorem exec_size : execBoardSize = 8 := rfl

/-- Art. 10(4): the Executive Board is smaller than the Management Board at 27
    States. -/
theorem exec_smaller : execBoardSize < boardMembers 27 := by decide

/-- Art. 10(5): the term of the Executive Board, two renewable years. -/
def execTermYears : Nat := 2

/-- Art. 7 and Art. 10: the Executive Board members stay twice as long as the Board offices. -/
theorem exec_term_longer : boardTermYears < execTermYears := by decide

/-! ## Executive Director (Art. 19) -/

/-- Art. 19(3): the five-year term of the Executive Director. -/
def directorTermYears : Nat := 5

/-- Art. 19(3): the term is finite and positive, and longer than the Board offices. -/
theorem director_term : 0 < directorTermYears ∧ boardTermYears < directorTermYears := by
  decide

/-- Art. 19(3): the assessment before the end of the term, at its last day. -/
def directorAssessmentBy (start : Date) : Date := start.addMonths (12 * directorTermYears)

/-- Art. 19(3): an appointment on 1 July 2025 is assessed by 1 July 2030. -/
theorem assessment_example :
    directorAssessmentBy ⟨2025, 7, 1⟩ = ⟨2030, 7, 1⟩ := by decide

/-! ## Entry into force (Art. 37) -/

/-- Art. 37: publication in the Official Journal on 31 January 2019. -/
def published : Date := ⟨2019, 1, 31⟩

/-- Art. 37: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 37: entry into force is twenty days after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 37: the Regulation entered into force on 20 February 2019. -/
theorem entry_eq : entryDate = ⟨2019, 2, 20⟩ := by decide

end EuLaw.Institutions.Eurofound
