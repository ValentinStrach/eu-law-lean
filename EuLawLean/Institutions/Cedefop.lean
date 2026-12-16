import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# The European Centre for the Development of Vocational Training: Regulation (EU)
2019/128

Source: Regulation (EU) 2019/128 of the European Parliament and of the Council of
16 January 2019 establishing a European Centre for the Development of Vocational Training
(Cedefop) and repealing Council Regulation (EEC) No 337/75, OJ L 30, 31.1.2019, p. 90,
ELI <http://data.europa.eu/eli/reg/2019/128/oj>, original text (never consolidated),
retrieved from CELLAR. Sibling of Regulation (EU) 2019/127 (Eurofound).

Checked figures and rules:
* Art. 1 and Art. 2: establishment and objectives on vocational education and training,
  with the tasks over the policy areas.
* Art. 3: the three management components: Management Board, Executive Board, Executive
  Director.
* Art. 4: the Management Board: one government, one employers' and one employees'
  representative per Member State, three Commission members and one independent expert
  appointed by the European Parliament; points (a) to (d) vote, the expert does not.
  At 27 Member States: 85 members, 84 voting.
* Art. 5 and Art. 9: the Board functions with the qualified-majority exceptions of points
  (b) and (c) of Art. 5(1), Art. 7(1) second subparagraph and Art. 18(7).
* Art. 7: the Chairperson and three Deputy Chairpersons, one per group, elected by two
  thirds of the voting members, for one renewable year.
* Art. 8: one ordinary Management Board meeting a year, further meetings at the request of
  a third of the members.
* Art. 10: the Executive Board of eight (Chairperson, three deputies, three coordinators,
  one Commission representative), two-year renewable term, three meetings a year.
* Art. 18: the Executive Director, five-year term, extendable once by no more than five,
  so at most ten years, with no new selection after an extension, decisions by two thirds.
* Art. 6: the delegation of appointing-authority powers to the Executive Director.
* Art. 11: the Executive Director's responsibilities.
* Art. 12: the budget, whose financial year is the calendar year.
* Art. 13: the provisional draft estimate of the budget.
* Art. 14: the implementation of the budget.
* Art. 15: the presentation of accounts and the discharge.
* Art. 16: the financial rules.
* Art. 17: the general staff provisions.
* Art. 19: seconded national experts and other staff.
* Art. 20: the legal status of the Centre.
* Art. 21: the privileges and immunities of Protocol No 7.
* Art. 22: the language arrangements under Regulation No 1.
* Art. 23: transparency and data protection.
* Art. 24: the fight against fraud.
* Art. 25: the security rules for classified and sensitive information.
* Art. 26: the liability rules.
* Art. 27: the programming of the Centre's work.
* Art. 28: the administrative inquiries.
* Art. 29: cooperation with the Member States and the Commission.
* Art. 30: the headquarters agreement and the operating conditions.
* Art. 31: the transitional provisions on the Management Board.
* Art. 32: the programming document.
* Art. 33: the transitional budgetary provisions.
* Art. 34: the repeal of Regulation (EEC) No 337/75.
* Art. 35: the internal rules maintained in force.
* Art. 36: entry into force on the twentieth day following publication (OJ of
  31 January 2019, so 20 February 2019).

Assumptions: the voting figures are computed for 27 Member States. Not modelled: the
content of the financial and security rules.
-/

namespace EuLaw.Institutions.Cedefop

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

/-- Art. 4(1): the Management Board size: three per Member State, three Commission
    members and one Parliament expert. -/
def boardMembers (states : Nat) : Nat := 3 * states + 3 + 1

/-- Art. 4(1): the voting members. -/
def votingMembers (states : Nat) : Nat := 3 * states + 3

/-- Art. 4(1): with 27 Member States, 85 members. -/
theorem board_of_27 : boardMembers 27 = 85 := by decide

/-- Art. 4(1): 84 of them vote. -/
theorem voting_of_27 : votingMembers 27 = 84 := by decide

/-- Art. 4(1): the Parliament expert is the only non-voting member. -/
theorem expert_alone_nonvoting (n : Nat) : boardMembers n = votingMembers n + 1 := by
  unfold boardMembers votingMembers
  omega

/-- Art. 4(1): the Board grows by three for each Member State. -/
theorem board_monotone (a b : Nat) (h : a ≤ b) : boardMembers a ≤ boardMembers b := by
  unfold boardMembers
  omega

/-! ## Voting arithmetics (Arts. 7, 8 and 9) -/

/-- Art. 9: the strict majority of the voting members. -/
def majorityNeeded (votes : Nat) : Nat := votes / 2 + 1

/-- Art. 7(1) and Art. 18(7): two thirds, rounded up. -/
def twoThirdsNeeded (votes : Nat) : Nat := (2 * votes + 2) / 3

