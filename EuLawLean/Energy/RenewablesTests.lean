import EuLawLean.Energy.Renewables

/-!
# Renewable Energy Directive (EU) 2018/2001: tests

Worked cases for `Renewables.lean`. Projects, installations and figures are invented; the
statutory figures are those of the consolidated text 02018L2001-20240716.
-/

namespace EuLaw.Energy.RenewablesTests

open EuLaw.Time EuLaw.Energy.Renewables

/-! ## Arts. 36 to 38 -/

-- Published on 21 December 2018, in force on the third day after: 24 December 2018.
#guard inForce == ⟨2018, 12, 24⟩
#guard mustTranspose 7 && mustTranspose 25 && mustTranspose 37
#guard !mustTranspose 1 && !mustTranspose 14 && !mustTranspose 38
#guard directive2009_28InForce ⟨2021, 6, 30⟩
#guard !directive2009_28InForce ⟨2021, 7, 1⟩

/-! ## Art. 3 -/

#guard meetsBindingTarget 4250 && !meetsBindingTarget 4249
#guard meetsAspiration 4500 && !meetsAspiration 4499
-- 60 MW innovative out of 1 000 MW newly installed is 6 %: above 5 %.
#guard meetsInnovativeTarget 60 1000 && !meetsInnovativeTarget 40 1000
#guard WoodUse.recycling.rank < WoodUse.bioenergy.rank
#guard mayDerogateFromCascade .securityOfSupply false
#guard !mayDerogateFromCascade .salvageLogging false && mayDerogateFromCascade .salvageLogging true
#guard directSupportBanned .roundwoodForEnergy
#guard directSupportBanned (.wasteIncineration false) && !directSupportBanned (.wasteIncineration true)

def condensingPlant : ForestBiomassPower := ⟨true, false, false, false, false⟩
def jtfPlant : ForestBiomassPower := ⟨true, true, true, false, false⟩
def chpPlant : ForestBiomassPower := ⟨false, false, false, false, false⟩

-- No new support for an electricity-only forest biomass plant without a condition (Art. 3(3d)).
#guard !forestBiomassSupportAllowed condensingPlant
#guard forestBiomassSupportAllowed jtfPlant && forestBiomassSupportAllowed chpPlant

-- Art. 3(4) and Annex I, Part A: Sweden's baseline is 49 %, France's 23 %.
#guard baselineShare .SE == 4900 && baselineShare .FR == 2300 && share2005 .MT == 0
#guard !maintainsBaseline .FR 2022 2200 && maintainsBaseline .FR 2020 2200
#guard maintainsBaseline .FR 2022 2300
#guard allStates.all (fun m => share2005 m < baselineShare m)

/-! ## Art. 7 -/

-- 500 renewable electricity produced, 20 from pumped storage, 30 used for RFNBOs; aviation is
-- 10 % of gross final consumption, counted at 6,18 %.
def shareCase : ShareInputs := ⟨500, 20, 30, 300, 100, 0, 0, 4000, 400, false⟩

#guard renewableElectricity shareCase == 450
#guard renewableTotal shareCase == 850
#guard adjustedGrossFinal shareCase == 3847
#guard renewableShareBp shareCase == 2209
-- Without the aviation cap the share would be 21,25 %.
#guard renewableTotal shareCase * 10000 / shareCase.grossFinal == 2125

-- Malta: 4,12 % cap.
def maltaCase : ShareInputs := ⟨100, 0, 0, 50, 20, 0, 0, 1000, 100, true⟩
#guard adjustedGrossFinal maltaCase == 941

-- Statistical transfers are added and subtracted (Art. 7(5), second subparagraph).
def transferCase : ShareInputs := { shareCase with transfersIn := 150 }
#guard renewableTotal transferCase == 1000

/-! ## Art. 15a -/

-- Waste heat counted at most 20 % of a 49 % share (9,8 points), raising the share by 4,9.
#guard buildingsShareWithWasteHeat 4900 1500 == 5390
#guard buildingsShareWithWasteHeat 4900 400 == 5100

/-! ## Arts. 15b to 16f -/

#guard mappingDeadline == ⟨2025, 5, 21⟩ && accelerationAreasDeadline == ⟨2026, 2, 21⟩

