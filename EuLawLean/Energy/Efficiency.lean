import EuLawLean.Time.Calendar

/-!
# Energy efficiency: Directive (EU) 2023/1791 (EED recast) and Directive (EU) 2024/1275 (EPBD recast)

## Sources and legal status on 10 December 2026

* Directive (EU) 2023/1791 of 13 September 2023 on energy efficiency (recast), OJ L 231,
  20.9.2023. Latest consolidated version 02023L1791-20260805 (5 August 2026), retrieved from
  CELLAR on 10 December 2026; its only amending act is Directive (EU) 2024/1788 (M1, the recast
  gas directive), which rewrites Art. 39 (Articles 13 to 16, 18 and 20 and Annexes II, IX, XII,
  XIII and XIV apply from 12 October 2025). In force. It repealed Directive 2012/27/EU with effect
  from 12 October 2025 (Art. 38).
* Directive (EU) 2024/1275 of 24 April 2024 on the energy performance of buildings (recast),
  OJ L 8.5.2024. Latest consolidated version 02024L1275-20260524 (24 May 2026), retrieved from
  CELLAR on 10 December 2026; its only amendment is Commission Delegated Regulation (EU) 2026/52
  (M1), which replaces Annex III (life-cycle GWP framework, Art. 7(3)). In force. It repeals
  Directive 2010/31/EU with effect from 30 May 2026 (Art. 36).
* No pending Commission proposal amending either directive was found (the 2026 simplification
  omnibus packages, e.g. Omnibus XII on energy labelling, 2026/0169(COD), do not touch them).

## What is modelled

EED: Art. 4 and Annex I (Union targets of 763 Mtoe final and 992,5 Mtoe primary energy,
national contribution formula, factor caps, 2,5 % tolerance, Commission correction), Art. 5
(public bodies: 1,9 % a year against 2021, transitional period, small local units), Art. 6
(3 % renovation of public buildings, scope, banking of surpluses), Art. 8 (energy savings
obligation rates by period, cumulative savings, Cyprus and Malta, options caps, shortfall and
carry-over), Art. 9(11)(b) (banking and borrowing of savings), Art. 11 (energy management
systems above 85 TJ, energy audits above 10 TJ, deadlines, exemptions), Art. 12 (data centres
of at least 500 kW), Art. 2(40), (44), (45) and Annex III, points (a) and (b) (high-efficiency
cogeneration: primary energy savings formula, 10 % threshold, small-scale and micro units, the
270 g CO2 criterion and its 2034 derogation, read with the reference values of Delegated
Regulation (EU) 2015/2402 in `CogenerationReferenceValues`), Arts. 36, 38, 39 (dates).

EPBD: Art. 7 (zero-emission new buildings, life-cycle GWP), Art. 9 (MEPS for non-residential
buildings, residential trajectory, exemptions), Art. 10(3) (solar obligations), Art. 11(3)
(ZEB threshold), Art. 14 (recharging points, pre-cabling, bicycles), Art. 17(15) (no fossil
boiler incentives), Art. 19 (EPC classes A to G, A+, validity, renovation advice), Art. 23
(inspections), Arts. 35 to 37 (dates).

## Units and rounding

Energy quantities are natural numbers in ktoe (EED targets), GJ (enterprises), kWh/(m2.y)
(buildings). Percentages are exact rationals encoded with a stated scale (basis points or
per mille). Requirements of the form "at least x %" are stated as cross-multiplied
inequalities, so no rounding occurs; where a quantity is computed (cumulative savings, numbers
of recharging points), the rounding is documented at the definition.
-/

namespace EuLaw.Energy.Efficiency

open EuLaw.Time

/-! ## Art. 4 and Annex I: targets and national contributions -/

/-- Art. 4(1): the binding Union final energy consumption target for 2030, in ktoe (763 Mtoe). -/
def unionFinalTarget2030 : Nat := 763000

/-- Art. 4(1): the indicative Union primary energy consumption target for 2030, in ktoe
    (992,5 Mtoe). -/
def unionPrimaryTarget2030 : Nat := 992500

/-- Art. 4(1): the Union reduction compared with the 2020 EU Reference Scenario projections,
    in basis points (11,7 %). -/
def unionReductionBp : Nat := 1170

/-- Art. 4(1): the Union final energy consumption `fec` (ktoe) in 2030 meets the binding target. -/
def meetsUnionFinalTarget (fec : Nat) : Bool := fec ≤ unionFinalTarget2030

/-- Annex I point 7: a factor, expressed as a percentage of the Union average level of ambition,
    is capped between `lo` % and `hi` % of that average. -/
def capFactor (lo hi f : Nat) : Nat := min hi (max lo f)

/-- Annex I points 2, 7 and 9: the national-specific ambition `Target`, in basis points. Each
    factor is given as a percentage of the Union average (100 = average); F early-action is
    capped at 50 % and 100 %, the three other factors at 50 % and 150 %. F total is the weighted
    sum with weights 0,25, and Target = F total x Union target (11,7 %). Rounded down to a basis
    point (assumption: the Annex fixes no rounding). -/
def nationalTargetBp (fEarly fWealth fIntensity fPotential : Nat) : Nat :=
  (capFactor 50 100 fEarly + capFactor 50 150 fWealth + capFactor 50 150 fIntensity
    + capFactor 50 150 fPotential) * unionReductionBp / 400

/-- Annex I point 1: FEC_C2030 = (1 - C_EU x Target) x FEC_B2030, with the baseline in ktoe,
    `Target` in basis points and the correction factor C_EU in per mille (1000 = 1). Rounded
    down to a ktoe. -/
def formulaContribution (baseline targetBp cEUPermille : Nat) : Nat :=
  baseline * (10000000 - cEUPermille * targetBp) / 10000000

/-- Art. 4(4): a national contribution in ktoe is admissible if it is not more than 2,5 % above
    the result of the Annex I formula. -/
def withinTolerance (contribution formula : Nat) : Bool :=
  contribution * 1000 ≤ formula * 1025

/-- Art. 4(5), fourth subparagraph: the Commission may correct a contribution only if it is above
    the Annex I formula result. -/
def commissionMayCorrect (contribution formula : Nat) : Bool := formula < contribution

/-- Annex I point 7: whatever the inputs, a capped factor lies between its caps. -/
theorem capFactor_bounds (lo hi f : Nat) (h : lo ≤ hi) :
    lo ≤ capFactor lo hi f ∧ capFactor lo hi f ≤ hi := by
  simp only [capFactor]; omega

/-- A Member State at the Union average on all four factors gets exactly the Union 11,7 %. -/
theorem average_state_gets_union_target : nationalTargetBp 100 100 100 100 = 1170 := by decide

/-- Annex I caps: every national ambition lies between 5,85 % (half the Union ambition) and
    about 16,09 % (137,5 % of it, since early action is capped at 100 %). -/
