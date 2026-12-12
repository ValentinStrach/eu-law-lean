import EuLawLean.Time.FixedDates

/-!
# EU ETS benchmark schedule for allocation years 2021 to 2025

Commission Implementing Regulation (EU) 2021/447, OJ L 87, 15 March 2021, p. 29
<https://eur-lex.europa.eu/eli/reg_impl/2021/447/oj/eng>
CELLAR consolidation 02021R0447-20260318, checked on 12 December 2026
<https://eur-lex.europa.eu/eli/reg_impl/2021/447/2026-03-18/eng>
Amendment by Implementing Regulation (EU) 2026/389, OJ L of 26 February 2026
<https://eur-lex.europa.eu/eli/reg_impl/2026/389/oj/eng>

The date of the law consulted and the allocation year are separate inputs. In March 2026
the Commission changed the soda ash benchmark for 2025 alone. Consult the amended text
even for that earlier allocation year. This does not determine the procedure for reopening
any individual award. The next schedule, Regulation 2026/1412, governs different years.

Under the introductory paragraph of the Annex, product definitions and system boundaries
come from Annex I to Delegated Regulation 2019/331. Supply a classified sub-installation and
its eligible historical activity in the prescribed units. The benchmark component precedes
exposure factors and other adjustments under that act. The two numerical columns are
exact decimal rationals. A mean for the most efficient installations is not a legal rate.
-/

namespace EuLaw.Climate.ETSBenchmarks2021

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- Art. 2. Twentieth day after publication, a fixed Sunday under Art. 4
of Regulation 1182/71. The following working day rule does not apply. -/
def entryIntoForce : Date := (FixedDay.following ⟨2021, 3, 15⟩ 20 (by decide)).date

/-- Art. 1 and Annex section 1, as amended by Arts. 1 and 2 of Regulation
2026/389. Twentieth day after publication of the replacement row. -/
def revision : Date := (FixedDay.following ⟨2026, 2, 26⟩ 20 (by decide)).date

/-- Art. 1 and Annex sections 1 to 3, in table order. Sintered ore is the name
used for this period. Heat and fuel are separate fall-back benchmarks. -/
inductive Benchmark where
  | coke | sinteredOre | hotMetal | preBakeAnode | aluminium | greyCementClinker
  | whiteCementClinker | lime | dolime | sinteredDolime | floatGlass
  | colourlessGlassBottlesAndJars | colouredGlassBottlesAndJars
  | continuousFilamentGlassFibreProducts | facingBricks | pavers | roofTiles
  | sprayDriedPowder | plaster | driedSecondaryGypsum | shortFibreKraftPulp
  | longFibreKraftPulp | sulphiteThermoMechanicalAndMechanicalPulp | recoveredPaperPulp
  | newsprint | uncoatedFinePaper | coatedFinePaper | tissue | testlinerAndFluting
  | uncoatedCartonBoard | coatedCartonBoard | nitricAcid | adipicAcid | vinylChlorideMonomer
  | phenolAcetone | suspensionPvc | emulsionPvc | sodaAsh | refineryProducts | eafCarbonSteel
  | eafHighAlloySteel | ironCasting | mineralWool | plasterboard | carbonBlack | ammonia
  | steamCracking | aromatics | styrene | hydrogen | syngas | ethyleneOxideEthyleneGlycols
  | heat | fuel
  deriving DecidableEq, Repr

/-- Art. 1, Annex. The two product groups differ in the treatment of exchangeability
of fuel and electricity. Both use tonnes. Section 3 instead uses terajoules. -/
inductive Section where
  | withoutExchangeability | withExchangeability | heatAndFuel
  deriving DecidableEq, Repr

/-- Art. 1, Annex. First column of figures in t CO2 equivalent per unit for the
most efficient 10% in 2016 and 2017, second in allowances per unit. -/
structure Row where
  annexSection : Section
  meanEmissionsPerUnit : Rat
  allowancesPerUnit : Rat
  deriving DecidableEq, Repr

