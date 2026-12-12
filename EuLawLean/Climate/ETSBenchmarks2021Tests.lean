import EuLawLean.Climate.ETSBenchmarks2021

/-! # Regulation 2021/447, the 2021 to 2025 schedule after Regulation 2026/389 -/

namespace EuLaw.Climate.ETSBenchmarks2021.Tests

open EuLaw.Time

-- Art. 2 and Regulation 2026/389, Art. 2. The first fixed date is a Sunday.
#guard entryIntoForce == ⟨2021, 4, 4⟩
#guard revision == ⟨2026, 3, 18⟩
#guard Benchmark.coke.lookup ⟨2021, 4, 3⟩ 2021 == none
#guard Benchmark.coke.applicableRate ⟨2021, 4, 4⟩ 2021 == some (217 / 1000)
#guard Benchmark.coke.applicableRate revision 2020 == none
#guard Benchmark.coke.applicableRate revision 2026 == none
#guard Benchmark.coke.applicableRate revision 2025 == some (217 / 1000)
#guard Benchmark.coke.original.meanEmissionsPerUnit == 144 / 1000

-- The old and amended versions of the same allocation year. In a 10,000-tonne
-- example the change accounts for 4,150 additional units before other factors.
private def dayBefore : Date := ⟨2026, 3, 17⟩
private def after : Date := ⟨2026, 12, 12⟩
#guard Benchmark.sodaAsh.component dayBefore 2025 (.tonnes 10000) == some 7530
#guard Benchmark.sodaAsh.component revision 2025 (.tonnes 10000) == some 11680
#guard Benchmark.sodaAsh.component after 2025 (.tonnes 10000) == some 11680
#guard Benchmark.sodaAsh.component after 2024 (.tonnes 10000) == some 7530
#guard Benchmark.sodaAsh.component after 2021 (.tonnes 10000) == some 7530
#guard Benchmark.sodaAsh.component after 2026 (.tonnes 10000) == none
#guard (Benchmark.sodaAsh.lookup after 2025).map Row.meanEmissionsPerUnit == some (789 / 1000)
#guard Benchmark.sodaAsh.component after 2025 (.tonnes (1 / 2)) == some (584 / 1000)

-- Art. 1, Annex sections 1 and 2. No rounding to three decimal places.
#guard Benchmark.sinteredOre.component after 2023 (.tonnes 1000) == some 157
#guard Benchmark.hotMetal.component after 2024 (.tonnes 1000) == some 1288
#guard Benchmark.emulsionPvc.original.annexSection == .withoutExchangeability
#guard Benchmark.refineryProducts.original.annexSection == .withExchangeability
#guard Benchmark.refineryProducts.component after 2025 (.tonnes 10000) == some 228
#guard Benchmark.aromatics.original.meanEmissionsPerUnit == 72 / 10000
#guard Benchmark.aromatics.component after 2022 (.tonnes 10000) == some 228
#guard Benchmark.ammonia.component after 2024 (.tonnes 1000) == some 1570
#guard Benchmark.hydrogen.component after 2021 (.tonnes 100) == some 684
#guard Benchmark.hydrogen.component after 2021 (.terajoules 100) == none
#guard Benchmark.ethyleneOxideEthyleneGlycols.component after 2025 (.tonnes 1000) == some 389

-- Section 3. The 1.6 and 34.3 historical averages are not the benchmarks.
#guard Benchmark.heat.original.meanEmissionsPerUnit == 16 / 10
#guard Benchmark.fuel.original.meanEmissionsPerUnit == 343 / 10
#guard Benchmark.heat.component after 2025 (.terajoules 100) == some 4730
#guard Benchmark.fuel.component after 2025 (.terajoules 100) == some 4260
#guard Benchmark.heat.component after 2025 (.terajoules 0) == some 0
#guard Benchmark.heat.component after 2025 (.terajoules (-1)) == none
#guard Benchmark.fuel.component after 2025 (.tonnes 1) == none
#guard Benchmark.heat.component after 2026 (.terajoules 100) == none

end EuLaw.Climate.ETSBenchmarks2021.Tests
