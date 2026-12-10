import EuLawLean.Energy.Electricity

/-!
# Tests: Directive 2019/944, Regulations 2019/943 and 2019/941

Realistic cases. Facts (adequacy concerns, consultation of the TSO, holidays) are inputs. Public
holidays are illustrative (`christmas2025` from `Reg1182_71`, or none).
-/

namespace EuLaw.Energy.Electricity.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Energy.Electricity

/-! ## Art. 10: price changes and closure account -/

-- A household price increase taking effect on 1 March 2027: notice on 1 February is in time
-- (one month), notice on 10 February is late; a business needs two weeks only.
#guard priceNoticeInTime .household ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩
#guard !priceNoticeInTime .household ⟨2027, 2, 10⟩ ⟨2027, 3, 1⟩
#guard priceNoticeInTime .smallEnterprise ⟨2027, 2, 10⟩ ⟨2027, 3, 1⟩
#guard !priceNoticeInTime .largeEnterprise ⟨2027, 2, 20⟩ ⟨2027, 3, 1⟩
-- Switch on 15 January 2027: final closure account by 26 February 2027.
#guard Date.ofDays (closureAccountDeadline ⟨2027, 1, 15⟩) == ⟨2027, 2, 26⟩

/-! ## Art. 11: fixed-price and dynamic contracts -/

-- A large incumbent with 3 million customers must offer a fixed-price contract.
#guard ({ finalCustomers := 3000000 } : Supplier).mustOfferFixedPrice
-- A dynamic-only supplier with 250 000 customers, exempted on the conditions of (a) to (c).
#guard !({ finalCustomers := 250000, onlyDynamic := true, exemptionGranted := true,
           noNegativeImpact := true, sufficientChoice := true } : Supplier).mustOfferFixedPrice
-- The same exemption without a sufficient choice left is ineffective.
#guard ({ finalCustomers := 250000, onlyDynamic := true, exemptionGranted := true,
          noNegativeImpact := true } : Supplier).mustOfferFixedPrice
-- A small supplier (50 000 customers) is not bound.
#guard !({ finalCustomers := 50000 } : Supplier).mustOfferFixedPrice
#guard fixedPriceDurationOk 12 && !fixedPriceDurationOk 6
-- Dynamic contract without a smart meter, or without consent: not lawful.
#guard dynamicContractLawful true true
#guard !dynamicContractLawful false true && !dynamicContractLawful true false
#guard !supplierMayUnilaterallyModify true

/-! ## Art. 12: switching -/

-- Request on Monday 4 January 2027: switch completed by 25 January 2027.
#guard Date.ofDays (switchDeadline ⟨2027, 1, 4⟩) == ⟨2027, 1, 25⟩
#guard technicalSwitchMaxHours ⟨2027, 3, 1⟩ == some 24
#guard technicalSwitchMaxHours ⟨2025, 6, 1⟩ == none

def householdLeavingFixed : Termination :=
  { kind := .household, fixedTermFixedPrice := true, beforeMaturity := true,
    voluntaryTermination := true, voluntaryContract := true, communicatedBefore := true,
    memberStatePermits := true, directLoss := 8500 }

-- EUR 85 of proven loss: EUR 60 is lawful, EUR 120 is not.
#guard householdLeavingFixed.feeLawful 6000
#guard !householdLeavingFixed.feeLawful 12000
-- Fee not communicated before the contract: nothing can be charged.
#guard !{ householdLeavingFixed with communicatedBefore := false }.feeLawful 100
-- Variable-price contract: no switching fee for a household.
#guard !{ householdLeavingFixed with fixedTermFixedPrice := false }.feeLawful 100
-- A large industrial customer: the Directive sets no ceiling.
def largeLeavingVariable : Termination :=
  { householdLeavingFixed with kind := .largeEnterprise, fixedTermFixedPrice := false }
#guard largeLeavingVariable.feeLawful 500000

/-! ## Art. 15a: energy sharing -/

