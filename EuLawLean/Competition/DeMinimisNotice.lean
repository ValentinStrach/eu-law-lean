/-!
# De minimis Notice 2014/C 291/01: agreements of minor importance (Art. 101(1) TFEU)

Source: Communication from the Commission, Notice on agreements of minor importance which do
not appreciably restrict competition under Article 101(1) of the Treaty on the Functioning of the
European Union (De Minimis Notice), OJ C 291, 30.8.2014, p. 1,
<http://publications.europa.eu/resource/celex/52014XC0830(01)>, retrieved from CELLAR on
10 December 2026. It has not been replaced or amended (two corrigenda, R(01) and R(02), are
linguistic). The accompanying Staff Working Document on "by object" restrictions
(SWD(2014) 198) is guidance only.

* Point 8(a): agreements between actual or potential competitors: the aggregate market share
  held by the parties does not exceed 10 % on any of the relevant markets affected.
* Point 8(b): agreements between non-competitors: the market share held by each of the parties
  does not exceed 15 % on any of the relevant markets affected.
* Point 9: where it is difficult to classify the agreement, the 10 % threshold applies.
* Point 10: where competition is restricted by the cumulative effect of parallel networks of
  similar agreements, the thresholds are reduced to 5 %, for competitors and non-competitors; a
  cumulative effect is unlikely if less than 30 % of the market is covered by parallel networks.
* Point 11: the safe harbour still applies if the market shares do not exceed the 10 %, 15 % and
  5 % thresholds by more than 2 percentage points during two successive calendar years.
* Point 13: no safe harbour for agreements with an anticompetitive object (price fixing,
  limitation of output or sales, market or customer allocation between competitors) or with
  any hardcore restriction listed in a current or future block exemption regulation.
* The Notice is not binding on courts or national authorities (point 5); it states the
  Commission's view and its approach to fines and good faith (point 5).

## Modelling

Market shares are in basis points (1 % = 100); "does not exceed" is `≤`. The brief's
description is confirmed, with one precision: for competitors the 10 % applies to the parties'
aggregate share, for non-competitors the 15 % applies to each party's share.

Reading of point 11: in each year, a market is within the safe harbour if the relevant share
(aggregate or largest individual) is at most the threshold, or exceeds it by at most
2 percentage points and the threshold has been exceeded for at most two successive calendar
years (the current one included). A third successive year of excess, or any excess of more than
2 points, ends the safe harbour. The history is a list of yearly shares, oldest first.

Whether a restriction is by object or hardcore is an input.
-/

namespace EuLaw.Competition.DeMinimisNotice

/-- The relationship between the parties (points 8 and 9). -/
inductive Relationship where
  | competitors
  | nonCompetitors
  /-- Difficult to classify (point 9). -/
  | unclear
  deriving DecidableEq, Repr

/-- The applicable threshold in basis points (points 8 to 10). -/
def threshold (r : Relationship) (cumulativeEffect : Bool) : Nat :=
  if cumulativeEffect then 500 else
    match r with
    | .competitors => 1000
    | .nonCompetitors => 1500
    | .unclear => 1000

/-- Shares of the parties on one market in one year, basis points. -/
abbrev Shares := List Nat

/-- Sum of a list. -/
def total (s : Shares) : Nat := s.foldr (· + ·) 0

/-- Largest element of a list (0 if empty). -/
def largest (s : Shares) : Nat := s.foldr max 0

/-- The share compared with the threshold: aggregate for competitors and unclear cases (points
    8(a) and 9), the largest individual share for non-competitors (point 8(b)). -/
def measure (r : Relationship) (s : Shares) : Nat :=
  match r with
  | .nonCompetitors => largest s
  | _ => total s

/-- Number of trailing years (most recent last) in which `t` is exceeded. -/
def trailingExcess (t : Nat) (hist : List Nat) : Nat :=
  hist.foldl (fun run x => if t < x then run + 1 else 0) 0

/-- Point 11: one market, given its history of measured shares (oldest first, current last). -/
def marketOk (t : Nat) (hist : List Nat) : Bool :=
  match hist.getLast? with
  | none => true
  | some cur => decide (cur ≤ t) || (decide (cur ≤ t + 200) && decide (trailingExcess t hist ≤ 2))

/-- An agreement: relationship, cumulative effect, by-object or hardcore restriction, and for
    each relevant market affected the yearly shares of the parties (oldest first). -/
structure Agreement where
  relationship : Relationship
  cumulativeEffect : Bool
  /-- Object restriction or hardcore restriction of a block exemption regulation (point 13). -/
  hardcore : Bool
  markets : List (List Shares)