def windInArea : Project := ⟨.acceleration, .onshore, false, false, 50000⟩
def windOutside : Project := ⟨.outside, .onshore, false, false, 50000⟩
def offshoreOutside : Project := ⟨.outside, .offshoreWind, false, false, 900000⟩
def repowerInArea : Project := ⟨.acceleration, .onshore, true, false, 50000⟩
def repowerOutside : Project := ⟨.outside, .onshore, true, false, 50000⟩
def offshoreRepowerInArea : Project := ⟨.acceleration, .offshoreWind, true, false, 600000⟩
def smallSolarFarm : Project := ⟨.outside, .onshore, false, false, 120⟩

-- Art. 16(2): acknowledgement within 30 days in an acceleration area, 45 days outside.
#guard ackDeadline .acceleration ⟨2026, 1, 15⟩ == ⟨2026, 2, 14⟩
#guard ackDeadline .outside ⟨2026, 1, 15⟩ == ⟨2026, 3, 1⟩

-- Art. 16a(1): 12 months in an acceleration area; Art. 16b(1): 2 years outside.
#guard permitDeadline windInArea ⟨2026, 3, 2⟩ 0 0 == ⟨2027, 3, 2⟩
#guard permitDeadline windOutside ⟨2026, 3, 2⟩ 0 0 == ⟨2028, 3, 2⟩
-- Art. 16b(1): offshore 3 years, extended by up to 6 months: 42 months; a request for 9 months
-- is capped at 6.
#guard permitDeadline offshoreOutside ⟨2026, 3, 2⟩ 9 0 == ⟨2029, 9, 2⟩
-- Art. 16a(2): repowering in an acceleration area 6 months (+3); offshore wind 12 months (+6).
#guard permitDeadline repowerInArea ⟨2026, 3, 2⟩ 0 0 == ⟨2026, 9, 2⟩
#guard totalMonths repowerInArea 5 == 9
#guard totalMonths offshoreRepowerInArea 5 == 17
-- Art. 16b(2): repowering outside 12 months; new plant under 150 kW also on the fast track.
#guard maxMonths repowerOutside == 12 && maxMonths smallSolarFarm == 12
-- Art. 16(8)(c): 40 days of judicial appeal do not count.
#guard permitDeadline windInArea ⟨2026, 3, 2⟩ 0 40 == ⟨2027, 4, 11⟩

-- Art. 16a(4): screening 45 days for a new plant, 30 for repowering.
#guard screeningDays windInArea == 45 && screeningDays repowerInArea == 30
#guard assessmentMonths false == 6 && assessmentMonths true == 12
#guard eiaExempt windInArea true true false && !eiaExempt windInArea true true true
#guard !eiaExempt windOutside true true false
-- Art. 16a(6): silence approves an intermediate step, never the final decision.
#guard tacitApproval true false true false && !tacitApproval true false true true
#guard !tacitApproval true true true false

-- Art. 16c(1): repowering from 10 MW to 11,5 MW (15 %) gets its grid connection in 3 months.
#guard repoweringGridMonths 10000 11500 false == some 3
#guard repoweringGridMonths 10000 12000 false == none
#guard solarRepoweringExempt false true && !solarRepoweringExempt true true

-- Art. 16d: rooftop 8 kW one month, 500 kW on a warehouse three months, 500 kW in a field none.
def rooftop : SolarInstallation := ⟨8000, true, false, false, false⟩
def warehouse : SolarInstallation := ⟨500000, true, false, false, false⟩
def field : SolarInstallation := ⟨500000, false, false, false, false⟩
def floating : SolarInstallation := ⟨500000, true, false, true, false⟩
def heritageRoof : SolarInstallation := ⟨500000, true, false, false, true⟩
def mediumRoof : SolarInstallation := ⟨80000, true, false, false, false⟩

#guard solarMonths rooftop none == some 1
#guard solarMonths warehouse none == some 3
#guard solarMonths field none == none
#guard solarMonths floating none == none && solarMonths heritageRoof none == none
-- A national 50 kW threshold moves an 80 kW roof to three months; 10 kW is not allowed.
#guard solarMonths mediumRoof (some 50000) == some 3 && solarMonths mediumRoof none == some 1
#guard solarThresholdW (some 10000) == 100000 && solarThresholdW (some 50000) == 50000
#guard solarTacitGrant rooftop none 10000 true && !solarTacitGrant rooftop none 6000 true

