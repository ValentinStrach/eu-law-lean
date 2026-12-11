import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2019/631: CO2 emission performance standards for new cars and vans

ELI: http://data.europa.eu/eli/reg/2019/631/oj

Source: consolidated version 02019R0631-20250709, retrieved from CELLAR on 11 December 2026. It
incorporates Regulation (EU) 2023/851 (M5: 55 % and 50 % in 2030, 100 % from 2035, ZLEV benchmark,
end of the niche derogation after 2028), Delegated Regulation (EU) 2025/371 (M8: TM0 values for
2025 and 2026) and Regulation (EU) 2025/1214 of 17 June 2025 (M9, OJ L 19.6.2025: three-year
compliance for 2025 to 2027). CELLAR records no amending act after 2025/1214. Pending proposals
were not checked against their text; none is modelled. No judgment of the Court of Justice is
linked to the act by CELLAR; none is cited.

## Checked figures and rules

* Art. 1(4), (5), (5a): from 2025 the EU fleet-wide target is the target in 2021 (Annex I point
  6.0) reduced by 15 % (cars and vans), from 2030 by 55 % (cars) or 50 % (vans), from 2035 by
  100 %. Art. 1(6): ZLEV benchmark of 25 % (cars) and 17 % (vans) from 2025 to 2029.
* Art. 2(1)-(4): scope (M1 and N1 first registered in the Union; a previous registration outside
  the Union less than three months earlier is ignored; special purpose vehicles excluded;
  zero-emission N vehicles above 2 610 or 2 840 kg counted as vans from 2025 when the excess mass
  is due only to the energy storage system). Art. 2(4): a manufacturer that, with its connected
  undertakings, is responsible for fewer than 1 000 new cars or fewer than 1 000 new vans
  registered in the previous calendar year is outside Art. 4, Art. 7(4)(b), (c), Art. 8 and
  Art. 9(1)(a), (c), unless it applies for and is granted an Art. 10 derogation.
* Art. 3(1)(m): a zero- and low-emission vehicle (ZLEV) emits from 0 up to 50 g CO2/km.
* Art. 4(1)(c) and second subparagraph: from 2025 the specific emissions target is the one of
  Annex I point 6.3; a negative target is 0 g/km. Art. 4(3): 95 % of cars counted in 2020, 100 %
  from 2021.
* Art. 4(1a) (2025/1214): for 2025 to 2027 compliance is assessed over the three years: the
  annual average emissions and the annual targets are each averaged, weighted by the number of
  newly registered vehicles of each year; for a year in a pool, the pool's values are used.
* Art. 5: super-credits 2 (2020), 1,67 (2021), 1,33 (2022), 1 from 2023; cap 7,5 g CO2/km.
* Art. 6: pooling; no pooling for a derogation holder (6(1)); at most five calendar years,
  agreement by 31 December of the first pooled year, or up to 31 December 2027 for a pool
  covering 2025 or 2026 (6(2)); data exchange limited to average emissions, target and total
  registrations unless all members belong to one group (6(5), 6(6)); the pool is one
  manufacturer for Art. 4 unless the Commission notified a failure to pay under 6(3) (6(7)).
* Art. 7(2), (4), (5) and Art. 9(1): Member State data by 28 February; provisional calculation
  by 30 June; error notifications within three months of the provisional notification;
  confirmation by 31 October; publication of the list by 31 October.
* Art. 8(1), (2): excess emissions premium = (excess emissions x EUR 95) x number of newly
  registered vehicles; the excess is in g/km, rounded to three decimals, after Art. 11 savings.
  For 2025 to 2027 the premium is imposed on the three-year excess (Art. 8(1), second
  subparagraph).
* Art. 10(1)-(3): derogation for manufacturers of fewer than 10 000 new cars or 22 000 new vans
  a year, if not in a group, or in a group below those totals, or with own production
  facilities and design centre; until and including 2035; application by 31 October of the first
  year. Art. 10(4): niche derogation for 10 000 to 300 000 new cars, until and including 2028,
  target 45 % below 2007 and, for 2025 to 2028, a further 15 % below that. Art. 10(6): revocation
  with effect from 1 January of the next year.
* Art. 11(1): eco-innovation savings capped at 7 g/km until 2024, 6 g/km from 2025 to 2029,
  4 g/km from 2030 to 2034.
* Annex I, Part A and Part B, points 6.1 to 6.3: fleet-wide targets, reference targets with the
  mass adjustment a x (TM - TM0), TM0 = 1 650,15 kg (cars) and 2 161,13 kg (vans) in 2025 and 2026
  (M8), ZLEV factor (1 + y - x) clamped to [1,0; 1,05] for 2025 to 2029, and for vans the
  correction - (average reference target - fleet-wide target).

## Corrections to the figures of the brief

* The reductions are of the EU fleet-wide *target* in 2021 (Annex I point 6.0), not of 2021
  emissions.
* The 1 000-vehicle exemption is in Art. 2(4), not Art. 10; it counts the previous calendar year
  with connected undertakings and disapplies only the provisions listed above.
* Art. 10(1) also requires one of conditions (a) to (c); the 10 000 to 300 000 niche derogation
  of Art. 10(4) is a separate regime, for cars only, ending in 2028.
* Regulation 2025/1214 provides the three-year averaging; the brief's figures (15 %, 55 % and
  50 %, 100 %, EUR 95, 1 000, 10 000 and 22 000) are confirmed.

## Assumptions

* Units: emissions and targets in mg CO2/km (three decimals of g/km), test mass in hundredths of
  a kilogram, slopes in micrograms CO2/km per kilogram, premiums in thousandths of a euro
  (exact) and in cents (rounded down; Art. 8 does not say how to round to the cent), ZLEV shares
  and factors in per mille.
* The EU fleet-wide target in 2021 is a parameter: the act defines it by a formula on 2021 data
  (Annex I point 6.0) and states no figure. Before 2025 `reductionPct` is 0 by convention; the
  95 and 147 g/km targets of Art. 1(2) use another test procedure and are not modelled.
