import EuLawLean.InternalMarket.NetZeroIndustry

/-!
# Regulation (EU) 2024/1735 (Net-Zero Industry Act): tests

Realistic cases run through `EuLaw.InternalMarket.NetZeroIndustry`: the technology list and the
Annex, scope, benchmarks, permit-granting time limits and deadlines, strategic projects, the
CO2 injection objective and the contributions of oil and gas producers, public procurement,
auctions, purchase incentives and sandboxes.
-/

namespace EuLaw.InternalMarket.NetZeroIndustryTests

open EuLaw.Time EuLaw.InternalMarket.NetZeroIndustry

/-! ## Technologies and scope (Arts. 2 to 4, Annex) -/

-- Art. 4(1): solar is point (a), hydropower point (k), other nuclear point (s).
#guard Technology.solar.point == 1
#guard Technology.hydropower.point == 11
#guard Technology.otherNuclear.point == 19
-- Annex: PV, electrolysers and heat and cold grids fall under points (a), (e) and (m).
#guard SubCategory.photovoltaic.technology == .solar
#guard SubCategory.electrolysers.technology == .hydrogen
#guard SubCategory.heatAndColdGrid.technology == .energyEfficiency
#guard SubCategory.electricCharging.technology == .electricityGrid
-- Annex: fusion is listed as an "other nuclear technology", point (s).
#guard SubCategory.otherNuclear.technology == .otherNuclear

-- Art. 3(1): a PV module (final product) is a net-zero technology.
def pvModule : Item := { technology := some .solar, kind := .finalProduct }
#guard pvModule.isNetZeroTechnology
-- Art. 3(10): PV glass is a component listed in the Annex.
def solarGlass : Item := { technology := some .solar, kind := .specificComponent, listedInAnnex := true }
#guard solarGlass.isNetZeroTechnology
-- Art. 3(10): a wafer-cutting machine needs evidence before the authority.
def waferSaw : Item := { technology := some .solar, kind := .specificMachinery }
#guard !waferSaw.isNetZeroTechnology
#guard ({ waferSaw with evidenceProvided := true } : Item).isNetZeroTechnology
-- Art. 2(1): lithium, a critical raw material, is excluded even if listed.
def lithium : Item := { technology := some .batteryAndStorage, kind := .specificComponent, listedInAnnex := true, criticalRawMaterial := true }
#guard !lithium.isNetZeroTechnology
-- Art. 3(1): an item outside Art. 4 (a diesel generator) is not a net-zero technology.
#guard !({ technology := none, kind := .finalProduct } : Item).isNetZeroTechnology

-- Art. 3(17): a steel plant switching to hydrogen-based direct reduction.
def greenSteel : EiiProject := { sector := .steel, energyIntensiveBusiness := true, partOfSupplyChain := true, significantPermanentReduction := true }
#guard greenSteel.qualifies
#guard !({ greenSteel with sector := .other } : EiiProject).qualifies
-- Art. 2(3): the permit rules apply to it, the procurement rules do not.
#guard appliesTo .eiiProject 9
#guard !appliesTo .eiiProject 25
-- Art. 2(1): other innovative technologies only fall under Arts. 33 and 34.
#guard appliesTo .innovativeTechnology 33
#guard !appliesTo .innovativeTechnology 13
-- Art. 2(2): an integrated facility producing refined lithium as final product falls under
-- the Critical Raw Materials Act.
#guard integratedFacilityRegime true == .criticalRawMaterialsAct
#guard integratedFacilityRegime false == .netZeroIndustryAct

/-! ## Benchmarks (Art. 5) -/

-- Art. 5(1)(a): 45 GW of heat pump capacity against 100 GW of needs meets the benchmark;
-- 35 GW does not.
#guard meetsDeploymentBenchmark 45 100
#guard !meetsDeploymentBenchmark 35 100
-- Art. 5(1)(b): 10 % of world production: still to be pursued, unless the exception applies.
#guard worldShareStatus 10 100 false == .toBePursued
#guard worldShareStatus 10 100 true == .excepted
#guard worldShareStatus 15 100 false == .reached

