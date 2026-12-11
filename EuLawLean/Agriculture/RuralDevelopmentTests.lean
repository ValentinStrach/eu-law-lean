import EuLawLean.Agriculture.RuralDevelopment

/-!
# Tests for rural development support by the EAFRD, Regulation (EU) No 1305/2013

Realistic cases for the young farmer and forest definitions (Art. 2), the priorities (Art. 5),
Annex II and the investment rates (Arts. 7(3), 17), start-up aid (Art. 19), area payments
(Arts. 28 to 31), Annex III, risk management (Arts. 37 to 39a), the crisis lump sums
(Arts. 39b, 39c), resources (Arts. 58, 58a), contribution rates and ring-fencing (Art. 59),
eligibility of expenditure (Art. 60) and Art. 90. Amounts in cents, rates in basis points.
-/

namespace EuLaw.Agriculture.RuralDevelopment.Tests

open EuLaw.Time
open EuLaw.Regional
open EuLaw.Agriculture.RuralDevelopment

/-! ## Art. 2 -/

-- A 40-year-old agronomist taking over a dairy farm; the same person one year later.
def anna : Applicant := ⟨40, true, true, true⟩
def anna41 : Applicant := ⟨41, true, true, true⟩
-- A 30-year-old who has already run a holding before.
def returning : Applicant := ⟨30, true, false, true⟩

#guard isYoungFarmer anna == true
#guard isYoungFarmer anna41 == false
#guard isYoungFarmer returning == false

-- A 2 ha spruce stand, 12 m trees, 60 % canopy; a 0.4 ha copse; a young plantation of 1 ha.
def spruce : Land := ⟨20000, 120, 6000, true, false⟩
def copse : Land := ⟨4000, 120, 6000, true, false⟩
def plantation : Land := ⟨10000, 10, 200, true, false⟩
-- An orchard is predominantly agricultural land.
def orchard : Land := ⟨30000, 60, 4000, true, true⟩

#guard isForest spruce == true
#guard isForest copse == false
#guard isForest plantation == true
#guard isForest orchard == false
-- Art. 2(2): a national definition counting orchards.
#guard forestUnder (some (fun l => decide (5000 < l.areaM2))) orchard == true

/-! ## Art. 5 -/

#guard prioritiesLawful .single allPriorities false == true
#guard prioritiesLawful .regional [.knowledge, .viability, .foodChain, .ecosystems] true == true
#guard prioritiesLawful .regional [.knowledge, .viability, .foodChain, .ecosystems] false == false
-- Duplicates are counted once.
#guard prioritiesLawful .single [.knowledge, .knowledge, .viability, .ecosystems] true == false
#guard FocusArea.fa2b.priority == .viability

/-! ## Annex II and Art. 17 -/

#guard rowYoungFarmer.value == 7000000
#guard rowAecAnnual.value == 60000
#guard rowAecPerennial.value == 90000
#guard rowAecOther.value == 45000
#guard rowAncMinimum.value == 2500
#guard rowAncMaximum.value == 25000
#guard rowAncMountain.value == 45000
#guard rowNaturaInitial.value == 50000
#guard rowInsurance.value == 7000

-- Regions: a less developed region, an outermost region, a more developed region, a former
-- convergence region now in the transition category, a smaller Aegean island.
def ldr : Region := { category := .lessDeveloped }
def reunion : Region := { category := .lessDeveloped, outermost := true }
def bavaria : Region := { category := .moreDeveloped }
def formerConv : Region := { category := .transition, formerConvergence := true }
def lesbos : Region := { category := .lessDeveloped, smallerAegean := true }
def plainTransition : Region := { category := .transition }

-- A barn in a more developed region: 40 %; by a young farmer: 60 %.
def barn : Investment := { sector := .agricultural, region := bavaria }
def youngBarn : Investment := { barn with youngFarmer := true }
#guard investmentRate barn == 4000
#guard investmentRate youngBarn == 6000
-- EURI-financed barn: 40 + 35 = 75 %; plus young farmer: 90 % (cap).
def euriBarn : Investment := { barn with euri := true }
def euriYoungBarn : Investment := { youngBarn with euri := true }
#guard investmentRate euriBarn == 7500
#guard investmentRate euriYoungBarn == 9000
-- Less developed region: 50 %; outermost: 75 %; outermost young farmer in a thematic
-- sub-programme: 75 + 20 + 10 capped at 90 %.
def ldrBarn : Investment := { barn with region := ldr }
def reunionBarn : Investment := { barn with region := reunion }
def reunionThematic : Investment := { barn with region := reunion, youngFarmer := true, thematic := true }
#guard investmentRate ldrBarn == 5000
#guard investmentRate reunionBarn == 7500
#guard investmentRate reunionThematic == 9000
-- Croatian manure storage under the Nitrates Directive: 75 %.
def croatianStore : Investment := { barn with region := plainTransition, croatiaNitrates := true }
#guard investmentRate croatianStore == 7500
-- A dairy plant (processing): a young farmer bonus does not apply, EIP does.
def dairyPlant : Investment := { sector := .processing, region := formerConv, youngFarmer := true }
def eipPlant : Investment := { dairyPlant with eip := true }
#guard investmentRate dairyPlant == 5000
#guard investmentRate eipPlant == 7000
#guard infrastructureRate == 10000

