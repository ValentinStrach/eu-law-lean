import EuLawLean.Time.Calendar

/-!
# Gas: security of supply, networks and the internal market (hydrogen and decarbonised gas package)

Three acts, checked against CELLAR on 10 December 2026.

## Regulation (EU) 2017/1938 (security of gas supply)

Latest consolidated version 02017R1938-20260622 (22 June 2026). Amended by Delegated Regulation
2022/517 (M1), Regulation 2022/1032 (storage, M2), Regulation 2024/1789 Art. 84 (M3, from
1 January 2025), Regulation 2025/1733 of 18 July 2025 (M4, OJ L 10.9.2025, in force
11 September 2025), Regulation 2026/261 of 26 January 2026 on phasing out Russian gas (M5,
Art. 14(6)(c) and Art. 17) and Delegated Regulation 2026/146 (M6, Annex I risk groups, from
2 June 2026). In force.

* Art. 2(5): optional protected SMEs and essential social services at most 20 % of total annual
  final gas consumption.
* Art. 5 and Annex II: infrastructure standard, N - 1 >= 100 %, with demand-side measures
  (Deff); Art. 5(9) exceptions for Luxembourg, Slovenia and Sweden.
* Art. 6(1): supply standard, 7-day extreme temperature peak, 30 days of exceptionally high
  demand (both once in 20 years), 30 days of disruption of the single largest infrastructure.
* Art. 6a as amended by 2025/1733: 90 % (80 % in 2022) "at any point in time between
  1 October and 1 December"; cap of 35 % of average consumption of the preceding five years;
  third-country supply reduction (more than 15 TWh a year); LNG counting (more than 4 %);
  deviations of up to 10 points (difficult conditions, 5a), 5 more (5b), and 5 more by
  delegated act for one season (5c); 3.88 points on the 35 % cap (5d) and 1.66 points on the
  15 % of Art. 6c (5e). The filling trajectory (Feb, May, July, Sept), submitted by 15 September
  of the previous year, is now indicative ("shall strive to follow"; Annex Ia deleted).
* Art. 22, fourth paragraph (2025/1733): Arts. 6a to 6d apply until 31 December 2027
  (previously 31 December 2025). Art. 20(4): not for Ireland, Cyprus, Malta while not
  interconnected. Art. 6a(9): target suspended during a regional or Union emergency.
* Art. 11: three crisis levels; Commission verification within 5 days (11(8)), 3-day exchanges.
  Art. 12: regional or Union emergency (may on one request, shall on two linked requests).
* Art. 13 as amended by 2024/1789: solidarity as last resort, conditions 13(3), refusal grounds
  and default rules 13(8a) and (8b): request 48 hours before delivery, response within
  18 hours, confirmation within 6 hours of the offer and at least 24 hours before delivery;
  default price: day-ahead price of the day preceding the request; ex post control within
  3 months, ACER 3 months (+2).
* Art. 14(3): assessment 6 weeks after an emergency; Art. 14(6)(b): contracts of more than one
  year reaching 28 % of yearly consumption.
* Art. 20(1): Malta and Cyprus periods from first gas supply (12, 18, 24, 36, 48 months).

Correction to the brief: the storage target is no longer "90 % by 1 November": since
2025/1733 it may be met on any day between 1 October and 1 December, and the intermediate
targets are indicative. The rules run until 31 December 2027.

## Regulation (EU) 2024/1789 (gas and hydrogen networks, recast of 715/2009)

Only consolidated version 02024R1789-20240715 (no amendment; Regulation 2026/261 does not amend
it). In force 4 August 2024, applies from 5 February 2025 (Art. 89), with Section 5 from
1 January 2025 and Arts. 42 to 44 and 52 to 54 from 4 August 2024.

* Art. 18: discounts for renewable gas (100 %) and low-carbon gas (75 %) at entry points from
  production facilities; 100 % at storage entry and exit in the Member State of first injection;
  from 5 August 2025, 100 % / 75 % at interconnection points on proof of sustainability;
  10 % revenue trigger for an inter-TSO compensation mechanism (3 years, then regulators
  2 years, then ACER); regulators may derogate (18(5)).
* Art. 17(3): up to 100 % discount at storage and LNG points.
* Art. 7: hydrogen capacity contracts at most 20 years (infrastructure completed before
  1 January 2028) or 15 years; entry-exit and Art. 17 tariffs from 1 January 2033.
* Art. 5: financial transfers between regulated asset bases (30 days, one third of the remaining
  depreciation period, revenue cap).
* Art. 6(7): national measures limiting up-front capacity bidding at entry points from Russia
  or Belarus.
* Arts. 46 to 48: demand aggregation; Russian and Belarusian supplies excluded until
  31 December 2025 (22 entry points), then possible exclusion by implementing act valid up to
  one year. Arts. 52 to 54: hydrogen mechanism until 31 December 2029.
* Art. 57: ENNOH membership (certification within 24 months, final investment decision within
  four years). Art. 78: exemption conditions for new infrastructure.

## Directive (EU) 2024/1788 (recast of 2009/73)

No consolidated version. Transposition by 5 August 2026 (Art. 94); Directive 2009/73 repealed
from 4 August 2024 (Art. 95); Art. 93 applies from 5 August 2026.

* Art. 31(3), repeated in Art. 78(1): no long-term contracts for unabated fossil gas with a
  duration beyond 31 December 2049.
* Art. 12: switching within three weeks, technical switch within 24 hours on any working day by
  1 January 2026, no switching fees for households, micro and small enterprises, termination
  fees capped by the direct economic loss.
* Arts. 4 and 5: regulated prices; regional or Union-wide price crisis (2.5 times the five-year
  average and at least EUR 180/MWh for 6 months, retail increases of about 70 % for 3 months),
  interventions limited to 70 % of consumption, below-cost prices to 80 % of median household
  consumption, validity up to one year.
* Art. 60 and Section 3: ownership unbundling; ISO or ITO only where the system belonged to a
  vertically integrated undertaking on 3 September 2009 (23 May 2019 for third-country lines).
* Arts. 68 and 69: hydrogen transmission unbundling from 5 August 2026, ISO and integrated
  hydrogen network operator options, horizontal legal unbundling, Baltic derogations until
  31 December 2030. Art. 46(4): distribution exemption below 100 000 customers.
* Arts. 35(4) and 37(2): negotiated access to hydrogen networks and storage until
  31 December 2032. Art. 51: existing hydrogen networks (5 % expansion). Art. 86: derogations
  (old ones expired 31 December 2025; new-market derogation 10 years).
* Art. 2: low-carbon hydrogen and gas, 70 % greenhouse gas saving.