/-! ## Permit-granting (Arts. 9, 10, 16) -/

-- Art. 9(1): a 500 MW electrolyser factory: 12 months; an 8 GW PV module factory: 18 months.
#guard baseLimitMonths false (.manufacturing (.measuredMW 500)) == some 12
#guard baseLimitMonths false (.manufacturing (.measuredMW 8000)) == some 18
-- Art. 9(2): a heat-grid pipe plant whose capacity is not measured in GW: 18 months.
#guard baseLimitMonths false (.manufacturing .notInGW) == some 18
-- Art. 16(1): the same projects as strategic projects: 9 and 12 months; Art. 16(2): 12 months.
#guard baseLimitMonths true (.manufacturing (.measuredMW 500)) == some 9
#guard baseLimitMonths true (.manufacturing (.measuredMW 8000)) == some 12
#guard baseLimitMonths true (.manufacturing .notInGW) == some 12
-- Art. 16(1)(c): a strategic CO2 storage site: 18 months; a non-strategic one has no limit here.
#guard baseLimitMonths true .storageSite == some 18
#guard baseLimitMonths false .storageSite == none
-- Art. 9(6), (7): 18 months + 6 (health and safety) + 3 (exceptional) = 27 months.
#guard limitMonths false (.manufacturing (.measuredMW 8000)) { healthSafety := true, exceptionalMonths := 3 } == some 27
#guard !({ exceptionalMonths := 4 } : Extensions).valid
-- Art. 9(13): a national limit of 10 months replaces the 12 months.
#guard limitMonths false (.manufacturing (.measuredMW 500)) {} (some 10) == some 10

-- Completeness acknowledged on Monday 2 March 2026.
def ack : Date := ⟨2026, 3, 2⟩
-- Art. 9(1)(a): 12 months: Tuesday 2 March 2027.
#guard permitDeadline [] ack 12 0 == (⟨2027, 3, 2⟩ : Date).toDays
-- Art. 9(1)(b): 18 months: Thursday 2 September 2027.
#guard permitDeadline [] ack 18 0 == (⟨2027, 9, 2⟩ : Date).toDays
-- Art. 16(1)(a): 9 months: Wednesday 2 December 2026.
#guard permitDeadline [] ack 9 0 == (⟨2026, 12, 2⟩ : Date).toDays
-- Art. 9(5): 30 days waiting for additional information are not counted: Thursday
-- 1 April 2027.
#guard permitDeadline [] ack 12 30 == (⟨2027, 4, 1⟩ : Date).toDays
-- Art. 9(7): a health and safety extension on 2 September 2026 is in time; on 3 September not.
#guard healthSafetyExtensionTimely [] ack ⟨2026, 9, 2⟩
#guard !healthSafetyExtensionTimely [] ack ⟨2026, 9, 3⟩
-- Art. 9(5): a due date 29 days after the notification is too short.
#guard !additionalInfoDateValid ⟨2026, 5, 4⟩ ⟨2026, 6, 2⟩
#guard additionalInfoDateValid ⟨2026, 5, 4⟩ ⟨2026, 6, 3⟩
-- Art. 9(10): application received on 2 March 2026: completeness within 45 days, Thursday
-- 16 April 2026.
#guard completenessDue [] ⟨2026, 3, 2⟩ == (⟨2026, 4, 16⟩ : Date).toDays
-- Art. 9(11): schedule within two months: Saturday 2 May 2026, so Monday 4 May 2026.
#guard scheduleDue [] ⟨2026, 3, 2⟩ == (⟨2026, 5, 4⟩ : Date).toDays
-- Art. 10(3), (4): reasoned conclusion: 90 days, at most 20 more.
#guard reasonedConclusionDue [] ⟨2026, 3, 2⟩ 0 == (⟨2026, 5, 31⟩ : Date).toDays + 1
#guard reasonedConclusionDue [] ⟨2026, 3, 2⟩ 30 == reasonedConclusionDue [] ⟨2026, 3, 2⟩ 20
-- Art. 10(5): a 25-day consultation is too short; 88 days only in Art. 6(4) cases.
#guard !consultationPeriodValid 25 false
#guard !consultationPeriodValid 88 false
#guard consultationPeriodValid 88 true