theorem nationalTarget_bounds (a b c d : Nat) :
    585 ≤ nationalTargetBp a b c d ∧ nationalTargetBp a b c d ≤ 1608 := by
  simp only [nationalTargetBp, capFactor, unionReductionBp]; omega

/-- A contribution at or below the formula result is within the tolerance and cannot be
    corrected by the Commission (Art. 4(4), 4(5) fourth subparagraph). -/
theorem at_or_below_formula_safe (c f : Nat) (h : c ≤ f) :
    withinTolerance c f = true ∧ commissionMayCorrect c f = false := by
  simp only [withinTolerance, commissionMayCorrect, decide_eq_true_eq, decide_eq_false_iff_not]
  omega

/-- The 2,5 % tolerance is strict: 3 % above the formula is not admissible. -/
theorem three_percent_above_inadmissible : withinTolerance 103000 100000 = false := by decide

/-! ## Art. 5: public sector -/

/-- Art. 5(1): the maximum final energy consumption of all public bodies in year `y` (from 2022),
    reading "reduced by at least 1,9 % each year, when compared to 2021" as a linear reduction of
    1,9 % of the 2021 baseline per year (so 17,1 % in 2030). Rounded down (the requirement is
    stated exactly by `linearCompliant`). -/
def linearCeiling (baseline2021 y : Nat) : Nat :=
  baseline2021 * (1000 - 19 * (y - 2021)) / 1000

/-- Art. 5(1), linear reading, without rounding: consumption `c` after `n` years complies. -/
def linearCompliant (baseline c n : Nat) : Prop := c * 1000 ≤ baseline * (1000 - 19 * n)

/-- Alternative (compound) reading of Art. 5(1): 1,9 % less than the previous year, i.e.
    `c ≤ baseline x 0,981^n`. -/
def compoundCompliant (baseline c n : Nat) : Prop := c * 1000 ^ n ≤ baseline * 981 ^ n

/-- Art. 5(2): until 11 October 2027 the Art. 5(1) target is indicative only. -/
def publicTargetBinding (d : Date) : Bool := decide ((⟨2027, 10, 11⟩ : Date) < d)

/-- Art. 5(3): the consumption of public bodies in a local administrative unit of `population`
    inhabitants is excluded from the obligation in year `y` (until 31 December 2026 below 50 000,
    until 31 December 2029 below 5 000). -/
def smallUnitExcluded (population y : Nat) : Bool :=
  (y ≤ 2026 && population < 50000) || (y ≤ 2029 && population < 5000)

/-- Bernoulli's inequality for the two readings: (1 - 0,019 n) ≤ 0,981^n. -/
theorem bernoulli_1_9 (n : Nat) : (1000 - 19 * n) * 1000 ^ n ≤ 1000 * 981 ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h1 : (1000 - 19 * (n + 1)) * 1000 ≤ 981 * (1000 - 19 * n) := by omega
    calc (1000 - 19 * (n + 1)) * 1000 ^ (n + 1)
        = ((1000 - 19 * (n + 1)) * 1000) * 1000 ^ n := by
          rw [Nat.pow_succ, Nat.mul_comm (1000 ^ n) 1000, Nat.mul_assoc]
      _ ≤ (981 * (1000 - 19 * n)) * 1000 ^ n := Nat.mul_le_mul_right _ h1
      _ = 981 * ((1000 - 19 * n) * 1000 ^ n) := Nat.mul_assoc _ _ _
      _ ≤ 981 * (1000 * 981 ^ n) := Nat.mul_le_mul_left _ ih
      _ = 1000 * 981 ^ (n + 1) := by
          rw [Nat.pow_succ, Nat.mul_left_comm, Nat.mul_comm (981 ^ n) 981]

/-- The linear reading of Art. 5(1) is the stricter one: a public sector that complies with it
    also complies with the compound reading. -/
theorem linear_implies_compound (b c n : Nat) (h : linearCompliant b c n) :
    compoundCompliant b c n := by
  unfold linearCompliant at h
  unfold compoundCompliant
  have hb := bernoulli_1_9 n
  have h2 : c * 1000 ^ n * 1000 ≤ b * 981 ^ n * 1000 :=
    calc c * 1000 ^ n * 1000 = (c * 1000) * 1000 ^ n := by
          rw [Nat.mul_assoc, Nat.mul_comm (1000 ^ n) 1000, ← Nat.mul_assoc]
      _ ≤ (b * (1000 - 19 * n)) * 1000 ^ n := Nat.mul_le_mul_right _ h
      _ = b * ((1000 - 19 * n) * 1000 ^ n) := Nat.mul_assoc _ _ _
      _ ≤ b * (1000 * 981 ^ n) := Nat.mul_le_mul_left _ hb
      _ = b * 981 ^ n * 1000 := by rw [Nat.mul_comm 1000, Nat.mul_assoc]
  exact Nat.le_of_mul_le_mul_right h2 (by decide)

/-- The converse fails: in 2030 (n = 9) a consumption of 83,5 % of the 2021 level satisfies
    the compound reading (0,981^9 is about 84,15 %) but not the linear one (82,9 %). -/
theorem compound_not_linear :
    compoundCompliant 1000 835 9 ∧ ¬ linearCompliant 1000 835 9 := by
  unfold compoundCompliant linearCompliant; decide

/-- Art. 5(3): from 2030 no local unit is excluded any more. -/
theorem no_exclusion_from_2030 (p y : Nat) (h : 2030 ≤ y) : smallUnitExcluded p y = false := by
  simp only [smallUnitExcluded]
  have h1 : decide (y ≤ 2026) = false := by simp; omega
  have h2 : decide (y ≤ 2029) = false := by simp; omega
  simp [h1, h2]

/-! ## Art. 6: public bodies' buildings -/

/-- Art. 6(1), fifth subparagraph: a building counts towards the 3 % base if it is owned by a
    public body, is heated and/or cooled, has a total useful floor area over 250 m2, and was not
    a nearly zero-energy building on 1 January 2024. -/
structure PublicBuilding where
  floorArea : Nat
  publiclyOwned : Bool
  heatedOrCooled : Bool
  nzebOn2024 : Bool
  deriving Repr

/-- Art. 6(1): in the 3 % base. -/
def inRenovationBase (b : PublicBuilding) : Bool :=
  b.publiclyOwned && b.heatedOrCooled && 250 < b.floorArea && !b.nzebOn2024

/-- Art. 6(1): total floor area of the base. -/
def baseArea (stock : List PublicBuilding) : Nat :=
  ((stock.filter inRenovationBase).map (·.floorArea)).foldl (· + ·) 0

/-- Art. 6(1): the renovated area `renovated` (m2) of a year meets the 3 % rate. -/
def meetsRenovationRate (base renovated : Nat) : Bool := base * 3 ≤ renovated * 100