Units: volumes in GWh (or any common unit), capacities in mcm/d for Annex II, tariffs and
prices in euro, percentages as natural numbers, rounding down. Not modelled: risk assessment and
plan contents, network codes, certification procedures, ENTSOG/ENNOH tasks in detail,
consumer billing and smart metering.
-/

namespace EuLaw.Energy.Gas

open EuLaw.Time

/-- The kinds of gas the package distinguishes: renewable gas (biogas, biomethane, renewable
    hydrogen and other RFNBO gases), low-carbon gas (70 % saving, Dir 2024/1788 Art. 2) and
    unabated fossil natural gas. -/
inductive GasKind where
  | renewable
  | lowCarbon
  | fossil
  deriving DecidableEq, Repr

/-! ## Part 1. Regulation (EU) 2017/1938 -/

namespace SoS

/-- Art. 2(5): a national definition of protected customers. Household customers on the
    distribution network are always included; SMEs and essential social services only if they
    jointly use at most 20 % of total annual final gas consumption. -/
structure ProtectedDefinition where
  totalFinalConsumption : Nat
  smeVolume : Nat
  essentialServiceVolume : Nat
  deriving Repr

/-- Art. 2(5): the 20 % ceiling for SMEs and essential social services. -/
def ProtectedDefinition.valid (p : ProtectedDefinition) : Bool :=
  5 * (p.smeVolume + p.essentialServiceVolume) ≤ p.totalFinalConsumption

/-- Annex II, points 2 to 4: the parameters of the N - 1 formula (mcm/d). -/
structure Infrastructure where
  /-- Technical capacity of border entry points. -/
  epm : Nat
  /-- Maximal technical production capability. -/
  pm : Nat
  /-- Maximal technical storage deliverability. -/
  sm : Nat
  /-- Maximal technical LNG facility capacity. -/
  lngm : Nat
  /-- Technical capacity of the single largest gas infrastructure. -/
  im : Nat
  /-- Total daily demand on a 1-in-20-years day. -/
  dmax : Nat
  /-- Part of Dmax covered by market-based demand-side measures (point 4; 0 in point 2). -/
  deff : Nat
  deriving Repr

namespace Infrastructure

/-- Numerator of the N - 1 formula: remaining capacity after losing the largest infrastructure. -/
def remaining (i : Infrastructure) : Nat := i.epm + i.pm + i.sm + i.lngm - i.im

/-- Denominator: Dmax - Deff. -/
def demand (i : Infrastructure) : Nat := i.dmax - i.deff

/-- The N - 1 result in percent, rounded down. -/
def nMinus1Percent (i : Infrastructure) : Nat := 100 * i.remaining / i.demand

/-- Art. 5(1) and (2): the infrastructure standard is met when the remaining capacity covers
    the (demand-side adjusted) peak demand. -/
def meetsStandard (i : Infrastructure) : Bool := i.demand ≤ i.remaining

/-- Annex II: meeting the standard is the same as an N - 1 result of at least 100 %. -/
theorem meetsStandard_iff_percent (i : Infrastructure) (h : 0 < i.demand) :
    i.meetsStandard = true ↔ 100 ≤ i.nMinus1Percent := by
  unfold meetsStandard nMinus1Percent
  rw [decide_eq_true_iff, Nat.le_div_iff_mul_le h]
  omega

/-- Art. 5(2): demand-side measures can only help: more Deff never breaks the standard. -/
theorem meets_mono_deff (i : Infrastructure) (d : Nat) (hd : i.deff ≤ d)
    (h : i.meetsStandard = true) : ({ i with deff := d }).meetsStandard = true := by
  simp [meetsStandard, demand, remaining] at h ⊢
  omega

/-- A larger single largest infrastructure (Im) can only make the standard harder to meet. -/
theorem meets_anti_im (i : Infrastructure) (m : Nat) (hm : m ≤ i.im)
    (h : i.meetsStandard = true) : ({ i with im := m }).meetsStandard = true := by
  simp [meetsStandard, demand, remaining] at h ⊢
  omega

end Infrastructure

/-- Art. 5(9): the three Member States which may be exempted from the infrastructure standard. -/
inductive N1ExceptionState where
  | luxembourg
  | slovenia
  | sweden
  deriving DecidableEq, Repr

/-- Facts relevant to Art. 5(9). -/
structure ExceptionFacts where
  interconnectors : Nat
  supplySources : Nat
  hasStorage : Bool
  hasLNG : Bool
  hasTransit : Bool
  /-- Annual gross inland gas consumption in ktoe (2 Mtoe = 2 000 ktoe). -/
  consumptionKtoe : Nat
  /-- Share of gas in total primary energy consumption, per mille. -/
  gasSharePermille : Nat
  deriving Repr

/-- Art. 5(9): whether the exception applies; it ceases as soon as one condition fails. -/
def n1ExceptionApplies (s : N1ExceptionState) (f : ExceptionFacts) : Bool :=
  match s with
  | .luxembourg => 2 ≤ f.interconnectors && 2 ≤ f.supplySources && !f.hasStorage
  | .slovenia => 2 ≤ f.interconnectors && 2 ≤ f.supplySources && !f.hasStorage && !f.hasLNG
  | .sweden => !f.hasTransit && f.consumptionKtoe < 2000 && f.gasSharePermille < 50

/-- Art. 6(1): the three cases of the gas supply standard for protected customers. -/
inductive SupplyCase where
  /-- (a) extreme temperatures during a 7-day peak period, once in 20 years. -/
  | extremeTemperature
  /-- (b) any period of 30 days of exceptionally high demand, once in 20 years. -/
  | highDemand
  /-- (c) 30 days of disruption of the single largest infrastructure, average winter. -/
  | largestInfrastructureDisruption
  deriving DecidableEq, Repr

/-- Art. 6(1): the duration of each case in days. -/
def SupplyCase.days : SupplyCase → Nat
  | .extremeTemperature => 7
  | _ => 30

/-- Art. 6(2): a standard beyond 30 days (or any additional obligation) must be based on the
    risk assessment, be in the preventive action plan and not harm other Member States. -/
def increasedStandardLawful (days : Nat) (basedOnRiskAssessment inPlan noHarmToOthers : Bool) :
    Bool :=
  days ≤ 30 || (basedOnRiskAssessment && inPlan && noHarmToOthers)

/-- The supply standard never requires more than 30 days at Union level. -/
theorem supplyCase_days_le (c : SupplyCase) : c.days ≤ 30 := by cases c <;> decide

/-! ### Storage (Arts. 6a to 6d, 20(4), 22) -/

/-- Art. 22, fourth paragraph, as amended by 2025/1733: Arts. 6a to 6d apply until
    31 December 2027; they apply to the filling seasons 2022 (Regulation 2022/1032) to 2027. -/
