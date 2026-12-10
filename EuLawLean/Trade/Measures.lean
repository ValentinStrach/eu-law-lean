/-!
# Regulation (EU) 2016/1036: initiation, termination and the amount of the duty

Source: consolidated text 02016R1036-20200811 (see `EuLaw.Trade.Dumping` for the amendment
history), checked against the text on 10 December 2026.

* Art. 5(4) (standing): the complaint is made by or on behalf of the Union industry if supported
  by Union producers whose collective output is more than 50 % of the production of the portion
  of the industry expressing either support for or opposition to it; no investigation is
  initiated where producers expressly supporting it account for less than 25 % of total Union
  production.
* Art. 5(7): proceedings are not initiated against countries whose imports represent a market
  share below 1 %, unless such countries collectively account for 3 % or more of Union
  consumption. The brief's "1 % individual / 3 % collective" is correct; both are shares of
  Union consumption (market share), not of total imports.
* Art. 9(3) (as replaced by 2018/825): injury is normally negligible where imports are below the
  Art. 5(7) volumes; immediate termination where the margin of dumping is less than 2 %,
  expressed as a percentage of the export price.
* Art. 3(4): cumulative assessment only if each country's margin is above de minimis, its volume
  is not negligible, and cumulation is appropriate in the light of the conditions of competition.
* Art. 7(2) and Art. 9(4) second subparagraph: the duty "shall not exceed the margin of dumping"
  and "should be less than the margin if such lesser duty would be adequate to remove the
  injury" (lesser duty rule).
* Art. 7(2a): the Commission takes into account distortions on raw materials (dual pricing,
  export taxes, export quotas, export prohibition, ... captive mining); a single raw material
  (including energy) for which a distortion is found must account for not less than 17 % of the
  cost of production, at an undistorted price.