* The slope formulas of Annex I (a2025, a2030, a2035, a2035,L, a2035,H) and the ZLEVspecific
  formula are images missing from the extracted text: the slopes and the manufacturer's ZLEV
  share y are inputs. So is the van average reference target (øtargets).
* Mass-adjustment terms are rounded with Lean's `Int` division; a negative target is 0 g/km
  (Art. 4(1), second subparagraph). Applying the ZLEV factor after clamping to 0 is equivalent,
  as the factor is at least 1.
* Fleet-wide targets are rounded down to the mg/km.
* The Art. 2(4) and Art. 10(1) thresholds are read category by category (cars counted against
  the car threshold, vans against the van threshold). The Art. 10(4) range "between 10 000 and
  300 000" is read inclusively.
* The three-year premium of Art. 8(1), second subparagraph, uses as "number of newly registered
  vehicles" the total of the three years, and rounds the weighted excess to the nearest mg/km
  (halves up).
* A pool's target is an input: it is not in general the weighted mean of member targets, because
  of the ZLEV clamp and the van slope switch; the theorems assume it is at least that mean.
* Eco-innovation savings after 2034 are 0: Art. 11(1) states no cap beyond 2034.
* The three-month window of Art. 7(5) is computed with Regulation 1182/71
  (`Reg1182_71.periodEndDate`, holidays as input). The pool deadline extension of Art. 6(2),
  second subparagraph, is applied only to agreements whose first year is 2025 or 2026 (an
  agreement starting earlier would literally "cover" 2025, but its own first year has passed).
* Art. 2(4) for 2025 to 2027: whether the manufacturer is exempt is an input of the period
  premium (the "previous calendar year" of a three-year period is not specified).
* Only `EuLaw.Time` (dates and Regulation 1182/71) is reused; no other Climate module models
  road vehicles (the 55 % of
  Regulation 2021/1119 is economy-wide and is not related to the 55 % of Art. 1(5)).

Not modelled: Annexes II and III (monitoring data), Art. 7(1), (3), (6) to (9), Arts. 7a, 12, 13,
14, 14a, 15, 16, 17 (reports, delegation, committee), Art. 18 (repeal), the pre-2025 targets of
Annex I points 1 to 5 and the 2007-based target computation beyond the given input.
-/

namespace EuLaw.Climate.CarCO2

open EuLaw.Time

/-! ## Vehicle categories and EU fleet-wide targets (Art. 1, Annex I point 6.1) -/

/-- Art. 2(1): passenger cars (category M1) and light commercial vehicles (category N1). -/
inductive Category where
  | passengerCar
  | lightCommercial
  deriving DecidableEq, Repr

/-- Art. 1(5)(a), (b): the 2030 reduction in percent: 55 % for cars, 50 % for vans. -/
def pct2030 : Category → Nat
  | .passengerCar => 55
  | .lightCommercial => 50

/-- Art. 1(4), (5), (5a): reduction of the EU fleet-wide target in 2021 applying in year `y`, in
    percent: 15 from 2025 to 2029, `pct2030` from 2030 to 2034, 100 from 2035. Before 2025: 0, a
    convention only (the earlier targets of Art. 1(2) are on another test basis). -/
def reductionPct (c : Category) (y : Nat) : Nat :=
  if y < 2025 then 0
  else if y < 2030 then 15
  else if y < 2035 then pct2030 c
  else 100

/-- Annex I, Parts A and B, points 6.1.1 to 6.1.3: the EU fleet-wide target in year `y`, in
    mg/km, from the EU fleet-wide target2021 `base` (Annex I point 6.0), rounded down. -/
def fleetTarget (c : Category) (base y : Nat) : Nat :=
  base * (100 - reductionPct c y) / 100

/-- Art. 1(4) to (5a): the reduction never decreases over time. -/
theorem reductionPct_mono (c : Category) {y₁ y₂ : Nat} (h : y₁ ≤ y₂) :
    reductionPct c y₁ ≤ reductionPct c y₂ := by
  cases c <;> simp only [reductionPct, pct2030] <;> repeat' split
  all_goals omega

/-- Art. 1(4) to (5a): the reduction is at most 100 %. -/
theorem reductionPct_le_100 (c : Category) (y : Nat) : reductionPct c y ≤ 100 := by
  cases c <;> simp only [reductionPct, pct2030] <;> repeat' split
  all_goals omega

/-- Art. 1(4) to (5a), Annex I point 6.1: the EU fleet-wide targets are non-increasing over
    time. -/
theorem fleetTarget_antitone (c : Category) (base : Nat) {y₁ y₂ : Nat} (h : y₁ ≤ y₂) :
    fleetTarget c base y₂ ≤ fleetTarget c base y₁ := by
  have hm := reductionPct_mono c h
  unfold fleetTarget
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  omega

/-- Art. 1(5a), Annex I point 6.1.3: from 2035 the EU fleet-wide target is 0 g/km. -/
theorem fleetTarget_zero_from_2035 (c : Category) (base y : Nat) (h : 2035 ≤ y) :
    fleetTarget c base y = 0 := by
  have hr : reductionPct c y = 100 := by
    cases c <;> simp only [reductionPct, pct2030] <;> repeat' split
    all_goals omega
  unfold fleetTarget
  rw [hr]
  simp

/-- Art. 1(5): from 2030 to 2034 the reduction for cars is larger than for vans. -/
theorem cars_stricter_2030 (y : Nat) (h1 : 2030 ≤ y) (h2 : y < 2035) :
    reductionPct .lightCommercial y < reductionPct .passengerCar y := by
  simp only [reductionPct, pct2030]
  repeat' split
  all_goals omega

/-- Art. 1(4) to (5a): at no time is the reduction for vans larger than for cars. -/
theorem vans_le_cars (y : Nat) :
    reductionPct .lightCommercial y ≤ reductionPct .passengerCar y := by
  simp only [reductionPct, pct2030]
  repeat' split
  all_goals omega