def storageRulesApply (y : Nat) : Bool := 2022 ≤ y && y ≤ 2027

/-- Art. 6a(1): 80 % for 2022, 90 % from 2023. -/
def baseTarget (y : Nat) : Nat := if y = 2022 then 80 else 90

/-- Art. 6a(1) as amended by 2025/1733: the target may be met at any point between
    1 October and 1 December. Before (2022 to 2024): "by 1 November"; read here as any day of
    the year up to 1 November (assumption). -/
def windowStart (y : Nat) : Date := if y ≤ 2024 then ⟨y, 1, 1⟩ else ⟨y, 10, 1⟩

/-- End of the compliance window. -/
def windowEnd (y : Nat) : Date := if y ≤ 2024 then ⟨y, 11, 1⟩ else ⟨y, 12, 1⟩

/-- Art. 6a(9) and Art. 20(4): whether a filling target applies to a Member State in year `y`.
    Not while a regional or Union emergency is declared, not for Ireland, Cyprus or Malta while
    not interconnected, not after 2027. -/
def targetApplies (y : Nat) (interconnected unionOrRegionalEmergency : Bool) : Bool :=
  storageRulesApply y && interconnected && !unionOrRegionalEmergency

/-- Art. 6a(5b) grounds for the additional five points. -/
structure SpecificGrounds where
  /-- (a) national production exceeds average annual consumption of the preceding two years. -/
  productionExceedsConsumption : Bool
  /-- (b) storage above 40 TWh with an injection period above 115 days. -/
  largestStorageTWh : Nat
  injectionDays : Nat
  deriving Repr

/-- Art. 6a(5b): whether a ground for the additional deviation exists. -/
def SpecificGrounds.holds (g : SpecificGrounds) : Bool :=
  g.productionExceedsConsumption || (40 < g.largestStorageTWh && 115 < g.injectionDays)

/-- The deviations a Member State decides on for one season (percentage points). -/
structure Deviation where
  /-- Art. 6a(5a): difficult conditions. -/
  difficult : Nat
  /-- Art. 6a(5b): specific grounds. -/
  specific : Nat
  deriving Repr

/-- Arts. 6a(5a) to (5c): the deviation is lawful if the difficult-conditions deviation is at
    most 10 points (raised by at most 5 by a delegated act for that season) and the specific
    deviation at most 5 points with a ground. Deviations exist only from 2025 (2025/1733). -/
def Deviation.lawful (d : Deviation) (y delegatedIncrease : Nat) (g : SpecificGrounds) : Bool :=
  (2025 ≤ y || (d.difficult = 0 && d.specific = 0)) &&
  delegatedIncrease ≤ 5 && d.difficult ≤ 10 + delegatedIncrease &&
  (d.specific = 0 || (g.holds && d.specific ≤ 5))

/-- The filling target in percent after deviations. -/
def targetPercent (y : Nat) (d : Deviation) : Nat := baseTarget y - (d.difficult + d.specific)

/-- With lawful deviations the target never falls below 70 % (90 - 10 - 5 - 5). -/
theorem targetPercent_ge_70 (y inc : Nat) (d : Deviation) (g : SpecificGrounds) (hy : 2023 ≤ y)
    (h : d.lawful y inc g = true) : 70 ≤ targetPercent y d := by
  unfold Deviation.lawful at h
  simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h
  unfold targetPercent baseTarget
  split <;> omega

/-- Art. 6a(5d): the 35 % cap may be lowered by up to 3.88 points (in hundredths). -/
def capDeviationMax : Nat := 388

/-- Art. 6a(5e): the 15 % of Art. 6c(1) and (5) may be lowered by up to 1.66 points. -/
def noStorageDeviationMax : Nat := 166

/-- The 3.88 and 1.66 points are the 10-point deviation of a 90 % target scaled to the 35 % and
    15 % volumes, rounded down to hundredths: 35 x 10 / 90 = 3.888..., 15 x 10 / 90 = 1.666.... -/
theorem deviation_figures_scaled :
    capDeviationMax = 35 * 10 * 100 / 90 ∧ noStorageDeviationMax = 15 * 10 * 100 / 90 := by
  decide

/-- Inputs for the volume a Member State with underground storage must hold. -/
structure StorageFacts where
  /-- Aggregated capacity of underground storage on the territory (and Annex Ib share). -/
  capacity : Nat
  /-- Average annual gas consumption over the preceding five years. -/
  avgConsumption5y : Nat
  /-- Art. 6a(3): average annual volume supplied to third countries in the withdrawal period
      2016 to 2021. -/
  thirdCountrySupply : Nat
  deriving Repr

/-- Art. 6a(3): 15 TWh, in GWh. -/
def thirdCountryThresholdGWh : Nat := 15000

/-- Art. 6a(2) and (5d): the cap of 35 % of average consumption, minus a lawful deviation
    `capDev` in hundredths of a point. -/
def consumptionCap (f : StorageFacts) (capDev : Nat) : Nat :=
  (3500 - min capDev capDeviationMax) * f.avgConsumption5y / 10000

/-- Art. 6a(3): the reduction for supplies to third countries (volumes in GWh). -/
def thirdCountryReduction (f : StorageFacts) : Nat :=
  if thirdCountryThresholdGWh < f.thirdCountrySupply then f.thirdCountrySupply else 0

/-- Arts. 6a(1) to (3): the volume to be in storage in the window. -/
def requiredVolume (y : Nat) (d : Deviation) (capDev : Nat) (f : StorageFacts) : Nat :=
  min (targetPercent y d * f.capacity / 100) (consumptionCap f capDev) - thirdCountryReduction f

/-- The required volume never exceeds 35 % of average annual consumption (Art. 6a(2)). -/
theorem requiredVolume_le_cap (y capDev : Nat) (d : Deviation) (f : StorageFacts) :
    requiredVolume y d capDev f ≤ 35 * f.avgConsumption5y / 100 := by
  unfold requiredVolume consumptionCap
  have h1 : (3500 - min capDev capDeviationMax) * f.avgConsumption5y / 10000
      ≤ 3500 * f.avgConsumption5y / 10000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.sub_le _ _))
  have h2 : 3500 * f.avgConsumption5y / 10000 = 35 * f.avgConsumption5y / 100 := by
    rw [show 3500 * f.avgConsumption5y = (35 * f.avgConsumption5y) * 100 by omega,
      show (10000 : Nat) = 100 * 100 by rfl, ← Nat.div_div_eq_div_mul, Nat.mul_div_cancel _ (by decide)]
  have h3 := Nat.min_le_right (targetPercent y d * f.capacity / 100)
    ((3500 - min capDev capDeviationMax) * f.avgConsumption5y / 10000)
  omega