/-! ## Arts. 15, 16, 18, 19, 26, 27 -/

#guard adviceLawful (eur 1500) == true
#guard adviceLawful (eur 1600) == false
#guard advisorTrainingLawful (eur 180000) == true
-- Quality scheme joined two years before applying: three years left.
#guard qualitySchemeYears 2 == 3
#guard qualitySchemeLawful 2 3 (eur 3000) == true
#guard qualitySchemeLawful 2 4 (eur 3000) == false
#guard restorationRate .preventionIndividual == 8000
#guard restorationEligible true (pct 35) == true
#guard restorationEligible true (pct 25) == false
#guard forestRestorationEligible true (pct 25) == true

-- Young farmer: set up 1 March 2019, applied 15 January 2021, grant 1 June 2021, plan started
-- 1 February 2022, five-year plan, two instalments of EUR 35 000.
def farmFile : StartUpFile := ⟨⟨2019, 3, 1⟩, ⟨2021, 1, 15⟩, ⟨2021, 6, 1⟩, ⟨2022, 2, 1⟩, 5, 2, eur 70000, false⟩
#guard youngFarmerAidLawful farmFile == true
-- Applied in April 2021, more than 24 months after setting up.
def lateFile : StartUpFile := { farmFile with applied := ⟨2021, 4, 1⟩ }
#guard youngFarmerAidLawful lateFile == false
-- Plan started 10 months after the grant.
def slowPlan : StartUpFile := { farmFile with planStarted := ⟨2022, 4, 2⟩ }
#guard youngFarmerAidLawful slowPlan == false
-- EUR 95 000 from EURI resources is lawful, not otherwise; a single instalment is not.
def euriFile : StartUpFile := { farmFile with amount := eur 95000, euri := true }
def bigFile : StartUpFile := { farmFile with amount := eur 95000 }
def oneInstalment : StartUpFile := { farmFile with instalments := 1 }
#guard youngFarmerAidLawful euriFile == true
#guard youngFarmerAidLawful bigFile == false
#guard youngFarmerAidLawful oneInstalment == false
#guard startUpApplicationDeadline ⟨2019, 3, 1⟩ == ⟨2021, 3, 1⟩
#guard activeFarmerDeadline ⟨2021, 6, 1⟩ == ⟨2022, 12, 1⟩
-- C-119/20: EUR 15 000 small farm aid then EUR 70 000 young farmer aid.
#guard cumulationLawful (eur 15000) (eur 70000) false false == true
#guard cumulationLawful (eur 15000) (eur 70000) false true == false
-- Art. 19(7): annual small farmers payment EUR 1 000, transferred after two years.
#guard smallFarmerTransferPayment 2 (eur 1000) == eur 1200
#guard smallFarmerTransferPayment 0 (eur 1000) == 0
#guard newRequirementsEnd ⟨2020, 1, 1⟩ == ⟨2021, 1, 1⟩
#guard forestryRate ldr == 6500
#guard forestryRate lesbos == 7500
#guard forestryRate bavaria == 4000
-- Producer group marketing EUR 3 million a year: 10 % = 300 000, capped at 100 000.
#guard producerGroupCap (eur 3000000) 1 == eur 100000
#guard producerGroupCap (eur 500000) 3 == eur 50000
#guard producerGroupCap (eur 500000) 6 == 0
#guard degressive [eur 100000, eur 80000, eur 60000] == true
#guard degressive [eur 60000, eur 80000] == false

/-! ## Arts. 28 to 34 -/

