import EuLawLean.Institutions.Population2026

/-!
# Properties of qualified majority voting in the Council

Theorems about Art. 16(4) TEU, Art. 238 TFEU and the Ioannina compromise
(`EuLaw.Institutions`), in general and with the population figures applicable in 2026 (Council
Decision (EU, Euratom) 2025/2427) and from 1 January 2027 (Decision (EU, Euratom) 2026/2607).
Facts that need an enumeration of coalitions or power indices are computed, not proved, in
`EuLaw.Institutions.PowerIndices`.
-/

namespace EuLaw.Institutions

open MemberState

/-! ## Member-count conditions -/

/-- With 26 or more members, 55 % of the members is always at least fifteen members, so the
"at least fifteen" condition of Art. 16(4) TEU adds nothing to the 55 % condition. It does so
with today's 27 members. -/
theorem fifteen_redundant {n yes : Nat} (hn : n ≥ 26) (h : 100 * yes ≥ 55 * n) : yes ≥ 15 := by
  omega

/-- The fifteen-member condition would bind with 25 members: fourteen members are 56 % of 25. -/
theorem fifteen_binds_at_25 : 100 * 14 ≥ 55 * 25 ∧ ¬ 14 ≥ 15 := by decide

/-- With 27 members, the 55 % condition means exactly fifteen members in favour or more. -/
theorem qmv_states_27 (yes : Nat) : 100 * yes ≥ 55 * 27 ↔ yes ≥ 15 := by omega

/-- With 27 members, Art. 238(2) TFEU (72 %) means twenty members in favour or more. -/
theorem reinforced_states_27 (yes : Nat) : 100 * yes ≥ 72 * 27 ↔ yes ≥ 20 := by omega

/-- Any three members can never block, whatever their population: with at most three of 27
members not in favour, at least 24 are in favour, which meets the 55 % and fifteen-member
conditions, and the qualified majority is deemed attained under the four-member rule. -/
theorem three_cannot_block {yes pop yesP : Nat} (hy : yes ≤ 27) (h : 27 - yes ≤ 3) :
    100 * yes ≥ 55 * 27 ∧ yes ≥ 15 ∧ QmvConditions 27 yes pop yesP := by
  unfold QmvConditions; omega

/-- A blocking minority under Art. 16(4) TEU always has at least four members not in favour. -/
theorem blocking_needs_four {n yes pop yesP : Nat} (h : ¬ QmvConditions n yes pop yesP) :
    n - yes ≥ 4 := by
  unfold QmvConditions at h; omega

/-! ## Ballots of the 27 Member States -/

theorem members_ballotOf (pop : MemberState → Nat) (ms : List MemberState) (v : MemberState → Vote) :
    members (ballotOf pop ms v) = ms.length := by
  simp [members, ballotOf]

theorem totalPop_ballotOf (pop : MemberState → Nat) (ms : List MemberState)
    (v v' : MemberState → Vote) : totalPop (ballotOf pop ms v) = totalPop (ballotOf pop ms v') := by
  induction ms with
  | nil => rfl
  | cons s ms ih => simp only [ballotOf, List.map_cons, totalPop] at *; rw [ih]

theorem yesCount_le_length (b : Ballot) : yesCount b ≤ members b := by
  induction b with
  | nil => exact Nat.le_refl _
  | cons x b ih => simp only [yesCount, members, List.length_cons] at *; split <;> omega