/-- The required volume never exceeds 90 % of the storage capacity. -/
theorem requiredVolume_le_capacity (y capDev : Nat) (d : Deviation) (f : StorageFacts) :
    requiredVolume y d capDev f ≤ 90 * f.capacity / 100 := by
  unfold requiredVolume
  have h1 : targetPercent y d * f.capacity / 100 ≤ 90 * f.capacity / 100 := by
    apply Nat.div_le_div_right
    apply Nat.mul_le_mul_right
    unfold targetPercent baseTarget
    split <;> omega
  have h2 := Nat.min_le_left (targetPercent y d * f.capacity / 100) (consumptionCap f capDev)
  omega

/-- More deviation never raises the required volume. -/
theorem requiredVolume_antitone (y capDev : Nat) (d e : Deviation) (f : StorageFacts)
    (h : d.difficult + d.specific ≤ e.difficult + e.specific) :
    requiredVolume y e capDev f ≤ requiredVolume y d capDev f := by
  unfold requiredVolume
  have : targetPercent y e * f.capacity / 100 ≤ targetPercent y d * f.capacity / 100 := by
    apply Nat.div_le_div_right
    apply Nat.mul_le_mul_right
    unfold targetPercent
    omega
  have hmin : min (targetPercent y e * f.capacity / 100) (consumptionCap f capDev)
      ≤ min (targetPercent y d * f.capacity / 100) (consumptionCap f capDev) := by
    simp only [Nat.min_def]; split <;> split <;> omega
  omega

/-- A filling level reading: date and volume in storage. -/
abbrev Reading := Date × Nat

/-- Art. 6a(1): the target is met if, on some day of the window, the volume reached the
    required level. -/
def targetMet (y required : Nat) (readings : List Reading) : Bool :=
  readings.any (fun r => windowStart y ≤ r.1 && r.1 ≤ windowEnd y && required ≤ r.2)

/-- Art. 6a(5): LNG stocks may partly count when LNG storage exceeds 4 % of average national
    consumption and suppliers bear a storage obligation under Art. 6b(1)(a). -/
def lngCountable (lngStorage avgConsumption5y : Nat) (supplierObligation : Bool) : Bool :=
  4 * avgConsumption5y < 100 * lngStorage && supplierObligation

/-- Art. 6a(7): the filling trajectory is submitted by 15 September of the previous year. -/
def trajectoryDeadline (y : Nat) : Date := ⟨y - 1, 9, 15⟩

/-- Art. 6a(7): months of the intermediate targets (indicative since 2025/1733, Art. 6a(6)). -/
def intermediateMonths : List Nat := [2, 5, 7, 9]

/-- Art. 6c(1) and (5e): a Member State without underground storage must have arrangements for
    15 % of its average consumption (minus up to 1.66 points), limited to what is technically
    possible, by 1 December. -/
def noStorageObligation (avgConsumption5y technicallyPossible dev : Nat) : Nat :=
  min ((1500 - min dev noStorageDeviationMax) * avgConsumption5y / 10000) technicallyPossible

/-- Art. 6c(1): the date by which the 15 % must be usable. -/
def noStorageDeadline (y : Nat) : Date := ⟨y, 12, 1⟩

/-- Art. 22 (2025/1733): no filling target applies after 2027. -/
theorem no_target_after_2027 (y : Nat) (hy : 2028 ≤ y) (i e : Bool) :
    targetApplies y i e = false := by
  simp [targetApplies, storageRulesApply]
  omega

/-- Art. 6a(9): a declared regional or Union emergency suspends the target. -/
theorem emergency_suspends_target (y : Nat) (i : Bool) : targetApplies y i true = false := by
  simp [targetApplies]

/-! ### Crises (Arts. 10 to 12) -/

/-- Art. 11(1): the three crisis levels. -/
inductive CrisisLevel where
  | earlyWarning
  | alert
  | emergency
  deriving DecidableEq, Repr

/-- Arts. 10(1)(i) and 11(1)(c): non-market-based measures belong to the emergency level. -/
def nonMarketMeasuresAllowed : CrisisLevel → Bool
  | .emergency => true
  | _ => false

/-- Facts for classifying a situation under Art. 11(1). -/
structure Situation where
  /-- Concrete, serious and reliable information about a likely deterioration. -/
  reliableWarning : Bool
  /-- Disruption or exceptionally high demand with significant deterioration. -/
  deterioration : Bool
  /-- All relevant market-based measures have been implemented. -/
  marketMeasuresExhausted : Bool
  /-- Supply is still insufficient for remaining demand. -/
  supplyInsufficient : Bool
  deriving Repr

/-- Art. 11(1): the crisis level that may be declared, if any. -/
def classify (s : Situation) : Option CrisisLevel :=
  if s.deterioration then
    if s.marketMeasuresExhausted && s.supplyInsufficient then some .emergency else some .alert
  else if s.reliableWarning then some .earlyWarning
  else none

/-- Art. 11(1)(c): no emergency (and so no non-market measure) before market measures are
    exhausted. -/
theorem emergency_requires_market_exhausted (s : Situation)
    (h : classify s = some .emergency) : s.marketMeasuresExhausted = true := by
  unfold classify at h
  split at h
  · split at h
    · rename_i h1; simp only [Bool.and_eq_true] at h1; exact h1.1
    · cases h
  · split at h <;> cases h

/-- Art. 11(8): the Commission verifies a declared emergency within 5 days; Art. 11(8) second
    subparagraph and Art. 12(6): 3 days to answer a request for modification. -/
def verificationDays : Nat := 5
def modificationDays : Nat := 3

/-- What the Commission must do on requests for a regional or Union emergency (Art. 12(1)). -/
inductive Duty where
  | none
  | may
  | must
  deriving DecidableEq, Repr

/-- Art. 12(1): one requesting competent authority allows a declaration; two or more with
    linked reasons oblige it (after verification under Art. 11(8)). -/
def unionEmergencyDuty (requests : Nat) (linked : Bool) : Duty :=
  if 2 ≤ requests && linked then .must else if 1 ≤ requests then .may else .none

/-- Art. 14(3) as amended by 2024/1789: the post-emergency assessment is due six weeks after
    the end of the emergency. -/
def postEmergencyAssessmentDue (endOfEmergency : Date) : Date := endOfEmergency.addDays 42

/-! ### Solidarity (Arts. 13 and 13a) -/

/-- Art. 22: Art. 13(1) to (6) apply from 1 December 2018. -/
def solidarityApplicableFrom : Date := ⟨2018, 12, 1⟩