#guard mayShare .household false && mayShare .publicBody false && mayShare .mediumEnterprise false
#guard !mayShare .largeEnterprise false && mayShare .largeEnterprise true
-- A 9 kW rooftop shared between neighbouring houses: no supplier obligations.
#guard supplierObligationsExempt {} .singleHousehold true 9000
-- 12 kW: above the Union default, but exempt where the Member State raised it to 30 kW.
#guard !supplierObligationsExempt {} .singleHousehold true 12000
#guard supplierObligationsExempt { singleHouseholdW := 30000 } .singleHousehold true 12000
-- A 45 kW block of flats: exempt under 50 kW, not if lowered to 40 kW.
#guard supplierObligationsExempt {} .multiApartment true 45000
#guard !supplierObligationsExempt { multiApartmentW := 40000 } .multiApartment true 45000
-- National thresholds: 35 kW for houses is too high; 40 kW for blocks needs justification.
#guard !({ singleHouseholdW := 35000 } : SharingThresholds).valid false
#guard !({ multiApartmentW := 40000 } : SharingThresholds).valid false
#guard ({ multiApartmentW := 40000 } : SharingThresholds).valid true
#guard !({ multiApartmentW := 35000 } : SharingThresholds).valid true
-- A large supermarket in a 4 MW local scheme; an 8 MW scheme is too large.
#guard largeParticipantConditions 4000 true && !largeParticipantConditions 8000 true
#guard organiserNotActiveCustomer 5000 false && !organiserNotActiveCustomer 7000 false
#guard plugInSolarPromotable 800 && !plugInSolarPromotable 2000
-- Municipal project: 120 MWh accessible out of 1 000 MWh shared meets the 10 % target.
#guard publicProjectTargetMet 120 1000 && !publicProjectTargetMet 80 1000
#guard nettedConsumption 350 120 == 230 && nettedConsumption 100 120 == 0
#guard meteringFrequencyOk 30 && !meteringFrequencyOk 90

/-! ## Arts. 27a and 28a -/

-- Transfer to the supplier of last resort on 10 March 2027 after a supplier failure.
#guard Date.ofDays (lastResortContinuityEnd ⟨2027, 3, 10⟩ none) == ⟨2027, 9, 10⟩
#guard Date.ofDays (lastResortContinuityEnd ⟨2027, 3, 10⟩ (some ⟨2027, 11, 2⟩)) == ⟨2027, 11, 2⟩
#guard lastResortCovers .household false && !lastResortCovers .largeEnterprise false

def arrears : Disconnection :=
  { vulnerableOrEnergyPoor := false, groundUnderComplaint := false, groundUnderADR := false,
    household := true, alternativesInformed := true }

#guard arrears.permitted
#guard !{ arrears with vulnerableOrEnergyPoor := true }.permitted
#guard !{ arrears with groundUnderADR := true }.permitted
#guard !{ arrears with alternativesInformed := false }.permitted

/-! ## Arts. 5 and 66a: price crisis -/

-- Autumn 2022 type data: 400 EUR/MWh against a 60 EUR/MWh average, retail +90 %.
def crisis2022 : CrisisData :=
  { wholesalePrice := 400, fiveYearAverage := 60, priceMonths := 9, retailIncreasePct := 90,
    retailMonths := 6 }
#guard crisis2022.conditionsMet
-- 2,5 times a low average (64 EUR/MWh = 160) is not enough: the 180 floor bites.
#guard !{ crisis2022 with wholesalePrice := 170 }.conditionsMet
-- Prices high but only for four months.
#guard !{ crisis2022 with priceMonths := 4 }.conditionsMet
-- Retail +50 % only.
#guard !{ crisis2022 with retailIncreasePct := 50 }.conditionsMet
-- Five-year average leaves out crisis months.
#guard fiveYearAverage [(50, false), (70, false), (400, true)] == 60
#guard crisisPeriodValid 12 && !crisisPeriodValid 18

def smeAid : Intervention :=
  { basis := .crisisSME, beneficiary := .smallEnterprise, crisisDeclared := true,
    belowCost := false, coveredPct := 70, belowCostSafeguards := false }
#guard smeAid.admissible
#guard !{ smeAid with coveredPct := 80 }.admissible
#guard !{ smeAid with crisisDeclared := false }.admissible
#guard !{ smeAid with beneficiary := .largeEnterprise }.admissible

def householdCap : Intervention :=
  { basis := .transitional, beneficiary := .household, crisisDeclared := true,
    belowCost := true, coveredPct := 80, belowCostSafeguards := true }
#guard householdCap.admissible
-- 90 % of median consumption below cost is too much; no crisis, no below-cost price.
#guard !{ householdCap with coveredPct := 90 }.admissible
#guard !{ householdCap with crisisDeclared := false }.admissible
#guard { householdCap with crisisDeclared := false, belowCost := false }.admissible
-- Social tariff for vulnerable households (Art. 5(3)).
#guard ({ basis := .vulnerable, beneficiary := .household, crisisDeclared := false,
          belowCost := true, coveredPct := 100, belowCostSafeguards := false } :
          Intervention).admissible