/-! ## Scope (Arts. 2 and 3) -/

/-- Art. 2(1)(b): the reference mass thresholds (2 610 kg or 2 840 kg, as the case may be) above
    which a zero-emission N vehicle may still count as a van. -/
def zevMassThresholds : List Nat := [2610, 2840]

/-- Art. 2: facts about a vehicle relevant to scope. -/
structure Vehicle where
  /-- Art. 2(1): M1 or N1 within Regulation 715/2007, if either. -/
  category : Option Category
  /-- Art. 2(1)(b): a zero-emission category N vehicle above the reference mass threshold. -/
  heavyZeroEmissionN : Bool
  /-- Art. 2(1)(b): the excess reference mass is due only to the energy storage system. -/
  excessDueToBatteryOnly : Bool
  /-- Art. 2(3): special purpose vehicle (Part A, point 5, of Annex I to Reg 2018/858). -/
  specialPurpose : Bool
  /-- Art. 2(1): first registration in the Union. -/
  firstUnionRegistration : Bool
  /-- Art. 2(1), (2): months between a previous registration outside the Union and the Union
      registration, if there was one. -/
  monthsSinceOutsideRegistration : Option Nat
  deriving Repr

/-- Art. 2(1)(b): the category in which the vehicle is counted in year `y`: heavy zero-emission N
    vehicles count as vans from 2025 when the excess mass is due only to the battery. -/
def countedCategory (v : Vehicle) (y : Nat) : Option Category :=
  match v.category with
  | some c => some c
  | none =>
    if 2025 ≤ y ∧ v.heavyZeroEmissionN = true ∧ v.excessDueToBatteryOnly = true then
      some .lightCommercial
    else none

/-- Art. 2(1), (2): the vehicle is "new": first Union registration and no previous registration
    outside the Union, ignoring one made less than three months before. -/
def isNew (v : Vehicle) : Bool :=
  v.firstUnionRegistration &&
    match v.monthsSinceOutsideRegistration with
    | none => true
    | some m => decide (m < 3)

/-- Art. 2(1) to (3): the vehicle is within the scope of the Regulation in year `y`. -/
def inScope (v : Vehicle) (y : Nat) : Bool :=
  (countedCategory v y).isSome && isNew v && !v.specialPurpose

/-- Art. 2(3): special purpose vehicles are never in scope. -/
theorem specialPurpose_out (v : Vehicle) (y : Nat) (h : v.specialPurpose = true) :
    inScope v y = false := by
  simp [inScope, h]

/-- Art. 3(1)(m): a zero- and low-emission vehicle has tailpipe emissions from 0 up to
    50 g CO2/km (here in mg/km). -/
def isZLEV (emissionsMg : Nat) : Bool := emissionsMg ≤ 50000

/-- Art. 4(3): percentage of a manufacturer's new cars taken into account: 95 % in 2020, 100 %
    from 2021. -/
def phaseInPct (y : Nat) : Nat := if y ≤ 2020 then 95 else 100

/-- Art. 5: super-credit multiplier for a car below 50 g CO2/km, in hundredths: 2 in 2020, 1,67 in
    2021, 1,33 in 2022, 1 from 2023. -/
def superCredit (y : Nat) : Nat :=
  if y ≤ 2020 then 200 else if y = 2021 then 167 else if y = 2022 then 133 else 100

/-- Art. 5: cap of 7,5 g CO2/km (in mg/km) on super-credits over 2020 to 2022. -/
def superCreditCapMg : Nat := 7500

/-- Art. 5: super-credits decrease over time and are 1 from 2023. -/
theorem superCredit_antitone {y₁ y₂ : Nat} (h : y₁ ≤ y₂) : superCredit y₂ ≤ superCredit y₁ := by
  simp only [superCredit]
  repeat' split
  all_goals omega

/-! ## Specific emissions targets (Art. 4(1), Annex I points 6.2 and 6.3) -/

/-- Art. 1(6), Annex I points 6.3.1 of Parts A and B: the ZLEV benchmark x in per mille: 250 for
    cars and 170 for vans. -/
def zlevBenchmark : Category → Nat
  | .passengerCar => 250
  | .lightCommercial => 170

/-- Annex I points 6.3.1: the ZLEV factor (1 + y - x) in per mille, clamped to [1 000, 1 050];
    `share` is the manufacturer's ZLEV share y in per mille. -/
def zlevFactor (c : Category) (share : Nat) : Nat :=
  min 1050 (max 1000 (1000 + share - zlevBenchmark c))

/-- Annex I points 6.3.1: the ZLEV factor is between 1,0 and 1,05. -/
theorem zlevFactor_bounds (c : Category) (share : Nat) :
    1000 ≤ zlevFactor c share ∧ zlevFactor c share ≤ 1050 := by
  simp only [zlevFactor, Nat.min_def, Nat.max_def]
  repeat' split
  all_goals omega

/-- Annex I points 6.3.1: a higher ZLEV share never lowers the ZLEV factor. -/
theorem zlevFactor_mono (c : Category) {s₁ s₂ : Nat} (h : s₁ ≤ s₂) :
    zlevFactor c s₁ ≤ zlevFactor c s₂ := by
  simp only [zlevFactor, Nat.min_def, Nat.max_def]
  repeat' split
  all_goals omega

/-- Annex I, Parts A and B, point 6.2.1 (M8): TM0 for 2025 and 2026 in hundredths of a kg:
    1 650,15 kg for cars, 2 161,13 kg for vans. -/
def tm0Fixed : Category → Int
  | .passengerCar => 165015
  | .lightCommercial => 216113

/-- Annex I point 6.2.1 and Art. 14(1)(d): TM0 in year `y`; outside 2025 and 2026 it is the value
    adjusted under Art. 14(1)(d), given as `adjusted`. -/
def tm0 (c : Category) (y : Nat) (adjusted : Int) : Int :=
  if y = 2025 ∨ y = 2026 then tm0Fixed c else adjusted