/-- Art. 1, Annex sections 1 to 3. Original rows, also the applicable values in
2021 to 2024 under the amended Annex. E-PVC is emulsion PVC and S-PVC suspension PVC. -/
def Benchmark.original : Benchmark → Row
  | .coke => ⟨.withoutExchangeability, 0.144, 0.217⟩
  | .sinteredOre => ⟨.withoutExchangeability, 0.163, 0.157⟩
  | .hotMetal => ⟨.withoutExchangeability, 1.331, 1.288⟩
  | .preBakeAnode => ⟨.withoutExchangeability, 0.317, 0.312⟩
  | .aluminium => ⟨.withoutExchangeability, 1.484, 1.464⟩
  | .greyCementClinker => ⟨.withoutExchangeability, 0.722, 0.693⟩
  | .whiteCementClinker => ⟨.withoutExchangeability, 0.973, 0.957⟩
  | .lime => ⟨.withoutExchangeability, 0.746, 0.725⟩
  | .dolime => ⟨.withoutExchangeability, 0.881, 0.815⟩
  | .sinteredDolime => ⟨.withoutExchangeability, 1.441, 1.406⟩
  | .floatGlass => ⟨.withoutExchangeability, 0.421, 0.399⟩
  | .colourlessGlassBottlesAndJars => ⟨.withoutExchangeability, 0.323, 0.290⟩
  | .colouredGlassBottlesAndJars => ⟨.withoutExchangeability, 0.265, 0.237⟩
  | .continuousFilamentGlassFibreProducts => ⟨.withoutExchangeability, 0.290, 0.309⟩
  | .facingBricks => ⟨.withoutExchangeability, 0.094, 0.106⟩
  | .pavers => ⟨.withoutExchangeability, 0.140, 0.146⟩
  | .roofTiles => ⟨.withoutExchangeability, 0.130, 0.120⟩
  | .sprayDriedPowder => ⟨.withoutExchangeability, 0.050, 0.058⟩
  | .plaster => ⟨.withoutExchangeability, 0.048, 0.047⟩
  | .driedSecondaryGypsum => ⟨.withoutExchangeability, 0.008, 0.013⟩
  | .shortFibreKraftPulp => ⟨.withoutExchangeability, 0.000, 0.091⟩
  | .longFibreKraftPulp => ⟨.withoutExchangeability, 0.001, 0.046⟩
  | .sulphiteThermoMechanicalAndMechanicalPulp => ⟨.withoutExchangeability, 0.000, 0.015⟩
  | .recoveredPaperPulp => ⟨.withoutExchangeability, 0.000, 0.030⟩
  | .newsprint => ⟨.withoutExchangeability, 0.007, 0.226⟩
  | .uncoatedFinePaper => ⟨.withoutExchangeability, 0.011, 0.242⟩
  | .coatedFinePaper => ⟨.withoutExchangeability, 0.043, 0.242⟩
  | .tissue => ⟨.withoutExchangeability, 0.139, 0.254⟩
  | .testlinerAndFluting => ⟨.withoutExchangeability, 0.071, 0.188⟩
  | .uncoatedCartonBoard => ⟨.withoutExchangeability, 0.009, 0.180⟩
  | .coatedCartonBoard => ⟨.withoutExchangeability, 0.011, 0.207⟩
  | .nitricAcid => ⟨.withoutExchangeability, 0.038, 0.230⟩
  | .adipicAcid => ⟨.withoutExchangeability, 0.32, 2.12⟩
  | .vinylChlorideMonomer => ⟨.withoutExchangeability, 0.171, 0.155⟩
  | .phenolAcetone => ⟨.withoutExchangeability, 0.244, 0.230⟩
  | .suspensionPvc => ⟨.withoutExchangeability, 0.073, 0.066⟩
  | .emulsionPvc => ⟨.withoutExchangeability, 0.103, 0.181⟩
  | .sodaAsh => ⟨.withoutExchangeability, 0.789, 0.753⟩
  | .refineryProducts => ⟨.withExchangeability, 0.0255, 0.0228⟩
  | .eafCarbonSteel => ⟨.withExchangeability, 0.209, 0.215⟩
  | .eafHighAlloySteel => ⟨.withExchangeability, 0.266, 0.268⟩
  | .ironCasting => ⟨.withExchangeability, 0.299, 0.282⟩
  | .mineralWool => ⟨.withExchangeability, 0.595, 0.536⟩
  | .plasterboard => ⟨.withExchangeability, 0.119, 0.110⟩
  | .carbonBlack => ⟨.withExchangeability, 1.141, 1.485⟩
  | .ammonia => ⟨.withExchangeability, 1.604, 1.570⟩
  | .steamCracking => ⟨.withExchangeability, 0.693, 0.681⟩
  | .aromatics => ⟨.withExchangeability, 0.0072, 0.0228⟩
  | .styrene => ⟨.withExchangeability, 0.419, 0.401⟩
  | .hydrogen => ⟨.withExchangeability, 4.09, 6.84⟩
  | .syngas => ⟨.withExchangeability, 0.009, 0.187⟩
  | .ethyleneOxideEthyleneGlycols => ⟨.withExchangeability, 0.314, 0.389⟩
  | .heat => ⟨.heatAndFuel, 1.6, 47.3⟩
  | .fuel => ⟨.heatAndFuel, 34.3, 42.6⟩

