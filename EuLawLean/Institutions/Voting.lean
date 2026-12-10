/-!
# Voting in the Council of the European Union: Art. 16(4) TEU and Art. 238 TFEU

Sources (consolidated Treaties, OJ C 202, 7.6.2016), retrieved from CELLAR on 10 December 2026
(<http://publications.europa.eu/resource/celex/12016M016>,
<http://publications.europa.eu/resource/celex/12016E238>). Neither article has been amended
since the Treaty of Lisbon; no Treaty revision changing them was pending on 10 December 2026.

* Art. 16(3) TEU: the Council acts by a qualified majority except where the Treaties provide
  otherwise.
* Art. 16(4) TEU: a qualified majority is at least 55 % of the members of the Council, comprising
  at least fifteen of them and representing Member States comprising at least 65 % of the
  population of the Union. A blocking minority must include at least four Council members,
  failing which the qualified majority is deemed attained.
* Art. 238(1) TFEU: a simple majority is a majority of the Council's component members.
* Art. 238(2) TFEU ("reinforced" qualified majority): where the Council does not act on a
  proposal from the Commission or from the High Representative, at least 72 % of the members,
  representing Member States comprising at least 65 % of the population of the Union.
* Art. 238(3) TFEU, where not all members participate in the vote (for example enhanced
  cooperation, Art. 7 TEU, Art. 354 TFEU, opt-outs): (a) at least 55 % of the members
  representing the participating Member States, comprising at least 65 % of the population of
  these States; a blocking minority must include at least the minimum number of Council members
  representing more than 35 % of the population of the participating Member States, plus one
  member, failing which the qualified majority is deemed attained; (b) not on a proposal from the
  Commission or the High Representative: 72 % of the participating members, 65 % of their
  population.
* Art. 238(4) TFEU: abstentions by members present in person or represented do not prevent the
  adoption of acts which require unanimity.

## Ioannina compromise

Council Decision 2009/857/EC of 13 December 2007 (OJ L 314, 1.12.2009, p. 73, CELEX 32009D0857,
unamended; Protocol No 9 to the Treaties makes its amendment or repeal subject to a prior
deliberation of the European Council by consensus), Art. 4, applicable since 1 April 2017: if
members of the Council representing (a) at least 55 % of the population, or (b) at least 55 % of
the number of Member States, necessary to constitute a blocking minority resulting from
Art. 16(4) TEU or Art. 238(2) TFEU indicate their opposition to the Council adopting an act by
qualified majority, the Council discusses the issue (Arts. 5 and 6: it does all in its power to
reach, within a reasonable time and without prejudicing obligatory time limits, a satisfactory
solution). The Ioannina mechanism does not block anything: it only triggers further discussion.
(Arts. 1 to 3, with three quarters instead of 55 %, applied from 1 November 2014 to 31 March 2017
and are spent.)

## Modelling choices and assumptions

* A ballot is the list of members taking part in the vote, each with the population of its
  Member State (Annex III to the Council's Rules of Procedure, see
  `EuLaw.Institutions.Population2026`) and its vote. A member who is absent and has not delegated
  its vote is recorded as abstaining: under qualified majority and simple majority only votes in
  favour count, so abstention and absence both count as "not in favour".
* "Deemed attained" (Art. 16(4) second sentence) is read as a separate ground of adoption: the
  qualified majority is attained when the three thresholds are met, or when the members not
  voting in favour are fewer than four. With 27 members, three or fewer members not in favour
  means at least 24 in favour, so the 55 % and fifteen-member conditions are met anyway
  (`EuLaw.Institutions.Theorems`), and the other reading gives the same results.
* Art. 238(2) and Art. 238(3)(b) contain no blocking-minority clause; none is applied to them.
* Art. 238(3)(a): "the minimum number of Council members representing more than 35 % of the
  population of the participating Member States" is computed by taking the most populous
  participating States first (`minBlockers`).
* Unanimity: adopted when no member votes against and at least one votes in favour (an act
  on which every member abstains is not treated as adopted).
* Ioannina, point (b): the number of Member States necessary to constitute a blocking minority
  is read as the number that defeats the member-count conditions (13 of 27 under Art. 16(4),
  since 15 must be in favour; 8 of 27 under Art. 238(2), since 20 must be in favour), giving
  8 and 5 Member States. Point (a): the population necessary for a blocking minority is taken
  as 35 % of the Union population, so the trigger is 55 % of 35 % = 19.25 %. Opposition means
  members voting against (or announcing they will).
* Percentages are compared exactly over natural numbers: "at least 55 % of n" is
  `100 * yes ≥ 55 * n`, "more than 35 %" is `100 * x > 35 * total`, "55 % of 35 %" is
  `10000 * x ≥ 1925 * total`. No rounding occurs.

Not modelled: the quorum (Art. 11(4) of the Council's Rules of Procedure: a majority of members
must be present for a vote), delegation of votes (Art. 239 TFEU: a member may act on behalf of
at most one other member), constructive abstention in CFSP (Art. 31(1) TEU), and the passerelle
clauses (Art. 48(7) TEU).
-/

namespace EuLaw.Institutions

/-- The vote cast by a Council member. -/
inductive Vote where
  /-- In favour. -/
  | inFavour
  /-- Against. -/
  | against
  /-- Abstention (also used for an absent member who has not delegated its vote). -/
  | abstain
  deriving DecidableEq, Repr

/-- A ballot: for each member taking part in the vote, the population of its Member State and its
vote. -/
abbrev Ballot := List (Nat × Vote)

/-- Number of members taking part. -/
def members (b : Ballot) : Nat := b.length

/-- Number of members voting in favour. -/
def yesCount : Ballot → Nat
  | [] => 0
  | (_, v) :: b => (if v = .inFavour then 1 else 0) + yesCount b

/-- Population of the Member States voting in favour. -/
def yesPop : Ballot → Nat
  | [] => 0
  | (p, v) :: b => (if v = .inFavour then p else 0) + yesPop b

/-- Number of members voting against. -/
def againstCount : Ballot → Nat
  | [] => 0
  | (_, v) :: b => (if v = .against then 1 else 0) + againstCount b

/-- Population of the Member States voting against. -/
def againstPop : Ballot → Nat
  | [] => 0
  | (p, v) :: b => (if v = .against then p else 0) + againstPop b

/-- Total population of the participating Member States. -/
def totalPop : Ballot → Nat
  | [] => 0
  | (p, _) :: b => p + totalPop b

/-! ## Qualified majority -/

/-- Art. 16(4) TEU, all members participating: at least 55 % of the members, at least fifteen,
and at least 65 % of the population; or fewer than four members not in favour (no blocking
minority, qualified majority deemed attained). -/
def QmvConditions (n yes pop yesP : Nat) : Prop :=
  (100 * yes ≥ 55 * n ∧ yes ≥ 15 ∧ 100 * yesP ≥ 65 * pop) ∨ n - yes < 4

instance (n yes pop yesP : Nat) : Decidable (QmvConditions n yes pop yesP) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Art. 16(4) TEU applied to a ballot of the whole Council. -/
def Qmv (b : Ballot) : Prop :=
  QmvConditions (members b) (yesCount b) (totalPop b) (yesPop b)

instance (b : Ballot) : Decidable (Qmv b) := inferInstanceAs (Decidable (QmvConditions _ _ _ _))

/-- Art. 238(2) TFEU: not on a proposal from the Commission or the High Representative, at least
72 % of the members and 65 % of the population. -/
def ReinforcedQmv (b : Ballot) : Prop :=
  100 * yesCount b ≥ 72 * members b ∧ 100 * yesPop b ≥ 65 * totalPop b

instance (b : Ballot) : Decidable (ReinforcedQmv b) := inferInstanceAs (Decidable (_ ∧ _))

/-- Insertion into a list sorted in decreasing order. -/
def insertDesc (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≥ y then x :: y :: ys else y :: insertDesc x ys

/-- Sort in decreasing order (insertion sort, structural so that the kernel can evaluate it). -/
def sortDesc : List Nat → List Nat
  | [] => []
  | x :: xs => insertDesc x (sortDesc xs)

/-- Smallest `k` such that the first `k` populations (with `acc` already accumulated) exceed
35 % of `total`. -/
def countUntilOver (total : Nat) : List Nat → Nat → Nat
  | [], _ => 0
  | p :: ps, acc => if 100 * (acc + p) > 35 * total then 1 else 1 + countUntilOver total ps (acc + p)

/-- Art. 238(3)(a) TFEU: the minimum number of Council members representing more than 35 % of
the population of the participating Member States (most populous first). -/
def minBlockers (b : Ballot) : Nat :=
  countUntilOver (totalPop b) (sortDesc (b.map (·.1))) 0

/-- Art. 238(3)(a) TFEU, not all members participating: 55 % of the participating members and
65 % of their population; the qualified majority is deemed attained if the members not in favour
are fewer than `minBlockers + 1`. -/
def QmvPartial (b : Ballot) : Prop :=
  (100 * yesCount b ≥ 55 * members b ∧ 100 * yesPop b ≥ 65 * totalPop b) ∨
    members b - yesCount b < minBlockers b + 1

instance (b : Ballot) : Decidable (QmvPartial b) := inferInstanceAs (Decidable (_ ∨ _))

/-- Art. 238(3)(b) TFEU: 72 % of the participating members and 65 % of their population. -/
def ReinforcedQmvPartial (b : Ballot) : Prop := ReinforcedQmv b

instance (b : Ballot) : Decidable (ReinforcedQmvPartial b) :=
  inferInstanceAs (Decidable (ReinforcedQmv b))

/-- Art. 238(1) TFEU: a majority of the component members. -/
def SimpleMajority (b : Ballot) : Prop := 2 * yesCount b > members b

instance (b : Ballot) : Decidable (SimpleMajority b) := inferInstanceAs (Decidable (_ > _))

/-- Unanimity with Art. 238(4) TFEU: nobody votes against (abstentions do not prevent adoption)
and at least one member votes in favour. -/
def Unanimity (b : Ballot) : Prop := againstCount b = 0 ∧ yesCount b ≥ 1

instance (b : Ballot) : Decidable (Unanimity b) := inferInstanceAs (Decidable (_ ∧ _))

/-! ## Procedures -/

/-- The voting rule the Treaties lay down for the act. -/
inductive Procedure where
  /-- Qualified majority on a proposal from the Commission or the High Representative. -/
  | qmv
  /-- Qualified majority not on such a proposal (Art. 238(2), 238(3)(b) TFEU). -/
  | reinforcedQmv
  /-- Simple majority (Art. 238(1) TFEU). -/
  | simpleMajority
  /-- Unanimity (Art. 238(4) TFEU). -/
  | unanimity
  deriving DecidableEq, Repr

/-- Whether the act is adopted. `allParticipate` is false when, under the Treaties, not all
members take part in the vote (Art. 238(3) TFEU); the ballot then lists the participating
members only. -/
def Adopted (proc : Procedure) (allParticipate : Bool) (b : Ballot) : Prop :=
  match proc, allParticipate with
  | .qmv, true => Qmv b
  | .qmv, false => QmvPartial b
  | .reinforcedQmv, _ => ReinforcedQmv b
  | .simpleMajority, _ => SimpleMajority b
  | .unanimity, _ => Unanimity b

instance (proc : Procedure) (a : Bool) (b : Ballot) : Decidable (Adopted proc a b) := by
  unfold Adopted; split <;> infer_instance

/-! ## Ioannina compromise (Decision 2009/857/EC, Art. 4) -/

/-- Number of members in favour needed under the member-count conditions: `max 15 ⌈55 % n⌉` for
Art. 16(4) TEU, `⌈72 % n⌉` for Art. 238(2) TFEU. -/
def statesNeeded (reinforced : Bool) (n : Nat) : Nat :=
  if reinforced then (72 * n + 99) / 100 else max 15 ((55 * n + 99) / 100)

/-- Number of Member States necessary to constitute a blocking minority on the member-count
conditions. -/
def blockingStates (reinforced : Bool) (n : Nat) : Nat := n + 1 - statesNeeded reinforced n

/-- Art. 4 of Decision 2009/857/EC: the members indicating opposition represent at least 55 % of
the population necessary for a blocking minority (55 % of 35 %, i.e. 19.25 %), or at least 55 %
of the number of Member States necessary for a blocking minority. -/
def IoanninaTriggered (reinforced : Bool) (b : Ballot) : Prop :=
  10000 * againstPop b ≥ 1925 * totalPop b ∨
    100 * againstCount b ≥ 55 * blockingStates reinforced (members b)

instance (r : Bool) (b : Ballot) : Decidable (IoanninaTriggered r b) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-! ## Monotonicity -/

/-- `Improves b b'`: same members and populations, and every member in favour in `b` is in favour
in `b'` (some members may have switched to "in favour"). -/
inductive Improves : Ballot → Ballot → Prop where
  /-- Empty ballots. -/
  | nil : Improves [] []
  /-- One more member, whose vote in favour is kept. -/
  | cons {p : Nat} {v v' : Vote} {b b' : Ballot} :
      (v = .inFavour → v' = .inFavour) → Improves b b' → Improves ((p, v) :: b) ((p, v') :: b')

theorem Improves.members_eq {b b' : Ballot} (h : Improves b b') : members b = members b' := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp only [members, List.length_cons] at *; omega

theorem Improves.totalPop_eq {b b' : Ballot} (h : Improves b b') : totalPop b = totalPop b' := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp only [totalPop]; omega

theorem Improves.pops_eq {b b' : Ballot} (h : Improves b b') :
    b.map (·.1) = b'.map (·.1) := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp only [List.map_cons, ih]

theorem Improves.yesCount_le {b b' : Ballot} (h : Improves b b') : yesCount b ≤ yesCount b' := by
  induction h with
  | nil => exact Nat.le_refl _
  | @cons p v v' _ _ hv _ ih =>
    simp only [yesCount]
    by_cases h1 : v = .inFavour
    · simp [h1, hv h1]; omega
    · simp only [h1, ite_false]; split <;> omega

theorem Improves.yesPop_le {b b' : Ballot} (h : Improves b b') : yesPop b ≤ yesPop b' := by
  induction h with
  | nil => exact Nat.le_refl _
  | @cons p v v' _ _ hv _ ih =>
    simp only [yesPop]
    by_cases h1 : v = .inFavour
    · simp [h1, hv h1]; omega
    · simp only [h1, ite_false]; split <;> omega

theorem Improves.minBlockers_eq {b b' : Ballot} (h : Improves b b') :
    minBlockers b = minBlockers b' := by
  simp only [minBlockers, h.pops_eq, h.totalPop_eq]

/-- Monotonicity of the Art. 16(4) conditions in the votes in favour. -/
theorem qmvConditions_mono {n y y' pop p p' : Nat} (hy : y ≤ y') (hp : p ≤ p')
    (h : QmvConditions n y pop p) : QmvConditions n y' pop p' := by
  unfold QmvConditions at *; omega

/-- Art. 16(4) TEU is monotone: switching votes to "in favour" never turns an adopted act into a
rejected one. -/
theorem qmv_mono {b b' : Ballot} (h : Improves b b') (hq : Qmv b) : Qmv b' := by
  unfold Qmv at *
  rw [← h.members_eq, ← h.totalPop_eq]
  exact qmvConditions_mono h.yesCount_le h.yesPop_le hq

/-- Art. 238(2) TFEU is monotone. -/
theorem reinforcedQmv_mono {b b' : Ballot} (h : Improves b b') (hq : ReinforcedQmv b) :
    ReinforcedQmv b' := by
  have := h.yesCount_le; have := h.yesPop_le; have := h.members_eq; have := h.totalPop_eq
  unfold ReinforcedQmv at *; omega

/-- Art. 238(3)(a) TFEU is monotone. -/
theorem qmvPartial_mono {b b' : Ballot} (h : Improves b b') (hq : QmvPartial b) :
    QmvPartial b' := by
  have := h.yesCount_le; have := h.yesPop_le; have := h.members_eq; have := h.totalPop_eq
  have := h.minBlockers_eq
  unfold QmvPartial at *; omega

/-- Simple majority is monotone. -/
theorem simpleMajority_mono {b b' : Ballot} (h : Improves b b') (hq : SimpleMajority b) :
    SimpleMajority b' := by
  have := h.yesCount_le; have := h.members_eq
  unfold SimpleMajority at *; omega

/-- Every majority rule (qualified, reinforced, simple), with or without full participation, is
monotone in the votes in favour. Unanimity is not covered: there a switch from abstention to
"against" matters, which `Improves` allows. -/
theorem adopted_mono {proc : Procedure} (hp : proc ≠ .unanimity) (a : Bool) {b b' : Ballot}
    (h : Improves b b') (hq : Adopted proc a b) : Adopted proc a b' := by
  cases proc <;> cases a <;> simp only [Adopted] at * <;>
    first
    | exact qmv_mono h hq
    | exact qmvPartial_mono h hq
    | exact reinforcedQmv_mono h hq
    | exact simpleMajority_mono h hq
    | exact absurd rfl hp

/-! ## Abstention -/

/-- Replace every vote against by an abstention. -/
def againstToAbstain (b : Ballot) : Ballot :=
  b.map fun (p, v) => (p, if v = .against then .abstain else v)

theorem yesCount_againstToAbstain (b : Ballot) : yesCount (againstToAbstain b) = yesCount b := by
  induction b with
  | nil => rfl
  | cons x b ih =>
    obtain ⟨p, v⟩ := x
    cases v <;> simp_all [againstToAbstain, yesCount]

theorem yesPop_againstToAbstain (b : Ballot) : yesPop (againstToAbstain b) = yesPop b := by
  induction b with
  | nil => rfl
  | cons x b ih =>
    obtain ⟨p, v⟩ := x
    cases v <;> simp_all [againstToAbstain, yesPop]

theorem totalPop_againstToAbstain (b : Ballot) : totalPop (againstToAbstain b) = totalPop b := by
  induction b with
  | nil => rfl
  | cons x b ih =>
    obtain ⟨p, v⟩ := x
    cases v <;> simp_all [againstToAbstain, totalPop]

/-- Under Art. 16(4) TEU an abstention has the same effect as a vote against: turning every vote
against into an abstention never changes the outcome. -/
theorem qmv_againstToAbstain (b : Ballot) : Qmv (againstToAbstain b) ↔ Qmv b := by
  simp only [Qmv, members, againstToAbstain, List.length_map] at *
  rw [← againstToAbstain, yesCount_againstToAbstain, yesPop_againstToAbstain,
    totalPop_againstToAbstain]

end EuLaw.Institutions