/-! ## Unbundling -/

#guard dsoUnbundlingExemptable 80000 false && !dsoUnbundlingExemptable 250000 false
#guard dsoUnbundlingExemptable 250000 true

def noPos : Position :=
  { controlsGenSupply := false, rightInGenSupply := false, controlsTSO := false,
    rightInTSO := false, appointsTSOBoard := false, boardMemberBoth := false }
-- A utility controlling generation and holding 5 % voting rights in the TSO: breach.
#guard { noPos with controlsGenSupply := true, rightInTSO := true }.breaches
-- A pension fund controlling the TSO with a non-controlling minority stake in a supplier.
#guard { noPos with controlsTSO := true, rightInGenSupply := true }.breaches
-- A pension fund controlling the TSO only.
#guard !{ noPos with controlsTSO := true }.breaches
-- The State through two separate public bodies (Art. 43(5)): each position is clean.
#guard !{ noPos with controlsTSO := true }.breaches && !{ noPos with controlsGenSupply := true }.breaches
#guard TSOModel.independentTransmissionOperator.available true false
#guard !TSOModel.independentSystemOperator.available false false
#guard !TSOModel.moreEffective.available true false

/-! ## Regulation 2019/943 -/

#guard maxRemainingPeriodMonths ⟨2025, 6, 1⟩ true == 12
#guard maxRemainingPeriodMonths ⟨2026, 6, 1⟩ true == 6
#guard maxRemainingPeriodMonths ⟨2026, 6, 1⟩ false == 1
#guard shortTermSharesOk 40 30 && !shortTermSharesOk 35 30

-- Gate closure of 60 minutes in March 2026 under a first derogation until 1 January 2029.
#guard gateClosureCompliant ⟨2026, 3, 1⟩ 60 (.first ⟨2029, 1, 1⟩)
#guard !gateClosureCompliant ⟨2026, 3, 1⟩ 60 .none
#guard gateClosureCompliant ⟨2025, 3, 1⟩ 60 .none
-- A first derogation cannot run to 2030; a further one may run to mid-2031.
#guard !gateClosureCompliant ⟨2029, 6, 1⟩ 60 (.first ⟨2030, 1, 1⟩)
#guard gateClosureCompliant ⟨2029, 6, 1⟩ 60 (.further ⟨2031, 7, 1⟩)
#guard !gateClosureCompliant ⟨2029, 6, 1⟩ 60 (.further ⟨2032, 1, 1⟩)
#guard imbalanceSettlementOk 15 false && !imbalanceSettlementOk 30 false
#guard imbalanceSettlementOk 30 true
#guard minBidSizeOk 100 && !minBidSizeOk 1000

-- A flow-based critical network element of 2 000 MW: 1 400 MW margin meets the 70 %.
#guard meetsMinimum 1400 2000 && !meetsMinimum 1300 2000
-- Action plan adopted 2020: start max(25, avg(20, 22, 30)) = 25, six years to 70.
#guard trajectoryStart 25 20 22 30 == 25
#guard trajectory 25 70 6 0 == 25 && trajectory 25 70 6 3 == 47 && trajectory 25 70 6 6 == 70
#guard minimumCapacityBinding ⟨2026, 1, 1⟩ && !minimumCapacityBinding ⟨2025, 12, 31⟩
#guard capacityDerogationOk 12 false && !capacityDerogationOk 24 false && capacityDerogationOk 24 true
#guard biddingZoneDecider true true == .memberStates
#guard biddingZoneDecider false true == .commission
#guard Date.ofDays (biddingZoneDecisionDeadline [] ⟨2026, 3, 16⟩) == ⟨2026, 9, 16⟩

-- An offshore wind CfD auctioned in September 2027 must be two-way; one signed in 2026 need not.
#guard twoWayCfDRequired .wind ⟨2027, 9, 1⟩ false false
#guard !twoWayCfDRequired .wind ⟨2026, 9, 1⟩ false false
#guard !twoWayCfDRequired .wind ⟨2027, 9, 1⟩ true false
#guard twoWayCfDRequired .nuclear ⟨2030, 1, 1⟩ false false
#guard !twoWayCfDRequired .biomass ⟨2030, 1, 1⟩ false false
#guard !twoWayCfDRequired .solar ⟨2030, 1, 1⟩ false true
-- Strike 60 EUR/MWh, market 95, 1 000 MWh: the generator pays back 35 000 EUR.
#guard cfdSettlement 60 95 1000 == -35000
#guard cfdSettlement 60 40 1000 == 20000