* Art. 7(2b): where the Commission can clearly conclude that it is in the Union's interest to
  determine the duty under paragraph 2a, paragraph 2 (lesser duty) does not apply; in the
  absence of cooperation it may conclude so. So the lesser duty rule is disapplied only on the
  combination raw-material distortion plus Union-interest finding; a significant-distortions
  finding under Art. 2(6a) does not by itself disapply it (the brief's list is refined here).
* Art. 7(2c): the target profit for the injury margin is not lower than 6 %.
* Art. 7(2d): costs from multilateral environmental agreements and ILO conventions (Annex Ia),
  including future ones during the measure, are reflected in the target price.
* Art. 9(4) third subparagraph: a substantial rise in imports during pre-disclosure may be
  reflected in the injury margin.
* Art. 9(6) with Art. 17: duty for cooperating exporters not in the sample: not more than the
  weighted average margin of the sample, disregarding zero and de minimis margins and margins
  established under Art. 18 (facts available).
* Art. 17(1): sampling may be used where the number of parties, product types or transactions
  is large (statistically valid samples or the largest representative volume); Art. 17(2)
  parties make themselves known within one week of initiation; Art. 17(3) individual margins
  for non-sampled exporters who submit the information, unless unduly burdensome.

## Representation

Margins are in basis points (1/100 of a percent) of the CIF Union frontier price. The injury
margin is computed by underselling: target price (cost of production of the Union industry plus
MEA/ILO costs, times one plus the target profit) less the landed price of the dumped imports,
divided by the CIF value. Weighted averages are rounded down.

Assumptions: the Union-interest test (Art. 21) is an input; the Commission's assessment that a
raw-material measure is a "distortion" and the undistorted price are inputs.
-/

namespace EuLaw.Trade.Measures

/-! ## Standing (Art. 5(4)) -/

/-- Production volumes of Union producers, by their position on the complaint. -/
structure Support where
  supporting : Nat
  opposing : Nat
  /-- Total Union production of the like product. -/
  total : Nat
  deriving DecidableEq, Repr

/-- Art. 5(4): more than 50 % of the production of those expressing a view, and at least 25 % of
    total Union production expressly supporting. -/
def Support.standing (s : Support) : Bool :=
  decide (s.supporting + s.opposing < 2 * s.supporting) && decide (s.total ≤ 4 * s.supporting)

/-! ## Negligible imports (Art. 5(7), 9(3)) -/

/-- An exporting country and its imports, as a volume comparable with Union consumption. -/
structure CountryImports where
  country : String
  imports : Nat
  deriving DecidableEq, Repr

/-- Art. 5(7): individual market share below 1 % of Union consumption. -/
def belowOnePercent (consumption : Nat) (c : CountryImports) : Bool :=
  decide (100 * c.imports < consumption)

/-- Collective imports of the countries below 1 %. -/
def smallTotal (consumption : Nat) : List CountryImports → Nat
  | [] => 0
  | c :: l => (if belowOnePercent consumption c then c.imports else 0) + smallTotal consumption l

/-- Art. 5(7): proceedings may be initiated against the country (its imports are not
    negligible): its share is at least 1 %, or the countries below 1 % collectively account for
    3 % or more of Union consumption. -/
def notNegligible (consumption : Nat) (all : List CountryImports) (c : CountryImports) : Bool :=
  !belowOnePercent consumption c || decide (3 * consumption ≤ 100 * smallTotal consumption all)

/-- Art. 3(4): cumulation of the effects of imports from several countries. -/
def cumulate (consumption : Nat) (all : List CountryImports) (aboveDeMinimis : CountryImports → Bool)
    (conditionsOfCompetition : Bool) : Bool :=
  all.all (fun c => aboveDeMinimis c && notNegligible consumption all c) && conditionsOfCompetition

/-! ## De minimis (Art. 9(3)) -/

/-- Art. 9(3): de minimis threshold, 2 % of the export price, in basis points. -/
def deMinimisBp : Nat := 200

/-- Art. 9(3): a margin (in basis points) below 2 % leads to immediate termination. -/
def deMinimis (marginBp : Nat) : Bool := decide (marginBp < deMinimisBp)

/-! ## Injury margin (Art. 7(2c), (2d)) -/

/-- Art. 7(2c): minimum target profit, in basis points (6 %). -/
def minTargetProfitBp : Nat := 600

/-- Per-unit data for the underselling (injury) margin, in cents. -/
structure Underselling where
  /-- Union industry's cost of production. -/
  unionCost : Nat
  /-- Art. 7(2d): MEA and ILO costs, actual and future, not already in `unionCost`. -/
  meaIloCosts : Nat := 0
  /-- Target profit proposed, in basis points; raised to 6 % if lower (Art. 7(2c)). -/
  targetProfitBp : Nat
  /-- Landed price of the dumped imports at the same level of trade. -/
  importPrice : Nat
  /-- CIF Union frontier price of the imports. -/
  cif : Nat
  deriving DecidableEq, Repr

/-- The target profit actually used: at least 6 %. -/
def Underselling.profitBp (u : Underselling) : Nat := max u.targetProfitBp minTargetProfitBp

/-- Target price, rounded down. -/
def Underselling.targetPrice (u : Underselling) : Nat :=
  (u.unionCost + u.meaIloCosts) * (10000 + u.profitBp) / 10000

/-- Injury margin, in basis points of the CIF price, rounded down (0 without underselling). -/
def Underselling.marginBp (u : Underselling) : Nat :=
  (u.targetPrice - u.importPrice) * 10000 / u.cif

/-! ## Lesser duty rule (Art. 7(2) to (2b), 9(4)) -/

/-- Art. 7(2a) fifth subparagraph: a single distorted raw material counts if its cost, at the
    undistorted price, is not less than 17 % of the cost of production. -/
def rawMaterialQualifies (rawMaterialCost costOfProduction : Nat) : Bool :=
  decide (17 * costOfProduction ≤ 100 * rawMaterialCost)

/-- Findings that decide the amount of the duty. -/
structure DutyFindings where
  dumpingBp : Nat
  injuryBp : Nat
  /-- A distortion on raw materials listed in Art. 7(2a) is found for some raw material whose
      undistorted cost is given here, with the cost of production. -/
  distortedRawMaterial : Option (Nat × Nat) := none
  /-- Art. 7(2b): the Commission clearly concludes that it is in the Union's interest to set
      the duty under paragraph 2a (it may so conclude when exporters do not cooperate). -/
  unionInterestFullDuty : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(2b): the lesser duty rule applies unless a qualifying raw-material distortion is
    found and the Union-interest finding is made. -/
def DutyFindings.lesserDutyApplies (f : DutyFindings) : Bool :=
  match f.distortedRawMaterial with
  | some (rm, cop) => !(rawMaterialQualifies rm cop && f.unionInterestFullDuty)
  | none => true

/-- Art. 9(3), (4): the definitive duty rate, in basis points: none if the margin is de minimis;
    the lower of the dumping and injury margins under the lesser duty rule; otherwise the dumping
    margin. -/
def DutyFindings.duty (f : DutyFindings) : Nat :=
  if deMinimis f.dumpingBp then 0
  else if f.lesserDutyApplies then min f.dumpingBp f.injuryBp
  else f.dumpingBp

/-! ## Sampling (Art. 17, Art. 9(6)) -/

/-- A sampled exporter's margin and weight (its export value). -/
structure SampledMargin where
  marginBp : Nat
  weight : Nat
  /-- The margin was established under Art. 18 (facts available). -/
  factsAvailable : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(6) second subparagraph: margins that count for the average. -/
def SampledMargin.counts (m : SampledMargin) : Bool :=
  m.marginBp != 0 && !deMinimis m.marginBp && !m.factsAvailable

/-- Sum of weights of the counted margins. -/
def countedWeight : List SampledMargin → Nat
  | [] => 0
  | m :: l => (if m.counts then m.weight else 0) + countedWeight l

/-- Sum of weighted counted margins. -/
def countedWeighted : List SampledMargin → Nat
  | [] => 0
  | m :: l => (if m.counts then m.marginBp * m.weight else 0) + countedWeighted l

/-- Art. 9(6): ceiling for cooperating exporters not in the sample, rounded down. -/
def sampleCeiling (l : List SampledMargin) : Nat := countedWeighted l / countedWeight l

/-! ## Theorems -/

/-- Art. 9(4): the duty never exceeds the dumping margin, whether or not the lesser duty rule
    applies. -/
theorem duty_le_dumping (f : DutyFindings) : f.duty ≤ f.dumpingBp := by
  unfold DutyFindings.duty; split
  · exact Nat.zero_le _
  · split
    · exact Nat.min_le_left _ _
    · exact Nat.le_refl _

/-- Lesser duty rule: when it applies, the duty does not exceed the injury margin either. -/
theorem duty_le_injury (f : DutyFindings) (h : f.lesserDutyApplies = true) :
    f.duty ≤ f.injuryBp := by
  unfold DutyFindings.duty; simp only [h, ite_true]; split
  · exact Nat.zero_le _
  · exact Nat.min_le_right _ _

/-- Art. 9(3): a de minimis margin gives no duty. -/
theorem duty_zero_of_deMinimis (f : DutyFindings) (h : f.dumpingBp < 200) : f.duty = 0 := by
  simp [DutyFindings.duty, deMinimis, deMinimisBp, h]

/-- Art. 7(2b): without a raw-material distortion, the lesser duty rule always applies. -/
theorem lesserDuty_of_no_distortion (f : DutyFindings) (h : f.distortedRawMaterial = none) :
    f.lesserDutyApplies = true := by
  simp [DutyFindings.lesserDutyApplies, h]

/-- Art. 7(2a): a distorted raw material below 17 % of the cost of production does not disapply
    the lesser duty rule, whatever the Union-interest finding. -/
theorem lesserDuty_of_small_rawMaterial (f : DutyFindings) (rm cop : Nat)
    (h : f.distortedRawMaterial = some (rm, cop)) (hs : 100 * rm < 17 * cop) :
    f.lesserDutyApplies = true := by
  have : rawMaterialQualifies rm cop = false := by simp [rawMaterialQualifies]; omega
  simp [DutyFindings.lesserDutyApplies, h, this]

/-- Art. 7(2b): when the lesser duty rule is disapplied, the full dumping margin is imposed (if
    not de minimis). -/
theorem duty_eq_dumping_of_disapplied (f : DutyFindings) (h : f.lesserDutyApplies = false)
    (hd : 200 ≤ f.dumpingBp) : f.duty = f.dumpingBp := by
  have : ¬ f.dumpingBp < 200 := by omega
  simp [DutyFindings.duty, deMinimis, deMinimisBp, h, this]

/-- The duty is monotone in the injury margin. -/
theorem duty_mono_injury (f : DutyFindings) (i : Nat) (h : f.injuryBp ≤ i) :
    f.duty ≤ { f with injuryBp := i }.duty := by
  have hl : ({ f with injuryBp := i } : DutyFindings).lesserDutyApplies = f.lesserDutyApplies :=
    rfl
  unfold DutyFindings.duty; rw [hl]
  split
  · exact Nat.le_refl _
  · split
    · show min f.dumpingBp f.injuryBp ≤ min f.dumpingBp i; omega
    · exact Nat.le_refl _

/-- Art. 7(2c): the target price is at least cost (with MEA/ILO costs) plus 6 %. -/
theorem targetPrice_ge (u : Underselling) :
    (u.unionCost + u.meaIloCosts) * 10600 / 10000 ≤ u.targetPrice := by
  unfold Underselling.targetPrice Underselling.profitBp minTargetProfitBp
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))