/-- Art. 6(3): number of following years to which a surplus achieved in year `y` may be
    counted: three for surpluses until 31 December 2026, two from 1 January 2027. -/
def bankingYears (y : Nat) : Nat := if y ≤ 2026 then 3 else 2

/-- Art. 6(3): a surplus of year `y` may count towards the rate of year `y'`. -/
def mayBankSurplus (y y' : Nat) : Bool := y < y' && y' ≤ y + bankingYears y

/-- Art. 6(1): a building of exactly 250 m2 is outside the base ("over 250 m2"). -/
theorem exactly_250_outside :
    inRenovationBase ⟨250, true, true, false⟩ = false := by decide

/-- Art. 6(3): banking is never backwards and never more than three years ahead. -/
theorem banking_window (y y' : Nat) (h : mayBankSurplus y y' = true) : y < y' ∧ y' ≤ y + 3 := by
  by_cases hy : y ≤ 2026 <;> simp [mayBankSurplus, bankingYears, hy] at h <;> omega

/-- Art. 6(3): the switch on 1 January 2027 shortens the window: a 2026 surplus counts in 2029,
    a 2027 surplus does not count in 2030. -/
theorem banking_switch : mayBankSurplus 2026 2029 = true ∧ mayBankSurplus 2027 2030 = false := by
  decide

/-! ## Art. 8: energy savings obligation -/

/-- Art. 8(1): the annual rate of new savings in year `y`, in hundredths of a percent of the
    baseline (1,5 % = 150). 2014-2020: 1,5 % of energy sales (point (a)); 2021-2023: 0,8 %;
    2024-2025: 1,3 %; 2026-2027: 1,5 %; 2028-2030: 1,9 %; after 2030, 1,9 % for ten-year periods
    (fifth subparagraph). Cyprus and Malta (`cyMt`): 0,24 % in 2021-2023 and 0,45 % in 2024-2030;
    the text applies the 1,9 % rate to every Member State after 2030. -/
def savingsRate (cyMt : Bool) (y : Nat) : Nat :=
  if y < 2014 then 0
  else if y ≤ 2020 then 150
  else if 2030 < y then 190
  else if cyMt then (if y ≤ 2023 then 24 else 45)
  else if y ≤ 2023 then 80
  else if y ≤ 2025 then 130
  else if y ≤ 2027 then 150
  else 190

/-- Art. 8(8)(a): the optional phased rates for 2014-2020 (1 % in 2014-2015, 1,25 % in
    2016-2017, 1,5 % in 2018-2020). -/
def phasedRate2014 (y : Nat) : Nat :=
  if y ≤ 2015 then 100 else if y ≤ 2017 then 125 else 150

/-- Art. 8(1): cumulative end-use savings over the obligation period from `start` for `n` years,
    per unit of baseline, in hundredths of a percent: new savings of year `t` count in every
    year from `t` to the end of the period (they must persist). -/
def cumulativeFactorWith (rate : Nat → Nat) (start n : Nat) : Nat :=
  ((List.range n).map fun i => rate (start + i) * (n - i)).foldl (· + ·) 0

/-- Art. 8(1): the cumulative factor of the general rule. -/
def cumulativeFactor (cyMt : Bool) (start n : Nat) : Nat :=
  cumulativeFactorWith (savingsRate cyMt) start n

/-- Art. 8(1): the required cumulative savings (in the unit of `baseline`, the three-year
    average final energy consumption 2016-2018) for the period 2021-2030; rounded down. -/
def required2021to2030 (cyMt : Bool) (baseline : Nat) : Nat :=
  baseline * cumulativeFactor cyMt 2021 10 / 10000

/-- Art. 8(9): the options of Art. 8(8) taken together reduce the required amount by at most
    25 % (period 2014-2020) or 35 % (period 2021-2023). -/
def optionsWithinCap (first : Bool) (amount reduction : Nat) : Bool :=
  reduction * 100 ≤ amount * (if first then 25 else 35)

/-- Art. 8(13): the requirement for the next obligation period given the requirement `req` and
    the savings `achieved` in the current one: a shortfall is added in full; at most 10 % of a
    surplus is carried over (we assume the Member State carries the maximum, rounded down). -/
def nextRequirement (req achieved next : Nat) : Nat :=
  if achieved < req then next + (req - achieved) else next - (achieved - req) / 10

/-- 2021-2030: the cumulative savings amount to 63,40 % of the baseline (0,8 % x 27 + 1,3 % x 13
    + 1,5 % x 9 + 1,9 % x 6 year-units). -/
theorem cumulative_2021_2030 : cumulativeFactor false 2021 10 = 6340 := by decide

/-- Cyprus and Malta: 19,08 % of the baseline over 2021-2030. -/
theorem cumulative_2021_2030_cyMt : cumulativeFactor true 2021 10 = 1908 := by decide

/-- 2014-2020: 42 % of the baseline (1,5 % x 28), or 33,25 % with the phased rates of
    Art. 8(8)(a). -/
theorem cumulative_2014_2020 :
    cumulativeFactor false 2014 7 = 4200 ∧ cumulativeFactorWith phasedRate2014 2014 7 = 3325 := by
  decide

/-- The rates never decrease during 2021-2030, and never exceed 1,9 %. -/
theorem savingsRate_mono (cy : Bool) {a b : Nat} (h1 : 2021 ≤ a) (h : a ≤ b) (h2 : b ≤ 2030) :
    savingsRate cy a ≤ savingsRate cy b := by
  cases cy <;> simp only [savingsRate] <;> repeat (first | omega | split)

/-- The annual rate never exceeds 1,9 %. -/
theorem savingsRate_le (cy : Bool) (y : Nat) : savingsRate cy y ≤ 190 := by
  cases cy <;> simp only [savingsRate] <;> repeat (first | omega | split)

/-- Art. 8(13): more savings now never increase the next requirement. -/
theorem nextRequirement_antitone (req next : Nat) {a b : Nat} (h : a ≤ b) :
    nextRequirement req b next ≤ nextRequirement req a next := by
  simp only [nextRequirement]; split <;> split <;> omega

/-- Art. 8(13): a surplus reduces the next requirement by at most 10 % of the surplus. -/
theorem carry_over_bounded (req achieved next : Nat) (h : req ≤ achieved) :
    next ≤ nextRequirement req achieved next + (achieved - req) / 10 := by
  simp only [nextRequirement]; split <;> omega

/-- Art. 8(13): a shortfall is carried in full. -/
theorem shortfall_carried (req achieved next : Nat) (h : achieved < req) :
    nextRequirement req achieved next = next + (req - achieved) := by
  simp [nextRequirement, h]

/-! ## Art. 8(3): energy poverty ring-fencing -/

/-- Art. 8(3), third and fifth subparagraphs: the minimum share (in per mille) of the required
    savings to be achieved among people affected by energy poverty: the NECP share of households
    in energy poverty if notified, else the arithmetic average of the four indicators (a) to (d)
    (rounded up, so the share is never understated). -/
def povertyShare (necpShare : Option Nat) (a b c d : Nat) : Nat :=
  match necpShare with
  | some s => s
  | none => (a + b + c + d + 3) / 4

/-- Without NECP figure, the share is at least the average of the indicators. -/
theorem povertyShare_ge_average (a b c d : Nat) :
    (a + b + c + d) ≤ 4 * povertyShare none a b c d := by
  simp only [povertyShare]; omega

/-! ## Art. 9(11)(b): banking and borrowing in obligation schemes -/

/-- End of the obligation period containing year `y` (2014-2020, 2021-2030, then ten-year
    periods after 2030 under Art. 8(1), fifth subparagraph). -/
def periodEnd (y : Nat) : Nat :=
  if y ≤ 2020 then 2020 else if y ≤ 2030 then 2030 else 2030 + 10 * ((y - 2021) / 10)

/-- Art. 9(11)(b): savings obtained in year `y` may be counted as if obtained in year `y'` (any
    of the four previous or three following years), not beyond the end of the obligation period. -/
def mayCountIn (y y' : Nat) : Bool :=
  y' + 4 ≥ y && y' ≤ y + 3 && y' ≤ periodEnd y

/-- Savings of 2029 cannot be counted in 2031 (the period ends in 2030), those of 2027 can be
    counted in 2030 and in 2023. -/
theorem banking_period_end :
    mayCountIn 2029 2031 = false ∧ mayCountIn 2027 2030 = true ∧ mayCountIn 2027 2023 = true := by
  decide

/-! ## Art. 11: energy management systems and energy audits -/

/-- An enterprise: energy consumption in GJ over the previous three years, and its status. -/
structure Enterprise where
  consumption : Nat × Nat × Nat
  hasEMS : Bool
  /-- Art. 11(10): energy performance contract covering the EMS elements and Annex XV. -/
  epcExempt : Bool
  /-- Art. 11(11): certified environmental management system including an Annex VI audit. -/
  envMgmtExempt : Bool
  deriving Repr

/-- Average annual consumption above `tj` TJ, without rounding (1 TJ = 1 000 GJ). -/
def averageAbove (e : Enterprise) (tj : Nat) : Bool :=
  3 * tj * 1000 < e.consumption.1 + e.consumption.2.1 + e.consumption.2.2

/-- Art. 11(10), (11): exempt from paragraphs 1 and 2. -/
def exempt (e : Enterprise) : Bool := e.epcExempt || e.envMgmtExempt

/-- Art. 11(1): an energy management system is required (above 85 TJ on average). -/
def emsRequired (e : Enterprise) : Bool := averageAbove e 85 && !exempt e

/-- Art. 11(2): an energy audit is required (above 10 TJ on average and no EMS). -/
def auditRequired (e : Enterprise) : Bool := averageAbove e 10 && !e.hasEMS && !exempt e

/-- Art. 11(1), second subparagraph: deadline for the energy management system. -/
def emsDeadline : Date := ⟨2027, 10, 11⟩

/-- Art. 11(2), third subparagraph: deadline for the first energy audit. -/
def firstAuditDeadline : Date := ⟨2026, 10, 11⟩

/-- Art. 11(2): subsequent audits at least every four years after the last one. -/
def nextAuditDue (last : Date) : Date := last.addMonths 48

/-- The 85 TJ threshold implies the 10 TJ one. -/
theorem above85_above10 (e : Enterprise) (h : averageAbove e 85 = true) :
    averageAbove e 10 = true := by
  simp only [averageAbove, decide_eq_true_eq] at *; omega

/-- An enterprise that has implemented an energy management system is never also required to
    carry out the Art. 11(2) audits. -/
theorem ems_no_audit (e : Enterprise) (h : e.hasEMS = true) : auditRequired e = false := by
  simp [auditRequired, h]

/-- An enterprise above 85 TJ without EMS and not exempt must both implement an EMS and, until
    it does, carry out audits. -/
theorem large_without_ems (e : Enterprise) (h1 : averageAbove e 85 = true) (h2 : e.hasEMS = false)
    (h3 : exempt e = false) : emsRequired e = true ∧ auditRequired e = true := by
  simp [emsRequired, auditRequired, h1, h2, h3, above85_above10 e h1]

/-! ## Art. 12: data centres -/

/-- Art. 12(1), (2): owners and operators of data centres with installed IT power demand of at
    least 500 kW publish the Annex VII information by 15 May each year from 2024, unless the
    centre serves exclusively defence and civil protection. -/
def dataCentreReports (itKW : Nat) (defenceOnly : Bool) : Bool := 500 ≤ itKW && !defenceOnly

/-- Art. 12(1): the reporting date of year `y` (from 2024). -/
def dataCentreReportDate (y : Nat) : Option Date := if 2024 ≤ y then some ⟨y, 5, 15⟩ else none

/-- Art. 12(4): centres of at least 1 MW are encouraged to apply the Code of Conduct; they are
    all subject to reporting (unless defence only). -/
theorem one_mw_reports (kw : Nat) (h : 1000 ≤ kw) : dataCentreReports kw false = true := by
  simp [dataCentreReports]; omega

/-! ## Arts. 36, 38, 39: dates -/

/-- Art. 36(1): general transposition deadline. -/
def transpositionDeadline : Date := ⟨2025, 10, 11⟩

/-- Art. 38: Directive 2012/27/EU is repealed with effect from this date. -/
def repeal2012_27 : Date := ⟨2025, 10, 12⟩

/-- Art. 39 as amended by Directive (EU) 2024/1788: Articles 13 to 16, 18 and 20 apply from. -/
def applicationArts13to20 : Date := ⟨2025, 10, 12⟩

/-- The repeal of Directive 2012/27/EU takes effect the day after the transposition deadline. -/
theorem repeal_day_after_transposition : transpositionDeadline.addDays 1 = repeal2012_27 := by
  decide

/-! ## Art. 2(40), (44), (45) and Annex III: high-efficiency cogeneration

Efficiencies are natural numbers on any fixed scale (for instance per mille of efficiency). In
the primary energy savings (PES) formula of Annex III, point (b), the heat pair (CHP Hη, Ref Hη)
and the electricity pair (CHP Eη, Ref Eη) must each share a scale, but the two pairs need not
share the same one, because only the ratios CHP Hη / Ref Hη and CHP Eη / Ref Eη enter the
formula. The harmonised reference values themselves are laid down in Commission Delegated
Regulation (EU) 2015/2402 (Art. 33(1)), see `EuLaw.Energy.CogenerationReferenceValues`. -/

/-- Art. 2(44): a small-scale cogeneration unit has an installed capacity below 1 MWe
    (`kwe` in kWe). -/
def isSmallScaleCogen (kwe : Nat) : Bool := kwe < 1000

/-- Art. 2(45): a micro-cogeneration unit has a maximum capacity below 50 kWe. -/
def isMicroCogen (kwe : Nat) : Bool := kwe < 50

/-- Art. 2(44), (45): every micro-cogeneration unit is a small-scale cogeneration unit. -/
theorem micro_is_small {kwe : Nat} (h : isMicroCogen kwe = true) :
    isSmallScaleCogen kwe = true := by
  simp [isMicroCogen, isSmallScaleCogen] at *; omega

/-- Annex III, point (b): the denominator CHP Hη / Ref Hη + CHP Eη / Ref Eη of the PES formula,
    multiplied by Ref Hη x Ref Eη so that it is a natural number. -/
def pesSum (h refH e refE : Nat) : Nat := h * refE + e * refH

/-- Annex III, point (b): PES = (1 - 1 / (CHP Hη / Ref Hη + CHP Eη / Ref Eη)) x 100 %, in basis
    points of primary energy, rounded down (so `1 - x` uses the ceiling of `x`). Negative savings
    are possible. `none` when a reference value is zero or there is no output at all, where the
    formula is undefined. -/
def pesBp (h refH e refE : Nat) : Option Int :=
  if refH * refE = 0 ∨ pesSum h refH e refE = 0 then none
  else some ((10000 : Int) -
    (((10000 * (refH * refE) + pesSum h refH e refE - 1) / pesSum h refH e refE : Nat) : Int))

/-- Annex III, point (b), without rounding: PES is at least `t` basis points (`t ≤ 10000`),
    i.e. 1 / (CHP Hη / Ref Hη + CHP Eη / Ref Eη) ≤ (10000 - t) / 10000, cross-multiplied. -/
def pesAtLeast (t h refH e refE : Nat) : Bool :=
  decide (10000 * (refH * refE) ≤ (10000 - t) * pesSum h refH e refE)

/-- Annex III, point (b), without rounding: PES is strictly positive. -/
def pesPositive (h refH e refE : Nat) : Bool := decide (refH * refE < pesSum h refH e refE)

/-- Annex III, point (a), first indent: the 10 % primary energy savings criterion. -/
def pesTenPercent (h refH e refE : Nat) : Bool := pesAtLeast 1000 h refH e refE

/-- Annex III, point (b): the exact criterion `pesAtLeast` and the rounded figure `pesBp` agree:
    PES is at least `t` basis points exactly when the rounded-down PES is. -/
theorem pesAtLeast_iff_pesBp {t h refH e refE : Nat} (ht : t ≤ 10000)
    (hr : refH * refE ≠ 0) (hs : pesSum h refH e refE ≠ 0) :
    pesAtLeast t h refH e refE = true ↔
      pesBp h refH e refE = some (10000 - ((10000 - t : Nat) : Int)) ∨
      ∃ v : Int, pesBp h refH e refE = some v ∧ (t : Int) ≤ v := by
  simp only [pesAtLeast, pesBp, hr, hs, false_or, ↓reduceIte, decide_eq_true_eq,
    Option.some.injEq, exists_eq_left']
  generalize pesSum h refH e refE = s at *
  generalize refH * refE = r at *
  have hs1 : 1 ≤ s := Nat.pos_of_ne_zero hs
  have key : (10000 * r + s - 1) / s ≤ 10000 - t ↔ 10000 * r ≤ (10000 - t) * s := by
    rw [Nat.le_iff_lt_add_one, Nat.div_lt_iff_lt_mul hs1, Nat.add_mul, Nat.one_mul]
    omega
  constructor
  · intro h; right; have := key.mpr h; omega
  · intro h
    rcases h with h | h
    · have : (10000 * r + s - 1) / s = 10000 - t := by omega
      exact key.mp (by omega)
    · exact key.mp (by omega)

/-- Annex III, point (a): 10 % savings imply positive savings. -/
theorem pesTenPercent_positive {h refH e refE : Nat} (hr : 0 < refH * refE)
    (h10 : pesTenPercent h refH e refE = true) : pesPositive h refH e refE = true := by
  simp only [pesTenPercent, pesAtLeast, pesPositive, decide_eq_true_eq] at *
  generalize pesSum h refH e refE = s at *
  generalize refH * refE = r at *
  omega

/-- Annex III, point (b): lowering the electricity reference value never reduces the primary
    energy savings (a less efficient separate production is easier to beat). -/
theorem pesAtLeast_antitone_refE {t h refH e refE refE' : Nat} (hle : refE' ≤ refE)
    (hp : pesAtLeast t h refH e refE = true) : pesAtLeast t h refH e refE' = true := by
  simp only [pesAtLeast, decide_eq_true_eq] at *
  simp only [pesSum] at *
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hle
  have e1 : 10000 * (refH * (refE' + d)) = 10000 * refH * refE' + 10000 * refH * d := by
    simp only [Nat.mul_add, Nat.mul_assoc]
  have e2 : (10000 - t) * (h * (refE' + d) + e * refH)
      = (10000 - t) * h * refE' + (10000 - t) * h * d + (10000 - t) * (e * refH) := by
    simp only [Nat.mul_add, Nat.mul_assoc]
  have e3 : 10000 * (refH * refE') = 10000 * refH * refE' := by simp only [Nat.mul_assoc]
  have e4 : (10000 - t) * (h * refE' + e * refH)
      = (10000 - t) * h * refE' + (10000 - t) * (e * refH) := by
    simp only [Nat.mul_add, Nat.mul_assoc]
  rw [e1, e2] at hp
  rw [e3, e4]
  rcases Nat.le_total ((10000 - t) * h) (10000 * refH) with hc | hc
  · have := Nat.mul_le_mul_right d hc
    omega
  · have := Nat.mul_le_mul_right refE' hc
    omega

/-- Annex III, point (b): the PES formula is symmetric in heat and electricity, so lowering the
    heat reference value never reduces the savings either. -/
theorem pesAtLeast_antitone_refH {t h refH refH' e refE : Nat} (hle : refH' ≤ refH)
    (hp : pesAtLeast t h refH e refE = true) : pesAtLeast t h refH' e refE = true := by
  have sw : ∀ a b c d, pesAtLeast t a b c d = pesAtLeast t c d a b := by
    intro a b c d
    unfold pesAtLeast pesSum
    rw [Nat.mul_comm b d, Nat.add_comm (a * d)]
  rw [sw] at hp ⊢
  exact pesAtLeast_antitone_refE hle hp

/-- Annex III, point (b): scaling one efficiency pair (CHP Eη and Ref Eη) by the same factor
    `k > 0` does not change the result, so each pair may use its own unit. -/
theorem pesAtLeast_scale_elec (t h refH e refE k : Nat) (hk : 0 < k) :
    pesAtLeast t h refH (e * k) (refE * k) = true ↔ pesAtLeast t h refH e refE = true := by
  simp only [pesAtLeast, decide_eq_true_eq]
  simp only [pesSum]
  have l : 10000 * (refH * (refE * k)) = 10000 * (refH * refE) * k := by
    simp only [Nat.mul_assoc]
  have r : (10000 - t) * (h * (refE * k) + e * k * refH)
      = (10000 - t) * (h * refE + e * refH) * k := by
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_comm k refH]
  rw [l, r]
  exact Nat.mul_le_mul_right_iff hk

/-- Annex III, point (a), third indent: direct CO2 emissions limit for fossil-fuelled
    cogeneration production, in g CO2 per kWh of combined energy output (less than 270). -/
def co2LimitGPerKWh : Nat := 270

/-- Annex III, point (a), fourth indent: end of the derogation for units in operation before
    10 October 2023. -/
def co2DerogationEnd : Date := ⟨2034, 1, 1⟩

/-- Annex III, point (a), fourth indent: units in operation before this date may derogate. -/
def co2DerogationCutoff : Date := ⟨2023, 10, 10⟩

/-- Annex III, point (a): the facts about a cogeneration unit relevant to high efficiency. -/
structure CogenFacts where
  /-- Art. 2(44), (45): electrical capacity in kWe. -/
  kwe : Nat
  /-- Annex III, point (a), third indent: the production is fuelled with fossil fuels. -/
  fossil : Bool
  /-- Annex III, point (a), third indent: date on which the unit was built or last
      substantially refurbished. -/
  builtOrRefurbished : Date
  /-- Annex III, point (a), fourth indent: date on which the unit first operated. -/
  firstOperation : Date
  /-- Annex III, point (a), third indent: direct CO2 emissions in g per kWh of output. -/
  co2GPerKWh : Nat
  /-- Annex III, point (a), fourth indent: an emission reduction plan reaching the threshold by
      1 January 2034 has been notified to the relevant operators and competent authorities. -/
  planNotified : Bool
  deriving Repr, DecidableEq

/-- Annex III, point (a), third and fourth indents, on date `d`. Assumption: "after the
    transposition of this Annex" means after the general transposition deadline of Art. 36(1)
    (11 October 2025). The derogation applies until (not including) 1 January 2034. -/
def co2CriterionMet (u : CogenFacts) (d : Date) : Bool :=
  !u.fossil || !decide (transpositionDeadline < u.builtOrRefurbished) ||
    decide (u.co2GPerKWh < co2LimitGPerKWh) ||
    (decide (u.firstOperation < co2DerogationCutoff) && u.planNotified &&
      decide (d < co2DerogationEnd))

/-- Annex III, point (a): high-efficiency cogeneration on date `d`, given the efficiencies and
    reference values. Units of at least 1 MWe need savings of at least 10 %; for small-scale and
    micro-cogeneration units any positive savings suffice (reading "may qualify" as an
    entitlement). The CO2 criterion applies in all cases. -/
def isHighEfficiency (u : CogenFacts) (d : Date) (h refH e refE : Nat) : Bool :=
  (if isSmallScaleCogen u.kwe then pesPositive h refH e refE
    else pesTenPercent h refH e refE) && co2CriterionMet u d

/-- Annex III, point (a): a unit meeting the 10 % criterion and the CO2 criterion is highly
    efficient whatever its size. -/
theorem highEfficiency_of_tenPercent {u : CogenFacts} {d : Date} {h refH e refE : Nat}
    (hr : 0 < refH * refE) (h10 : pesTenPercent h refH e refE = true)
    (hc : co2CriterionMet u d = true) : isHighEfficiency u d h refH e refE = true := by
  simp only [isHighEfficiency, hc, Bool.and_true]
  split
  · exact pesTenPercent_positive hr h10
  · exact h10

/-- Annex III, point (a), third indent: a non-fossil unit always meets the CO2 criterion. -/
theorem co2_nonfossil (u : CogenFacts) (d : Date) (h : u.fossil = false) :
    co2CriterionMet u d = true := by
  simp [co2CriterionMet, h]

/-- Annex III, point (a), fourth indent: from 1 January 2034 the derogation no longer helps a
    fossil unit built or refurbished after transposition that emits 270 g or more. -/
theorem co2_after_derogation (u : CogenFacts) (d : Date) (hf : u.fossil = true)
    (hb : transpositionDeadline < u.builtOrRefurbished) (he : co2LimitGPerKWh ≤ u.co2GPerKWh)
    (hd : co2DerogationEnd ≤ d) : co2CriterionMet u d = false := by
  have h1 : ¬ u.co2GPerKWh < co2LimitGPerKWh := by omega
  have h2 : ¬ d < co2DerogationEnd := fun h => absurd hd (by
    show ¬ co2DerogationEnd.toDays ≤ d.toDays; exact Nat.not_le.mpr h)
  simp [co2CriterionMet, hf, hb, h1, h2]

end EuLaw.Energy.Efficiency

namespace EuLaw.Energy.Buildings

open EuLaw.Time

/-! ## Art. 7: new buildings -/

/-- Art. 7(1): first year from which new buildings must be zero-emission buildings: 2028 for
    buildings owned by public bodies, 2030 for all (both from 1 January). -/
def zebFromYear (publicOwned : Bool) : Nat := if publicOwned then 2028 else 2030

/-- Art. 7(1), (4): a new building completed in `year` must be a zero-emission building, unless
    the Member State uses the option of Art. 7(4) and the building permit application was
    submitted (in `permitYear`) before the date. -/
def zebRequired (publicOwned : Bool) (year permitYear : Nat) (useArt7_4 : Bool) : Bool :=
  zebFromYear publicOwned ≤ year && !(useArt7_4 && permitYear < zebFromYear publicOwned)

/-- Art. 7(2): life-cycle GWP must be calculated and disclosed in the EPC: from 2028 above
    1 000 m2 useful floor area, from 2030 for all new buildings. -/
def gwpRequired (floorArea year : Nat) : Bool :=
  (2028 ≤ year && 1000 < floorArea) || 2030 ≤ year

/-- Public buildings are never subject to a later ZEB date than other buildings. -/
theorem public_first (y p : Nat) (o : Bool) (h : zebRequired false y p o = true) :
    zebRequired true y p o = true ∨ (o = true ∧ p < 2028) := by
  cases o <;> simp_all [zebRequired, zebFromYear] <;> omega

/-- From 2030, without the permit option, every new building is a ZEB. -/
theorem all_zeb_2030 (pub : Bool) (y p : Nat) (h : 2030 ≤ y) : zebRequired pub y p false = true := by
  cases pub <;> simp [zebRequired, zebFromYear] <;> omega

/-! ## Art. 9(1): MEPS for non-residential buildings -/

/-- Art. 9(1): percentage of a stock of buildings (primary energy indicators in kWh/(m2.y))
    above a threshold `t`, rounded down. -/
def shareAbovePct (stock : List Nat) (t : Nat) : Nat :=
  if stock.length = 0 then 0 else (stock.filter (t < ·)).length * 100 / stock.length

/-- Art. 9(1), third subparagraph: `t` is a valid "x % threshold" for the 2020 stock if no more
    than x % of the stock is above it (exact comparison). -/
def validThreshold (stock : List Nat) (pct t : Nat) : Bool :=
  (stock.filter (t < ·)).length * 100 ≤ pct * stock.length

/-- Art. 9(1), fifth subparagraph: a non-residential building with indicator `e` complies in
    year `y` with the 16 % threshold `t16` (from 2030) and the 26 % threshold `t26` (from 2033). -/
def nrCompliant (t16 t26 e y : Nat) : Bool :=
  if y < 2030 then true else if y < 2033 then e ≤ t16 else e ≤ t26

/-- A threshold leaving 26 % of the stock above it is never higher than one leaving 16 % above:
    if `t16 < t26` then at least as many buildings are above `t16` as above `t26`. -/
theorem filter_length_mono (stock : List Nat) {a b : Nat} (h : a ≤ b) :
    (stock.filter (b < ·)).length ≤ (stock.filter (a < ·)).length := by
  induction stock with
  | nil => simp
  | cons x xs ih =>
    simp only [List.filter_cons]
    by_cases hb : b < x
    · have ha : a < x := by omega
      simp [hb, ha]; omega
    · by_cases ha : a < x
      · simp [hb, ha]; omega
      · simp [hb, ha]; omega

/-- Art. 9(1): with `t26 ≤ t16`, a building complying with the 2033 standard complies in every
    year (the standards only tighten). -/
theorem nr_2033_suffices (t16 t26 e y : Nat) (ht : t26 ≤ t16) (h : e ≤ t26) :
    nrCompliant t16 t26 e y = true := by
  simp only [nrCompliant]; split
  · rfl
  · split <;> simp <;> omega

/-! ## Art. 9(2): residential trajectory -/

/-- Art. 9(2), third subparagraph: the residential stock average primary energy use `avg`
    (kWh/(m2.y)) meets the milestone of year 2030 (at least 16 % below 2020) or 2035 (at least
    `pct35` % below, a national value between 20 % and 22 %). -/
def meetsMilestone (avg2020 avg y pct35 : Nat) : Bool :=
  if y = 2030 then avg * 100 ≤ avg2020 * 84
  else if y = 2035 then 20 ≤ pct35 && pct35 ≤ 22 && avg * 100 ≤ avg2020 * (100 - pct35)
  else true

/-- Art. 9(2), fourth subparagraph: at least 55 % of the decrease comes from renovating the 43 %
    worst-performing residential buildings. -/
def worstPerformingShareOk (totalDecrease worstDecrease : Nat) : Bool :=
  totalDecrease * 55 ≤ worstDecrease * 100

/-- Meeting the 2035 milestone means the 2030 level is still respected. -/
theorem milestone_2035_implies_2030 (a0 a p : Nat) (h : meetsMilestone a0 a 2035 p = true) :
    meetsMilestone a0 a 2030 p = true := by
  simp [meetsMilestone] at h ⊢
  have : a0 * (100 - p) ≤ a0 * 84 := Nat.mul_le_mul_left _ (by omega)
  omega

/-- Art. 9(2): a national 2035 value outside 20 to 22 % is not admissible. -/
theorem pct35_range : meetsMilestone 200 150 2035 23 = false := by decide

/-! ## Art. 9(6): exemptions from MEPS -/

/-- Art. 9(6) points (c) to (e), the computable ones: temporary buildings used two years or
    less, residential buildings used less than four months a year, stand-alone buildings under
    50 m2. -/
def mepsExemptable (temporaryYears : Option Nat) (residentialMonthsUsed : Option Nat)
    (standAloneArea : Option Nat) : Bool :=
  (match temporaryYears with | some n => n ≤ 2 | none => false) ||
  (match residentialMonthsUsed with | some m => m < 4 | none => false) ||
  (match standAloneArea with | some a => a < 50 | none => false)

/-! ## Art. 10(3): solar energy -/

/-- Building categories of Art. 10(3). -/
inductive SolarCase where
  /-- (a) new public and non-residential buildings. -/
  | newPublicOrNonResidential
  /-- (b) existing public buildings. -/
  | existingPublic
  /-- (c) existing non-residential buildings undergoing major renovation or permitted works. -/
  | existingNonResidentialRenovated
  /-- (d) new residential buildings. -/
  | newResidential
  /-- (e) new roofed car parks physically adjacent to buildings. -/
  | newRoofedCarPark
  deriving DecidableEq, Repr

/-- Art. 10(3): the year by 31 December of which suitable solar installations must be deployed
    (where technically suitable and economically and functionally feasible), given the useful
    floor area in m2; `none` if not covered. -/
def solarDeadlineYear : SolarCase → Nat → Option Nat
  | .newPublicOrNonResidential, a => if 250 < a then some 2026 else none
  | .existingPublic, a =>
      if 2000 < a then some 2027 else if 750 < a then some 2028
      else if 250 < a then some 2030 else none
  | .existingNonResidentialRenovated, a => if 500 < a then some 2027 else none
  | .newResidential, _ => some 2029
  | .newRoofedCarPark, _ => some 2029

/-- Art. 10(3)(b): a larger existing public building never has a later deadline. -/
theorem existingPublic_larger_earlier {a b y : Nat} (h : a ≤ b)
    (ha : solarDeadlineYear .existingPublic a = some y) :
    ∃ y', solarDeadlineYear .existingPublic b = some y' ∧ y' ≤ y := by
  have key : ∀ x, solarDeadlineYear .existingPublic x = if 2000 < x then some 2027
      else if 750 < x then some 2028 else if 250 < x then some 2030 else none := fun _ => rfl
  rw [key] at ha; rw [key]
  by_cases h1 : 2000 < a <;> by_cases h2 : 750 < a <;> by_cases h3 : 250 < a <;>
    by_cases g1 : 2000 < b <;> by_cases g2 : 750 < b <;> by_cases g3 : 250 < b <;>
    simp [h1, h2, h3, g1, g2, g3] at ha ⊢ <;> omega

/-! ## Art. 11 and Art. 19(2): zero-emission and A+ thresholds -/

/-- Art. 11(3): the ZEB maximum energy demand threshold is at least 10 % below the NZEB
    threshold in force on 28 May 2024. -/
def zebThresholdOk (zeb nzeb2024 : Nat) : Bool := zeb * 100 ≤ nzeb2024 * 90

/-- Art. 19(2), second subparagraph: the optional A+ class: maximum energy demand threshold at
    least 20 % below the ZEB threshold, and more renewable energy generated on site than total
    annual primary energy demand. -/
def aPlusEligible (demandThreshold zebThreshold generation demand : Nat) : Bool :=
  demandThreshold * 100 ≤ zebThreshold * 80 && demand < generation

/-- An A+ threshold is at least 28 % below the 2024 NZEB threshold. -/
theorem aPlus_vs_nzeb (t z n g d : Nat) (h1 : zebThresholdOk z n = true)
    (h2 : aPlusEligible t z g d = true) : t * 100 * 100 ≤ n * 72 * 100 := by
  simp only [zebThresholdOk, aPlusEligible, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-! ## Art. 14: sustainable mobility -/

/-- Art. 14(1): new non-residential buildings and non-residential buildings undergoing major
    renovation with more than five parking spaces: recharging points (one for every five
    spaces, one for every two for offices; read as one per complete group, rounded down,
    assumption), pre-cabled spaces (at least 50 %, rounded up), ducting for the rest. Returns
    (recharging points, pre-cabled spaces). -/
def nonResidentialNewOrRenovated (spaces : Nat) (office : Bool) : Nat × Nat :=
  if spaces ≤ 5 then (0, 0)
  else (if office then spaces / 2 else spaces / 5, (spaces + 1) / 2)

/-- Art. 14(2): all non-residential buildings with more than 20 spaces, by 1 January 2027: one
    recharging point per ten spaces (or ducting for at least 50 %). -/
def existingNonResidentialPoints (spaces : Nat) : Nat := if spaces ≤ 20 then 0 else spaces / 10

/-- Art. 14(4): new residential buildings with more than three spaces (and those undergoing
    major renovation): pre-cabling for at least 50 % (rounded up); new ones also at least one
    recharging point; two bicycle spaces per building unit. Returns (points, pre-cabled,
    bicycle spaces). -/
def residential (spaces units : Nat) (new : Bool) : Nat × Nat × Nat :=
  if spaces ≤ 3 then (0, 0, 0) else (if new then 1 else 0, (spaces + 1) / 2, 2 * units)

/-- Art. 14(1): above five spaces there is always at least one recharging point and at least
    half the spaces are pre-cabled. -/
theorem nr_at_least_one (s : Nat) (o : Bool) (h : 5 < s) :
    1 ≤ (nonResidentialNewOrRenovated s o).1 ∧ s ≤ 2 * (nonResidentialNewOrRenovated s o).2 := by
  have hs : ¬ s ≤ 5 := by omega
  cases o <;> simp [nonResidentialNewOrRenovated, hs] <;> omega

/-- Offices never get fewer points than other non-residential buildings. -/
theorem office_more_points (s : Nat) :
    (nonResidentialNewOrRenovated s false).1 ≤ (nonResidentialNewOrRenovated s true).1 := by
  simp only [nonResidentialNewOrRenovated]; split <;> simp <;> omega

/-! ## Art. 17(15): fossil fuel boilers -/

/-- Art. 17(15): from 1 January 2025 no financial incentives for stand-alone fossil fuel boilers,
    except those selected for investment before 2025 under the RRF, ERDF or CAP rules cited. -/
def fossilBoilerIncentiveAllowed (year : Nat) (selectedBefore2025 : Bool) : Bool :=
  year < 2025 || selectedBefore2025

/-! ## Art. 19: energy performance certificates -/

/-- Art. 19(2): energy performance classes on a closed A to G scale, with the optional A+. -/
inductive EPCClass where
  | aPlus | a | b | c | d | e | f | g
  deriving DecidableEq, Repr

/-- Rank: 0 for A+, 7 for G (higher is worse). -/
def EPCClass.rank : EPCClass → Nat
  | .aPlus => 0 | .a => 1 | .b => 2 | .c => 3 | .d => 4 | .e => 5 | .f => 6 | .g => 7

/-- Art. 19(13): "below level C": D, E, F or G. -/
def EPCClass.belowC (k : EPCClass) : Bool := 3 < k.rank

/-- Art. 19(5): recommendations are required unless the building already achieves class A. -/
def EPCClass.needsRecommendations (k : EPCClass) : Bool := 1 < k.rank

/-- Art. 19(13): validity of at most 10 years. -/
def validityOk (years : Nat) : Bool := years ≤ 10

/-- Art. 19(13): the date by which owners of a building certified below C are invited to a
    one-stop shop: the earlier of the expiry of the certificate (validity `years`) and five years
    after issuance. -/
def renovationAdviceDate (issued : Date) (years : Nat) : Date :=
  issued.addMonths (12 * min years 5)

/-- A class needing no recommendations is never below C. -/
theorem no_recs_not_belowC (k : EPCClass) (h : k.needsRecommendations = false) :
    k.belowC = false := by
  cases k <;> simp_all [EPCClass.needsRecommendations, EPCClass.belowC, EPCClass.rank]

/-- With the maximum validity of 10 years, the invitation comes after five years. -/
theorem advice_after_five (d : Date) : renovationAdviceDate d 10 = d.addMonths 60 := rfl

/-! ## Art. 23: inspections -/

/-- Art. 23(1), (3): maximum interval in years between inspections of heating, ventilation and
    air-conditioning systems: over 70 kW at least every five years, over 290 kW every three;
    `none` at or below 70 kW. -/
def inspectionInterval (kw : Nat) : Option Nat :=
  if 290 < kw then some 3 else if 70 < kw then some 5 else none

/-- A larger system is never inspected less often. -/
theorem inspection_mono {a b n : Nat} (h : a ≤ b) (ha : inspectionInterval a = some n) :
    ∃ m, inspectionInterval b = some m ∧ m ≤ n := by
  simp only [inspectionInterval] at *
  split at ha <;> (try split at ha) <;> simp at ha <;> subst ha <;>
    (split <;> (try split)) <;> simp <;> omega

/-! ## Arts. 35 to 37: dates -/

/-- Art. 35(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2026, 5, 29⟩

/-- Art. 35(1), second subparagraph: deadline for Art. 17(15). -/
def art17_15Deadline : Date := ⟨2025, 1, 1⟩

/-- Art. 36: Directive 2010/31/EU repealed with effect from this date; Art. 37: Articles 30, 31,
    33 and 34 apply from it. -/
def repeal2010_31 : Date := ⟨2026, 5, 30⟩

/-- The repeal takes effect the day after the transposition deadline. -/
theorem repeal_day_after : transpositionDeadline.addDays 1 = repeal2010_31 := by decide

end EuLaw.Energy.Buildings
