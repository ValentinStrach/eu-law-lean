import EuLawLean.Institutions.OfficialJournal

/-!
# EU ETS free-allocation benchmarks for 2026 to 2030

[Commission Implementing Regulation (EU) 2026/1412, OJ L, 29 June 2026](https://eur-lex.europa.eu/eli/reg_impl/2026/1412/oj/eng).
The original text (CELEX 32026R1412) is in force. CELLAR records no amendment, corrigendum
or consolidation as of 12 December 2026. Art. 1 fixes the benchmarks for allocation years
2026 through 2030. Under Art. 2 the act entered into force on 30 June 2026. Recital 16
expressly includes allocations relating to the entire period from 1 January 2026.

The Annex has 52 product and two fall-back benchmarks. Its second column records the 2021/22
mean for the 10% most efficient installations. Its third column supplies the applicable rate.
The benchmark can be higher or lower than the historical mean. In particular a zero mean
can accompany a positive benchmark. The published values already incorporate the update
methodology. All decimals below are exact rational numbers in the units of the Annex.

For product definitions and covered processes/emissions, the Annex refers to
[Delegated Regulation (EU) 2019/331, Annex I](https://eur-lex.europa.eu/eli/reg_del/2019/331/2024-01-01/eng).
The caller identifies the eligible sub-installation and supplies its activity on the legally
defined basis. The unit in each product row is the specified reference tonne, which need
not be a tonne of gross physical output. For example, refinery products and aromatics use
CO2-weighted tonnes (CWT), the ethylene oxide/glycols row uses tonnes of EO-equivalents,
and the lime row uses standard-pure lime. Heat and fuel use terajoules. The section labels
refer to electricity-data collection for the benchmark update (recital 6).

An exact activity-times-rate component is available for eligible activity. The wider rules
on boundaries, activity adjustments, carbon-leakage exposure, conditionality, CBAM, the
cross-sectoral correction and final issuance are separate. See also `Climate/FreeAllocation`.
[COM(2026) 619](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:52026PC0619)
would change allocations for the heat and fuel fall-backs. On 12 December 2026, the committee
had approved the agreed text on 7 December and the plenary vote was scheduled for 15 December.
The proposed uplift is outside this schedule ([procedure 2026/0211(COD)](https://oeil.europarl.europa.eu/oeil/en/procedure-file?reference=2026%2F0211%28COD%29)).
-/

namespace EuLaw.Climate.ETSBenchmarks2026

open EuLaw.Time

/-- Art. 1 and Annex sections 1 and 2: the product benchmark identified under the applicable
product definitions and system boundaries of Annex I to Delegated Regulation 2019/331. -/
inductive Product where
  | coke | agglomeratedIronOre | hotMetal | preBakeAnode | aluminium | greyCementClinker
  | whiteCementClinker | lime | dolime | sinteredDolime | floatGlass
  | colourlessGlassBottlesAndJars | colouredGlassBottlesAndJars
  | continuousFilamentGlassFibreProducts | facingBricks | pavers | roofTiles | sprayDriedPowder
  | plaster | driedSecondaryGypsum | shortFibreKraftPulp | longFibreKraftPulp
  | sulphiteThermoMechanicalAndMechanicalPulp | recoveredPaperPulp | newsprint | uncoatedFinePaper
  | coatedFinePaper | tissue | testlinerAndFluting | uncoatedCartonBoard | coatedCartonBoard
  | nitricAcid | adipicAcid | vinylChlorideMonomer | phenolAcetone | suspensionPvc | emulsionPvc
  | sodaAsh | refineryProducts | eafCarbonSteel | eafHighAlloySteel | ironCasting | mineralWool
  | plasterboard | carbonBlack | ammonia | steamCracking | aromatics | styrene | hydrogen | syngas
  | ethyleneOxideEthyleneGlycols
  deriving DecidableEq, Repr

/-- Art. 1 and Annex, sections 1-3: the two fall-backs are distinct from product benchmarks. -/
inductive Benchmark where
  | product (p : Product)
  | heat | fuel
  deriving DecidableEq, Repr

/-- Annex, sections 1-3: classification used in publishing the benchmark values. -/
inductive Section where
  | productWithoutElectricityData | productWithElectricityData | heatAndFuel
  deriving DecidableEq, Repr

/-- Art. 1 and Annex: average emissions are in tonnes CO2-equivalent per unit; the operative
rate is in allowances per unit. Both are published figures and retain their full precision. -/
structure Row where
  annexSection : Section
  meanEmissionsPerUnit : Rat
  allowancesPerUnit : Rat
  deriving DecidableEq, Repr

/-- Art. 1, Annex tables 1-3: the 2021/22 top-decile emissions mean and 2026-30 allocation
benchmark as separate fields, in Official Journal order. -/
def Benchmark.row : Benchmark → Row
  | .product .coke => ⟨.productWithoutElectricityData, 0.132, 0.143⟩
  | .product .agglomeratedIronOre => ⟨.productWithoutElectricityData, 0.024, 0.086⟩
  | .product .hotMetal => ⟨.productWithoutElectricityData, 1.360, 1.248⟩
  | .product .preBakeAnode => ⟨.productWithoutElectricityData, 0.300, 0.290⟩
  | .product .aluminium => ⟨.productWithoutElectricityData, 1.489, 1.423⟩
  | .product .greyCementClinker => ⟨.productWithoutElectricityData, 0.689, 0.656⟩
  | .product .whiteCementClinker => ⟨.productWithoutElectricityData, 0.919, 0.890⟩
  | .product .lime => ⟨.productWithoutElectricityData, 0.771, 0.693⟩
  | .product .dolime => ⟨.productWithoutElectricityData, 0.876, 0.792⟩
  | .product .sinteredDolime => ⟨.productWithoutElectricityData, 1.248, 1.162⟩
  | .product .floatGlass => ⟨.productWithoutElectricityData, 0.412, 0.394⟩
  | .product .colourlessGlassBottlesAndJars => ⟨.productWithoutElectricityData, 0.284, 0.242⟩
  | .product .colouredGlassBottlesAndJars => ⟨.productWithoutElectricityData, 0.255, 0.233⟩
  | .product .continuousFilamentGlassFibreProducts => ⟨.productWithoutElectricityData, 0.284, 0.232⟩
  | .product .facingBricks => ⟨.productWithoutElectricityData, 0.100, 0.083⟩
  | .product .pavers => ⟨.productWithoutElectricityData, 0.133, 0.108⟩
  | .product .roofTiles => ⟨.productWithoutElectricityData, 0.128, 0.121⟩
  | .product .sprayDriedPowder => ⟨.productWithoutElectricityData, 0.055, 0.046⟩
  | .product .plaster => ⟨.productWithoutElectricityData, 0.049, 0.045⟩
  | .product .driedSecondaryGypsum => ⟨.productWithoutElectricityData, 0.010, 0.009⟩
  | .product .shortFibreKraftPulp => ⟨.productWithoutElectricityData, 0.029, 0.060⟩
  | .product .longFibreKraftPulp => ⟨.productWithoutElectricityData, 0.046, 0.040⟩
  | .product .sulphiteThermoMechanicalAndMechanicalPulp => ⟨.productWithoutElectricityData, 0.000, 0.010⟩
  | .product .recoveredPaperPulp => ⟨.productWithoutElectricityData, 0.000, 0.020⟩
  | .product .newsprint => ⟨.productWithoutElectricityData, 0.018, 0.149⟩
  | .product .uncoatedFinePaper => ⟨.productWithoutElectricityData, 0.015, 0.159⟩
  | .product .coatedFinePaper => ⟨.productWithoutElectricityData, 0.066, 0.159⟩
  | .product .tissue => ⟨.productWithoutElectricityData, 0.170, 0.167⟩
  | .product .testlinerAndFluting => ⟨.productWithoutElectricityData, 0.056, 0.124⟩
  | .product .uncoatedCartonBoard => ⟨.productWithoutElectricityData, 0.021, 0.119⟩
  | .product .coatedCartonBoard => ⟨.productWithoutElectricityData, 0.034, 0.137⟩
  | .product .nitricAcid => ⟨.productWithoutElectricityData, 0.015, 0.151⟩
  | .product .adipicAcid => ⟨.productWithoutElectricityData, 0.34, 1.40⟩
  | .product .vinylChlorideMonomer => ⟨.productWithoutElectricityData, 0.195, 0.191⟩
  | .product .phenolAcetone => ⟨.productWithoutElectricityData, 0.233, 0.219⟩
  | .product .suspensionPvc => ⟨.productWithoutElectricityData, 0.082, 0.080⟩
  | .product .emulsionPvc => ⟨.productWithoutElectricityData, 0.184, 0.161⟩
  | .product .sodaAsh => ⟨.productWithoutElectricityData, 0.748, 1.122⟩
  | .product .refineryProducts => ⟨.productWithElectricityData, 0.0251, 0.0232⟩
  | .product .eafCarbonSteel => ⟨.productWithElectricityData, 0.130, 0.142⟩
  | .product .eafHighAlloySteel => ⟨.productWithElectricityData, 0.186, 0.176⟩
  | .product .ironCasting => ⟨.productWithElectricityData, 0.210, 0.163⟩
  | .product .mineralWool => ⟨.productWithElectricityData, 0.413, 0.341⟩
  | .product .plasterboard => ⟨.productWithElectricityData, 0.125, 0.122⟩
  | .product .carbonBlack => ⟨.productWithElectricityData, 1.320, 1.048⟩
  | .product .ammonia => ⟨.productWithElectricityData, 1.630, 1.522⟩
  | .product .steamCracking => ⟨.productWithElectricityData, 0.657, 0.638⟩
  | .product .aromatics => ⟨.productWithElectricityData, 0.0116, 0.0232⟩
  | .product .styrene => ⟨.productWithElectricityData, 0.318, 0.264⟩
  | .product .hydrogen => ⟨.productWithElectricityData, 8.24, 7.98⟩
  | .product .syngas => ⟨.productWithElectricityData, 0.002, 0.190⟩
  | .product .ethyleneOxideEthyleneGlycols => ⟨.productWithElectricityData, 0.378, 0.321⟩
  | .heat => ⟨.heatAndFuel, 7.2, 31.2⟩
  | .fuel => ⟨.heatAndFuel, 10.4, 28.1⟩

/-- Annex table headers and introductory paragraph: a reference tonne is specific to the
identified product under Annex I to Regulation 2019/331. Both fall-backs use energy in TJ. -/
inductive Unit where
  | referenceTonne (p : Product)
  | terajoule
  deriving DecidableEq, Repr

/-- Art. 1 and Annex sections 1-3: denominator for both published columns of this benchmark. -/
def Benchmark.unit : Benchmark → Unit
  | .product p => .referenceTonne p
  | .heat | .fuel => .terajoule

/-- Art. 2: publication in OJ L, 29 June 2026. -/
def publication : Date := ⟨2026, 6, 29⟩

/-- Art. 2: the day following publication; binding and directly applicable across Member States. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce publication (some .dayFollowing)

/-- Art. 1 and recital 16: benchmark for the specified allocation year, under an assessment
made on `asOf`, under the legislation in force at the stated source date. The start of legal
effect and the first allocation year are separate. A later assessment may concern an allocation
for a year within the five-year schedule. -/
def Benchmark.applicableRate (b : Benchmark) (asOf : Date) (allocationYear : Nat) : Option Rat :=
  if entryIntoForce ≤ asOf ∧ 2026 ≤ allocationYear ∧ allocationYear ≤ 2030
    then some b.row.allowancesPerUnit else none

/-- Art. 1 and Annex, read with Art. 16(2)(a)-(d) of Delegated Regulation 2019/331: activity
already attributed to the eligible benchmark sub-installation. Product activity is measured in
its specific reference tonnes (including CWT where required), heat in TJ of qualifying measurable heat,
district heating in TJ of qualifying measurable heat to district heating, and fuel in TJ of
qualifying fuel-benchmark activity. District heating shares the heat rate. No reclassification of measured activity
or conversion of gross-output tonnes to reference tonnes is performed here. -/
inductive Activity where
  | productReferenceTonnes (p : Product) (amount : Rat)
  | heatTerajoules (amount : Rat)
  | districtHeatingTerajoules (amount : Rat)
  | fuelTerajoules (amount : Rat)
  deriving Repr

/-- Art. 1 and Annex: benchmark associated with the submitted activity and its unit. -/
def Activity.benchmark : Activity → Benchmark
  | .productReferenceTonnes p _ => .product p
  | .heatTerajoules _ | .districtHeatingTerajoules _ => .heat
  | .fuelTerajoules _ => .fuel

/-- Art. 1 and Annex: amount measured in the benchmark's unit; fractions are retained. -/
def Activity.amount : Activity → Rat
  | .productReferenceTonnes _ n | .heatTerajoules n | .districtHeatingTerajoules n | .fuelTerajoules n => n

/-- Art. 1 and Annex, read with Art. 16(2)(a)-(d) of Regulation 2019/331: multiply eligible
activity level by the applicable allowance rate. For an incumbent, the input is the relevant
historical activity level under Art. 16(2). The output is the unrounded benchmark component
before other factors or adjustments. Negative activity inputs and out-of-schedule cases
have no result. -/
def Activity.benchmarkComponent (a : Activity) (asOf : Date) (allocationYear : Nat) : Option Rat := do
  let rate ← a.benchmark.applicableRate asOf allocationYear
  if a.amount < 0 then none else some (a.amount * rate)

/-- Art. 1 and Art. 2: in force from 30 June 2026, including for the *whole* 2026 allocation
and through the 2030 allocation. The historical mean is irrelevant to the operative rate. -/
theorem rate_for_allocation_year (b : Benchmark) {asOf : Date} {year : Nat}
    (inForce : entryIntoForce ≤ asOf) (first : 2026 ≤ year) (last : year ≤ 2030) :
    b.applicableRate asOf year = some b.row.allowancesPerUnit := by
  simp [Benchmark.applicableRate, inForce, first, last]

/-- Art. 1 and Annex, read with Art. 16(2) of Regulation 2019/331: once the schedule and
nonnegative activity have been established, the published allowance rate determines the exact
component, also for fractional activity. -/
theorem component_for_eligible_activity (a : Activity) {asOf : Date} {year : Nat}
    (inForce : entryIntoForce ≤ asOf) (first : 2026 ≤ year) (last : year ≤ 2030)
    (nonnegative : 0 ≤ a.amount) :
    a.benchmarkComponent asOf year = some (a.amount * a.benchmark.row.allowancesPerUnit) := by
  simp [Activity.benchmarkComponent, rate_for_allocation_year _ inForce first last, Rat.not_lt.mpr nonnegative]

/-- Art. 1: a lookup for another allocation period cannot accidentally reuse the schedule. -/
theorem no_rate_outside_period (b : Benchmark) (asOf : Date) {year : Nat}
    (outside : year < 2026 ∨ 2030 < year) : b.applicableRate asOf year = none := by
  have h : ¬(entryIntoForce ≤ asOf ∧ 2026 ≤ year ∧ year ≤ 2030) := by omega
  simp [Benchmark.applicableRate, h]

/-- Art. 1 and Annex: every published allowance rate is positive, including the two product
rows with a zero historical mean. This property does not depend on the activity of an installation. -/
theorem all_benchmarks_positive (b : Benchmark) : 0 < b.row.allowancesPerUnit := by
  cases b with
  | product p => cases p <;> decide +kernel
  | heat | fuel => decide +kernel

/-- Art. 1, Annex section 3: for equal positive numbers of TJ assessed under their respective
fall-backs, the heat benchmark gives a greater unadjusted component than the fuel benchmark. -/
theorem heat_component_exceeds_fuel {terajoules : Rat} (h : 0 < terajoules) :
    terajoules * Benchmark.fuel.row.allowancesPerUnit < terajoules * Benchmark.heat.row.allowancesPerUnit :=
  Rat.mul_lt_mul_of_pos_left (by decide +kernel) h

end EuLaw.Climate.ETSBenchmarks2026
