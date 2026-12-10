import EuLawLean.Institutions.Theorems

/-!
# Blocking coalitions and voting power in the Council (computations)

Everything in this file is computed with `#eval` and checked with `#guard` (evaluation, not
kernel proofs). The underlying rule is Art. 16(4) TEU (`EuLaw.Institutions.Qmv`) with the
population figures of Annex III to the Council's Rules of Procedure applicable in 2026 (Council
Decision (EU, Euratom) 2025/2427) and, for comparison, from 1 January 2027 (Decision (EU,
Euratom) 2026/2607).

## Blocking coalitions

A coalition of States voting against (or abstaining) blocks when the act fails although all
other States vote in favour. Results for 2026:
* no coalition of three States blocks (`EuLaw.Institutions.three_cannot_block`); 511 of the
  17 550 coalitions of four States block (507 with the 2027 figures);
* every blocking coalition of four contains at least two of Germany, France, Italy and Spain;
* the blocking four with the smallest population is Germany, France, Ireland and Luxembourg
  (35.0003 %); with the 2027 figures it no longer blocks, and the smallest blocking four becomes
  France, Italy, Romania and Czechia;
* without any of the four most populous States, a blocking coalition needs at least twelve
  States: the eleven most populous of the others (Poland to Bulgaria) stay under 35 %, the twelve
  most populous (adding Denmark) exceed it. (Any eleven of them have at most the population of
  the eleven most populous ones, and on the member-count condition thirteen are needed.)

## Power indices

For a State `i`, a swing is a coalition `S` of the other 26 States such that `S` with `i` adopts
the act (votes in favour meet Art. 16(4)) and `S` alone does not.
* Banzhaf: the number of swings of each State; the normalised index is its share of all swings.
* Shapley-Shubik: the probability that `i` is pivotal in a random order of the 27 States,
  `Σ_S |S|! (26 - |S|)! / 27!` over the swings `S`.
Both are expressed in basis points (1/10 000), rounded down.

Algorithm: enumerating 2^26 coalitions per State is too slow in the interpreter. The adoption
test depends only on the number of States in favour `c` and their population, and is monotone in
the population: adopted iff `c ≥ 15` and population at least `T` (the exact 65 % minimum), or
`c ≥ 24`. So the swings of `i` with `|S| = c` are the coalitions whose population lies in
`[thr(c + 1) - p_i, thr(c))`. The 26 other States are split into two halves of 13
(meet in the middle): the population sums of the 2^13 subsets of each half, grouped by size and
sorted, are combined by a two-pointer count of pairs with sum at least a bound.
-/

namespace EuLaw.Institutions.PowerIndices

open EuLaw.Institutions MemberState

/-! ## Blocking coalitions -/

/-- All sublists of length `k`. -/
def choose : Nat → List α → List (List α)
  | 0, _ => [[]]
  | _ + 1, [] => []
  | k + 1, x :: xs => (choose k xs).map (x :: ·) ++ choose (k + 1) xs

/-- The coalitions of `k` States that block when all others vote in favour. -/
def blockingOfSize (pop : MemberState → Nat) (k : Nat) : List (List MemberState) :=
  (choose k allStates).filter fun l => !decide (Qmv (ballotOf pop allStates (againstOnly l)))

/-- The coalition with the smallest population in a list. -/
def smallest (pop : MemberState → Nat) : List (List MemberState) → Option (List MemberState)
  | [] => none
  | l :: ls =>
    match smallest pop ls with
    | none => some l
    | some m => if groupPop pop l ≤ groupPop pop m then some l else some m

/-- The four most populous States. -/
def bigFour : List MemberState := [germany, france, italy, spain]

#guard (choose 4 allStates).length = 17550
#guard (blockingOfSize population2026 3).length = 0
#guard (blockingOfSize population2026 4).length = 511
#guard (blockingOfSize population2027 4).length = 507
#guard (blockingOfSize population2026 4).all fun l => (l.filter (· ∈ bigFour)).length ≥ 2
#guard smallest population2026 (blockingOfSize population2026 4) =
  some [germany, france, ireland, luxembourg]
#guard smallest population2027 (blockingOfSize population2027 4) =
  some [france, italy, romania, czechia]

/-- The 23 States other than the four most populous, most populous first (2026 order). -/
def others : List MemberState := allStates.filter (· ∉ bigFour)

-- Eleven do not block, twelve do.
#guard decide (Qmv (ballot2026 (againstOnly (others.take 11))))
#guard !decide (Qmv (ballot2026 (againstOnly (others.take 12))))

/-! ## Power indices -/

