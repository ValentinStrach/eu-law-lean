import EuLawLean.Energy.Statistics

/-!
# Energy statistics (Regulations 1099/2008 and 2016/1952): tests

Worked cases for `Statistics.lean`.
-/

namespace EuLaw.Energy.StatisticsTests

open EuLaw.Time EuLaw.Energy.Statistics EuLaw.Institutions

/-! ## 1099/2008: versions of the Annexes -/

#guard versionOn ⟨2026, 12, 10⟩ == .v2024
#guard versionOn ⟨2024, 2, 6⟩ == .v2022
#guard versionOn ⟨2020, 1, 4⟩ == .v2017
#guard versionOn ⟨2013, 3, 13⟩ == .v2008
#guard versionOn ⟨2013, 3, 14⟩ == .v2013
#guard firstReferenceYear == 2009 && nuclearFirstYear == 2009
#guard qualityDimensions.length == 7 && qualityReportCycleYears == 5

/-! ## Annex B deadlines -/

-- Reference year 2025 (current Annexes): preliminary data 31 May 2026, core data 31 October
-- 2026, detailed final consumption 31 March 2027; Eurostat disseminates by 31 January 2027.
#guard annualDeadline .v2024 2025 .preliminary == some ⟨2026, 5, 31⟩
#guard annualDeadline .v2024 2025 .core == some ⟨2026, 10, 31⟩
#guard annualDeadline .v2024 2025 .detailedFinalConsumption == some ⟨2027, 3, 31⟩
#guard disseminationDeadline 2025 == ⟨2027, 1, 31⟩
-- Reference year 2019 under the 2020 text: 30 November 2020; no preliminary collection.
#guard annualDeadline .v2020 2019 .core == some ⟨2020, 11, 30⟩
#guard annualDeadline .v2020 2019 .preliminary == none
-- The original text had no separate detailed final consumption collection.
#guard annualDeadline .v2008 2010 .detailedFinalConsumption == none
#guard annualDeadline .v2017 2018 .detailedFinalConsumption == none

/-! ## 2024 Annex B items and thresholds -/

#guard NewItem.hydrogen.required 2024 && !NewItem.hydrogen.required 2023
#guard NewItem.dataCentres.required 2025
#guard nonEnergyTotalOnlyAllowed 2027 && !nonEnergyTotalOnlyAllowed 2028
#guard dataCentreReportable 1000 && !dataCentreReportable 999
-- A 500 kWh grid battery is not declared; 10 MWh is still "small", 10.001 MWh "medium".
#guard batteryGroup 500 == none
#guard batteryGroup 10000 == some .small
#guard batteryGroup 10001 == some .medium
#guard batteryGroup 100000 == some .medium
#guard batteryGroup 250000 == some .large
#guard AnnexExemption.cyprusOilHouseholdEndUses.state == .cyprus
#guard solidFuelsExemptions.isEmpty

/-! ## Annex C monthly deadlines -/

-- Electricity for October 2026: 31 December 2026 under the current text; 31 January 2027 under
-- the 2017 text (three calendar months).
#guard monthlyDeadline .v2024 2026 10 .electricity == ⟨2026, 12, 31⟩
#guard monthlyDeadline .v2017 2026 10 .electricity == ⟨2027, 1, 31⟩
-- Solid fuels for December 2026: 28 February 2027.
#guard monthlyDeadline .v2024 2026 12 .solidFuels == ⟨2027, 2, 28⟩
-- Oil and gas: 55 days after the reported month. October 2026 ends on the 31st: 25 December.
#guard monthlyDeadline .v2024 2026 10 .oil == ⟨2026, 12, 25⟩
#guard monthlyDeadline .v2024 2026 10 .naturalGas == ⟨2026, 12, 25⟩
-- January 2028 (leap year): 31 January + 55 days = 26 March 2028.
#guard monthlyDeadline .v2024 2028 1 .oil == ⟨2028, 3, 26⟩
-- Original text: three months for gas too (November 2010 -> 28 February 2011).
#guard monthlyDeadline .v2008 2010 11 .naturalGas == ⟨2011, 2, 28⟩

/-! ## Annex D short-term deadlines -/

#guard shortTermDeadline .v2024 2026 11 .crudeOilImports == some ⟨2026, 12, 31⟩
#guard shortTermDeadline .v2024 2026 11 .oilProducts == none
#guard shortTermDeadline .v2020 2021 3 .oilProducts == some ⟨2021, 4, 25⟩
#guard shortTermDeadline .v2017 2019 2 .electricity == some ⟨2019, 3, 31⟩
#guard shortTermDeadline .v2020 2021 2 .electricity == none
#guard shortTermDeadline .v2013 2014 6 .crudeOilImports == none

/-! ## Art. 5(4) derogations -/