/-- Annex I points 6.2 and 6.3: the inputs of a manufacturer's specific emissions target. -/
structure TargetInputs where
  /-- Annex I point 6.0: EU fleet-wide target2021, in mg/km. -/
  base2021 : Nat
  /-- Annex I point 6.2.1: the manufacturer's average test mass TM, in hundredths of a kg. -/
  tm : Int
  /-- Annex I point 6.2.1: TM0, in hundredths of a kg (see `tm0`). -/
  tm0 : Int
  /-- Annex I point 6.2: the slope a (cars), or for vans the slope for TM ≤ TM0 (a2025, a2030,
      a2035,L), in micrograms CO2/km per kg. -/
  slopeLow : Int
  /-- Annex I Part B point 6.2: for vans, the slope for TM > TM0 (a2021, a2035,H), in micrograms
      CO2/km per kg; not used for cars. -/
  slopeHigh : Int
  /-- Annex I Part B point 6.3: øtargets, the registration-weighted average of all van
      manufacturers' reference targets, in mg/km; not used for cars. -/
  avgRefTargets : Int
  /-- Annex I points 6.3.1: the manufacturer's ZLEV share y, in per mille. -/
  zlevShare : Nat
  deriving Repr

/-- Annex I point 6.2: the slope applied: for cars always `slopeLow`; for vans `slopeLow` if
    TM ≤ TM0 and `slopeHigh` otherwise. -/
def slope (c : Category) (i : TargetInputs) : Int :=
  match c with
  | .passengerCar => i.slopeLow
  | .lightCommercial => if i.tm ≤ i.tm0 then i.slopeLow else i.slopeHigh

/-- Annex I point 6.2: the specific emissions reference target in mg/km (may be negative):
    fleet-wide target + a x (TM - TM0). -/
def referenceTarget (c : Category) (y : Nat) (i : TargetInputs) : Int :=
  (fleetTarget c i.base2021 y : Int) + slope c i * (i.tm - i.tm0) / 100000

/-- Annex I Part B points 6.3: for vans, the reference target minus (øtargets - fleet-wide
    target); for cars, the reference target itself. -/
def adjustedTarget (c : Category) (y : Nat) (i : TargetInputs) : Int :=
  match c with
  | .passengerCar => referenceTarget c y i
  | .lightCommercial =>
    referenceTarget c y i - (i.avgRefTargets - (fleetTarget c i.base2021 y : Int))

/-- Art. 4(1)(c) and second subparagraph, Annex I points 6.3: the specific emissions target in
    mg/km from 2025: negative values become 0; from 2025 to 2029 the ZLEV factor applies. -/
def specificTarget (c : Category) (y : Nat) (i : TargetInputs) : Nat :=
  let t := (adjustedTarget c y i).toNat
  if y ≤ 2029 then t * zlevFactor c i.zlevShare / 1000 else t

/-- Annex I points 6.3.1: the ZLEV factor only relaxes the target (2025 to 2029). -/
theorem zlev_relaxes (c : Category) (y : Nat) (i : TargetInputs) :
    (adjustedTarget c y i).toNat ≤ specificTarget c y i := by
  unfold specificTarget
  split
  · have hz := (zlevFactor_bounds c i.zlevShare).1
    apply (Nat.le_div_iff_mul_le (by decide)).2
    exact Nat.mul_le_mul_left _ hz
  · exact Nat.le_refl _

/-- Annex I points 6.3.1: the ZLEV factor raises the target by at most 5 %. -/
theorem zlev_bonus_le (c : Category) (y : Nat) (i : TargetInputs) :
    specificTarget c y i ≤ (adjustedTarget c y i).toNat * 1050 / 1000 := by
  unfold specificTarget
  have hz := (zlevFactor_bounds c i.zlevShare).2
  split
  · apply Nat.div_le_div_right
    exact Nat.mul_le_mul_left _ hz
  · apply (Nat.le_div_iff_mul_le (by decide)).2
    exact Nat.mul_le_mul_left _ (by decide)

/-- Art. 1(5a), Annex I point 6.3.3 of Part A: from 2035, a car manufacturer whose slope is 0 has
    a target of 0 g/km. -/
theorem car_target_2035_zero (y : Nat) (i : TargetInputs) (hy : 2035 ≤ y)
    (hs : i.slopeLow = 0) : specificTarget .passengerCar y i = 0 := by
  have hf := fleetTarget_zero_from_2035 .passengerCar i.base2021 y hy
  simp [specificTarget, adjustedTarget, referenceTarget, slope, hf, hs]

/-! ## Eco-innovation (Art. 11) and the excess emissions premium (Art. 8) -/

/-- Art. 11(1): cap on eco-innovation savings in mg/km: 7 g until 2024, 6 g from 2025 to 2029,
    4 g from 2030 to 2034, none stated after 2034 (0). -/
def ecoInnovationCapMg (y : Nat) : Nat :=
  if y ≤ 2024 then 7000 else if y ≤ 2029 then 6000 else if y ≤ 2034 then 4000 else 0

/-- Art. 11(1): the eco-innovation cap never increases. -/
theorem ecoInnovationCap_antitone {y₁ y₂ : Nat} (h : y₁ ≤ y₂) :
    ecoInnovationCapMg y₂ ≤ ecoInnovationCapMg y₁ := by
  simp only [ecoInnovationCapMg]
  repeat' split
  all_goals omega

/-- Art. 8(2), Art. 11(1): average specific emissions in mg/km after deducting approved
    eco-innovation savings, within the cap. -/
def netAverage (y avgMg ecoMg : Nat) : Nat := avgMg - min ecoMg (ecoInnovationCapMg y)

/-- Art. 4(1): the manufacturer complies in a calendar year if its average does not exceed its
    target (both in mg/km). -/
def compliesAnnual (avgMg targetMg : Nat) : Bool := decide (avgMg ≤ targetMg)