/-- Population sums of the subsets of `ps`, grouped by subset size (index `c` holds the sums of
the subsets of size `c`). -/
def sumsBySize (ps : List Nat) : Array (Array Nat) :=
  ps.foldl (fun acc p =>
    (Array.range (acc.size + 1)).map fun c =>
      (acc.getD c #[]) ++ (if c = 0 then #[] else (acc.getD (c - 1) #[]).map (· + p)))
    #[#[0]]

/-- `sumsBySize`, each group sorted increasingly. -/
def sortedSums (ps : List Nat) : Array (Array Nat) :=
  (sumsBySize ps).map fun a => a.qsort (· < ·)

/-- Move the pointer `j` down while `B[j - 1] ≥ t` (`B` sorted increasingly). -/
def moveDown (B : Array Nat) (t : Nat) : Nat → Nat
  | 0 => 0
  | j + 1 => if B.getD j 0 ≥ t then moveDown B t j else j + 1

/-- Number of pairs `(x, y)`, `x ∈ A`, `y ∈ B` (both sorted increasingly) with `x + y ≥ L`. -/
def countGe (A B : Array Nat) (L : Nat) : Nat :=
  (A.foldl (fun (st : Nat × Nat) x =>
    let j := moveDown B (L - x) st.1
    (j, st.2 + (B.size - j))) (B.size, 0)).2

/-- Population threshold for adoption with `c` members in favour (`none`: never adopted):
Art. 16(4) TEU with 27 members, `T` the exact 65 % minimum. -/
def qmvThreshold (T c : Nat) : Option Nat :=
  if c ≥ 24 then some 0 else if c ≥ 15 then some T else none

/-- Number of swings of a State with population `p`, against the other States' populations
`rest`, for each coalition size `c` (index `c`). -/
def swingsBySize (thr : Nat → Option Nat) (p : Nat) (rest : List Nat) : Array Nat := Id.run do
  let A := sortedSums (rest.take 13)
  let B := sortedSums (rest.drop 13)
  let mut out := Array.replicate (rest.length + 1) 0
  for ca in [0:A.size] do
    for cb in [0:B.size] do
      let c := ca + cb
      match thr (c + 1) with
      | none => pure ()
      | some t1 =>
        let lo := t1 - p
        let n := countGe (A.getD ca #[]) (B.getD cb #[]) lo -
          (match thr c with
           | none => 0
           | some t0 => countGe (A.getD ca #[]) (B.getD cb #[]) t0)
        out := out.modify c (· + n)
  return out

/-- Swings by coalition size for each State (in `allStates` order). -/
def swingTable (thr : Nat → Nat → Option Nat) (pop : MemberState → Nat) : List (Array Nat) :=
  let T := (65 * unionPop pop + 99) / 100
  allStates.map fun s => swingsBySize (thr T) (pop s) ((allStates.filter (· ≠ s)).map pop)

def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

/-- Raw Banzhaf swing counts. -/
def banzhafRaw (tbl : List (Array Nat)) : List Nat := tbl.map fun a => a.foldl (· + ·) 0

/-- Normalised Banzhaf index in basis points, rounded down. -/
def banzhafBp (tbl : List (Array Nat)) : List Nat :=
  let raw := banzhafRaw tbl
  let total := raw.foldl (· + ·) 0
  raw.map fun r => 10000 * r / total

/-- Shapley-Shubik index in basis points, rounded down (27 players). -/
def shapleyBp (tbl : List (Array Nat)) : List Nat :=
  tbl.map fun a =>
    let num := (List.range a.size).foldl
      (fun acc c => acc + a.getD c 0 * factorial c * factorial (26 - c)) 0
    10000 * num / factorial 27

/-- The table for 2026, Art. 16(4) TEU. -/
def qmv2026 : List (Array Nat) := swingTable qmvThreshold population2026

/-- Report: State, raw Banzhaf swings, normalised Banzhaf (bp), Shapley-Shubik (bp), population
share (bp). -/
def report (thr : Nat → Nat → Option Nat) (pop : MemberState → Nat) :
    List (MemberState × Nat × Nat × Nat × Nat) :=
  let tbl := swingTable thr pop
  let tot := unionPop pop
  (allStates.zip ((banzhafRaw tbl).zip ((banzhafBp tbl).zip (shapleyBp tbl)))).map
    fun (s, r, b, sh) => (s, r, b, sh, 10000 * pop s / tot)

#eval report qmvThreshold population2026

-- Raw Banzhaf swing counts in 2026 (cross-checked with an independent Python enumeration), and
-- the normalised Banzhaf and Shapley-Shubik indices of Germany and Malta in basis points.
#guard
  let tbl := qmv2026
  banzhafRaw tbl =
    [14053501, 11822005, 10366525, 9127179, 7383973, 4553911, 4439461, 3589211, 3455187,
     3431759, 3408881, 3385059, 3265873, 3216597, 2840087, 2777763, 2728281, 2704705, 2702501,
     2485289, 2350239, 2244525, 2206267, 2138257, 2084031, 2041847, 2027009] &&
  (banzhafBp tbl).head? = some 1202 && (shapleyBp tbl).head? = some 1753 &&
  (banzhafBp tbl).getLast? = some 173 && (shapleyBp tbl).getLast? = some 86

end EuLaw.Institutions.PowerIndices