/-! ## Strategic projects (Arts. 13 and 14) -/

-- Art. 13(1)(a)(i): a battery cell plant for which the Union imports 70 %.
def cellPlant : ManufacturingProject := { importDependenceBp := 7000 }
#guard recognition cellPlant {} false == .recognise
-- Art. 13(6): a Member State that does not accept the technology in its energy supply may
-- refuse a qualifying project; a project that does not qualify is simply not strategic.
#guard recognition cellPlant {} true == .mayRefuse
#guard recognition {} {} true == .notStrategic
-- Art. 13(1)(b): first-of-a-kind plant with an apprenticeship programme.
#guard recognition { bestAvailableOrFirstOfAKind := true, workforceMeasures := true } {} false == .recognise
-- No criterion met.
#guard recognition {} {} false == .notStrategic
-- Art. 13(4): a project in a Just Transition Fund territory after the award procedure.
#guard recognition {} { cohesionRegionAwarded := true } false == .recognise
-- Art. 13(3): a saline aquifer project in the North Sea continental shelf that has applied for
-- a permit; not yet applied: not strategic.
#guard ({ inUnionWaters := true, contributesToArt20 := true, permitApplied := true } : StorageProject).meetsCriteria
#guard !({ inUnionWaters := true, contributesToArt20 := true, permitApplied := false } : StorageProject).meetsCriteria
-- Art. 14(3): complete application acknowledged Friday 30 January 2026: one month ends on
-- Saturday 28 February, so Monday 2 March 2026.
#guard recognitionDue [] ⟨2026, 1, 30⟩ == (⟨2026, 3, 2⟩ : Date).toDays
-- Art. 14(4): an updated deadline 31 days later is too late.
#guard updatedDeadlineValid 100 130
#guard !updatedDeadlineValid 100 131
-- Art. 14(5): rejected application received by the Commission on Monday 2 March 2026:
-- 20 working days, Monday 30 March 2026.
#guard commissionAssessmentDue [] ⟨2026, 3, 2⟩ == (⟨2026, 3, 30⟩ : Date).toDays
-- Art. 14(7): repeal after hearing for incorrect information.
#guard mayRepeal false false true true
#guard !mayRepeal false false true false

/-! ## CO2 injection capacity (Arts. 20 and 23) -/

-- Art. 20(1): three permitted sites of 20, 18 and 12 Mt a year reach 50 Mt.
def sites : List StorageSite := [{ capacityTonnes := 20000000 }, { capacityTonnes := 18000000 }, { capacityTonnes := 12000000 }]
#guard objectiveMet sites
-- Art. 20(1): if the 12 Mt site is used for enhanced oil recovery, the objective is missed.
def sitesEhr : List StorageSite := [{ capacityTonnes := 20000000 }, { capacityTonnes := 18000000 }, { capacityTonnes := 12000000, enhancedRecovery := true }]
#guard !objectiveMet sitesEhr
-- Art. 20(2): a site designed for 3 years does not comply.
#guard !({ capacityTonnes := 1000000, designYears := 3 } : StorageSite).designCompliant