-- Vineyard agri-environment payment of EUR 850 per ha; EUR 1 000 only if substantiated.
#guard withinCeiling (aecRow .perennialCrops) (eur 850) false == true
#guard withinCeiling (aecRow .perennialCrops) (eur 1000) false == false
#guard withinCeiling (aecRow .perennialCrops) (eur 1000) true == true
#guard withinCeiling rowAnimalWelfare (eur 600) true == false
#guard transactionCostCap (eur 400) false == eur 80
#guard transactionCostCap (eur 400) true == eur 120
#guard aecAllowed true == false
-- Commitments: seven years from 2016; three years from 2021; five years from 2021 under the
-- derogation; five years from 2021 without it.
#guard commitmentLawful ⟨.agriEnvClimate, 2016, 7, false, false, false⟩ == true
#guard commitmentLawful ⟨.agriEnvClimate, 2016, 4, false, false, false⟩ == false
#guard commitmentLawful ⟨.agriEnvClimate, 2021, 3, false, false, false⟩ == true
#guard commitmentLawful ⟨.agriEnvClimate, 2021, 5, false, false, true⟩ == true
#guard commitmentLawful ⟨.agriEnvClimate, 2021, 5, false, false, false⟩ == false
-- C-329/22: a two-year conversion commitment (beekeeping conversion period).
#guard commitmentLawful ⟨.organicConversion, 2018, 2, false, false, false⟩ == true
#guard commitmentLawful ⟨.animalWelfare, 2019, 1, false, false, false⟩ == true
#guard extensionLawful 2021 2 == true
#guard extensionLawful 2022 2 == false
#guard naturaCeiling 3 5 == eur 500
#guard naturaCeiling 6 5 == eur 200
#guard naturaCeiling 6 8 == eur 200
#guard otherProtectedAreasLawful 4000 100000 == true
#guard otherProtectedAreasLawful 6000 100000 == false
-- C-234/20: owner aware of the cranberry planting ban when buying the peat bog.
#guard naturaPaymentAvailable true true == false
#guard naturaPaymentAvailable true false == true
#guard wfdMinimumMet (eur 40) false == false
#guard wfdMinimumMet (eur 40) true == true

/-! ## Arts. 31 and 32, Annex III -/

#guard ancPaymentLawful (eur 120) false false == true
#guard ancPaymentLawful (eur 300) false false == false
#guard ancPaymentLawful (eur 300) true false == true
#guard ancPaymentLawful (eur 20) true true == false
#guard degressivityRequired true == false
-- C-239/23: farmer based in another region, area in the programme region.
#guard ancEligible true true true false == true
#guard ancEligible true true false true == false

-- A Finnish-type area: 150 growing days; a Spanish dry plain at P/PET 0.55 and slope 13 %.
def northern : Biophysical := ⟨150, 1400, 900, 100, false, false, 80, 0, 0, 65, 2⟩
def dryPlain : Biophysical := ⟨300, 3500, 550, 0, false, false, 80, 0, 0, 70, 13⟩
#guard countTrue northern.criteriaMet == 1
#guard countTrue dryPlain.criteriaMet == 0
#guard countTrue dryPlain.criteriaNearlyMet == 2
#guard significantConstraint (pct 65) == true
#guard significantConstraint (pct 55) == false
#guard specificConstraintsLawful 9000 100000 false == true
#guard specificConstraintsLawful 12000 100000 false == false
#guard specificConstraintsLawful 12000 100000 true == true

/-! ## Arts. 37 to 39a -/

-- Wheat output (tonnes) 2015-2019: 100, 60, 90, 95, 120; a 2020 loss of 25 t.
def wheat : History := ⟨100, 60, 90, 95, 120⟩
#guard wheat.threeYear == 101
#guard wheat.olympic == 95
#guard insuranceEligible 25 wheat.olympic == true
#guard insuranceEligible 19 wheat.olympic == false
#guard mutualFundEligible 25 wheat.olympic 30 == false
#guard mutualFundEligible 25 wheat.olympic 25 == true
#guard mutualFundEligible 25 wheat.olympic 15 == false
-- Income stabilisation: income EUR 50 000, drop EUR 20 000, compensation EUR 13 000 (65 %).
#guard istLawful (eur 20000) (eur 50000) 30 (eur 13000) == true
#guard istLawful (eur 20000) (eur 50000) 30 (eur 14000) == false
#guard sectorIstEligible (eur 12000) (eur 50000) 20 == true
#guard riskSupportMax (eur 1000) == eur 700

/-! ## Arts. 39b and 39c -/

#guard lumpSumLawful .covid .farmer (eur 7000) ⟨2021, 6, 15⟩ ⟨2021, 11, 30⟩ == true
#guard lumpSumLawful .covid .farmer (eur 7000) ⟨2021, 7, 1⟩ ⟨2021, 11, 30⟩ == false
#guard lumpSumLawful .ukraine .sme (eur 100000) ⟨2023, 3, 31⟩ ⟨2023, 10, 15⟩ == true
#guard lumpSumLawful .ukraine .farmer (eur 16000) ⟨2023, 3, 1⟩ ⟨2023, 9, 1⟩ == false

/-! ## Arts. 58 and 58a -/

