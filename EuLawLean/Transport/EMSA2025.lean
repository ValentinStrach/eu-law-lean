import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2025/2434: the European Maritime Safety Agency

Source: Regulation (EU) 2025/2434 on the European Maritime Safety Agency and repealing
Regulation (EC) No 1406/2002, ELI <http://data.europa.eu/eli/reg/2025/2434/oj>, text retrieved
from CELLAR (<http://publications.europa.eu/resource/celex/32025R2434>) on 17 December 2026.

## Legal status on 17 December 2026

* In force; Art. 41 repeals Regulation 1406/2002, whose amendment by the earlier EMSA funding act
  (CELEX 32006R2038) is thereby superseded.

## Provisions modelled

* Art. 15: the Management Board - one representative of each Member State and four Commission
  representatives, all voting, plus four non-voting professionals. With 27 Member States:
  31 voting, 4 non-voting, 35 in all. The four-year renewable term.
* Art. 16: the two-thirds majority for the programming document and the budget, with 31 voting
  members proved to be exactly reached at 21 votes (3 x 21 = 63 >= 62 = 2 x 31) and refused at
  20 (60 < 62).
* Art. 38: the evaluation by 19 January 2031 and every five years thereafter, the next one
  computed.
* Art. 42: entry into force on the twentieth day following publication, proved as an offset for
  any publication date (the OJ date is not assumed here).

## Assumptions and readings

* The number of Member States is 27 at the date of this file; the composition is a function of
  it.
* Not modelled: the tasks, the Executive Director, the budget, the staff and the transitional provisions.
-/

namespace EuLaw.Transport.EMSA2025

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 15: the Management Board -/

/-- One representative of each Member State. -/
def stateMembers (ms : Nat) : Nat := ms

/-- Four Commission representatives, with a vote. -/
def commissionMembers : Nat := 4

/-- The members with the right to vote. -/
def votingMembers (ms : Nat) : Nat :=
  stateMembers ms + commissionMembers

/-- Four professionals of the sectors concerned, without a vote. -/
def nonVotingMembers : Nat := 4

/-- The whole Board. -/
def boardMembers (ms : Nat) : Nat :=
  votingMembers ms + nonVotingMembers

/-- With 27 Member States, 31 members vote. -/
theorem voting_27 : votingMembers 27 = 31 := by decide

/-- The Board has 35 members. -/
theorem board_27 : boardMembers 27 = 35 := by decide

/-- Four of them do not vote. -/
theorem non_voting_four : boardMembers 27 - votingMembers 27 = 4 := by decide

/-- The Commission's four are structural. -/
theorem commission_structural : votingMembers 0 = 4 := rfl

/-- The term of office is four years, renewable. -/
def termYears : Nat := 4

theorem term_positive : 0 < termYears := by decide

/-! ## Art. 16: majorities -/

/-- A two-thirds majority. -/
def twoThirds (votes total : Nat) : Bool :=
  decide (2 * total ≤ 3 * votes)

/-- With 31 voting members, 21 votes are exactly enough. -/
theorem two_thirds_21 : twoThirds 21 31 = true := by decide

/-- And 21 is the least: 20 is not enough. -/
theorem two_thirds_20 : twoThirds 20 31 = false := by decide

/-- A simple majority for comparison. -/
def simpleMajority (votes total : Nat) : Bool :=
  decide (total < 2 * votes)

/-- 16 of 31 is a simple majority. -/
theorem majority_16 : simpleMajority 16 31 = true := by decide

/-- 15 is not. -/
theorem majority_15 : simpleMajority 15 31 = false := by decide

/-- The two-thirds threshold is above the simple-majority one. -/
theorem two_thirds_above_simple :
    simpleMajority 21 31 = true ∧ twoThirds 20 31 = false := ⟨by decide, by decide⟩

/-! ## Art. 38: evaluation -/

/-- The first evaluation is due on 19 January 2031. -/
def firstEvaluation : Date := ⟨2031, 1, 19⟩

/-- Then every five years (60 months). -/
def nextEvaluation (d : Date) : Date :=
  d.addMonths 60

/-- The second evaluation is due on 19 January 2036. -/
theorem second_evaluation : nextEvaluation firstEvaluation = ⟨2036, 1, 19⟩ := by decide

/-! ## Art. 42: entry into force -/

/-- Art. 42: entry into force on the twentieth day following publication. -/
def entryOn (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- The offset lemma, for any publication date. -/
theorem entryOn_offset (publication : Date) : (entryOn publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Transport.EMSA2025