/-- Art. 5(4): standing implies that at least 25 % of Union production expressly supports the
    complaint. -/
theorem standing_quarter (s : Support) (h : s.standing = true) : s.total ≤ 4 * s.supporting := by
  simp [Support.standing] at h; omega

/-- Art. 5(4): producers that stay silent count for nothing in the 50 % test: with no opposition
    and at least 25 % support, the complaint has standing. -/
theorem standing_of_no_opposition (s : Support) (h0 : s.opposing = 0) (hp : 0 < s.supporting)
    (h25 : s.total ≤ 4 * s.supporting) : s.standing = true := by
  simp [Support.standing]; omega

/-- Art. 5(7): a country with a market share of 1 % or more is never negligible. -/
theorem notNegligible_of_share (cons : Nat) (all : List CountryImports) (c : CountryImports)
    (h : cons ≤ 100 * c.imports) : notNegligible cons all c = true := by
  simp [notNegligible, belowOnePercent]; omega

/-- Art. 5(7): if the small countries together reach 3 %, none of them is negligible. -/
theorem notNegligible_of_collective (cons : Nat) (all : List CountryImports) (c : CountryImports)
    (h : 3 * cons ≤ 100 * smallTotal cons all) : notNegligible cons all c = true := by
  simp [notNegligible, h]