/-- Art. 13(3): the solidarity measure is a last resort. -/
structure SolidarityRequest where
  emergencyDeclared : Bool
  deficitRemains : Bool
  measuresExhausted : Bool
  explicitRequestNotified : Bool
  deriving Repr

/-- Art. 13(3): conditions (a) to (d), all required. -/
def SolidarityRequest.triggers (r : SolidarityRequest) : Bool :=
  r.emergencyDeclared && r.deficitRemains && r.measuresExhausted && r.explicitRequestNotified

/-- Art. 13(1), (3a), (7) and (8a), fourth and fifth subparagraphs: the volume a directly
    connected Member State must deliver: the request, limited by the gas it has beyond its own
    solidarity protected customers and by interconnection capacity; refusal only to the extent
    of those limits. -/
def solidarityVolume (requested availableBeyondOwnProtected capacity : Nat) : Nat :=
  min requested (min availableBeyondOwnProtected capacity)

/-- The obligation never exceeds the request or the interconnection capacity. -/
theorem solidarityVolume_le (r a c : Nat) :
    solidarityVolume r a c ≤ r ∧ solidarityVolume r a c ≤ c := by
  unfold solidarityVolume
  constructor <;> simp only [Nat.min_def] <;> split <;> (try split) <;> omega

/-- Art. 13(8b): default lead time of a solidarity request before delivery (hours). -/
def requestLeadHours : Nat := 48
/-- Art. 13(8b): the response is effective within 18 hours. -/
def responseHours : Nat := 18
/-- Art. 13(8b): confirmation within 6 hours of the offer. -/
def confirmationHours : Nat := 6
/-- Art. 13(8b): confirmation at least 24 hours before delivery. -/
def confirmationLeadHours : Nat := 24

/-- Art. 13(8b): a request is timely if sent at least 48 hours before delivery (times in
    hours from any origin). -/
def requestTimely (requestAt deliveryAt : Nat) : Bool := requestAt + requestLeadHours ≤ deliveryAt

/-- Art. 13(8b): the default timetable is consistent: 18 + 6 + 24 = 48, so a timely request
    answered in time can always be confirmed 24 hours before delivery. -/
theorem solidarity_timetable_consistent (req offer delivery : Nat)
    (ht : requestTimely req delivery = true) (ho : offer ≤ req + responseHours) :
    offer + confirmationHours + confirmationLeadHours ≤ delivery := by
  unfold requestTimely at ht
  simp only [decide_eq_true_eq] at ht
  simp only [requestLeadHours, responseHours, confirmationHours, confirmationLeadHours] at *
  omega

/-- Art. 13(8a), second and third subparagraphs: default compensation without a solidarity
    agreement: gas at the day-ahead price of the day preceding the request, plus storage and
    transport, litigation and indirect costs (all in euro; price per MWh, volume in MWh). -/
def defaultCompensation (dayAheadPrice volumeMWh storageTransport litigation indirect : Nat) :
    Nat :=
  dayAheadPrice * volumeMWh + storageTransport + litigation + indirect

/-- Art. 13(8c): ex post control by the regulators within three months of the end of the
    emergency. -/
def expostControlDeadline (endOfEmergency : Date) : Date := endOfEmergency.addMonths 3

/-- Art. 13(8c): ACER's factual opinion within three months of referral, plus two months if it
    asks for information (counted here from the referral, a simplification). -/
def acerOpinionDeadline (referral : Date) (extended : Bool) : Date :=
  referral.addMonths (if extended then 5 else 3)

/-- Art. 14(6)(b): contracts of more than one year that alone or with others from the same
    supplier reach 28 % of yearly consumption must be notified on conclusion. -/
def contractNotifiable (durationMonths cumulativeVolume yearlyConsumption : Nat) : Bool :=
  12 < durationMonths && 28 * yearlyConsumption ≤ 100 * cumulativeVolume

/-- Art. 20(1): obligations of Malta and Cyprus, counted from the first gas supply. -/
inductive MaltaCyprusObligation where
  /-- Art. 2(5), 3(2), 7(5), 14(6)(a): 12 months. -/
  | definitionsAndAuthority
  /-- Art. 6(1): 18 months. -/
  | supplyStandard
  /-- Art. 8(7): 24 months. -/
  | plans
  /-- Art. 5(4): 36 months. -/
  | bidirectional
  /-- Art. 5(1): 48 months. -/
  | infrastructureStandard
  deriving DecidableEq, Repr

/-- Art. 20(1): months after the first gas supply. -/
def MaltaCyprusObligation.months : MaltaCyprusObligation → Nat
  | .definitionsAndAuthority => 12
  | .supplyStandard => 18
  | .plans => 24
  | .bidirectional => 36
  | .infrastructureStandard => 48

/-- Art. 20(1): deadline for Malta or Cyprus. -/
def maltaCyprusDeadline (firstSupply : Date) (o : MaltaCyprusObligation) : Date :=
  firstSupply.addMonths o.months

/-- Art. 7(1) as amended by 2024/1789: Union-wide simulation by 1 November 2026, every four
    years. Arts. 9(11), 10(2): plans updated every four years after 1 March 2019. -/
def simulationDeadline : Date := ⟨2026, 11, 1⟩
def planUpdateDue (k : Nat) : Date := ⟨2019 + 4 * k, 3, 1⟩

end SoS

/-! ## Part 2. Regulation (EU) 2024/1789 -/

namespace Networks

/-- Art. 89: entry into force and general application. -/
def entryIntoForce : Date := ⟨2024, 8, 4⟩
def applicationDate : Date := ⟨2025, 2, 5⟩

/-- Art. 18(1), second subparagraph: discount at entry points from production facilities. -/
def productionEntryDiscount : GasKind → Nat
  | .renewable => 100
  | .lowCarbon => 75
  | .fossil => 0

/-- Art. 18(1)(b) and third subparagraph: 100 % at entry and exit of storage facilities in the
    Member State of first injection, unless the storage is connected to several networks and
    competes with an interconnection point. -/
def storageDiscount (k : GasKind) (firstInjectionState competesWithIP : Bool) : Nat :=
  if k = .fossil || competesWithIP || !firstInjectionState then 0 else 100

/-- Art. 18(4): from 5 August 2025, 100 % (renewable) or 75 % (low-carbon) at interconnection
    points between Member States, on a valid sustainability or low-carbon certificate. -/
def interconnectionDiscount (k : GasKind) (d : Date) (certificate : Bool) : Nat :=
  if d < (⟨2025, 8, 5⟩ : Date) || !certificate then 0 else productionEntryDiscount k

/-- Art. 18(5): regulators may apply no discount or a lower one (`some level`). -/
def appliedDiscount (statutory : Nat) (derogation : Option Nat) : Nat :=
  match derogation with
  | none => statutory
  | some l => min l statutory

