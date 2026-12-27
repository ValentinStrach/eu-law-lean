import EuLawLean.Energy.CogenerationReferenceValues

/-!
# Harmonised efficiency reference values for cogeneration: tests

Stylised cogeneration units (not real installations). Efficiencies are in per mille (38,0 % is
380), temperatures in whole degrees C, voltages in volts, energy quantities in MWh.
-/

namespace EuLaw.Energy.CogenerationReferenceValuesTests

open EuLaw.Time EuLaw.Energy.Efficiency EuLaw.Energy.CogenerationReferenceValues

/-! ## Annexes I and II: spot checks of the tables -/

#guard elecRef .s4 .before2016 == some 330
#guard elecRef .g10 .before2016 == some 525
#guard elecRef .g10 .from2016to2023 == some 530
#guard elecRef .o17 .from2024 == some 195
#guard elecRef .o15 .before2016 == none
#guard heatRef .l7 .from2016to2023 .hotWater false == some 850
#guard heatRef .l7 .from2024 .hotWater false == some 920
#guard heatRef .g12 .before2016 .steam false == some 650
#guard heatRef .g12 .before2016 .steam true == some 700
#guard heatRef .s1 .from2024 .directExhaust false == some 840
#guard heatRef .o16 .from2024 .directExhaust false == none
#guard directHeatApplies 250 && !directHeatApplies 249
#guard wasteHeatFuel 450 == some .o14a
#guard wasteHeatFuel 150 == some .o14b
#guard Period.ofYear 2015 == .before2016 && Period.ofYear 2016 == .from2016to2023
#guard Period.ofYear 2023 == .from2016to2023 && Period.ofYear 2024 == .from2024

/-! ## Arts. 3 to 5: year of construction -/

-- A 2005 unit retrofitted for 60 % of the cost of a new one, producing again in 2019.
#guard yearOfConstruction 2005 (some ⟨600, 1000, 2019⟩) == 2019
-- A retrofit at 40 % keeps the original year.
#guard yearOfConstruction 2005 (some ⟨400, 1000, 2019⟩) == 2005
#guard elecRefYear 2010 2020 == 2010
#guard elecRefYear 2010 2021 == 2011
-- A lignite unit built in 2012: 41,8 % until 2025, still 41,8 % (2016 column) in 2026,
-- 53,0 % from 2034.
#guard elecRefAt .s2 2012 2022 == some 418
#guard elecRefAt .s2 2012 2026 == some 418
#guard elecRefAt .s2 2012 2033 == some 418
#guard elecRefAt .s2 2012 2034 == some 530
-- A geothermal unit built in 2008 had no value in 2020 (column of 2010), has one from 2026.
#guard elecRefAt .o17 2008 2020 == none
#guard elecRefAt .o17 2008 2026 == some 195
-- Heat stays in the column of the year of construction.
#guard heatRefFor .g10 2008 .hotWater false == some 900

/-! ## Art. 2 and Annexes III and IV: corrections -/

#guard climateCorrected .g10 530 20 == 525
#guard climateCorrected .g12 420 7 == 428
#guard climateCorrected .s1 442 5 == 442
#guard VoltageBand.ofVolts 380 == .low
#guard VoltageBand.ofVolts 450 == .kv045
#guard VoltageBand.ofVolts 11999 == .kv045
#guard VoltageBand.ofVolts 12000 == .kv12
#guard VoltageBand.ofVolts 345000 == .kv345
#guard gridFactor false .kv345 == 1000 && gridFactor true .kv345 == 976
-- Annex IV example: 2020 natural gas engine, 380 V, 85 % on site, 15 degrees C: 45,4 %.
#guard elecReference .g10 2020 2026 15 380 85 15 == some (45397150, 100000)
#guard roundPm 45397150 100000 == 454
-- The same engine in a Member State at 10 degrees C: Annex III first (53,5 %), then Annex IV.
#guard elecReference .g10 2020 2026 10 380 85 15 == some (535 * 85655, 100000)
#guard roundPm (535 * 85655) 100000 == 458
-- The reverse order would give a different value (Art. 2(3)).
#guard 535 * 85655 != 530 * 85655 + 5 * 100000
-- Climate zones: the Annex III example, and two invalid zonings.
#guard validZoning [⟨9, 13, 11⟩, ⟨5, 9, 7⟩]
#guard !validZoning [⟨10, 13, 11⟩, ⟨5, 10, 8⟩]
#guard !validZoning [⟨9, 13, 11⟩, ⟨5, 9, 8⟩]
#guard !zonesAllowed 9 5 true
#guard !zonesAllowed 12 6 false

/-! ## Art. 6: fuel mix -/