private theorem counted_le (M : Nat) (l : List SampledMargin)
    (h : ∀ m ∈ l, m.counts = true → m.marginBp ≤ M) : countedWeighted l ≤ M * countedWeight l := by
  induction l with
  | nil => simp [countedWeighted, countedWeight]
  | cons m l ih =>
    have ih' := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    simp only [countedWeighted, countedWeight]
    split
    · rename_i hc
      have := Nat.mul_le_mul_right m.weight (h m (List.mem_cons_self ..) hc)
      rw [Nat.mul_add]; omega
    · simpa using ih'

private theorem counted_ge (l : List SampledMargin) :
    200 * countedWeight l ≤ countedWeighted l := by
  induction l with
  | nil => simp [countedWeighted, countedWeight]
  | cons m l ih =>
    simp only [countedWeighted, countedWeight]
    split
    · rename_i hc
      have : 200 ≤ m.marginBp := by
        refine Nat.not_lt.mp fun hlt => ?_
        have hd : deMinimis m.marginBp = true := by simp [deMinimis, deMinimisBp, hlt]
        simp [SampledMargin.counts, hd] at hc
      have := Nat.mul_le_mul_right m.weight this
      rw [Nat.mul_add]; omega
    · omega

/-- Art. 9(6): the ceiling for non-sampled cooperating exporters does not exceed the highest
    margin that counts. -/