/-- The tariff after a percentage discount, rounded down. -/
def discountedTariff (tariff discount : Nat) : Nat := tariff * (100 - discount) / 100

/-- Art. 18: renewable gas gets at least the low-carbon discount, which beats fossil gas. -/
theorem discount_order : productionEntryDiscount .fossil ≤ productionEntryDiscount .lowCarbon ∧
    productionEntryDiscount .lowCarbon ≤ productionEntryDiscount .renewable := by decide

/-- Art. 18(5): a regulatory derogation can lower but never raise the discount. -/
theorem appliedDiscount_le (s : Nat) (o : Option Nat) : appliedDiscount s o ≤ s := by
  cases o with
  | none => exact Nat.le_refl _
  | some l => exact Nat.min_le_right _ _

/-- A discount never raises the tariff. -/
theorem discountedTariff_le (t d : Nat) : discountedTariff t d ≤ t := by
  unfold discountedTariff
  have : t * (100 - d) ≤ t * 100 := Nat.mul_le_mul_left _ (Nat.sub_le _ _)
  have h2 : t * (100 - d) / 100 ≤ t * 100 / 100 := Nat.div_le_div_right this
  rw [Nat.mul_div_cancel _ (by decide)] at h2
  exact h2

/-- Renewable gas injected from a production facility pays no capacity-based entry tariff. -/
theorem renewable_entry_free (t : Nat) :
    discountedTariff t (productionEntryDiscount .renewable) = 0 := by
  simp [discountedTariff, productionEntryDiscount]

/-- Art. 18(4)(c): an inter-TSO compensation mechanism is negotiated once a TSO's revenue
    from those tariffs is reduced by 10 %. -/
def compensationTriggered (baselineRevenue reduction : Nat) : Bool :=
  baselineRevenue ≤ 10 * reduction

/-- Stages of the inter-TSO compensation mechanism (Art. 18(4), third subparagraph). -/
inductive CompensationStage where
  | tsoNegotiation
  | regulatorsDecide
  | acerDecides
  deriving DecidableEq, Repr

/-- Art. 18(4): TSOs agree within three years of the trigger; failing that, regulators decide
    jointly within two further years; then ACER. -/
def compensationStage (trigger now : Date) : CompensationStage :=
  if now ≤ trigger.addMonths 36 then .tsoNegotiation
  else if now ≤ trigger.addMonths 60 then .regulatorsDecide
  else .acerDecides

/-- Art. 18(3): re-examination of the discount levels by 5 August 2029, then every 5 years. -/
def discountReview (k : Nat) : Date := ⟨2029 + 5 * k, 8, 5⟩

/-- Art. 17(3): discount of up to 100 % at storage and LNG points: until 2025 unless a storage
    facility competes with an interconnection point; from 1 January 2026 for security of
    supply. -/
def storageLngDiscountLawful (d : Date) (pct : Nat) (competesWithIP forSecurityOfSupply : Bool) :
    Bool :=
  pct ≤ 100 && (if d < (⟨2026, 1, 1⟩ : Date) then !competesWithIP else forSecurityOfSupply)

/-- Art. 7(3): maximum duration of hydrogen capacity contracts (years). -/
def hydrogenMaxContractYears (completion : Date) : Nat :=
  if completion < (⟨2028, 1, 1⟩ : Date) then 20 else 15

/-- Art. 7(3): never more than 20 years. -/
theorem hydrogenMaxContractYears_le (c : Date) : hydrogenMaxContractYears c ≤ 20 := by
  unfold hydrogenMaxContractYears; split <;> decide

/-- Art. 7(6): hydrogen networks are entry-exit systems from 1 January 2033 (unless an
    unconnected geographically confined network, Art. 7(7)). -/
def hydrogenEntryExit (d : Date) (confinedUnconnected : Bool) : Bool :=
  (⟨2033, 1, 1⟩ : Date) ≤ d && !confinedUnconnected

/-- Art. 7(8): Art. 17 tariff rules apply to hydrogen from 1 January 2033 or earlier if the
    Member State chose regulated access; Arts. 18 and 19 never apply to hydrogen. -/
def art17AppliesToHydrogen (d : Date) (regulatedAccessChosen : Bool) : Bool :=
  (⟨2033, 1, 1⟩ : Date) ≤ d || regulatedAccessChosen

/-- Art. 5(4) and (5): a financial transfer between separate regulated asset bases. -/
structure FinancialTransfer where
  tariffsOnlyNotViable : Bool
  dedicatedCharge : Bool
  onlyDomesticFinalCustomerExits : Bool
  approvedBeforehand : Bool
  publishedDaysBefore : Nat
  notifiedToCommissionAndAcer : Bool
  tariffsChargedToBeneficiaries : Bool
  transfer : Nat
  tariffRevenue : Nat
  allowedRevenue : Nat
  durationYears : Nat
  remainingDepreciationYears : Nat
  deriving Repr

/-- Art. 5(4) and (5): all conditions. -/
def FinancialTransfer.lawful (t : FinancialTransfer) : Bool :=
  t.tariffsOnlyNotViable && t.dedicatedCharge && t.onlyDomesticFinalCustomerExits &&
  t.approvedBeforehand && 30 ≤ t.publishedDaysBefore && t.notifiedToCommissionAndAcer &&
  t.tariffsChargedToBeneficiaries && t.transfer + t.tariffRevenue ≤ t.allowedRevenue &&
  3 * t.durationYears ≤ t.remainingDepreciationYears