-- A CCGT (2012, 370 g/kWh) stays eligible; an old lignite unit (2005, 1 100 g, 6 000 kg/kWe)
-- is out from 1 July 2025 unless under a 2019 contract or the Art. 64(2c) derogation.
def ccgt : CapacityUnit := { commercialStart := ⟨2012, 5, 1⟩, gPerKWh := 370, kgPerKWeYear := 1500 }
def lignite : CapacityUnit :=
  { commercialStart := ⟨2005, 1, 1⟩, gPerKWh := 1100, kgPerKWeYear := 6000 }
#guard !ccgt.excluded ⟨2027, 1, 1⟩ false false
#guard lignite.excluded ⟨2027, 1, 1⟩ false false
#guard !lignite.excluded ⟨2024, 1, 1⟩ false false
#guard !lignite.excluded ⟨2027, 1, 1⟩ true false
#guard !lignite.excluded ⟨2027, 1, 1⟩ false true
#guard lignite.excluded ⟨2029, 1, 1⟩ false true
-- A peaker with high g/kWh but few running hours (300 kg/kWe/year) passes the old-unit test.
#guard !({ lignite with kgPerKWeYear := 300 }).excluded ⟨2027, 1, 1⟩ false false
-- A new open-cycle gas turbine from 2021 at 600 g/kWh: excluded.
#guard ({ commercialStart := ⟨2021, 1, 1⟩, gPerKWh := 600, kgPerKWeYear := 100 } : CapacityUnit).excluded
  ⟨2027, 1, 1⟩ true true
#guard capacityMechanismAdmissible false true true 10
#guard !capacityMechanismAdmissible false false true 10
#guard !capacityMechanismAdmissible true true true 15
#guard derogationCommitmentOk 12 && !derogationCommitmentOk 24

/-! ## Regulation 2019/941 -/

#guard planDue 0 == ⟨2022, 1, 5⟩ && planDue 1 == ⟨2026, 1, 5⟩ && planDue 2 == ⟨2030, 1, 5⟩
-- On 10 December 2026 the next plan is due on 5 January 2030.
#guard nextPlanDue ⟨2026, 12, 10⟩ == some ⟨2030, 1, 5⟩
#guard seasonalAssessmentDeadline 2026 true == ⟨2026, 12, 1⟩
#guard seasonalAssessmentDeadline 2027 false == ⟨2027, 6, 1⟩
-- Regional scenarios identified on Monday 1 September 2025: four months end on Thursday
-- 1 January 2026, a public holiday, so the period ends on Friday 2 January 2026.
#guard Date.ofDays (nationalScenariosDeadline christmas2025 ⟨2025, 9, 1⟩) == ⟨2026, 1, 2⟩
#guard Date.ofDays (nationalScenariosDeadline [] ⟨2025, 9, 1⟩) == ⟨2026, 1, 1⟩
-- Draft plan submitted on 5 April 2021: adoption by 5 January 2022 (a Wednesday).
#guard Date.ofDays (adoptionDeadline [] ⟨2021, 4, 5⟩) == ⟨2022, 1, 5⟩
#guard Date.ofDays (recommendationsDeadline [] ⟨2021, 4, 6⟩) == ⟨2021, 10, 6⟩
#guard Date.ofDays (assessmentDeadline [] ⟨2026, 2, 2⟩ .commissionAssessment) == ⟨2026, 6, 2⟩
#guard Date.ofDays (acerApprovalDeadline [] ⟨2020, 1, 6⟩) == ⟨2020, 3, 6⟩
-- Crisis ending Saturday 28 February 2026: report by Thursday 28 May 2026.
#guard Date.ofDays (expostDeadline [] ⟨2026, 2, 28⟩) == ⟨2026, 5, 28⟩
#guard requiredStep .possibleCrisis == .earlyWarning && requiredStep .crisis == .declareCrisis
#guard planMeasuresApply .earlyWarning && !planMeasuresApply .nothing
#guard !declarationValid false
#guard nonMarketMeasureAllowed true true false && !nonMarketMeasureAllowed true false false
#guard fairCompensationFloor 1200000 80000 50000 == 1330000
#guard assistanceMayFlow false true && !assistanceMayFlow false false
#guard !regionalRulesApply true false && regionalRulesApply false false

end EuLaw.Energy.Electricity.Tests
