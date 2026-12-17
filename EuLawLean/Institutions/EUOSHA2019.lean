import EuLawLean.Time.Calendar

/-!
# Regulation (EU) 2019/126: EU-OSHA

Source: Regulation (EU) 2019/126 of the European Parliament and of the Council of 16 January
2019 establishing the European Agency for Safety and Health at Work (EU-OSHA), OJ L 30,
31.1.2019, p. 58, ELI <http://data.europa.eu/eli/reg/2019/126/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32019R0126>) on 17 December 2026.

## Legal status on 17 December 2026

* In force (the establishing regulation of the Agency).

## Provisions modelled

* Art. 4(1): the Management Board composition as a function of the number of Member States -
  one government, one employers' and one employees' representative per Member State, three
  Commission members, all with a vote, and one independent expert appointed by the European
  Parliament without a vote. The 27-State figures are computed (81 group members, 84 voting,
  85 in all, exactly one non-voting member), and the expert is proved non-voting while a
  Commission member votes.
* Art. 4(5): the four-year renewable term of office.
* Art. 7: the Chairperson elected by two thirds of the voting members - with 84 votes, exactly
  56 is a two-thirds majority (3 x 56 = 2 x 84 proved) and 55 is not.
* Art. 9: decisions by a majority of the voting members - 43 of 84 is more than half, 42 is
  exactly half and is not a majority.

## Assumptions and readings

* The number of Member States is 27 at the date of this file; the composition is a function of
  it, so a different number recomputes.
* The seat, the budget, the Executive Director and the Network are documented, not modelled.
-/

namespace EuLaw.Institutions.EUOSHA2019

/-! ## Art. 4: composition -/

/-- The Member States, 27 at the date of this file. -/
def memberStates : Nat := 27

/-- One government member per Member State. -/
def governmentMembers (ms : Nat) : Nat := ms

/-- One employers' member per Member State. -/
def employerMembers (ms : Nat) : Nat := ms

/-- One employees' member per Member State. -/
def employeeMembers (ms : Nat) : Nat := ms

/-- Three Commission members. -/
def commissionMembers : Nat := 3

/-- The members with a vote: the three groups plus the Commission. -/
def votingMembers (ms : Nat) : Nat :=
  governmentMembers ms + employerMembers ms + employeeMembers ms + commissionMembers

/-- One independent expert, without a vote. -/
def nonVotingMembers : Nat := 1

/-- The whole Management Board. -/
def boardMembers (ms : Nat) : Nat :=
  votingMembers ms + nonVotingMembers

/-- With 27 Member States the three groups have 81 members. -/
theorem groups_81 : governmentMembers 27 + employerMembers 27 + employeeMembers 27 = 81 := by
  decide

/-- 84 members vote. -/
theorem voting_84 : votingMembers 27 = 84 := by decide

/-- The Board has 85 members. -/
theorem board_85 : boardMembers 27 = 85 := by decide

/-- Exactly one member does not vote. -/
theorem one_non_voting : boardMembers 27 - votingMembers 27 = 1 := by decide

/-- The Commission's three members vote even with no Member State (the sum is structural). -/
theorem commission_three : votingMembers 0 = 3 := rfl

/-! ## Art. 4(5): term of office -/

/-- The term of office is four years. -/
def termYears : Nat := 4

/-- It is renewable, so two terms last eight years. -/
theorem two_terms : 2 * termYears = 8 := rfl

/-! ## Arts. 7 and 9: voting rules -/

/-- A simple majority: more than half of the members voting. -/
def simpleMajority (votes total : Nat) : Bool :=
  decide (total < 2 * votes)

/-- A two-thirds majority. -/
def twoThirds (votes total : Nat) : Bool :=
  decide (2 * total ≤ 3 * votes)

/-- Art. 9: 43 of 84 is a majority. -/
theorem majority_43 : simpleMajority 43 84 = true := by decide

/-- Art. 9: 42 of 84 is exactly half, not a majority. -/
theorem half_42 : simpleMajority 42 84 = false := by decide

/-- Art. 7: 56 of 84 is exactly two thirds (3 x 56 = 2 x 84). -/
theorem two_thirds_56 : twoThirds 56 84 = true := by decide

theorem two_thirds_exact : 3 * 56 = 2 * 84 := by decide

/-- Art. 7: 55 of 84 is not. -/
theorem two_thirds_55 : twoThirds 55 84 = false := by decide

end EuLaw.Institutions.EUOSHA2019