theorem sampleCeiling_le (M : Nat) (l : List SampledMargin)
    (h : ∀ m ∈ l, m.counts = true → m.marginBp ≤ M) : sampleCeiling l ≤ M := by
  unfold sampleCeiling
  rcases Nat.eq_zero_or_pos (countedWeight l) with h0 | hp
  · simp [h0]
  · exact (Nat.div_le_iff_le_mul_add_pred hp).2 (by have := counted_le M l h; rw [Nat.mul_comm] at this; omega)

/-- Art. 9(6): because zero and de minimis margins are disregarded, the ceiling is never itself
    de minimis when some margin counts. -/
theorem sampleCeiling_ge (l : List SampledMargin) (hp : 0 < countedWeight l) :
    200 ≤ sampleCeiling l := by
  unfold sampleCeiling
  exact (Nat.le_div_iff_mul_le hp).2 (by have := counted_ge l; rw [Nat.mul_comm]; omega)

/-! ## Examples -/

-- Standing: 30 % support, 20 % opposition, 50 % silent: 30 > 25 and 30 / 50 > 50 %.
#guard (Support.standing ⟨30, 20, 100⟩) == true
-- 24 % support, nobody opposing: below the 25 % floor.
#guard (Support.standing ⟨24, 0, 100⟩) == false
-- 40 % support, 40 % opposition: not more than 50 % of those expressing a view.
#guard (Support.standing ⟨40, 40, 100⟩) == false

-- Art. 5(7): with consumption 1000, A (0.8 %) and B (0.9 %) are negligible unless the small
-- countries reach 3 %: with C at 1.5 % (not small) they total 1.7 %.
#guard notNegligible 1000 [⟨"A", 8⟩, ⟨"B", 9⟩, ⟨"C", 15⟩] ⟨"A", 8⟩ == false
#guard notNegligible 1000 [⟨"A", 8⟩, ⟨"B", 9⟩, ⟨"C", 15⟩] ⟨"C", 15⟩ == true
-- Four small countries at 0.8 % each total 3.2 %: none is negligible.
#guard notNegligible 1000 [⟨"A", 8⟩, ⟨"B", 8⟩, ⟨"C", 8⟩, ⟨"D", 8⟩] ⟨"A", 8⟩ == true

-- Lesser duty: dumping 35 %, injury 20 %: 20 %.
#guard (DutyFindings.duty { dumpingBp := 3500, injuryBp := 2000 }) == 2000
-- Raw material distortion (energy at 20 % of cost) and Union interest: 35 %.
#guard (DutyFindings.duty
    { dumpingBp := 3500, injuryBp := 2000, distortedRawMaterial := some (20, 100),
      unionInterestFullDuty := true }) == 3500
-- Raw material at 15 % of cost: below 17 %, lesser duty still applies.
#guard (DutyFindings.duty
    { dumpingBp := 3500, injuryBp := 2000, distortedRawMaterial := some (15, 100),
      unionInterestFullDuty := true }) == 2000
-- De minimis: 1.9 %.
#guard (DutyFindings.duty { dumpingBp := 190, injuryBp := 5000 }) == 0

-- Target profit 4 % proposed: raised to 6 %. Cost 1000, import price 900, CIF 850.
-- Target price 1060, underselling 160, injury margin 160 / 850 = 18.82 %.
#guard (Underselling.marginBp
    { unionCost := 1000, targetProfitBp := 400, importPrice := 900, cif := 850 }) == 1882

end EuLaw.Trade.Measures