/-- Art. 8(2): excess emissions in mg/km, the positive part of average minus target. -/
def excessMg (avgMg targetMg : Nat) : Nat := avgMg - targetMg

/-- Art. 8(2): the premium rate, EUR 95 per g/km per vehicle, in euro. -/
def premiumRateEuro : Nat := 95

/-- Art. 8(2): (excess emissions x EUR 95) x number of newly registered vehicles, in thousandths
    of a euro (exact, since the excess is in mg/km). -/
def premiumMilliEuro (excess n : Nat) : Nat := excess * premiumRateEuro * n

/-- Art. 8(2): the premium in cents, rounded down (assumption). -/
def premiumCents (excess n : Nat) : Nat := premiumMilliEuro excess n / 10

/-- Art. 2(4): a manufacturer responsible, with its connected undertakings, for fewer than 1 000
    new vehicles of the category registered in the previous year is outside Arts. 4 and 8 unless
    it was granted an Art. 10 derogation. -/
def smallVolumeExempt (prevYearGroupRegs : Nat) (derogationGranted : Bool) : Bool :=
  prevYearGroupRegs < 1000 && !derogationGranted

/-- Art. 4(1a), Art. 8(1), second subparagraph: the years 2025 to 2027 assessed as one period. -/
def inAveragingPeriod (y : Nat) : Bool := 2025 ≤ y && y ≤ 2027

/-- Art. 8(1), first subparagraph, (2), Art. 2(4): the annual premium in thousandths of a euro;
    none for 2025 to 2027 (see `periodPremiumMilliEuro`) or for an Art. 2(4) manufacturer. -/
def annualPremiumMilliEuro (y : Nat) (exempt : Bool) (avgMg targetMg n : Nat) : Nat :=
  if exempt || inAveragingPeriod y then 0 else premiumMilliEuro (excessMg avgMg targetMg) n

/-- Art. 8(1): a manufacturer meeting its target pays no annual premium. -/
theorem annualPremium_zero_of_complies (y : Nat) (exempt : Bool) (avgMg targetMg n : Nat)
    (h : compliesAnnual avgMg targetMg = true) :
    annualPremiumMilliEuro y exempt avgMg targetMg n = 0 := by
  unfold compliesAnnual at h
  have h' := of_decide_eq_true h
  have he : excessMg avgMg targetMg = 0 := by unfold excessMg; omega
  simp [annualPremiumMilliEuro, premiumMilliEuro, he]

/-- Art. 8(1), second subparagraph: no annual premium is imposed for 2025 to 2027. -/
theorem annualPremium_zero_in_period (y : Nat) (exempt : Bool) (avgMg targetMg n : Nat)
    (h1 : 2025 ≤ y) (h2 : y ≤ 2027) : annualPremiumMilliEuro y exempt avgMg targetMg n = 0 := by
  simp [annualPremiumMilliEuro, inAveragingPeriod, h1, h2]

/-- Art. 2(4): a small-volume manufacturer without a derogation pays no premium. -/
theorem annualPremium_zero_small (y prev avgMg targetMg n : Nat) (h : prev < 1000) :
    annualPremiumMilliEuro y (smallVolumeExempt prev false) avgMg targetMg n = 0 := by
  simp [annualPremiumMilliEuro, smallVolumeExempt, h]

/-- Art. 8(2): the premium never decreases when average emissions rise. -/
theorem premium_mono_avg (y : Nat) (exempt : Bool) {a₁ a₂ : Nat} (targetMg n : Nat)
    (h : a₁ ≤ a₂) :
    annualPremiumMilliEuro y exempt a₁ targetMg n ≤ annualPremiumMilliEuro y exempt a₂ targetMg n := by
  unfold annualPremiumMilliEuro premiumMilliEuro excessMg
  split
  · exact Nat.le_refl _
  · apply Nat.mul_le_mul_right
    apply Nat.mul_le_mul_right
    omega

/-- Art. 8(2): one g/km of excess on one vehicle costs exactly EUR 95. -/
theorem premium_one_gram : premiumMilliEuro 1000 1 = 95 * 1000 := by decide

/-! ## Three-year compliance 2025 to 2027 (Art. 4(1a), Art. 8(1), Regulation 2025/1214) -/

/-- Art. 4(1a): the annual figures of a manufacturer (or of its pool, for a pooled year). -/
structure YearData where
  /-- Art. 4(1a), Art. 8(2): number of newly registered vehicles in the year. -/
  n : Nat
  /-- Art. 4(1a): annual average specific emissions, in mg/km. -/
  avg : Nat
  /-- Art. 4(1a): annual specific emissions target, in mg/km. -/
  target : Nat
  deriving Repr

/-- Art. 4(1a): the data of the three years 2025, 2026 and 2027. -/
structure Period where
  /-- Art. 4(1a): calendar year 2025. -/
  y2025 : YearData
  /-- Art. 4(1a): calendar year 2026. -/
  y2026 : YearData
  /-- Art. 4(1a): calendar year 2027. -/
  y2027 : YearData
  deriving Repr

/-- Art. 4(1a), second subparagraph: the registration-weighted sum of annual averages. -/
def weightedEmissions (p : Period) : Nat :=
  p.y2025.n * p.y2025.avg + p.y2026.n * p.y2026.avg + p.y2027.n * p.y2027.avg

/-- Art. 4(1a), third subparagraph: the registration-weighted sum of annual targets. -/
def weightedTarget (p : Period) : Nat :=
  p.y2025.n * p.y2025.target + p.y2026.n * p.y2026.target + p.y2027.n * p.y2027.target

/-- Art. 4(1a), Art. 8(2): the number of newly registered vehicles over the period. -/
def totalVehicles (p : Period) : Nat := p.y2025.n + p.y2026.n + p.y2027.n

/-- Art. 4(1a), first subparagraph: the three-year average does not exceed the three-year target.
    Both averages share the denominator `totalVehicles`, so the weighted sums are compared. -/