-- Art. 23(1): four producers with 600, 300, 100 and 5 units of production in 2020-2023; the
-- threshold is 10 units (a parameter of the delegated act).
def producers : List Nat := [600, 300, 100, 5]
#guard eligibleTotal 10 producers == 1000
#guard contribution injectionObjectiveTonnes 10 1000 600 == 30000000
#guard contribution injectionObjectiveTonnes 10 1000 100 == 5000000
#guard contribution injectionObjectiveTonnes 10 1000 5 == 0
#guard sumContributions injectionObjectiveTonnes 10 1000 producers == injectionObjectiveTonnes
-- Art. 23(7): 20 Mt of permitted capacity against 15 Mt of contributions, request on
-- 1 December 2027: exemption available; request on 3 January 2028: too late.
#guard exemptionAvailable 20000000 15000000 true ⟨2027, 12, 1⟩
#guard !exemptionAvailable 20000000 15000000 true ⟨2028, 1, 3⟩
#guard !exemptionAvailable 15000000 15000000 true ⟨2027, 12, 1⟩
-- Art. 23(9): only the 5 Mt beyond the exempted contributions can be traded.
#guard tradableCapacity 20000000 15000000 == 5000000

/-! ## Public procurement (Art. 25) -/

-- A municipality buys PV modules for EUR 3 million.
def pvTender : ProcurementCase := { technology := .solar, valueCents := 300000000, launched := ⟨2026, 3, 1⟩ }
-- Art. 49(3): before 1 July 2026, Art. 25(1) does not apply to it; afterwards it does.
#guard !art25_1Applies pvTender
#guard art25_1Applies { pvTender with launched := ⟨2026, 7, 1⟩ }
#guard !art25_1Applies { pvTender with launched := ⟨2026, 6, 30⟩ }
-- Art. 49(3): a central purchasing body buying wind turbines for EUR 30 million is covered.
#guard art25_1Applies { technology := .windAndOffshoreRenewable, centralPurchasingBody := true, valueCents := 3000000000, launched := ⟨2026, 3, 1⟩ }
-- Art. 49(3): a central purchasing body at EUR 10 million: only under the wider reading.
def cpbSmall : ProcurementCase := { technology := .heatPumpsAndGeothermal, centralPurchasingBody := true, valueCents := 1000000000, launched := ⟨2026, 3, 1⟩ }
#guard !art25_1Applies cpbSmall
#guard art25_1AppliesEither cpbSmall
-- Art. 25(1): electric ship propulsion (point (r)) is outside Art. 25.
#guard !art25_1Applies { pvTender with technology := .windAndElectricPropulsion, launched := ⟨2027, 1, 4⟩ }
-- Art. 25(3): a works contract with a timely-delivery clause complies.
#guard art25_3Met false false true
#guard !art25_3Met false false false
-- Art. 25(7): a third country supplies 80 % of PV modules: the resilience conditions apply.
#guard art25_7Applies .solar ⟨8000, 7500⟩ false false
-- Art. 25(8): not where the modules originate in a GPA party.
#guard !art25_7Applies .solar ⟨8000, 7500⟩ true false
-- Art. 25(7)(a): 55 % from one third country is too much.
#guard !perCountryShareCompliant [5500, 2000]
#guard perCountryShareCompliant [5000, 3000]
-- Art. 25(7)(d): minimum charge on EUR 2 million: EUR 200 000.
#guard minimumCharge 200000000 == 20000000
-- Art. 25(7): framework agreement of a sub-central authority for supplies in 2026, threshold
-- EUR 216 000.
#guard frameworkAgreementCovered EuLaw.Procurement.thresholds2026 { type := .supplies, authority := .subCentral } 21600000
#guard !frameworkAgreementCovered EuLaw.Procurement.thresholds2026 { type := .supplies, authority := .subCentral } 21599999
-- Art. 25(10): 25 % more expensive is presumed disproportionate; 20 % is not.
#guard art25CostDisproportionate 125 100
#guard !art25CostDisproportionate 120 100

/-! ## Auctions (Art. 26) -/