/-- Art. 1 and Annex, including Regulation 2026/389. The new value for soda ash
includes the intermediary CO2 change explained by recital 2 of the amending act.
None means the act was not yet in force or the allocation year is outside its scope. -/
def Benchmark.lookup (b : Benchmark) (asOf : Date) (year : Nat) : Option Row :=
  if asOf < entryIntoForce ∨ year < 2021 ∨ 2025 < year then none
  else if b = .sodaAsh ∧ year = 2025 ∧ revision ≤ asOf then
    some { b.original with allowancesPerUnit := 1.168 }
  else some b.original

/-- Art. 1, Annex. Use only the allowances column in calculations. -/
def Benchmark.applicableRate (b : Benchmark) (asOf : Date) (year : Nat) : Option Rat :=
  (b.lookup asOf year).map Row.allowancesPerUnit

/-- Art. 1, Annex sections 1 to 3. Non-negative activity in tonnes of the
benchmark product or TJ of heat or fuel. The tonne is the applicable reference
unit, for instance CO2-weighted tonnes (CWT) for refinery products and aromatics.
Keep fractional activity exact. -/
inductive Activity where
  | tonnes (amount : Rat)
  | terajoules (amount : Rat)
  deriving Repr

/-- Art. 1, Annex. Reject mismatched units and negative activity. Preserve the
unrounded component for later valuation under Regulation 2019/331, Art. 16. -/
def Benchmark.component (b : Benchmark) (asOf : Date) (year : Nat)
    (activity : Activity) : Option Rat := do
  let row ← b.lookup asOf year
  let amount ← match row.annexSection, activity with
    | .heatAndFuel, .terajoules q => some q
    | .heatAndFuel, .tonnes _ => none
    | _, .tonnes q => some q
    | _, .terajoules _ => none
  guard (0 ≤ amount)
  return amount * row.allowancesPerUnit

/-- Art. 1 and Art. 2. A value exists exactly for the five allocation
years once the act has entered into force. The later amendment opens no sixth year. -/
theorem scope_iff (b : Benchmark) (d : Date) (year : Nat) :
    (b.lookup d year).isSome = true ↔ entryIntoForce ≤ d ∧ 2021 ≤ year ∧ year ≤ 2025 := by
  unfold Benchmark.lookup
  change (if d.toDays < entryIntoForce.toDays ∨ _ then _ else _ : Option Row).isSome = true ↔
    entryIntoForce.toDays ≤ d.toDays ∧ _
  split
  · simp only [Option.isSome_none, Bool.false_eq_true, false_iff]
    omega
  · split <;> simp only [Option.isSome_some, true_iff] <;> omega

/-- Art. 1, Annex section 1 as amended. All other benchmarks and all earlier
allocation years retain their original numerical values. -/
theorem unchanged {b : Benchmark} {d : Date} {y : Nat}
    (effective : entryIntoForce ≤ d) (lo : 2021 ≤ y) (hi : y ≤ 2025)
    (other : b ≠ .sodaAsh ∨ y ≠ 2025) : b.lookup d y = some b.original := by
  have hd : ¬d < entryIntoForce := Nat.not_lt.mpr effective
  unfold Benchmark.lookup
  have ns : ¬(b = .sodaAsh ∧ y = 2025 ∧ revision ≤ d) :=
    fun h => other.elim (· h.1) (· h.2.1)
  simp [hd, Nat.not_lt.mpr lo, Nat.not_lt.mpr hi, ns]

/-- Art. 1, Annex section 1 and Regulation 2026/389, recital 2. The 2025 revision
adds exactly 0.415 allowances per tonne and leaves the historical mean untouched. -/
theorem revised_soda_ash {d : Date} (h : revision ≤ d) :
    Benchmark.sodaAsh.lookup d 2025 = some
      { Benchmark.sodaAsh.original with
        allowancesPerUnit := Benchmark.sodaAsh.original.allowancesPerUnit + 415 / 1000 } := by
  have order : entryIntoForce.toDays ≤ revision.toDays := by decide
  have hd : ¬d < entryIntoForce := Nat.not_lt.mpr (Nat.le_trans order h)
  simp only [Benchmark.lookup, hd, Nat.not_lt.mpr (show 2021 ≤ 2025 by decide),
    Nat.lt_irrefl, h, false_or, and_self, ite_false, ite_true]
  decide +kernel

/-- Art. 1 and Annex section 3. Even a numerically plausible activity expressed
in tonnes cannot be valued on a heat or fuel benchmark. -/
theorem no_tonnes_for_energy {b : Benchmark} (h : b = .heat ∨ b = .fuel)
    (d : Date) (y : Nat) (q : Rat) : b.component d y (.tonnes q) = none := by
  rcases h with rfl | rfl <;> unfold Benchmark.component Benchmark.lookup <;>
    split <;> simp [Benchmark.original]

end EuLaw.Climate.ETSBenchmarks2021