-- Art. 16e: air-source heat pump one month, ground source three, 60 MW none.
#guard heatPumpMonths 30 false false == some 1 && heatPumpMonths 30 true false == some 3
#guard heatPumpMonths 60000 false false == none
#guard heatPumpQuickConnection 10 false 0 false
#guard heatPumpQuickConnection 40 true 25 false && !heatPumpQuickConnection 40 true 20 false
#guard !heatPumpQuickConnection 10 false 0 true
#guard heatPumpConnectionDeadline ⟨2026, 12, 28⟩ == ⟨2027, 1, 11⟩

-- Art. 16f.
#guard presumedOverridingInterest ⟨2024, 2, 21⟩ false false
#guard !presumedOverridingInterest ⟨2024, 2, 20⟩ false false
#guard !presumedOverridingInterest ⟨2030, 1, 1⟩ false true

/-! ## Arts. 22a and 22b -/

#guard industryRequiredIncrease 0 == 160 && industryRequiredIncrease 100 == 180

def refinery : List HydrogenLot :=
  [⟨.finalOrNonEnergy, true, 100⟩, ⟨.finalOrNonEnergy, false, 100⟩,
   ⟨.intermediateForFuels, true, 50⟩, ⟨.byProduct, false, 30⟩, ⟨.residualGas, false, 20⟩]

-- Only final and non-energy uses count: 100 RFNBO of 200, 50 %, above 42 %.
#guard h2Denominator refinery == 200 && h2Numerator refinery == 100
#guard rfnboIndustryShareBp refinery == 5000

def onTrackState : ReductionFacts := ⟨true, 2000, none⟩
def fossilHeavy : ReductionFacts := ⟨true, 2500, none⟩
def failing2035 : ReductionFacts := ⟨true, 2000, some 2100⟩

#guard reductionApplies onTrackState && !reductionApplies fossilHeavy
#guard !reductionApplies failing2035
#guard rfnboIndustryTarget 2030 true == some 3360 && rfnboIndustryTarget 2030 false == some 4200
#guard rfnboIndustryTarget 2035 true == some 6000 && rfnboIndustryTarget 2032 false == none

/-! ## Arts. 23 and 24 -/

#guard requiredIncrease .p2021to2025 0 0 == 80
#guard requiredIncrease .p2021to2025 40 40 == 100
#guard requiredIncrease .p2026to2030 40 0 == 130
#guard requiredIncrease .p2026to2030 20 0 == 120
-- A Member State at 30 % achieving 0,75 points a year fails alone, passes counting 0,4 points
-- of waste heat (requirement 1,0, achieved 0,75 + 0,4).
#guard !meetsHC .p2021to2025 3000 0 0 75
#guard meetsHC .p2021to2025 3000 40 0 75
-- Above 50 %: half the increase; above 60 %: fulfilled.
#guard meetsHC .p2026to2030 5500 0 0 55 && !meetsHC .p2026to2030 5500 0 0 54
#guard meetsHC .p2026to2030 6500 0 0 0
#guard averageIncrease 2300 2750 5 == 90

-- Annex Ia.
#guard resultingIncrease .IE == 310 && topUp1 .IE == 230 && topUp2 .IE == 200
#guard annexIaFlex .SE == .full && annexIaFlex .DK == .half && annexIaFlex .DE == .none

#guard districtHeatingRequirement 4000 == 220
#guard districtHeatingRequirement 5500 == 110 && districtHeatingRequirement 6100 == 0

/-! ## Arts. 25 to 27 -/

def fuelMix : TransportSupply :=
  ⟨10000, 500, 300, 50, 300, 50, 20, 200, 100, 0, 0, 0, 600, some 170, true, false⟩