-- Art. 26(1): an onshore wind auction in 2026 is covered; one in October 2025 is too early;
-- hydropower is outside.
#guard art26Applies .windAndOffshoreRenewable true ⟨2026, 4, 1⟩
#guard !art26Applies .windAndOffshoreRenewable true ⟨2025, 10, 1⟩
#guard !art26Applies .hydropower true ⟨2026, 4, 1⟩
-- Art. 26(1), (2): a design with all pre-qualification criteria, resilience and innovation.
#guard ({ responsibleBusinessConduct := true, cyberSecurity := true, deliveryAbility := true, resilience := true, environmentalSustainability := false, innovation := true, systemIntegration := false } : AuctionCriteria).compliant
#guard !({ responsibleBusinessConduct := true, cyberSecurity := true, deliveryAbility := true, resilience := true, environmentalSustainability := false, innovation := false, systemIntegration := false } : AuctionCriteria).compliant
-- Art. 26(4): 10 % resilience and 10 % sustainability (20 %) comply; 35 % in total does not.
#guard weightsCompliant [1000, 1000] false
#guard !weightsCompliant [2000, 1500] false
-- Art. 26(5): 18 % more expensive is presumed disproportionate.
#guard art26CostDisproportionate 118 100
-- Art. 26(7): 4 GW offshore wind with criteria, 8 GW solar without, small rooftop auctions of
-- 50 MW (projects up to 1 MW) without: 4 of 12 GW is a third.
def year2026 : List Auction := [{ volumeMW := 4000, maxProjectMW := 1500, criteriaApplied := true }, { volumeMW := 8000, maxProjectMW := 300, criteriaApplied := false }, { volumeMW := 50, maxProjectMW := 1, criteriaApplied := false }]
#guard totalVolume true year2026 == 12000
#guard volumeObligationMet true year2026
-- 3 GW of 12 GW (25 %) is not enough.
def year2027 : List Auction := [{ volumeMW := 3000, maxProjectMW := 1500, criteriaApplied := true }, { volumeMW := 9000, maxProjectMW := 300, criteriaApplied := false }]
#guard !volumeObligationMet true year2027
-- 6 GW with criteria is enough even out of 30 GW.
#guard volumeObligationMet false [{ volumeMW := 6000, maxProjectMW := 1500, criteriaApplied := true }, { volumeMW := 24000, maxProjectMW := 300, criteriaApplied := false }]
-- Art. 26(10): an undersubscribed share of 1 GW is removed from the counted volume.
#guard totalVolume true [{ volumeMW := 4000, maxProjectMW := 1500, criteriaApplied := true, undersubscribedMW := 1000 }] == 3000
-- Art. 26(11): two auctions a year in each of the last two years allow the 2-year computation.
#guard twoYearComputationAllowed 2 2
#guard !twoYearComputationAllowed 3 1

/-! ## Purchase incentives (Art. 28) and sandboxes (Arts. 33, 34) -/

-- Art. 28(2): a heat pump costing EUR 10 000: at most EUR 500 extra, EUR 1 500 for a scheme
-- targeting energy poverty.
#guard maxAdditionalCompensation 1000000 false == 50000
#guard maxAdditionalCompensation 1000000 true == 150000
#guard art28ContributionMet true false true false
#guard !art28ContributionMet false true true true
-- Art. 33(5): a sandbox testing a toxic electrolyte with safeguards may be approved.
#guard sandboxPlanApprovable true true true
#guard !sandboxPlanApprovable true true false
#guard mustSuspend true false
-- Art. 34(1)(a): an eligible start-up has priority.
#guard hasPriority true true

/-! ## Dates (Art. 49 and reports) -/

#guard inForce == ⟨2024, 6, 29⟩
#guard evaluationDate 1 == ⟨2031, 6, 30⟩
#guard injectionReportDate 1 == ⟨2029, 6, 30⟩
#guard progressReportDate 2 == ⟨2028, 6, 30⟩

end EuLaw.InternalMarket.NetZeroIndustryTests