-- 70 % natural gas (53,0 %) and 30 % biogas (42,0 %) by energy input: 49,7 %.
#guard mixNum [(530, 70), (420, 30)] == 49700 && mixDen [(530, 70), (420, 30)] == 100

/-! ## Directive (EU) 2023/1791, Annex III: high-efficiency cogeneration -/

/-- A 5 MWe natural gas engine first producing electricity in 2020. -/
def gasEngine : CogenFacts :=
  { kwe := 5000, fossil := true, builtOrRefurbished := ⟨2020, 3, 1⟩,
    firstOperation := ⟨2020, 3, 1⟩, co2GPerKWh := 230, planNotified := false }

-- Annex IV example connection, hot water at 92 %, CHP Hη 45 %, CHP Eη 38 %: PES 24,59 %.
#guard pesBp 450 920 (380 * 100000) 45397150 == some 2459
#guard highEfficiency gasEngine ⟨2026, 6, 1⟩ .g10 2020 15 380 85 15 .hotWater false 450 380
  == some true
-- With CHP Hη 30 % and CHP Eη 30 % the savings are below 10 %.
#guard highEfficiency gasEngine ⟨2026, 6, 1⟩ .g10 2020 15 380 85 15 .hotWater false 300 300
  == some false

/-- A 50 MWe lignite unit built in 2012, all electricity fed into a 110 kV grid. -/
def lignite : CogenFacts :=
  { kwe := 50000, fossil := true, builtOrRefurbished := ⟨2012, 9, 1⟩,
    firstOperation := ⟨2012, 9, 1⟩, co2GPerKWh := 900, planNotified := false }

-- Steam at 81 % (Before 2016 column), CHP Hη 40 %, CHP Eη 30 %: high efficiency in 2026 with
-- the 41,8 % value, no longer in 2034 when the 10-year rule brings in the 53,0 % value.
#guard highEfficiency lignite ⟨2026, 6, 1⟩ .s2 2012 15 110000 0 100 .steam false 400 300
  == some true
#guard highEfficiency lignite ⟨2034, 6, 1⟩ .s2 2012 15 110000 0 100 .steam false 400 300
  == some false

/-- A 20 MWe hard coal unit first producing electricity in 2026, emitting 800 g CO2 per kWh. -/
def newCoal : CogenFacts :=
  { kwe := 20000, fossil := true, builtOrRefurbished := ⟨2026, 2, 1⟩,
    firstOperation := ⟨2026, 2, 1⟩, co2GPerKWh := 800, planNotified := false }

-- Ample savings, but the 270 g criterion fails for a unit built after transposition.
#guard highEfficiency newCoal ⟨2026, 6, 1⟩ .s1 2026 15 110000 0 100 .steam false 450 400
  == some false

/-- A 10 MWe gas unit in operation since 2015, substantially refurbished in 2026 at 400 g CO2
    per kWh, with a notified reduction plan. -/
def refurbishedGas : CogenFacts :=
  { kwe := 10000, fossil := true, builtOrRefurbished := ⟨2026, 4, 1⟩,
    firstOperation := ⟨2015, 5, 1⟩, co2GPerKWh := 400, planNotified := true }

#guard co2CriterionMet refurbishedGas ⟨2030, 1, 1⟩
#guard !co2CriterionMet refurbishedGas ⟨2034, 1, 1⟩
#guard !co2CriterionMet { refurbishedGas with planNotified := false } ⟨2030, 1, 1⟩
#guard co2CriterionMet { refurbishedGas with fossil := false } ⟨2040, 1, 1⟩

/-- A 40 kWe micro-cogeneration unit running on biomethane (G10). -/
def micro : CogenFacts :=
  { kwe := 40, fossil := false, builtOrRefurbished := ⟨2025, 1, 1⟩,
    firstOperation := ⟨2025, 1, 1⟩, co2GPerKWh := 0, planNotified := false }

-- About 5 % savings (CHP Hη 40 %, CHP Eη 28 %): enough for a micro unit, not for 5 MWe.
#guard pesBp 400 920 (280 * 100000) (530 * 85100) == some 526
#guard highEfficiency micro ⟨2026, 6, 1⟩ .g10 2025 15 380 100 0 .hotWater false 400 280
  == some true
#guard highEfficiency { micro with kwe := 5000 } ⟨2026, 6, 1⟩ .g10 2025 15 380 100 0 .hotWater
  false 400 280 == some false

/-! ## Art. 8: dates -/

#guard entryIntoForce == ⟨2015, 12, 20⟩ && decision2011_877Repealed == ⟨2015, 12, 20⟩
#guard decide (applicationDate < amendment2023Application)

end EuLaw.Energy.CogenerationReferenceValuesTests