def compliesPeriod (p : Period) : Bool := decide (weightedEmissions p ≤ weightedTarget p)

/-- Helper for Art. 8(2): division rounded to the nearest integer, halves up. -/
def roundDiv (a b : Nat) : Nat := (2 * a + b) / (2 * b)

/-- Helper for Art. 8(2): rounding 0 gives 0. -/
theorem roundDiv_zero (b : Nat) : roundDiv 0 b = 0 := by
  unfold roundDiv
  rcases Nat.eq_zero_or_pos b with h | h
  · simp [h]
  · exact Nat.div_eq_of_lt (by omega)

/-- Art. 8(1), second subparagraph, (2): the three-year excess emissions in mg/km. -/
def periodExcessMg (p : Period) : Nat :=
  roundDiv (weightedEmissions p - weightedTarget p) (totalVehicles p)

/-- Art. 8(1), second subparagraph, (2), Art. 2(4): the premium for 2025 to 2027, in thousandths
    of a euro; none for a manufacturer exempt under Art. 2(4) (`exempt`). -/
def periodPremiumMilliEuro (exempt : Bool) (p : Period) : Nat :=
  if exempt then 0 else premiumMilliEuro (periodExcessMg p) (totalVehicles p)

/-- Art. 4(1a): meeting the target in each of the three years implies three-year compliance. -/
theorem annual_implies_period (p : Period) (h1 : p.y2025.avg ≤ p.y2025.target)
    (h2 : p.y2026.avg ≤ p.y2026.target) (h3 : p.y2027.avg ≤ p.y2027.target) :
    compliesPeriod p = true := by
  have a1 := Nat.mul_le_mul_left p.y2025.n h1
  have a2 := Nat.mul_le_mul_left p.y2026.n h2
  have a3 := Nat.mul_le_mul_left p.y2027.n h3
  unfold compliesPeriod
  exact decide_eq_true (by unfold weightedEmissions weightedTarget; omega)

/-- Helper for Art. 4(1a): strictly above target with at least one vehicle. -/
theorem mul_add_le_of_lt (n t a : Nat) (h : t < a) : n * t + n ≤ n * a := by
  have := Nat.mul_le_mul_left n (Nat.succ_le_of_lt h)
  rw [Nat.mul_succ] at this
  exact this

/-- Art. 4(1a): above target in all three years, with at least one vehicle, means non-compliance
    over the period. -/
theorem above_every_year_fails (p : Period) (h1 : p.y2025.target < p.y2025.avg)
    (h2 : p.y2026.target < p.y2026.avg) (h3 : p.y2027.target < p.y2027.avg)
    (hn : 0 < totalVehicles p) : compliesPeriod p = false := by
  have a1 := mul_add_le_of_lt p.y2025.n _ _ h1
  have a2 := mul_add_le_of_lt p.y2026.n _ _ h2
  have a3 := mul_add_le_of_lt p.y2027.n _ _ h3
  simp only [totalVehicles] at hn
  unfold compliesPeriod
  exact decide_eq_false (by unfold weightedEmissions weightedTarget; omega)

/-- Art. 8(1), second subparagraph: no premium for a manufacturer compliant over the period. -/
theorem periodPremium_zero_of_complies (exempt : Bool) (p : Period)
    (h : compliesPeriod p = true) : periodPremiumMilliEuro exempt p = 0 := by
  unfold compliesPeriod at h
  have h' := of_decide_eq_true h
  have hz : weightedEmissions p - weightedTarget p = 0 := by omega
  simp [periodPremiumMilliEuro, periodExcessMg, hz, roundDiv_zero, premiumMilliEuro]

/-- Helper for Art. 4(1a): `n * a - n * t ≤ n * (a - t)`. -/
theorem mul_sub_le_mul_sub (n a t : Nat) : n * a - n * t ≤ n * (a - t) := by
  by_cases h : t ≤ a
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    simp [Nat.mul_add]
  · have := Nat.mul_le_mul_left n (Nat.le_of_lt (Nat.lt_of_not_le h))
    omega

/-- Art. 4(1a): averaging never produces a larger aggregate excess (vehicles x mg/km) than the
    sum of the annual excesses. -/
theorem period_excess_le_annual (p : Period) :
    weightedEmissions p - weightedTarget p ≤
      p.y2025.n * excessMg p.y2025.avg p.y2025.target +
      p.y2026.n * excessMg p.y2026.avg p.y2026.target +
      p.y2027.n * excessMg p.y2027.avg p.y2027.target := by
  have a1 := mul_sub_le_mul_sub p.y2025.n p.y2025.avg p.y2025.target
  have a2 := mul_sub_le_mul_sub p.y2026.n p.y2026.avg p.y2026.target
  have a3 := mul_sub_le_mul_sub p.y2027.n p.y2027.avg p.y2027.target
  simp only [weightedEmissions, weightedTarget, excessMg]
  omega

/-- Art. 4(1a): a witness period. 2025 is 2 g/km above target, 2026 and 2027 are below; the
    manufacturer complies over the three years. -/
def averagingWitness : Period :=
  { y2025 := { n := 100000, avg := 95000, target := 93000 },
    y2026 := { n := 110000, avg := 92000, target := 93500 },
    y2027 := { n := 120000, avg := 91000, target := 93200 } }

/-- Art. 4(1a): compliance over 2025 to 2027 can hold while one year is above its target; under
    the annual rule of Art. 4(1) that year would not comply. -/
theorem averaging_absorbs_one_year :
    averagingWitness.y2025.target < averagingWitness.y2025.avg ∧
      compliesAnnual averagingWitness.y2025.avg averagingWitness.y2025.target = false ∧
      compliesPeriod averagingWitness = true ∧
      periodPremiumMilliEuro false averagingWitness = 0 := by
  decide

/-! ## Pooling (Art. 6) -/

