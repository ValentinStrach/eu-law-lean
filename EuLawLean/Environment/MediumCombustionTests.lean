import EuLawLean.Environment.MediumCombustion

/-!
# Cases under the Medium Combustion Plant Directive

[Directive (EU) 2015/2193, Arts. 2-9 and Annexes II-III](https://eur-lex.europa.eu/eli/dir/2015/2193/oj/eng).
-/

namespace EuLaw.Environment.MediumCombustion.Tests

open EuLaw.Time

private def day2025 : Date := ⟨2025, 1, 1⟩
private def day2030 : Date := ⟨2030, 1, 1⟩
private def before2025 : Date := ⟨2024, 12, 31⟩
private def before2030 : Date := ⟨2029, 12, 31⟩
private def oldUnit (mw : Rat) : Installation := ⟨mw, ⟨2010, 4, 1⟩, none⟩
private def newUnit (mw : Rat) : Installation := ⟨mw, ⟨2020, 4, 1⟩, none⟩
private def old (mw : Rat) := Plant.individual (oldUnit mw)
private def fresh (mw : Rat) := Plant.individual (newUnit mw)
private def limitFor (plant : Plant) (day : Date) (machine : Machine) (q : Pollutant) (fuel : Fuel)
    (loc := Location.ordinary) (grant := Derogation.none) : Limit :=
  plant.emissionLimit .ordinary loc day machine q [(fuel, 1)] false grant

-- Arts. 2-4: exact thermal and commissioning boundaries. A sub-megawatt auxiliary does not
-- enlarge the combination. Two independently medium boilers can together exceed 50 MW.
#guard entryIntoForce == ⟨2015, 12, 18⟩
#guard transposition == ⟨2017, 12, 19⟩
#guard ((old 0.999).profile .ordinary day2025).isNone
#guard ((old 1).profile .ordinary day2025).isSome
#guard ((old 49.999).profile .ordinary day2025).isSome
#guard ((old 50).profile .ordinary day2025).isNone
#guard ((old 5).profile .onFarmOnlyUnprocessedPoultryManure day2025).isNone
#guard ((old 5.001).profile .onFarmOnlyUnprocessedPoultryManure day2025).isSome
#guard ((old 10).profile .directTreatmentOfObjects day2025).isNone
#guard (Installation.mk 2 ⟨2018, 12, 19⟩ none).existing
#guard !(Installation.mk 2 ⟨2018, 12, 20⟩ none).existing
#guard (Installation.mk 2 ⟨2018, 12, 20⟩ (some ⟨2017, 12, 18⟩)).existing
#guard !(Installation.mk 2 ⟨2018, 12, 21⟩ (some ⟨2017, 12, 18⟩)).existing
private def combined := Plant.combination [newUnit 30, newUnit 25, newUnit 0.9] .feasibleInAuthorityJudgment
#guard ((combined.profile .ordinary day2025).map Profile.ratedMW) == some 55
#guard (combined.profile .iedChapterIIIorIV day2025).isNone
#guard ((Plant.combination [newUnit 2, newUnit 0.9] .common).profile .ordinary day2025).isNone
#guard ((Plant.combination [newUnit 2, oldUnit 3] .common).profile .ordinary day2025).isNone
#guard ((Plant.combination [newUnit 2, newUnit 3] .neither).profile .ordinary day2025).isNone

-- Art. 5. Registering/starting the application procedure and receiving a permit have different
-- effects. For existing plants above 5 MW, prior authorisation starts a year before ELVs.
#guard !(Profile.mk 5.001 true).authorisationDue ⟨2023, 12, 31⟩
#guard (Profile.mk 5.001 true).authorisationDue ⟨2024, 1, 1⟩
#guard !(Profile.mk 5 true).authorisationDue ⟨2028, 12, 31⟩
#guard (Profile.mk 5 true).authorisationDue ⟨2029, 1, 1⟩
#guard !(Profile.mk 5 false).permitDutyMet day2025 false false
#guard (Profile.mk 5 false).permitDutyMet day2025 false true
#guard registerOrStartBy [] ⟨2026, 1, 31⟩ == ⟨2026, 3, 2⟩
#guard supplyDerogationNotificationBy [] ⟨2026, 1, 31⟩ == ⟨2026, 3, 2⟩

-- Art. 6(1),(2),(4). A national outer-region regime is separate from the delayed EU limits
-- for an existing plant in a qualifying isolated electricity system.
#guard limitFor (old 5) ⟨2015, 12, 17⟩ .other .nox .naturalGas .canariesFrenchOverseasDepartmentsAzoresMadeira == .beforeEntryIntoForce
#guard limitFor (old 5) before2030 .other .nox .naturalGas == .beforeAnnexStart
#guard limitFor (old 5) day2030 .other .nox .naturalGas == .concentration 250
#guard limitFor (old 5.001) before2025 .other .nox .naturalGas == .beforeAnnexStart
#guard limitFor (old 5.001) day2025 .other .nox .naturalGas == .concentration 200
#guard limitFor (old 30) before2030 .other .nox .otherGas .smallOrMicroIsolatedSystem == .beforeAnnexStart
#guard limitFor (old 30) day2030 .other .nox .otherGas .smallOrMicroIsolatedSystem == .concentration 250
#guard limitFor (fresh 30) day2025 .other .nox .otherGas .canariesFrenchOverseasDepartmentsAzoresMadeira == .nationalLimit

-- Annex II Part 1 Tables 1-2, Part 2 Table 1: the footnotes in the two existing capacity
-- classes differ, and the 850 mg/Nm³ HFO transition expires on 1 January 2030 itself.
#guard limitFor (old 5) day2030 .other .so2 .biogas == .concentration 200
#guard limitFor (old 5.001) day2025 .other .so2 .biogas == .concentration 170
#guard limitFor (old 20) day2025 .other .so2 .otherSolid == .concentration 1100
#guard limitFor (old 20.001) day2025 .other .so2 .otherSolid == .concentration 400
#guard limitFor (old 20) before2030 .other .so2 (.heavyFuelOil 0.1) == .concentration 850
#guard limitFor (old 20) day2030 .other .so2 (.heavyFuelOil 0.1) == .concentration 350
#guard limitFor (old 5) day2030 .other .so2 .lowCalorificCokeOvenGas == .concentration 400
#guard limitFor (old 20) day2025 .other .dust .otherSolid == .concentration 50
#guard limitFor (old 20.001) day2025 .other .dust .otherSolid == .concentration 30
#guard limitFor (fresh 5) day2025 .other .nox .straw == .concentration 500
#guard limitFor (fresh 5.001) day2025 .other .nox .straw == .concentration 300
#guard limitFor (fresh 5) day2025 .other .dust .straw == .concentration 50
#guard limitFor (fresh 20) day2025 .other .dust .straw == .concentration 30
#guard limitFor (fresh 20.001) day2025 .other .dust .straw == .concentration 20
#guard limitFor (fresh 8) before2025 .other .so2 .otherLiquid .smallOrMicroIsolatedSystem == .concentration 1700
#guard limitFor (fresh 8) before2025 .other .nox (.heavyFuelOil 0.2) .smallOrMicroIsolatedSystem == .concentration 450
#guard limitFor (fresh 8) before2025 .other .nox (.heavyFuelOil 0.19) .smallOrMicroIsolatedSystem == .concentration 360
#guard limitFor (fresh 8) day2025 .other .nox (.heavyFuelOil 0.2) .smallOrMicroIsolatedSystem == .concentration 300
#guard limitFor (old 8) day2025 .other .so2 .straw == .concentration 300
#guard (old 8).emissionLimit .ordinary .ordinary day2025 .other .so2 [(.woodyBiomass, 1)] true == .noAnnexValue
#guard limitFor (fresh 3) day2025 .other .co .naturalGas == .noAnnexValue

-- Part 1 Table 3 and Part 2 Table 2: diesel construction date, mode, speed, size and the
-- turbine load exception each affect particular cells. Other pollutants retain their own cells.
private def earlyDiesel := Machine.diesel ⟨2006, 5, 17⟩ 1200
private def laterDiesel := Machine.diesel ⟨2006, 5, 18⟩ 1200
#guard limitFor (old 4) day2030 earlyDiesel .nox .gasOil == .concentration 1850
#guard limitFor (old 4) day2030 laterDiesel .nox .gasOil == .concentration 250
#guard limitFor (old 8) day2025 laterDiesel .nox .otherLiquid == .concentration 225
#guard limitFor (old 8) day2025 laterDiesel .nox .gasOil == .concentration 190
#guard limitFor (old 8) day2025 (.dualFuel .gas) .nox .naturalGas == .concentration 380
#guard limitFor (fresh 8) day2025 (.dualFuel .liquid) .nox .gasOil == .concentration 225
#guard limitFor (fresh 20) day2025 laterDiesel .nox .otherLiquid == .concentration 225
#guard limitFor (fresh 20) day2025 (.diesel ⟨2019, 1, 1⟩ 1201) .nox .otherLiquid == .concentration 190
#guard limitFor (fresh 20.01) day2025 laterDiesel .nox .otherLiquid == .concentration 190
#guard limitFor (fresh 10) before2025 laterDiesel .dust .otherLiquid .smallOrMicroIsolatedSystem == .concentration 75
#guard limitFor (fresh 10) day2025 laterDiesel .dust .otherLiquid .smallOrMicroIsolatedSystem == .concentration 10
-- Art. 3(9): a spark-ignition Otto-cycle engine running on liquid petrol remains a gas
-- engine in the statutory sense and uses the liquid-fuel column of the engines table.
#guard limitFor (fresh 2) day2025 .gasEngine .nox .otherLiquid == .concentration 190
#guard limitFor (fresh 2) day2025 .gasEngine .so2 .otherLiquid == .concentration 120
#guard limitFor (fresh 2) day2025 .gasEngine .dust .otherLiquid == .concentration 20
#guard limitFor (old 5) day2030 .gasEngine .nox .otherLiquid == .concentration 250
#guard limitFor (old 20) day2025 .gasEngine .nox .otherLiquid == .concentration 225
#guard limitFor (old 20) day2025 .gasEngine .nox .gasOil == .concentration 190
#guard limitFor (fresh 8) day2025 .gasEngine .nox .naturalGas == .concentration 95
#guard limitFor (old 8) day2025 .gasEngine .so2 .lowCalorificBlastFurnaceGas == .concentration 65
#guard limitFor (old 8) day2025 .gasEngine .so2 .biogas == .concentration 60
#guard limitFor (fresh 8) day2025 .gasEngine .so2 .biogas == .concentration 40
#guard limitFor (fresh 8) day2025 (.gasTurbine 70) .nox .naturalGas == .noAnnexValue
#guard limitFor (fresh 8) day2025 (.gasTurbine 70.001) .nox .naturalGas == .concentration 50
#guard limitFor (fresh 8) day2025 (.gasTurbine 70) .so2 .otherLiquid == .concentration 120
#guard limitFor (fresh 8) before2025 (.gasTurbine 80) .nox .otherLiquid .smallOrMicroIsolatedSystem == .concentration 550
#guard referenceOxygen .other .otherSolid == some 6
#guard referenceOxygen .other .naturalGas == some 3
#guard referenceOxygen .gasEngine .naturalGas == some 15

-- Art. 6(13): four MW of natural gas and two MW of other gas, with 100 and 200 mg/Nm³ NOx.
#guard (fresh 6).emissionLimit .ordinary .ordinary day2025 .other .nox [(.naturalGas, 4), (.otherGas, 2)] ==
  .concentration (400 / 3)
#guard (fresh 6).emissionLimit .ordinary .ordinary day2025 .other .so2 [(.naturalGas, 4), (.otherGas, 2)] ==
  .needsIndividualDetermination
#guard (fresh 6).emissionLimit .ordinary .ordinary day2025 .other .so2 [(.naturalGas, 4), (.gasOil, 2)] ==
  .noAnnexValue
#guard (fresh 8).emissionLimit .ordinary .ordinary day2025 .other .so2 [(.woodyBiomass, 4), (.straw, 4)] true ==
  .concentration 200

-- Art. 6(3),(5),(6),(8),(11)-(12): hours are rolling averages; emergency relief and all
-- exemptions require real grants. Solid fuels retain special dust limits under the hours route.
#guard (Profile.mk 10 true).completeHoursAverage [400, 400, 500, 600, 600] == some 500
#guard (Profile.mk 10 false).completeHoursAverage [400, 500, 600] == some 500
#guard (Profile.mk 10 true).completeHoursAverage [400, 500, 600] == none
#guard limitFor (old 10) day2025 .other .dust .otherSolid .ordinary (.shortHours 500 false .ordinary) == .concentration 200
#guard limitFor (fresh 10) day2025 .other .dust .otherSolid .ordinary (.shortHours 500 false .ordinary) == .concentration 100
#guard limitFor (fresh 10) day2025 .other .dust .otherSolid .ordinary (.shortHours 500.1 true .heatInExceptionallyColdWeather) == .concentration 30
#guard limitFor (old 10) day2025 .other .dust .otherSolid .ordinary (.shortHours 1000 true .connectedIslandMainSupplyInterrupted) == .concentration 200
#guard limitFor (old 10) day2025 .other .dust .otherSolid .ordinary (.shortHours 1000 false .connectedIslandMainSupplyInterrupted) == .concentration 50
#guard limitFor (old 10) day2025 .other .so2 .otherSolid .ordinary (.districtHeating 0.5) == .nationalCeiling 1100
#guard limitFor (old 10) before2030 .other .dust .otherSolid .ordinary (.districtHeating 0.49) == .concentration 50
#guard limitFor (old 10) day2030 .other .dust .otherSolid .ordinary (.districtHeating 0.5) == .concentration 50
#guard limitFor (fresh 10) day2025 .other .dust .straw .ordinary .qualifyingBiomassDust == .nationalCeiling 150
#guard limitFor (old 10) before2030 .gasEngine .nox .naturalGas .ordinary .qualifyingNationalGasCompressorNOx == .noAnnexValue
#guard limitFor (old 10) day2030 .gasEngine .nox .naturalGas .ordinary .qualifyingNationalGasCompressorNOx == .concentration 190
#guard limitFor (fresh 10) day2025 .other .so2 .otherLiquid .ordinary (.temporaryLowSulphurShortage true 6) == .noAnnexValue
#guard limitFor (fresh 10) day2025 .other .so2 .otherLiquid .ordinary (.temporaryLowSulphurShortage true 6.01) == .concentration 350
#guard limitFor (fresh 10) day2025 .other .nox .gasOil .ordinary (.temporaryGasInterruption true 11 false) == .concentration 200
#guard limitFor (fresh 10) day2025 .other .nox .gasOil .ordinary (.temporaryGasInterruption true 11 true) == .noAnnexValue

-- Annex III: 20 MW belongs to the three-year band, subject to a five-year outer limit on
-- hour-based measurements. CO remains monitored even for a plant without a numeric CO ELV.
#guard (Profile.mk 20 true).monitoringInterval .none true == .calendarYears 3
#guard (Profile.mk 20.001 false).monitoringInterval .none true == .calendarYears 1
#guard (Profile.mk 20 true).monitoringInterval (.shortHours 900 true .heatInExceptionallyColdWeather) true == .operatingHoursAndCalendar 3000 5
#guard (Profile.mk 20.001 false).monitoringInterval (.shortHours 400 false .ordinary) true == .operatingHoursAndCalendar 500 5
#guard (Profile.mk 20.001 false).monitoringInterval (.shortHours 400 false .ordinary) false == .calendarYears 1
#guard requiredMeasurement .co false
#guard !requiredMeasurement .dust false
#guard firstMeasurementsBy [] ⟨2025, 12, 15⟩ ⟨2026, 1, 15⟩ == ⟨2026, 5, 15⟩
#guard !periodicConditions true false true false
#guard periodicConditions true false true true
#guard !periodicConditions true true false true
#guard alternativeDeterminationAvailable .so2 true true
#guard !alternativeDeterminationAvailable .co true true
#guard automatedSystemControlMet true true true
#guard !automatedSystemControlMet true false true
#guard !automatedSystemControlMet true true false
#guard automatedSystemControlMet false false false
#guard !includeInAverages false true
#guard periodicResultsMeetLimit 100 [99, 100] == some true
#guard periodicResultsMeetLimit 100 [99, 100.1] == some false
#guard periodicResultsMeetLimit 100 [] == none
private def nineteenGood := List.replicate 19 (200 : Rat) ++ [201]
#guard continuousResultsMeetLimit 100 false [100] [110] nineteenGood == some true
#guard continuousResultsMeetLimit 100 false [100] [110] (201 :: nineteenGood) == some false
#guard continuousResultsMeetLimit 100 false [100] [150] nineteenGood == some false
#guard continuousResultsMeetLimit 100 true [100] [150] nineteenGood == some true
#guard complianceAction true true == .suspendUntilRestored
#guard complianceAction true false == .restoreWithoutUndueDelay
#guard changeNoticeAndUpdate true true
#guard !changeNoticeAndUpdate true false

end EuLaw.Environment.MediumCombustion.Tests