/-- Art. 5(5)(c): a lawful transfer lasts at most a third of the remaining depreciation. -/
theorem transfer_duration (t : FinancialTransfer) (h : t.lawful = true) :
    3 * t.durationYears ≤ t.remainingDepreciationYears := by
  simp only [FinancialTransfer.lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 6(7): conditions for national measures limiting up-front capacity bidding by a single
    network user at entry points from Russia or Belarus. -/
def russianCapacityLimitLawful (fixedTerm noUndueDisruption solidarity international
    commissionConsulted : Bool) : Bool :=
  fixedTerm && noUndueDisruption && solidarity && international && commissionConsulted

/-- Art. 46(1) and (3), Art. 53: who may take part in demand aggregation. -/
structure Participant where
  establishedInUnion : Bool
  establishedInEnergyCommunity : Bool
  energyCommunityArrangements : Bool
  sanctioned : Bool
  controlledBySanctioned : Bool
  deriving Repr

/-- Arts. 46(1), (3) and 53(1), (3). -/
def Participant.eligible (p : Participant) : Bool :=
  (p.establishedInUnion || (p.establishedInEnergyCommunity && p.energyCommunityArrangements)) &&
  !p.sanctioned && !p.controlledBySanctioned

/-- Art. 47(2): entry points whose supplies are excluded. -/
def excludedEntryPoints : List String :=
  ["Greifswald", "Lubmin II", "Imatra", "Narva", "Värska", "Luhamaa", "Šakiai", "Kotlovka",
   "Kondratki", "Wysokoje", "Tieterowka", "Mozyr", "Kobryń", "Sudzha", "Belgorod", "Valuyki",
   "Serebryanka", "Pisarevka", "Sokhranovka", "Prokhorovka", "Platovo", "Strandzha 2"]

/-- Arts. 47 and 48: Russian or Belarusian supplies are excluded from demand aggregation until
    31 December 2025 by the Regulation itself, afterwards only under a Commission implementing
    act (valid up to one year, renewable). Section 5 applies from 1 January 2025. -/
def russianSupplyExcluded (d : Date) (implementingActInForce : Bool) : Bool :=
  (⟨2025, 1, 1⟩ : Date) ≤ d && (d ≤ (⟨2025, 12, 31⟩ : Date) || implementingActInForce)

/-- Art. 48(2): validity of an exclusion decision in months. -/
def exclusionMaxMonths : Nat := 12

/-- Art. 52(1): the hydrogen mechanism may run until 31 December 2029. -/
def hydrogenMechanismEnd : Date := ⟨2029, 12, 31⟩

/-- Art. 57(3) and (4): an ENNOH membership expires if certification does not come within
    24 months or the final investment decision within four years of joining. -/
def ennohMembershipExpired (joined now : Date) (certified fid : Option Date) : Bool :=
  let late (deadline : Date) : Option Date → Bool
    | none => deadline < now
    | some x => deadline < x
  late (joined.addMonths 24) certified || late (joined.addMonths 48) fid

/-- Art. 78(1), third subparagraph: conditions (a) to (g) for exempting major new
    infrastructure. -/
structure ExemptionRequest where
  enhancesCompetitionAndSecurity : Bool
  contributesToDecarbonisation : Bool
  wouldNotHappenOtherwise : Bool
  legallySeparateOwner : Bool
  chargesLevied : Bool
  notDetrimental : Bool
  noCEFWorksFunding : Bool
  deriving Repr

/-- Art. 78(1): all conditions are required. -/
def ExemptionRequest.grantable (e : ExemptionRequest) : Bool :=
  e.enhancesCompetitionAndSecurity && e.contributesToDecarbonisation &&
  e.wouldNotHappenOtherwise && e.legallySeparateOwner && e.chargesLevied &&
  e.notDetrimental && e.noCEFWorksFunding

end Networks

/-! ## Part 3. Directive (EU) 2024/1788 -/

namespace Market

/-- Art. 94(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2026, 8, 5⟩
/-- Art. 95: Directive 2009/73/EC is repealed with effect from 4 August 2024. -/
def repealOf2009_73 : Date := ⟨2024, 8, 4⟩

/-- Art. 31(3) (and Art. 78(1)): no long-term contract for unabated fossil gas may be
    concluded with a duration beyond 31 December 2049. Renewable and low-carbon gas long-term
    contracts remain possible (subject to competition law). -/
def longTermContractAllowed (k : GasKind) (unabated longTerm : Bool) (endDate : Date) : Bool :=
  !(k = .fossil && unabated && longTerm) || endDate ≤ (⟨2049, 12, 31⟩ : Date)

/-- The 2049 limit bites only on unabated fossil gas. -/
theorem renewable_contracts_unlimited (u l : Bool) (d : Date) :
    longTermContractAllowed .renewable u l d = true := by
  simp [longTermContractAllowed]

/-- Art. 12(1): the switch is completed within three weeks of the request. -/
def switchDeadline (request : Date) : Date := request.addDays 21

/-- Art. 12(1): from 1 January 2026 the technical switch takes at most 24 hours. -/
def technicalSwitchMaxHours (d : Date) : Option Nat :=
  if (⟨2026, 1, 1⟩ : Date) ≤ d then some 24 else none

/-- Customer categories for Art. 12(3). -/
inductive Customer where
  | household
  | microEnterprise
  | smallEnterprise
  | other
  deriving DecidableEq, Repr

/-- Art. 12(3): no switching fee for households, micro and small enterprises. -/
def switchingFeeAllowed : Customer → Bool
  | .other => true
  | _ => false

/-- Art. 12(3): a termination fee on early exit from a fixed-term, fixed-price contract is
    allowed if the contract was voluntarily entered into, the fee was communicated beforehand,
    and it does not exceed the supplier's direct economic loss. -/
def terminationFeeLawful (fixedTermFixedPrice voluntary disclosed : Bool) (fee loss : Nat) :
    Bool :=
  fixedTermFixedPrice && voluntary && disclosed && fee ≤ loss

/-- Art. 14(1): free comparison tool for households and micro and small enterprises using less
    than 100 000 kWh a year. -/
def comparisonToolEntitled (c : Customer) (yearlyKWh : Nat) : Bool :=
  match c with
  | .household => true
  | .microEnterprise | .smallEnterprise => yearlyKWh < 100000
  | .other => false

/-- Art. 5(1): data for a natural gas price crisis declaration (prices in EUR/MWh). -/
structure PriceCrisisData where
  wholesaleAvg : Nat
  fiveYearAvg : Nat
  expectedMonths : Nat
  retailIncreasePct : Nat
  retailExpectedMonths : Nat
  deriving Repr

/-- Art. 5(1): wholesale prices at least 2.5 times the five-year average and at least
    EUR 180/MWh for at least 6 months, and retail increases "in the range of 70 %" (read as at
    least 70 %, an assumption) for at least 3 months. -/
def PriceCrisisData.conditionsMet (p : PriceCrisisData) : Bool :=
  5 * p.fiveYearAvg ≤ 2 * p.wholesaleAvg && 180 ≤ p.wholesaleAvg && 6 ≤ p.expectedMonths &&
  70 ≤ p.retailIncreasePct && 3 ≤ p.retailExpectedMonths

/-- Art. 5(2): a declaration lasts at most 12 months (renewable). -/
def crisisMaxMonths : Nat := 12

/-- Art. 5(6)(a): price interventions during a crisis cover at most 70 % of the beneficiary's
    consumption in the same period of the previous year. -/
def crisisInterventionCap (previousConsumption : Nat) : Nat := 70 * previousConsumption / 100

/-- Art. 5(7)(a): below-cost prices for households cover at most 80 % of median household
    consumption. -/
def belowCostCap (medianHouseholdConsumption : Nat) : Nat := 80 * medianHouseholdConsumption / 100

/-- Art. 4(7)(c) and 4(8): transitional regulated prices must be above cost and be notified
    within one month. -/
def transitionalRegulatedPriceLawful (price cost : Nat) (notifiedWithinMonth : Bool) : Bool :=
  cost < price && notifiedWithinMonth

/-- Unbundling models for transmission (Chapter IX). -/
inductive Model where
  | ownership
  | iso
  | ito
  | moreEffective
  deriving DecidableEq, Repr

/-- Facts for Art. 60(7), (8) and Art. 61(1). -/
structure TsoFacts where
  /-- Whether the line connects to a third country (section up to the first connection point). -/
  thirdCountrySection : Bool
  /-- Belonged to a vertically integrated undertaking on 3 September 2009. -/
  viu2009 : Bool
  /-- Belonged to a vertically integrated undertaking on 23 May 2019. -/
  viu2019 : Bool
  deriving Repr

/-- Art. 60(7) and (8): ISO, ITO or "more effective" arrangements only where the system
    belonged to a vertically integrated undertaking on the reference date. -/
def gasModelAllowed (m : Model) (f : TsoFacts) : Bool :=
  match m with
  | .ownership => true
  | _ => if f.thirdCountrySection then f.viu2019 else f.viu2009

/-- Ownership unbundling is always available. -/
theorem ownership_always (f : TsoFacts) : gasModelAllowed .ownership f = true := rfl

/-- A system not vertically integrated on the reference date must use ownership unbundling. -/
theorem only_ownership_without_viu (m : Model) (f : TsoFacts) (h1 : f.viu2009 = false)
    (h2 : f.viu2019 = false) (h : gasModelAllowed m f = true) : m = .ownership := by
  cases m <;> simp_all [gasModelAllowed]

/-- Facts for hydrogen transmission network operators (Art. 68). -/
structure HydrogenFacts where
  belongsToViu : Bool
  belongsToCertifiedGasTso : Bool
  /-- On 4 August 2024 the network belonged to an undertaking active in hydrogen production or
      supply. -/
  viuHydrogenOn2024 : Bool
  deriving Repr

/-- Art. 68(1), (3), (4): ownership unbundling from 5 August 2026, or an ISO for networks of a
    vertically integrated undertaking, or an integrated operator (ITO rules). -/
def hydrogenModelAllowed (m : Model) (f : HydrogenFacts) : Bool :=
  match m with
  | .ownership => true
  | .iso => f.belongsToViu
  | .ito => f.belongsToCertifiedGasTso || f.viuHydrogenOn2024
  | .moreEffective => false

/-- Art. 68(1): date from which hydrogen transmission operators must be unbundled. -/
def hydrogenUnbundlingDate : Date := ⟨2026, 8, 5⟩

/-- Art. 68(4), third subparagraph: an undertaking combining an ownership-unbundled gas TSO and
    an integrated hydrogen operator may produce or supply hydrogen, never natural gas or
    electricity. -/
def combinedUndertakingActivityAllowed (naturalGasActivity electricityActivity : Bool) : Bool :=
  !naturalGasActivity && !electricityActivity

/-- Art. 69(1), (2) and (5): horizontal (legal) unbundling of a hydrogen transmission operator
    within a gas or electricity network undertaking; derogations on a positive cost-benefit
    analysis and regulator assessment, or (Estonia, Latvia, Lithuania) until 31 December 2030. -/
def horizontalUnbundlingRequired (partOfNetworkUndertaking positiveCbaAndAssessment
    balticDerogation : Bool) (d : Date) : Bool :=
  partOfNetworkUndertaking && !positiveCbaAndAssessment &&
  !(balticDerogation && d ≤ (⟨2030, 12, 31⟩ : Date))

/-- Art. 46(4): distribution unbundling may be waived for integrated undertakings below
    100 000 connected customers; for hydrogen distribution, only where the gas DSO had the
    derogation on 4 August 2024 and the combined number stays below 100 000. -/
def dsoExemptable (customers : Nat) : Bool := customers < 100000
def hydrogenDsoExemptable (gasDsoDerogationOn2024 : Bool) (combinedCustomers : Nat) : Bool :=
  gasDsoDerogationOn2024 && combinedCustomers < 100000

/-- Arts. 35(4) and 37(2): negotiated access to hydrogen networks and storage is possible until
    31 December 2032. -/
def negotiatedHydrogenAccessAllowed (d : Date) : Bool := d ≤ (⟨2032, 12, 31⟩ : Date)

/-- Directive Art. 35(4) and Regulation Art. 7(8) dovetail: negotiated access ends exactly when
    the regulated tariff rules become mandatory. -/
theorem negotiated_until_regulated (d : Date) :
    negotiatedHydrogenAccessAllowed d = !Networks.art17AppliesToHydrogen d false := by
  have h1 : (⟨2032, 12, 31⟩ : Date).toDays + 1 = (⟨2033, 1, 1⟩ : Date).toDays := by decide
  unfold negotiatedHydrogenAccessAllowed Networks.art17AppliesToHydrogen
  show decide (d.toDays ≤ (⟨2032, 12, 31⟩ : Date).toDays) =
    !(decide ((⟨2033, 1, 1⟩ : Date).toDays ≤ d.toDays) || false)
  by_cases h : d.toDays ≤ (⟨2032, 12, 31⟩ : Date).toDays
  · have : ¬ (⟨2033, 1, 1⟩ : Date).toDays ≤ d.toDays := by omega
    simp [h, this]
  · have : (⟨2033, 1, 1⟩ : Date).toDays ≤ d.toDays := by omega
    simp [h, this]

/-- Art. 51(2)(c): the derogation for an existing hydrogen network ends if it grows by more
    than 5 % in length or capacity compared with 4 August 2024. -/
def existingNetworkExpansionEndsDerogation (base now : Nat) : Bool := 105 * base < 100 * now

/-- Art. 86(6): derogations under 2009/73 without an expiry date expired on 31 December 2025. -/
def oldDerogationExpiry : Date := ⟨2025, 12, 31⟩

/-- Art. 86(7): a Member State receiving its first long-term commercial supply after
    4 August 2024 may derogate for 10 years from that first supply. -/
def newMarketDerogationEnd (firstSupply : Date) : Option Date :=
  if (⟨2024, 8, 4⟩ : Date) < firstSupply then some (firstSupply.addMonths 120) else none

/-- Art. 2: low-carbon hydrogen, gas and fuels need at least a 70 % greenhouse gas saving. -/
def isLowCarbon (savingPct : Nat) : Bool := 70 ≤ savingPct

/-- Art. 55(1): ten-year network development plans at least every two years. -/
def tyndpIntervalYears : Nat := 2

end Market

end EuLaw.Energy.Gas