/-- Art. 6: a pool member's annual figures. -/
structure PoolMember where
  /-- Art. 6(1): the member was granted an Art. 10 derogation. -/
  hasDerogation : Bool
  /-- Art. 8(2): newly registered vehicles. -/
  n : Nat
  /-- Art. 3(1)(a): average specific emissions, in mg/km. -/
  avg : Nat
  /-- Art. 3(1)(j): specific emissions target, in mg/km. -/
  target : Nat
  deriving Repr

/-- Art. 6(7): the registration-weighted sum of members' averages (the pool average times the
    pool's vehicles). -/
def poolEmissions : List PoolMember → Nat
  | [] => 0
  | m :: ms => m.n * m.avg + poolEmissions ms

/-- Helper for Art. 6(7): the registration-weighted sum of members' targets. -/
def poolTargets : List PoolMember → Nat
  | [] => 0
  | m :: ms => m.n * m.target + poolTargets ms

/-- Art. 6(7), Art. 8(2): the vehicles of the pool. -/
def poolVehicles : List PoolMember → Nat
  | [] => 0
  | m :: ms => m.n + poolVehicles ms

/-- Art. 6(7), Art. 4(1): the pool, treated as one manufacturer, complies with its target
    `poolTargetMg` (an input, see the assumptions). -/
def poolComplies (ms : List PoolMember) (poolTargetMg : Nat) : Bool :=
  decide (poolEmissions ms ≤ poolTargetMg * poolVehicles ms)

/-- Helper for Art. 6(7): if every member meets its own target, the weighted sums are ordered. -/
theorem poolEmissions_le_poolTargets :
    ∀ ms : List PoolMember, (∀ m ∈ ms, m.avg ≤ m.target) → poolEmissions ms ≤ poolTargets ms
  | [], _ => Nat.le_refl _
  | m :: ms, h => by
    have h1 := Nat.mul_le_mul_left m.n (h m (by simp))
    have h2 := poolEmissions_le_poolTargets ms (fun x hx => h x (by simp [hx]))
    simp only [poolEmissions, poolTargets]
    omega

/-- Art. 6(7): if every member meets its own target and the pool target is at least the
    weighted mean of the members' targets, the pool complies. -/
theorem pool_complies_of_members (ms : List PoolMember) (poolTargetMg : Nat)
    (hm : ∀ m ∈ ms, m.avg ≤ m.target)
    (ht : poolTargets ms ≤ poolTargetMg * poolVehicles ms) :
    poolComplies ms poolTargetMg = true := by
  have := poolEmissions_le_poolTargets ms hm
  unfold poolComplies
  exact decide_eq_true (by omega)

/-- Art. 6(1): no member of a pool may hold an Art. 10 derogation. -/
def membersEligible (ms : List PoolMember) : Bool := ms.all (fun m => !m.hasDerogation)

/-- Art. 6(2): an agreement to form a pool. -/
structure PoolAgreement where
  /-- Art. 6(2): first calendar year pooled. -/
  firstYear : Nat
  /-- Art. 6(2): last calendar year pooled. -/
  lastYear : Nat
  /-- Art. 6(2): date on which the agreement was entered into. -/
  concluded : Date
  /-- Art. 6(2)(a) to (d): the information was filed with the Commission. -/
  filed : Bool
  /-- Art. 6(5): open, transparent and non-discriminatory participation on commercially
      reasonable terms, in line with Arts. 101 and 102 TFEU. -/
  openParticipation : Bool
  /-- Art. 6(6): all members belong to the same group of connected manufacturers. -/
  sameGroup : Bool
  deriving Repr

/-- Art. 6(2): the deadline to enter into the agreement: 31 December of the first pooled year, or
    31 December 2027 for an agreement covering 2025 or 2026 (read as one whose first year is 2025
    or 2026). -/
def poolDeadline (a : PoolAgreement) : Date :=
  if 2025 ≤ a.firstYear ∧ a.firstYear ≤ 2026 then ⟨2027, 12, 31⟩ else ⟨a.firstYear, 12, 31⟩

/-- Art. 6(2): the overall duration is at most five calendar years. -/
def durationOk (a : PoolAgreement) : Bool :=
  a.firstYear ≤ a.lastYear && a.lastYear - a.firstYear + 1 ≤ 5

/-- Art. 6(1), (2), (5), (6): the pool is validly formed. -/
def validPool (a : PoolAgreement) (ms : List PoolMember) : Bool :=
  membersEligible ms && durationOk a && decide (a.concluded ≤ poolDeadline a) && a.filed &&
    (a.sameGroup || a.openParticipation)

/-- Art. 6(7): the members are one manufacturer for Art. 4, except where the Commission notified
    them under Art. 6(3) that the pool manager failed to pay a premium. -/
def treatedAsOne (a : PoolAgreement) (ms : List PoolMember) (art6_3Notified : Bool) : Bool :=
  validPool a ms && !art6_3Notified

/-- Art. 6(5): the information members may exchange. -/
inductive PoolInfo where
  /-- Art. 6(5)(a). -/
  | averageEmissions
  /-- Art. 6(5)(b). -/
  | emissionsTarget
  /-- Art. 6(5)(c). -/
  | totalRegistered
  /-- Any other data. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(5), (6): whether the information may be exchanged in the pool. -/
def exchangeAllowed (sameGroup : Bool) (i : PoolInfo) : Bool :=
  sameGroup || decide (i ≠ .other)

/-- Art. 6(5): outside a single group, only the three listed items may be exchanged. -/
theorem other_info_barred : exchangeAllowed false .other = false := by decide

/-- Art. 6(1): a derogation holder makes the pool invalid. -/
theorem derogation_holder_bars_pool (a : PoolAgreement) (m : PoolMember) (ms : List PoolMember)
    (h : m.hasDerogation = true) : validPool a (m :: ms) = false := by
  simp [validPool, membersEligible, h]

/-! ## Derogations (Art. 10) -/

/-- Art. 10(1): the small-volume thresholds: 10 000 cars, 22 000 vans per calendar year. -/
def derogationThreshold : Category → Nat
  | .passengerCar => 10000
  | .lightCommercial => 22000