-- Crop fuels within their 6 % cap, Part B capped at 1,7 %, multipliers 2, 2,4, 3, 4, 1,5.
#guard cropCounted fuelMix == 500 && partBCounted fuelMix == 170
#guard weightedRenewable fuelMix == 267000
#guard transportShareBp fuelMix == 2670
#guard advancedRfnboShareBp fuelMix == 880 && rfnboShareBp fuelMix == 160
#guard meetsSubTargets 2030 fuelMix && meetsSubTargets 2025 fuelMix
#guard !meetsMainTarget .share fuelMix 0

-- Cyprus: no Part B cap, the share reaches 29,3 %.
def cyprusMix : TransportSupply := { fuelMix with partBCap := none }
#guard transportShareBp cyprusMix == 2930 && meetsMainTarget .share cyprusMix 0

-- Too little RFNBO in 2030: combined share met, RFNBO floor of 1 point missed.
def lowRfnbo : TransportSupply := { fuelMix with partA := 3000, rfnbo := 20, rfnboAvMar := 0 }
#guard advancedRfnboShareBp lowRfnbo ≥ 550 && rfnboShareBp lowRfnbo == 40
#guard !meetsSubTargets 2030 lowRfnbo && meetsSubTargets 2025 lowRfnbo

-- Counterexample: multipliers are not physical shares; road electricity alone counts 400 %.
def allElectric : TransportSupply :=
  ⟨100, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, some 170, false, false⟩
#guard transportShareBp allElectric == 40000

#guard partBLimit true none == none && partBLimit false (some 250) == some 250
#guard partBLimit false (some 100) == some 170 && partBLimit false none == some 170
#guard cropCapBp 450 == 550 && cropCapBp 650 == 700 && cropCapBp 50 == 150
#guard lowCropShare 50 && !lowCropShare 100
#guard maxShareTargetCut 550 == 150 && maxGhgTargetCut 550 == 75
#guard highIlucCap 300 false ⟨2023, 6, 1⟩ == some 300
#guard highIlucCap 300 false ⟨2027, 1, 1⟩ == none
#guard highIlucCap 300 false ⟨2031, 1, 1⟩ == some 0 && highIlucCap 300 true ⟨2031, 1, 1⟩ == none

#guard maritimeCounted 2000 10000 2030 false == 1300
#guard maritimeCounted 2000 10000 2031 false == 2000
#guard maritimeCounted 2000 10000 2030 true == 500
#guard renewableElectricityToTransport 1000 4500 false == 450
#guard renewableElectricityToTransport 1000 4500 true == 1000
#guard twoYearAverage 4200 4600 == 4400
#guard rfnboElectricityFullyRenewable true true true false
#guard !rfnboElectricityFullyRenewable true false true false
#guard rfnboElectricityFullyRenewable false false false true

-- Art. 27(1): savings 116 940 g; baseline 940 000 until 2030 (12,44 %), 1 029 000 from 2031.
def ghgCase : GhgInputs := ⟨9000, 1000, [⟨800, 6500⟩, ⟨200, 7000⟩], 300⟩
#guard ghgSavings ghgCase == 116940
#guard ghgReductionBp 2030 ghgCase == 1244 && ghgReductionBp 2031 ghgCase == 1136
#guard !meetsMainTarget .ghgIntensity fuelMix (ghgReductionBp 2030 ghgCase)
#guard meetsMainTarget .ghgIntensity fuelMix 1450

/-! ## Art. 29 -/

def biodiesel2014 : BioInstallation := ⟨.fuelOrBioliquid, ⟨2014, 3, 1⟩, 0, false⟩
def biodiesel2018 : BioInstallation := ⟨.fuelOrBioliquid, ⟨2018, 3, 1⟩, 0, false⟩
def biodiesel2022 : BioInstallation := ⟨.fuelOrBioliquid, ⟨2022, 3, 1⟩, 0, false⟩

#guard ghgThreshold biodiesel2014 ⟨2026, 12, 11⟩ == some 50
#guard ghgThreshold biodiesel2018 ⟨2026, 12, 11⟩ == some 60
#guard ghgThreshold biodiesel2022 ⟨2026, 12, 11⟩ == some 65
#guard fuelThreshold ⟨2015, 10, 5⟩ == 50 && fuelThreshold ⟨2015, 10, 6⟩ == 60
#guard fuelThreshold ⟨2020, 12, 31⟩ == 60 && fuelThreshold ⟨2021, 1, 1⟩ == 65

