import EuLawLean.Climate.ETSBenchmarks2026
import EuLawLean.Climate.FreeAllocation

/-!
# Examples of the EU ETS benchmark schedule for 2026 to 2030

[Implementing Regulation (EU) 2026/1412, Arts. 1-2 and Annex](https://eur-lex.europa.eu/eli/reg_impl/2026/1412/oj/eng).
-/

namespace EuLaw.Climate.ETSBenchmarks2026.Tests

open EuLaw.Time

private def june29 : Date := ⟨2026, 6, 29⟩
private def june30 : Date := ⟨2026, 6, 30⟩
private def reviewDate : Date := ⟨2031, 3, 1⟩

-- Arts. 1 and 2. The act has taken effect on 30 June and supplies the rate for the entire
-- 2026 allocation year. Subsequent assessments are controlled by the allocation year.
#guard publication == june29
#guard entryIntoForce == june30
#guard Benchmark.heat.applicableRate june29 2026 == none
#guard Benchmark.heat.applicableRate june30 2026 == some 31.2
#guard Benchmark.heat.applicableRate reviewDate 2025 == none
#guard Benchmark.heat.applicableRate reviewDate 2026 == some 31.2
#guard Benchmark.heat.applicableRate reviewDate 2030 == some 31.2
#guard Benchmark.heat.applicableRate reviewDate 2031 == none

-- Annex sections 1 and 2. In some sectors the effective benchmark is above the observed
-- emissions of the most efficient 10%, and in others below. Units are specific to the row.
private def coke := Benchmark.product .coke
private def grey := Benchmark.product .greyCementClinker
private def refinery := Benchmark.product .refineryProducts
#guard coke.row == ⟨.productWithoutElectricityData, 0.132, 0.143⟩
#guard grey.row == ⟨.productWithoutElectricityData, 0.689, 0.656⟩
#guard (Benchmark.product .whiteCementClinker).row.allowancesPerUnit == 0.890
#guard (Benchmark.product .agglomeratedIronOre).row.allowancesPerUnit == 0.086
#guard (Benchmark.product .hotMetal).row.allowancesPerUnit == 1.248
#guard (Benchmark.product .sodaAsh).row == ⟨.productWithoutElectricityData, 0.748, 1.122⟩
#guard (Benchmark.product .sulphiteThermoMechanicalAndMechanicalPulp).row ==
  ⟨.productWithoutElectricityData, 0, 0.010⟩
#guard (Benchmark.product .recoveredPaperPulp).row == ⟨.productWithoutElectricityData, 0, 0.020⟩
#guard refinery.row == ⟨.productWithElectricityData, 251 / 10_000, 232 / 10_000⟩
#guard (Benchmark.product .aromatics).row == ⟨.productWithElectricityData, 116 / 10_000, 232 / 10_000⟩
#guard (Benchmark.product .syngas).row == ⟨.productWithElectricityData, 0.002, 0.190⟩
#guard (Benchmark.product .hydrogen).row == ⟨.productWithElectricityData, 8.24, 7.98⟩
#guard (Benchmark.product .ethyleneOxideEthyleneGlycols).row.allowancesPerUnit == 0.321
#guard refinery.unit == .referenceTonne .refineryProducts
#guard grey.unit != refinery.unit
#guard Benchmark.heat.unit == .terajoule && Benchmark.fuel.unit == .terajoule

-- Under Art. 1, use the allowance column irrespective of the mean. The refinery supplies a
-- CWT activity level already calculated under Reg. 2019/331, not a gross-tonnage input.
#guard (Activity.productReferenceTonnes .refineryProducts 100_000).benchmarkComponent june30 2026 == some 2_320
#guard (Activity.productReferenceTonnes .recoveredPaperPulp 50_000).benchmarkComponent june30 2026 == some 1_000
#guard (Activity.productReferenceTonnes .sodaAsh 1_000).benchmarkComponent june30 2026 == some 1_122
#guard (Activity.productReferenceTonnes .greyCementClinker 10_000).benchmarkComponent june30 2026 == some 6_560
#guard (Activity.productReferenceTonnes .sodaAsh (1 / 2)).benchmarkComponent june30 2026 == some 0.561
#guard (Activity.productReferenceTonnes .lime 0).benchmarkComponent june30 2026 == some 0
#guard (Activity.productReferenceTonnes .lime (-1)).benchmarkComponent june30 2026 == none

-- Annex section 3: terajoules, in both cases. The observed emissions in the heat and fuel
-- rows (7.2 and 10.4 tCO2e/TJ) cannot be used to calculate the allocation component.
#guard Benchmark.heat.row == ⟨.heatAndFuel, 7.2, 31.2⟩
#guard Benchmark.fuel.row == ⟨.heatAndFuel, 10.4, 28.1⟩
#guard (Activity.heatTerajoules 2.5).benchmarkComponent june30 2026 == some 78
#guard (Activity.districtHeatingTerajoules 2.5).benchmarkComponent june30 2026 == some 78
#guard (Activity.fuelTerajoules 2.5).benchmarkComponent june30 2026 == some 70.25
#guard (Activity.fuelTerajoules 2.5).benchmarkComponent reviewDate 2031 == none

-- A cement installation supplies an eligible historical activity of 10,000 reference tonnes.
-- Given full exposure, CBAM coverage and fulfilled conditionality, its whole preliminary
-- amount of 6,560 then enters the independent Art. 10a FreeAllocation model (97.5% for 2026).
#guard (do
  let component ← (Activity.productReferenceTonnes .greyCementClinker 10_000).benchmarkComponent june30 2026
  guard (component.den == 1)
  return FreeAllocation.allocation component.num.toNat 2026 true {}) == some 6_396

end EuLaw.Climate.ETSBenchmarks2026.Tests