/-- Art. 10(1): facts about an applicant for a small-volume derogation. -/
structure Applicant where
  /-- Art. 10(1): its own new vehicles of the category registered per calendar year. -/
  ownRegs : Nat
  /-- Art. 10(1)(a): part of a group of connected manufacturers. -/
  inGroup : Bool
  /-- Art. 10(1)(b): the group's new vehicles of the category per calendar year. -/
  groupRegs : Nat
  /-- Art. 10(1)(c): operates its own production facilities and design centre. -/
  ownFacilitiesAndDesign : Bool
  deriving Repr

/-- Art. 10(1): eligibility for the small-volume derogation. -/
def eligibleSmallVolume (c : Category) (a : Applicant) : Bool :=
  decide (a.ownRegs < derogationThreshold c) &&
    (!a.inGroup || decide (a.groupRegs < derogationThreshold c) || a.ownFacilitiesAndDesign)

/-- Art. 10(2): a small-volume derogation may cover target years until and including 2035. -/
def smallVolumeYearOk (y : Nat) : Bool := y ≤ 2035

/-- Art. 10(3), second subparagraph: the application deadline, 31 October of the first year in
    which the derogation is to apply. -/
def applicationDeadline (firstYear : Nat) : Date := ⟨firstYear, 10, 31⟩

/-- Art. 10(4): eligibility for the niche derogation (cars only, 10 000 to 300 000 new cars with
    connected undertakings, years until and including 2028). -/
def eligibleNiche (c : Category) (groupRegs y : Nat) : Bool :=
  c == .passengerCar && decide (10000 ≤ groupRegs) && decide (groupRegs ≤ 300000) &&
    decide (y ≤ 2028)

/-- Art. 10(4)(b): the niche target, a 45 % reduction on the 2007 average, in mg/km. -/
def nicheTarget (avg2007Mg : Nat) : Nat := avg2007Mg * 55 / 100

/-- Art. 10(4)(c): the niche target for 2025 to 2028: the Art. 1(4)(a) reduction (15 %) on the
    point (b) target expressed under Regulation 2017/1151 (`bTargetWltpMg`). -/
def nicheTarget2025 (bTargetWltpMg : Nat) : Nat :=
  bTargetWltpMg * (100 - reductionPct .passengerCar 2025) / 100

/-- Art. 10(4)(c): the 2025 to 2028 niche target is 85 % of the point (b) target. -/
theorem nicheTarget2025_eq (b : Nat) : nicheTarget2025 b = b * 85 / 100 := by
  simp [nicheTarget2025, reductionPct]

/-- Art. 10(4): a car manufacturer just above the small-volume threshold may use the niche
    derogation until 2028 only. -/
theorem niche_ends_2028 : eligibleNiche .passengerCar 50000 2028 = true ∧
    eligibleNiche .passengerCar 50000 2029 = false := by decide

/-- Art. 10(4): vans never qualify for the niche derogation. -/
theorem niche_cars_only (g y : Nat) : eligibleNiche .lightCommercial g y = false := by
  simp [eligibleNiche]

/-- Art. 10(6): a revocation takes effect on 1 January of the year after the decision. -/
def revocationEffective (decision : Date) : Date := ⟨decision.year + 1, 1, 1⟩

/-- Art. 2(4), Art. 10(1): a manufacturer below 1 000 vehicles is also below the derogation
    threshold, so it may choose to apply. -/
theorem small_volume_can_apply (c : Category) (a : Applicant) (h : a.ownRegs < 1000)
    (hg : a.inGroup = false) : eligibleSmallVolume c a = true := by
  have h1 : a.ownRegs < 10000 := by omega
  have h2 : a.ownRegs < 22000 := by omega
  cases c <;> simp [eligibleSmallVolume, derogationThreshold, hg, h1, h2]

/-! ## Monitoring and publication deadlines (Arts. 7 and 9) -/

/-- Art. 7(2): Member States transmit the data of year `y` by 28 February of the next year. -/
def memberStateDeadline (y : Nat) : Date := ⟨y + 1, 2, 28⟩

/-- Art. 7(4): the Commission's provisional calculation for year `y`, by 30 June of the next
    year. -/
def provisionalDeadline (y : Nat) : Date := ⟨y + 1, 6, 30⟩

/-- Art. 7(5), first subparagraph: errors may be notified within three months of the
    notification of the provisional calculation, computed under Regulation 1182/71 with the
    holidays `hol`. -/
def errorNotificationDeadline (hol : List Date) (notified : Date) : Date :=
  Reg1182_71.periodEndDate hol notified (.months 3)

/-- Art. 7(5), second subparagraph: confirmation or amendment by 31 October. -/
def confirmationDeadline (y : Nat) : Date := ⟨y + 1, 10, 31⟩

/-- Art. 9(1): publication of the performance list by 31 October. -/
def publicationDeadline (y : Nat) : Date := ⟨y + 1, 10, 31⟩

/-- Arts. 7 and 9: for the 2025 data, the deadlines are in order (the error window is checked in
    the tests). -/
theorem deadlines_2025_ordered :
    memberStateDeadline 2025 < provisionalDeadline 2025 ∧
      provisionalDeadline 2025 < confirmationDeadline 2025 ∧
      confirmationDeadline 2025 = publicationDeadline 2025 := by
  decide

/-- Art. 6(2), second subparagraph: a pool for 2025 concluded in 2027 is in time, but one for
    2028 concluded in 2029 is not. -/
theorem pool_deadline_examples :
    decide ((⟨2027, 6, 1⟩ : Date) ≤ poolDeadline ⟨2025, 2027, ⟨2027, 6, 1⟩, true, true, false⟩)
      = true ∧
    decide ((⟨2029, 1, 15⟩ : Date) ≤ poolDeadline ⟨2028, 2029, ⟨2029, 1, 15⟩, true, true, false⟩)
      = false := by
  decide

end EuLaw.Climate.CarCO2