#guard derogations.length == 19
#guard deadlineDerogationStates == [.belgium, .greece, .finland]
-- Estonia's household end-use derogation covered 2015 to 2017.
#guard (derogations.filter (fun d => d.state == .estonia)).all
  (fun d => d.covers 0 2017 && !d.covers 0 2018)
-- Decision 2023/2199 for Belgium, if counted from reference year 2022, covers 2022 to 2024.
#guard (derogations.filter (fun d => d.decision == "2023/2199" && d.state == .belgium)).all
  (fun d => d.covers 2022 2024 && !d.covers 2022 2025)

/-! ## Art. 6(5) report on request -/

-- Request received Friday 10 July 2026: six months end on Sunday 10 January 2027, moved to
-- Monday 11 January 2027 (Regulation 1182/71 Art. 3(4)).
#guard implementationReportDeadline [] ⟨2026, 7, 10⟩ == ⟨2027, 1, 11⟩

/-! ## 2016/1952: coverage, periods and deadlines -/

-- Household gas at 1,4 % of household final energy consumption: exempt; 1,5 %: not exempt.
#guard householdGasExempt 14 1000
#guard !householdGasExempt 15 1000
#guard directive200892Repeal == ⟨2017, 3, 1⟩
#guard (RefPeriod.firstHalf 2017).covered && !(RefPeriod.secondHalf 2016).covered
#guard PriceData.taxationLevels.periods 2026 == [.firstHalf 2026, .secondHalf 2026]
#guard PriceData.volumes.periods 2026 == [.year 2026]

-- Second half of 2026: transmission by 31 March 2027, dissemination by 31 May 2027.
#guard transmissionDeadline (.secondHalf 2026) == ⟨2027, 3, 31⟩
#guard priceDisseminationDeadline (.secondHalf 2026) == ⟨2027, 5, 31⟩
-- First half of 2026: 30 September 2026 and 30 November 2026.
#guard transmissionDeadline (.firstHalf 2026) == ⟨2026, 9, 30⟩
#guard priceDisseminationDeadline (.firstHalf 2026) == ⟨2026, 11, 30⟩
-- Under Regulation 1182/71 the 31 March 2029 deadline (a Saturday) moves to Monday 2 April.
#guard transmissionDeadlineWorking [] (.secondHalf 2028) == ⟨2029, 4, 2⟩
-- A methodological change on 31 January 2027 is notified by 28 February 2027.
#guard changeNotificationDeadline ⟨2027, 1, 31⟩ == ⟨2027, 2, 28⟩

/-! ## Quality reports (Art. 7(3), Reg. 2019/803) -/

#guard qualityReportDue 0 == ⟨2019, 6, 15⟩
#guard qualityReportDue 2 == ⟨2025, 6, 15⟩
#guard qualityReportDue 3 == ⟨2028, 6, 15⟩
#guard qualityReportYears 0 == [2017, 2018]
#guard qualityReportYears 2 == [2022, 2023, 2024]

/-! ## Derogations (Art. 9, Decision 2018/1734) -/

#guard directive200892Applies .germany 2018
#guard !directive200892Applies .cyprus 2018
#guard !directive200892Applies .france 2017
#guard maxDerogationYears == 3

/-! ## Consumption bands -/

-- Household gas: 19 GJ is D1, 20 GJ is D2, 200 GJ is D3.
#guard gasHouseholdBand 19 == .D1 && gasHouseholdBand 20 == .D2 && gasHouseholdBand 200 == .D3
#guard bandCount gasHouseholdBounds == 3 && bandCount gasNonHouseholdBounds == 6
#guard bandCount elecHouseholdBounds == 5 && bandCount elecNonHouseholdBounds == 7
-- A household using 3 500 kWh of electricity is in band DC (index 2).
#guard bandIndex elecHouseholdBounds 3500 == 2
-- 15 000 kWh is the lower bound of DE (index 4).
#guard bandIndex elecHouseholdBounds 15000 == 4
-- A factory using 25 000 MWh is in IE (index 4); 150 000 MWh is IG (index 6).
#guard bandIndex elecNonHouseholdBounds 25000 == 4
#guard bandIndex elecNonHouseholdBounds 150000 == 6
-- Non-household gas, 4 000 000 GJ: band I6 (index 5).
#guard bandIndex gasNonHouseholdBounds 4000000 == 5

/-! ## Price levels -/

/-- A non-household electricity price in cents per 100 kWh. -/
def samplePrice : Price :=
  { energySupply := 900, network := 300, vat := 250, otherRecoverable := 40, nonRecoverable := 160 }

#guard samplePrice.total == 1650
#guard samplePrice.level1 == 1200
#guard samplePrice.level2 false == 1360
#guard samplePrice.level2 true == 1400
#guard samplePrice.level3 == 1650
#guard taxSubComponents true == 6 && taxSubComponents false == 5
#guard networkSharesValid 35 65 && !networkSharesValid 35 60
#guard volumesFresh 2024 2026 && !volumesFresh 2023 2026

end EuLaw.Energy.StatisticsTests