/-- The safe harbour of the Notice applies. -/
def safeHarbour (a : Agreement) : Bool :=
  !a.hardcore &&
    a.markets.all (fun hist =>
      marketOk (threshold a.relationship a.cumulativeEffect) (hist.map (measure a.relationship)))

/-! ## Theorems -/

/-- Point 13: an agreement with a hardcore or by-object restriction never benefits from the
    safe harbour, whatever the market shares. -/
theorem hardcore_never (a : Agreement) (h : a.hardcore = true) : safeHarbour a = false := by
  simp [safeHarbour, h]

/-- Point 9: unclear cases are treated like agreements between competitors. -/
theorem unclear_as_competitors (c : Bool) (s : Shares) :
    threshold .unclear c = threshold .competitors c ∧ measure .unclear s = measure .competitors s := by
  cases c <;> simp [threshold, measure]

/-- Point 10: the cumulative-effect threshold is the lowest. -/
theorem cumulative_lowest (r : Relationship) (c : Bool) : threshold r true ≤ threshold r c := by
  cases r <;> cases c <;> decide

/-- Points 8 to 10: thresholds are 5 %, 10 % or 15 %. -/
theorem threshold_values (r : Relationship) (c : Bool) :
    threshold r c = 500 ∨ threshold r c = 1000 ∨ threshold r c = 1500 := by
  cases r <;> cases c <;> simp [threshold]

theorem largest_le_total : ∀ s : Shares, largest s ≤ total s
  | [] => Nat.le_refl _
  | x :: s => by
    have := largest_le_total s
    simp only [largest, total, List.foldr_cons] at *
    omega

/-- Point 11: more than 2 percentage points above the threshold, never in the safe harbour. -/
theorem above_tolerance (t : Nat) (hist : List Nat) (cur : Nat) (h : hist.getLast? = some cur)
    (hc : t + 200 < cur) : marketOk t hist = false := by
  simp [marketOk, h]; omega

/-- In a single year with no history, the rule is the plain threshold plus the tolerance. -/
theorem marketOk_single (t x : Nat) : marketOk t [x] = decide (x ≤ t + 200) := by
  by_cases h : t < x
  · simp [marketOk, trailingExcess, h]; omega
  · have h' : x ≤ t + 200 := by omega
    simp [marketOk, trailingExcess, h, h', Nat.le_of_not_lt h]

/-- Three successive years above the threshold end the safe harbour. -/
theorem third_year_excess (t a b c : Nat) (ha : t < a) (hb : t < b) (hc : t < c) :
    marketOk t [a, b, c] = false := by
  simp [marketOk, trailingExcess, ha, hb, hc]

/-- Classifying an agreement as between competitors is conservative: for a single year with
    shares within the 10 % threshold, the non-competitor test is also met. -/
theorem competitors_conservative (s : Shares) (h : measure .competitors s ≤ threshold .competitors false) :
    measure .nonCompetitors s ≤ threshold .nonCompetitors false := by
  have := largest_le_total s
  simp [measure, threshold] at *; omega

/-! ## Tests -/

-- Two competitors with 4 % and 5 %: 9 % aggregate, within 10 %.
#guard safeHarbour ⟨.competitors, false, false, [[[400, 500]]]⟩
-- The same agreement with a price-fixing clause: no safe harbour.
#guard !safeHarbour ⟨.competitors, false, true, [[[400, 500]]]⟩
-- Non-competitors with 14 % and 12 %: each below 15 %, although together 26 %.
#guard safeHarbour ⟨.nonCompetitors, false, false, [[[1400, 1200]]]⟩
-- Same shares, hard to classify: 10 % aggregate threshold, out.
#guard !safeHarbour ⟨.unclear, false, false, [[[1400, 1200]]]⟩
-- Parallel networks: a supplier with 6 % and a distributor with 1 % (non-competitors): 6 % is
-- within 5 % + 2 points in the first year of excess.
#guard safeHarbour ⟨.nonCompetitors, true, false, [[[400, 100], [600, 100]]]⟩
-- ... but not in the third successive year.
#guard !safeHarbour ⟨.nonCompetitors, true, false, [[[600, 100], [600, 100], [600, 100]]]⟩
-- Competitors at 11.5 % in 2025 and 11.8 % in 2026, after 9 % in 2024: tolerated.
#guard safeHarbour ⟨.competitors, false, false, [[[450, 450], [600, 550], [600, 580]]]⟩
-- At 12.5 %: more than 2 points above, out.
#guard !safeHarbour ⟨.competitors, false, false, [[[650, 600]]]⟩
-- Two markets: fine on one, out on the other.
#guard !safeHarbour ⟨.competitors, false, false, [[[300, 300]], [[800, 700]]]⟩

end EuLaw.Competition.DeMinimisNotice