#guard commissionTA total2014_2020 == eur 212340000
#guard indexed (eur 1000) 2 == 104040
def euriOk : EuriAllocation := ⟨eur 100000000, eur 40000000, eur 56000000, eur 3000000, false, false⟩
def euriLowEcon : EuriAllocation := { euriOk with economic := eur 50000000 }
#guard euriOk.lawful == true
#guard euriLowEcon.lawful == false
#guard ({ euriLowEcon with nonRegressionDerogation := true } : EuriAllocation).lawful == true

/-! ## Art. 59 -/

#guard baseContributionRate ldr == 8500
#guard baseContributionRate reunion == 8500
#guard baseContributionRate formerConv == 7500
#guard baseContributionRate plainTransition == 6300
#guard baseContributionRate bavaria == 5300
#guard maxContributionRate bavaria .knowledgeCooperationLeader false false == 8000
#guard maxContributionRate plainTransition .knowledgeCooperationLeader false false == 9000
#guard maxContributionRate ldr .environmentClimate false false == 8500
#guard maxContributionRate bavaria .recoveryResources false false == 10000
#guard maxContributionRate bavaria .standard true false == 6300
#guard maxContributionRate ldr .standard false true == 9500
#guard contributionRateLawful bavaria .standard false false 1500 == false
#guard contributionRateLawful bavaria .standard false false 5300 == true
#guard contribution (eur 1000000) 5300 == eur 530000
#guard contributionPaid (eur 900) (eur 800) == eur 800

-- A regional programme of EUR 1 000 million: LEADER 60, agri-environment 200, organic 50,
-- ANC 100, a WFD payment line of 20 (not counted), environmental investments 10.
def lines : List SpendingLine :=
  [⟨.agriEnvClimate, 200, false, false⟩, ⟨.organicFarming, 50, false, false⟩,
   ⟨.naturalConstraints, 100, false, false⟩, ⟨.natura2000WFD, 20, false, true⟩,
   ⟨.physicalInvestments, 10, true, false⟩, ⟨.physicalInvestments, 300, false, false⟩]
def rdp : Programme := { kind := .regional, total := 1000, leader := 60, lines := lines }
#guard environmentSpending lines == 360
#guard rdp.lawful == true
def thinLeader : Programme := { rdp with leader := 40 }
#guard thinLeader.lawful == false
#guard ({ thinLeader with croatia := true } : Programme).lawful == true
def greyProgramme : Programme := { rdp with lines := [⟨.physicalInvestments, 500, false, false⟩] }
#guard greyProgramme.lawful == false
#guard ({ greyProgramme with outermostOrOverseas := true } : Programme).lawful == true
#guard ({ greyProgramme with kind := .nationalWithRegional, leader := 0 } : Programme).lawful == true
-- Art. 59(6a): COVID lump sums of 25 on a 2014-2020 contribution of 1 000 exceed 2 %.
#guard ({ rdp with covid := 25, total2014_2020 := 1000 } : Programme).lawful == false
#guard ({ rdp with ukraine := 15, total2021_2022 := 300 } : Programme).lawful == true

/-! ## Art. 60 and Art. 90 -/

-- A tractor ordered before the application; general costs (architect) before it; an emergency
-- repair after a storm on 10 May 2020, before the application of 1 June 2020.
def tractor : Expenditure := { incurred := ⟨2020, 5, 20⟩, applicationSubmitted := ⟨2020, 6, 1⟩ }
def architect : Expenditure := { tractor with generalCost := true }
def stormRepair : Expenditure := { tractor with emergencyEvent := some ⟨2020, 5, 10⟩ }
def preStormRepair : Expenditure := { tractor with incurred := ⟨2020, 5, 5⟩, emergencyEvent := some ⟨2020, 5, 10⟩ }
#guard timingEligible false tractor == false
#guard timingEligible false architect == true
#guard timingEligible false stormRepair == true
#guard timingEligible false preStormRepair == false
-- Programme requiring approval first: incurred after application but before approval.
def awaitingApproval : Expenditure := { incurred := ⟨2020, 7, 1⟩, applicationSubmitted := ⟨2020, 6, 1⟩, approved := some ⟨2020, 8, 1⟩ }
#guard timingEligible false awaitingApproval == true
#guard timingEligible true awaitingApproval == false
#guard programmeChangeEligibleFrom ⟨2020, 9, 1⟩ (some ⟨2020, 5, 10⟩) == ⟨2020, 5, 10⟩
#guard programmeChangeEligibleFrom ⟨2020, 9, 1⟩ none == ⟨2020, 9, 1⟩
#guard paymentSupported false false true == true
#guard Authorities.complete ⟨true, true, true, false⟩ == false
#guard entryIntoForce == ⟨2013, 12, 20⟩
#guard programmeYears == [2014, 2015, 2016, 2017, 2018, 2019, 2020, 2021, 2022]

end EuLaw.Agriculture.RuralDevelopment.Tests