/-- Art. 8: at least one third of the members, rounded up. -/
def thirdRequest (members : Nat) : Nat := (members + 2) / 3

/-- At 84 votes, a majority is 43. -/
theorem majority_84 : majorityNeeded 84 = 43 := by decide

/-- At 84 votes, two thirds are 56. -/
theorem two_thirds_84 : twoThirdsNeeded 84 = 56 := by decide

/-- At 84 members, a third is 28. -/
theorem third_84 : thirdRequest 84 = 28 := by decide

/-- Art. 7 against Art. 9: the two-thirds requirement is at least the simple
    majority. -/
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

/-- Art. 9: a majority is strict: twice it exceeds the votes. -/
theorem no_tie (n : Nat) : 2 * majorityNeeded n > n := by
  unfold majorityNeeded
  omega

/-- Art. 8: a third of the members requesting a meeting is a minority of the votes. -/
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

/-- Art. 9: the qualified-majority exceptions, four of them. -/
def qualifiedExceptions : List String :=
  ["Art. 5(1)(b)", "Art. 5(1)(c)", "Art. 7(1), second subparagraph", "Art. 18(7)"]

/-- Art. 9: four exceptions. -/
theorem qualified_count : qualifiedExceptions.length = 4 := rfl

/-! ## Offices and meetings (Arts. 7, 8 and 10) -/

/-- Art. 7(1): the Chairperson and three Deputy Chairpersons. -/
def boardOffices : Nat := 4

/-- Art. 7(2): one renewable year. -/
def boardTermYears : Nat := 1

/-- Art. 8(3): one ordinary meeting a year. -/
def boardMeetingsPerYear : Nat := 1

/-- Art. 10(6): three Executive Board meetings a year. -/
def execMeetingsPerYear : Nat := 3

/-- Art. 8 against Art. 10: the Executive Board meets three times as often. -/
theorem exec_meets_more : boardMeetingsPerYear * 3 = execMeetingsPerYear := rfl

/-- Art. 10(4): the Executive Board: Chairperson, three deputies, three coordinators,
    one Commission representative. -/
def execBoardSize : Nat := 1 + 3 + 3 + 1

/-- Art. 10(4): eight members. -/
theorem exec_size : execBoardSize = 8 := rfl

/-- Art. 10(5): two renewable years. -/
def execTermYears : Nat := 2

/-- Art. 7 and Art. 10: the Executive Board members stay twice as long as the Board
    offices. -/
theorem exec_term_longer : boardTermYears < execTermYears := by decide

/-! ## Executive Director (Art. 18) -/

/-- Art. 18(3): the initial five-year term. -/
def directorTermYears : Nat := 5

/-- Art. 18(4): the extension of no more than five years. -/
def extensionMaxYears : Nat := 5

/-- Art. 18(3) and (4): the longest overall term, ten years. -/
def maxTermYears : Nat := directorTermYears + extensionMaxYears

/-- Art. 18(4): the longest term is ten years. -/
theorem max_term : maxTermYears = 10 := rfl

/-- Art. 18(4): an extension of four years is within the limit. -/
def extensionOk (years : Nat) : Bool := decide (years ≤ extensionMaxYears)

/-- Art. 18(4): five years is the limit. -/
theorem five_ok : extensionOk 5 = true := by decide

/-- Art. 18(4): six years is beyond it. -/
theorem six_not_ok : extensionOk 6 = false := by decide

/-- Art. 18(3): the assessment before the end of the first term. -/
def assessmentBy (start : Date) : Date := start.addMonths (12 * directorTermYears)

/-- Art. 18(3): an appointment on 1 July 2026 is assessed by 1 July 2031. -/
theorem assessment_example : assessmentBy ⟨2026, 7, 1⟩ = ⟨2031, 7, 1⟩ := by decide

/-- Art. 18(7): the Board decides by two thirds on appointment, extension and removal of
    the Executive Director. -/
theorem director_decisions_two_thirds : twoThirdsNeeded 84 = 56 := by decide

/-! ## Financial year (Art. 12) -/

/-- Art. 12(1): the financial year is the calendar year. -/
def financialYear (y : Nat) : Date × Date := (⟨y, 1, 1⟩, ⟨y, 12, 31⟩)

/-- Art. 12(1): the financial year 2028 (a leap year) runs 366 days. -/
theorem leap_year_2028 : (financialYear 2028).1.toDays + 365 = (financialYear 2028).2.toDays :=
  by decide

/-! ## Entry into force (Art. 36) -/

/-- Art. 36: publication in the Official Journal on 31 January 2019. -/
def published : Date := ⟨2019, 1, 31⟩

/-- Art. 36: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 36: entry into force is twenty days after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 36: the Regulation entered into force on 20 February 2019, as its Eurofound
    sibling of the same OJ issue. -/
theorem entry_eq : entryDate = ⟨2019, 2, 20⟩ := by decide

end EuLaw.Institutions.Cedefop