-- Point (e): 50 MW solid biomass CHP started 1 June 2022: 70 % until 2029, 80 % from 2030.
def chp2022 : BioInstallation := ⟨.biomassPower, ⟨2022, 6, 1⟩, 50000, false⟩
#guard ghgThreshold chp2022 ⟨2026, 12, 11⟩ == some 70
#guard ghgThreshold chp2022 ⟨2029, 12, 31⟩ == some 70
#guard ghgThreshold chp2022 ⟨2030, 1, 1⟩ == some 80

-- Point (f): 5 MW biogas plant started 1 March 2022: 80 % after 15 years.
def biogas2022 : BioInstallation := ⟨.biomassPower, ⟨2022, 3, 1⟩, 5000, true⟩
#guard ghgThreshold biogas2022 ⟨2037, 2, 28⟩ == some 70
#guard ghgThreshold biogas2022 ⟨2037, 3, 1⟩ == some 80

-- Points (e) and (f) together: gaseous, exactly 10 MW: the higher threshold.
def biogas10MW : BioInstallation := ⟨.biomassPower, ⟨2022, 3, 1⟩, 10000, true⟩
#guard ghgThreshold biogas10MW ⟨2026, 1, 1⟩ == some 70
#guard ghgThreshold biogas10MW ⟨2030, 6, 1⟩ == some 80

-- Gap: 8 MW solid biomass started in 2022 is in scope of Art. 29(1) but no point of
-- Art. 29(10) sets a threshold.
def solid8MW : BioInstallation := ⟨.biomassPower, ⟨2022, 6, 1⟩, 8000, false⟩
#guard biomassInScope .solid 8000
#guard ghgThreshold solid8MW ⟨2026, 12, 11⟩ == none

-- Point (d): any biomass plant started after 20 November 2023: 80 %.
def new2024 : BioInstallation := ⟨.biomassPower, ⟨2024, 1, 10⟩, 3000, false⟩
#guard ghgThreshold new2024 ⟨2026, 12, 11⟩ == some 80

-- Point (g): 20 MW started in 2005 (15 years in 2020): 80 % from 1 January 2026.
def old2005 : BioInstallation := ⟨.biomassPower, ⟨2005, 5, 1⟩, 20000, false⟩
#guard ghgThreshold old2005 ⟨2025, 12, 31⟩ == none
#guard ghgThreshold old2005 ⟨2026, 1, 1⟩ == some 80
-- Started on 1 March 2015 (15 years in March 2030): at the latest from 31 December 2029.
def old2015 : BioInstallation := ⟨.biomassPower, ⟨2015, 3, 1⟩, 20000, false⟩
#guard ghgThreshold old2015 ⟨2029, 12, 30⟩ == none
#guard ghgThreshold old2015 ⟨2029, 12, 31⟩ == some 80
-- Point (h): 3 MW biogas started 1 July 2012: 80 % from 1 July 2027.
def biogas2012 : BioInstallation := ⟨.biomassPower, ⟨2012, 7, 1⟩, 3000, true⟩
#guard ghgThreshold biogas2012 ⟨2027, 6, 30⟩ == none
#guard ghgThreshold biogas2012 ⟨2027, 7, 1⟩ == some 80

-- Art. 29(1): scope and feedstock.
#guard biomassInScope .solid 7500 && !biomassInScope .solid 7499
#guard biomassInScope .gaseous 2000 && !biomassInScope .gaseous 1999
#guard biomethaneInScope 201 && !biomethaneInScope 200
#guard !sustainabilityRequired .otherWaste && ghgCriterionRequired .otherWaste
#guard sustainabilityRequired .agriForestResidue
#guard !ghgCriterionRequired .municipalSolidWastePower

-- Annex V: a biofuel emitting 30 g CO2eq/MJ against 94 saves 68,08 %: meets 65 %, not 70 %.
#guard savingBp efTransport 30 == 6808
#guard meetsSaving 65 efTransport 30 && !meetsSaving 70 efTransport 30
#guard ecfElectricityBiomass true == 212 && ecfHeat true == 124 && ecfHeat false == 80

end EuLaw.Energy.RenewablesTests