/-- Switching some Member States to "in favour" is an improvement of the ballot. -/
theorem improves_ballotOf (pop : MemberState → Nat) (ms : List MemberState)
    {v v' : MemberState → Vote} (h : ∀ s, v s = .inFavour → v' s = .inFavour) :
    Improves (ballotOf pop ms v) (ballotOf pop ms v') := by
  induction ms with
  | nil => exact .nil
  | cons s ms ih => exact .cons (h s) ih

/-- Monotonicity for Member State votes: if every State in favour stays in favour (and others may
join), an act adopted by qualified majority (Art. 16(4) TEU or Art. 238(3)(a) TFEU), reinforced
qualified majority or simple majority stays adopted. -/
theorem adopted_mono_states {proc : Procedure} (hp : proc ≠ .unanimity) (a : Bool)
    (pop : MemberState → Nat) (ms : List MemberState) {v v' : MemberState → Vote}
    (h : ∀ s, v s = .inFavour → v' s = .inFavour) (hq : Adopted proc a (ballotOf pop ms v)) :
    Adopted proc a (ballotOf pop ms v') :=
  adopted_mono hp a (improves_ballotOf pop ms h) hq

/-- In the Council of 27, at most three members not in favour means adoption by qualified
majority, with any population figures. -/
theorem qmv_of_three_not_in_favour (pop : MemberState → Nat) (v : MemberState → Vote)
    (h : 27 - yesCount (ballotOf pop allStates v) ≤ 3) : Qmv (ballotOf pop allStates v) := by
  unfold Qmv
  rw [members_ballotOf]
  have := yesCount_le_length (ballotOf pop allStates v)
  rw [members_ballotOf] at this
  exact (three_cannot_block this h).2.2

/-! ## Germany, France and Italy -/

/-- In 2026 Germany, France and Italy represent more than 35 % of the Union population
(211 773 445 of 452 162 974, about 46.8 %). -/
theorem big_three_over_35 :
    100 * groupPop population2026 [germany, france, italy] > 35 * unionPop population2026 := by
  decide

/-- Yet Germany, France and Italy cannot block alone: if the 24 others vote in favour, the act is
adopted (the blocking minority must include at least four members). -/
theorem big_three_cannot_block : Qmv (ballot2026 (againstOnly [germany, france, italy])) := by
  decide

/-- Germany and France together represent less than 35 % (33.6 %), so even with two further
members they need a third State of sufficient size. -/
theorem germany_france_under_35 :
    100 * groupPop population2026 [germany, france] < 35 * unionPop population2026 := by
  decide

/-- The three largest States plus the smallest one (Malta) block. -/
theorem big_three_and_malta_block :
    ¬ Qmv (ballot2026 (againstOnly [germany, france, italy, malta])) := by
  decide

/-- The four-State blocking minority with the smallest population in 2026 (computed in
`EuLaw.Institutions.PowerIndices`): Germany, France, Ireland and Luxembourg, with 158 258 605
inhabitants, 35.0003 % of the Union population; the 23 others have 293 904 369, short of the
exact threshold 293 905 934 by 1 565. -/
theorem germany_france_ireland_luxembourg_block_2026 :
    ¬ Qmv (ballot2026 (againstOnly [germany, france, ireland, luxembourg])) := by
  decide

/-- With the figures applicable from 1 January 2027 the same four States no longer block
(34.97 %): the yearly update of Annex III changes which coalitions block. -/
theorem germany_france_ireland_luxembourg_2027 :
    Qmv (ballot2027 (againstOnly [germany, france, ireland, luxembourg])) := by
  decide

/-- The thirteen least populous States (Bulgaria to Malta, about 9.6 % of the population) block
on the member-count condition alone: only fourteen are in favour. -/
theorem smallest_thirteen_block :
    ¬ Qmv (ballot2026 (againstOnly [bulgaria, denmark, finland, slovakia, ireland, croatia,
      lithuania, slovenia, latvia, estonia, cyprus, luxembourg, malta])) := by
  decide

/-- Twelve States cannot block on the member-count condition: the twelve least populous (Denmark
to Malta) are outvoted, since fifteen remain in favour with well over 65 % of the population. -/
theorem smallest_twelve_do_not_block :
    Qmv (ballot2026 (againstOnly [denmark, finland, slovakia, ireland, croatia,
      lithuania, slovenia, latvia, estonia, cyprus, luxembourg, malta])) := by
  decide

/-! ## Art. 238(3)(a) TFEU with full participation -/

/-- With the 2026 figures, the minimum number of members representing more than 35 % of the
population is three (Germany, France, Italy), so Art. 238(3)(a) TFEU requires a blocking minority
of four, as Art. 16(4) TEU does. -/
theorem minBlockers_2026 (v : MemberState → Vote) : minBlockers (ballot2026 v) = 3 := by
  have : (ballot2026 v).map (·.1) = allStates.map population2026 := by
    simp [ballot2026, ballotOf, Function.comp_def]
  unfold minBlockers
  rw [this, show totalPop (ballot2026 v) = totalPop (ballot2026 fun _ => .inFavour) from
    totalPop_ballotOf _ _ _ _]
  decide

/-- If all 27 members took part under Art. 238(3)(a) TFEU, the outcome would be the same as under
Art. 16(4) TEU (2026 figures): the fifteen-member condition is redundant and both blocking
minority clauses require four members. -/
theorem qmvPartial_iff_qmv_2026 (v : MemberState → Vote) :
    QmvPartial (ballot2026 v) ↔ Qmv (ballot2026 v) := by
  have hm : members (ballot2026 v) = 27 := members_ballotOf _ _ _
  have hb := minBlockers_2026 v
  unfold QmvPartial Qmv QmvConditions
  rw [hm, hb]
  omega

/-! ## Reinforced qualified majority -/

/-- Under Art. 238(2) TFEU, eight members not in favour block, whatever their population: here
the eight least populous States. -/
theorem reinforced_eight_small_block :
    ¬ ReinforcedQmv (ballot2026 (againstOnly [croatia, lithuania, slovenia, latvia, estonia,
      cyprus, luxembourg, malta])) := by
  decide

/-- Under Art. 238(2) TFEU, Germany, France and Italy block alone (no four-member rule). -/
theorem reinforced_big_three_block :
    ¬ ReinforcedQmv (ballot2026 (againstOnly [germany, france, italy])) := by
  decide

/-! ## Abstention and unanimity -/

/-- Votes: the listed States abstain, all others vote in favour. -/
def abstainOnly (l : List MemberState) (s : MemberState) : Vote :=
  if s ∈ l then .abstain else .inFavour

/-- Under qualified majority, abstaining has the same effect as voting against. -/
theorem qmv_abstain_eq_against (l : List MemberState) :
    Qmv (ballot2026 (abstainOnly l)) ↔ Qmv (ballot2026 (againstOnly l)) := by
  have : ballot2026 (abstainOnly l) = againstToAbstain (ballot2026 (againstOnly l)) := by
    simp only [ballot2026, ballotOf, againstToAbstain, List.map_map]
    congr 1; funext s; simp only [Function.comp_def, abstainOnly, againstOnly]
    split <;> simp_all
  rw [this, qmv_againstToAbstain]

/-- Art. 238(4) TFEU: under unanimity, 26 votes in favour and one abstention adopt the act. -/
theorem unanimity_with_abstention :
    Adopted .unanimity true (ballot2026 (abstainOnly [hungary])) := by decide

/-- Under unanimity, one vote against, even from the least populous State, prevents adoption. -/
theorem unanimity_one_against :
    ¬ Adopted .unanimity true (ballot2026 (againstOnly [malta])) := by decide

/-- The same ballot passes under qualified majority. -/
theorem qmv_one_against :
    Adopted .qmv true (ballot2026 (againstOnly [malta])) := by decide

/-! ## Ioannina compromise -/

/-- Number of Member States necessary to constitute a blocking minority on the member-count
condition with 27 members: 13 under Art. 16(4) TEU, 8 under Art. 238(2) TFEU. -/
theorem blockingStates_27 : blockingStates false 27 = 13 ∧ blockingStates true 27 = 8 := by
  decide

/-- Ioannina (Art. 4 of Decision 2009/857/EC), point (b): eight States indicating opposition
(55 % of 13 is 7.15) trigger the discussion even though they are far from a blocking minority:
the eight least populous ones. -/
theorem ioannina_eight_small :
    IoanninaTriggered false (ballot2026 (againstOnly [croatia, lithuania, slovenia, latvia,
      estonia, cyprus, luxembourg, malta])) ∧
    Qmv (ballot2026 (againstOnly [croatia, lithuania, slovenia, latvia,
      estonia, cyprus, luxembourg, malta])) := by
  decide

/-- Seven small States do not trigger it. -/
theorem ioannina_seven_small_not :
    ¬ IoanninaTriggered false (ballot2026 (againstOnly [lithuania, slovenia, latvia,
      estonia, cyprus, luxembourg, malta])) := by
  decide

/-- Point (a), 55 % of 35 % = 19.25 % of the population: Spain and Poland (19.15 %) fall just
short; adding Malta (19.27 %) triggers it. -/
theorem ioannina_spain_poland :
    ¬ IoanninaTriggered false (ballot2026 (againstOnly [spain, poland])) ∧
    IoanninaTriggered false (ballot2026 (againstOnly [spain, poland, malta])) := by
  decide

/-- Germany and France together (33.6 %) trigger the Ioannina discussion though they cannot block
on their own. -/
theorem ioannina_germany_france :
    IoanninaTriggered false (ballot2026 (againstOnly [germany, france])) ∧
    Qmv (ballot2026 (againstOnly [germany, france])) := by
  decide

end EuLaw.Institutions
