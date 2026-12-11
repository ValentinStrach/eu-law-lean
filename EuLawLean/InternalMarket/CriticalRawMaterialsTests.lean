import EuLawLean.InternalMarket.CriticalRawMaterials

/-!
# Regulation (EU) 2024/1252 (Critical Raw Materials Act): tests

Realistic cases run through `EuLaw.InternalMarket.CriticalRawMaterials`: the Annex I and II
lists, the Art. 4(2) thresholds, the 2030 benchmarks of Art. 5, recognition of Strategic
Projects (Arts. 6 and 7), permit-granting time limits (Arts. 11 and 12), stress tests and
company risk preparedness (Arts. 20 and 24), extractive waste (Art. 27), permanent magnets
(Arts. 28 and 29) and the dates of Art. 49.
-/

namespace EuLaw.InternalMarket.CriticalRawMaterialsTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.InternalMarket.CriticalRawMaterials

/-! ## Lists (Arts. 3 and 4, Annexes I and II) -/

-- Annex I: battery-grade lithium is strategic and falls under "lithium" in Annex II.
#guard StrategicRawMaterial.lithiumBatteryGrade.criticalEntries == [.lithium]
-- Annex II: antimony and helium are critical but not strategic (no Annex I entry maps to them).
#guard !(strategicList.any (fun s => s.criticalEntries.contains .antimony))
#guard !(strategicList.any (fun s => s.criticalEntries.contains .helium))
-- Annex I: rare earths for magnets map to both rare earth entries of Annex II.
#guard StrategicRawMaterial.rareEarthsForPermanentMagnets.criticalEntries.length == 2
-- Art. 4(2): supply risk 1,2 and economic importance 3,1 qualify; 2,79 does not.
#guard meetsCriticalityThresholds 120 310
#guard !meetsCriticalityThresholds 120 279
-- Art. 4(2): exactly at the thresholds qualifies ("reaches or exceeds").
#guard meetsCriticalityThresholds 100 280
-- Art. 4(2): a strategic raw material stays on the list whatever its scores.
#guard belongsOnCriticalList true 40 150
-- Arts. 3(3), 4(3): reviews in 2027, 2030, 2033.
#guard listReviewDate 0 == ⟨2027, 5, 24⟩
#guard listReviewDate 2 == ⟨2033, 5, 24⟩

/-! ## Benchmarks (Art. 5) -/

-- Art. 5(1)(a): 12 % extraction, 41 % processing, 26 % recycling meet the benchmarks.
def goodCapacities : Capacities := { extractionBp := 1200, processingBp := 4100, recyclingBp := 2600 }
#guard goodCapacities.benchmarksMet
-- Art. 5(1)(a)(iii): 24,99 % recycling misses the 25 % benchmark.
def lowRecycling : Capacities := { extractionBp := 1200, processingBp := 4100, recyclingBp := 2499 }
#guard !lowRecycling.benchmarksMet
-- Art. 5(1)(a)(i): 2 % extraction is acceptable where reserves do not allow more.
def fewReserves : Capacities := { extractionBp := 200, processingBp := 4000, recyclingBp := 2500, reservesInsufficient := true }
#guard fewReserves.benchmarksMet
-- Art. 5(1)(b): one country at 97 % fails.
#guard !diversificationMet [9700, 300]
-- Art. 5(1)(b): 65 %, 20 % and 15 % from three countries meet the benchmark.
#guard diversificationMet [6500, 2000, 1500]
-- Art. 5(1)(b): 65,01 % is above the cap.
#guard !diversificationMet [6501, 3499]
-- Art. 5(1)(b): a single country at 40 % does not give "several" countries.
#guard !diversificationMet [4000, 0]
-- Art. 5(3): recycling benchmark delegated act by 1 January 2027.
#guard recyclingDelegatedActDue == ⟨2027, 1, 1⟩

/-! ## Strategic Projects (Arts. 6 to 8) -/

-- Art. 6(1): a lithium refinery in the Union with cross-border benefits.
def refinery : Project := { location := .union, securityOfSupply := true, feasible := true, sustainable := true, crossBorderBenefits := true }
#guard refinery.meetsCriteria
#guard refinery.recognisable false false
-- Art. 7(8): the Member State concerned objects.
#guard !refinery.recognisable true false
-- Art. 6(1)(d): without cross-border benefits a Union project fails.
def localOnly : Project := { refinery with crossBorderBenefits := false }
#guard !localOnly.meetsCriteria
-- Art. 6(1)(e): a mine in a developing economy must add value locally.
def mineAbroad : Project := { location := .thirdCountryEmergingOrDeveloping, securityOfSupply := true, feasible := true, sustainable := true, mutuallyBeneficial := true }
#guard mineAbroad.recognisable false true
-- Art. 7(8): without the explicit approval of the third country it is not recognised.
#guard !mineAbroad.recognisable false false
-- Art. 6(1)(c): an unsustainable project fails.
def dirtyMine : Project := { mineAbroad with sustainable := false }
#guard !dirtyMine.recognisable false true
-- Art. 7(4): cut-off on 22 August 2024; 30 days end on Saturday 21 September, so Monday 23.
#guard completenessDeadline [] ⟨2024, 8, 22⟩ == ⟨2024, 9, 23⟩
-- Art. 7(9): completeness acknowledged on 4 March 2025; decision by Monday 2 June 2025.
#guard decisionDeadline [] ⟨2025, 3, 4⟩ 0 == ⟨2025, 6, 2⟩
-- Art. 7(10): an extension of 120 days is capped at 90 (31 August is a Sunday).
#guard decisionDeadline [] ⟨2025, 3, 4⟩ 120 == ⟨2025, 9, 1⟩
-- Art. 7(10): extension decided 25 days before expiry is timely; 15 days before is not.
#guard extensionTimely ⟨2025, 3, 4⟩ ⟨2025, 5, 8⟩
#guard !extensionTimely ⟨2025, 3, 4⟩ ⟨2025, 5, 18⟩
-- Art. 7(13): Annex I update on 1 June 2027; status kept on 31 May 2030, not on 1 June 2030.
#guard keepsStatusAfterAnnexUpdate ⟨2027, 6, 1⟩ ⟨2030, 5, 31⟩
#guard !keepsStatusAfterAnnexUpdate ⟨2027, 6, 1⟩ ⟨2030, 6, 1⟩
-- Art. 8(1): recognised on 25 March 2025; reports due 25 March 2027 and 2029.
#guard progressReportDue ⟨2025, 3, 25⟩ 1 == ⟨2027, 3, 25⟩
#guard progressReportDue ⟨2025, 3, 25⟩ 2 == ⟨2029, 3, 25⟩

/-! ## Permit-granting (Arts. 11 and 12) -/

-- Art. 11(1)(a): extraction project acknowledged on 2 June 2025: 27 months, 2 September 2027.
#guard permitDeadline [] ⟨2025, 6, 2⟩ .extraction false 0 0 == ⟨2027, 9, 2⟩
-- Art. 11(4)(a): an extension of nine months is capped at six.
#guard permitDeadline [] ⟨2025, 6, 2⟩ .extraction false 9 0 == ⟨2028, 3, 2⟩
-- Art. 11(1)(b): a recycling plant: 15 months.
#guard permitDeadline [] ⟨2025, 6, 2⟩ .processingOrRecyclingOnly false 0 0 == ⟨2026, 9, 2⟩
-- Art. 11(2)(b), (4)(b): already in the process: 12 months plus three, the same date.
#guard permitDeadline [] ⟨2025, 6, 2⟩ .processingOrRecyclingOnly true 3 0 == ⟨2026, 9, 2⟩
-- Art. 11(8): 30 days of late EIA report are not counted; 2 October 2027 is a Saturday.
#guard permitDeadline [] ⟨2025, 6, 2⟩ .extraction false 0 30 == ⟨2027, 10, 4⟩
-- Art. 11(1), (4): the longest permitted durations.
#guard permitMonths .extraction false 6 == 33
#guard permitMonths .processingOrRecyclingOnly false 3 == 18
-- Art. 11(6): application received 10 January 2025, completeness by 24 February 2025.
#guard completenessAcknowledgementDue [] ⟨2025, 1, 10⟩ == ⟨2025, 2, 24⟩
-- Art. 11(7): acknowledged 31 January 2025, schedule by 28 February 2025.
#guard scheduleDue [] ⟨2025, 1, 31⟩ == ⟨2025, 2, 28⟩
-- Art. 11(9): additional information due 29 days after notification is too short.
#guard !additionalInformationDueLawful ⟨2025, 4, 1⟩ ⟨2025, 4, 30⟩
#guard additionalInformationDueLawful ⟨2025, 4, 1⟩ ⟨2025, 5, 1⟩
-- Art. 12(1), (6): scoping request within 30 days of recognition, unless already in process.
#guard scopingRequestDue [] ⟨2025, 3, 25⟩ false == some ⟨2025, 4, 24⟩
#guard scopingRequestDue [] ⟨2025, 3, 25⟩ true == none
-- Art. 12(5): consultation of 25 days is too short, 90 days too long without extension.
#guard !consultationLawful 25 0
#guard !consultationLawful 90 0
#guard consultationLawful 90 10
-- Art. 12(3), (4): 90 days, up to 110 with an extension.
#guard conclusionDays 0 == 90
#guard conclusionDays 30 == 110

/-! ## Monitoring and company risk preparedness (Arts. 20 to 25) -/

-- Art. 20(3): last stress test 1 March 2025; due again 1 March 2028.
#guard !stressTestDue ⟨2025, 3, 1⟩ ⟨2028, 2, 29⟩ false
#guard stressTestDue ⟨2025, 3, 1⟩ ⟨2028, 3, 1⟩ false
#guard stressTestDue ⟨2025, 3, 1⟩ ⟨2025, 9, 1⟩ true
-- Art. 21(2): trade secrets may be refused, with reasons.
#guard keyOperatorAnswer true true == .refuseWithReasons
#guard keyOperatorAnswer false true == .submit
-- Art. 23(1): draft benchmarks in 2026 and 2028.
#guard stockBenchmarkDue 1 == ⟨2028, 5, 24⟩
-- Art. 2(29): 2 000 employees and EUR 900 million turnover: large.
#guard isLargeCompany 2000 90000000000
-- Art. 2(29): EUR 150 million exactly is not "more than".
#guard !isLargeCompany 2000 15000000000
-- Art. 24(1): a battery maker of 3 000 staff using battery-grade lithium is identified.
def batteryMaker : Company := { employees := 3000, turnoverCents := 120000000000, usesStrategicRawMaterials := true, fields := [.batteries] }
#guard batteryMaker.identified
-- Art. 24(1): a large retailer outside the listed fields is not.
def retailer : Company := { employees := 30000, turnoverCents := 900000000000, usesStrategicRawMaterials := false, fields := [] }
#guard !retailer.identified
-- Art. 24(1): identification by 24 May 2025, or 12 months after a list update.
#guard identificationDue none == ⟨2025, 5, 24⟩
#guard identificationDue (some ⟨2027, 9, 1⟩) == ⟨2028, 9, 1⟩
-- Art. 24(2): assessment done 15 June 2025, next by 15 June 2028.
#guard nextRiskAssessmentDue ⟨2025, 6, 15⟩ == ⟨2028, 6, 15⟩
-- Art. 24(3): suppliers silent, the dashboard may be used.
#guard informationSource false == .dashboardOrPublic
-- Art. 24(4)-(6): mitigation if vulnerabilities; board report only if the State requires it.
#guard mustMitigate batteryMaker true
#guard !boardReportRequired batteryMaker false
#guard boardReportRequired batteryMaker true
-- Art. 25(6): a subsidiary controlled by a listed person is excluded.
#guard excludedFromJointPurchasing false true

/-! ## Circularity (Arts. 26 and 27) -/

-- Art. 26(1): implementing act in force 15 June 2025; programmes by 15 June 2027.
#guard circularityProgrammeDue ⟨2025, 6, 15⟩ == ⟨2027, 6, 15⟩
-- Art. 27(1), (3): an existing copper mine tailings facility: study by 24 November 2026.
def tailings : ExtractiveWasteOperator := { wasteManagementPlanRequired := true }
#guard tailings.assessmentTiming == some (.before ⟨2026, 11, 24⟩)
-- Art. 27(3): a new facility submits it with its waste management plan.
def newTailings : ExtractiveWasteOperator := { wasteManagementPlanRequired := true, newFacility := true }
#guard newTailings.assessmentTiming == some .withWasteManagementPlan
-- Art. 27(1): a quarry showing no recoverable critical raw materials is exempt.
def quarry : ExtractiveWasteOperator := { wasteManagementPlanRequired := true, noRecoverableCRM := true }
#guard quarry.assessmentTiming == none

/-! ## Permanent magnets (Arts. 28 and 29) -/

-- Fixtures: a wind generator with 600 kg of NdFeB, a dishwasher with a 40 g ferrite magnet, a
-- car with 1,5 kg of NdFeB in its traction motor, an e-bike with 0,3 kg NdFeB.
def windGen : Product := { kind := .windEnergyGenerator, magnets := [(.neodymiumIronBoron, 600000)] }
def dishwasherF : Product := { kind := .dishwasher, magnets := [(.ferrite, 40)] }
def car : Product := { kind := .motorVehicle, magnets := [(.neodymiumIronBoron, 1500)], allMagnetsInMotors := true }
def eBike : Product := { kind := .lightMeansOfTransport, magnets := [(.neodymiumIronBoron, 300)] }
def tank : Product := { kind := .motorVehicle, magnets := [(.samariumCobalt, 2000)], defenceOrSpace := true }
-- Art. 28(1): label format act in force 15 December 2025; labels from 15 December 2027.
#guard art28Date windGen (some ⟨2025, 12, 15⟩) == some ⟨2027, 12, 15⟩
#guard labelRequired windGen (some ⟨2025, 12, 15⟩) ⟨2027, 12, 15⟩
#guard !labelRequired windGen (some ⟨2025, 12, 15⟩) ⟨2027, 12, 14⟩
-- Art. 28(1): no implementing act in force, no obligation yet.
#guard !labelRequired windGen none ⟨2030, 1, 1⟩
-- Art. 28(10): cars only from 24 May 2029.
#guard art28Date car (some ⟨2025, 12, 15⟩) == some ⟨2029, 5, 24⟩
-- Art. 28(10): an e-bike (not category L) follows the general date.
#guard art28Date eBike (some ⟨2025, 12, 15⟩) == some ⟨2027, 12, 15⟩
-- Art. 28(1), (3): a ferrite dishwasher needs a label and a data carrier (ferrite is listed).
#guard labelContent dishwasherF == (true, [.ferrite])
#guard dataCarrierRequired dishwasherF (some ⟨2025, 12, 15⟩) ⟨2028, 1, 1⟩
-- Art. 28(1)(a): a product without magnets still bears a label saying so, no data carrier.
def plainMotor : Product := { kind := .electricMotor }
#guard labelContent plainMotor == (false, [])
#guard !dataCarrierRequired plainMotor (some ⟨2025, 12, 15⟩) ⟨2028, 1, 1⟩
-- Art. 28(5): the car's magnets are all in its motor.
#guard motorInformationSuffices car
-- Art. 28(7): placed 1 March 2028 with a 20-year lifetime: information until 1 March 2058.
#guard informationAvailableUntil ⟨2028, 3, 1⟩ 20 == ⟨2058, 3, 1⟩
-- Art. 28(9): a military vehicle is exempt.
#guard !labelRequired tank (some ⟨2025, 12, 15⟩) ⟨2030, 1, 1⟩
-- Art. 28(11)(c): a small series vehicle is excluded.
def smallSeriesCar : Product := { car with smallSeries := true }
#guard !labelRequired smallSeriesCar (some ⟨2025, 12, 15⟩) ⟨2030, 1, 1⟩
-- Art. 29(1): delegated act in force 1 September 2026; wind generators disclose from
-- 1 September 2028 (later than 24 May 2027).
#guard art29Date windGen (some ⟨2026, 9, 1⟩) == some ⟨2028, 9, 1⟩
#guard recycledContentDisclosureRequired windGen (some ⟨2026, 9, 1⟩) ⟨2028, 9, 1⟩
-- Art. 29(1): an early delegated act cannot advance the date before 24 May 2027.
#guard art29Date windGen (some ⟨2024, 12, 1⟩) == some ⟨2027, 5, 24⟩
-- Art. 29(6): cars five years after the delegated act.
#guard art29Date car (some ⟨2026, 9, 1⟩) == some ⟨2031, 9, 1⟩
-- Art. 29(1): 1,5 kg NdFeB in a car exceeds 0,2 kg; the dishwasher's ferrite does not count.
#guard relevantMagnetWeight car == 1500
#guard relevantMagnetWeight dishwasherF == 0
#guard !recycledContentDisclosureRequired dishwasherF (some ⟨2026, 9, 1⟩) ⟨2030, 1, 1⟩
-- Art. 29(1): an e-bike with exactly 0,2 kg is outside, with 0,3 kg inside.
def eBikeLight : Product := { eBike with magnets := [(.neodymiumIronBoron, 200)] }
#guard !eBikeLight.art29Applies
#guard eBike.art29Applies

/-! ## Certification, footprint and conformity (Arts. 30 to 33) -/

-- Art. 30(3): a scheme without site-level audits cannot be recognised.
#guard !(SchemePrerequisites.met { openMultiStakeholder := true, independentVerification := true, competentVerifiers := true, siteAuditReport := false })
-- Art. 30(7): 18 months to remedy is too long.
#guard !remedialPeriodLawful 18
-- Art. 31(6): refined cobalt sold as such needs a declaration; cobalt in a battery does not.
#guard footprintDeclarationRequired true false
#guard !footprintDeclarationRequired true true
-- Art. 32(2): a non-compliant magnet shown at a fair with a sign.
#guard mayShowAtTradeFair false true
-- Art. 33(2), (3): procedures.
#guard conformityProcedure false false == some .ecodesignAnnexIV
#guard conformityProcedure true false == some .art29Rules
#guard conformityProcedure true true == none

/-! ## Governance and dates (Arts. 36, 38, 45 and 49) -/

#guard boardVotes 27 == 27
#guard BoardMeeting.maxIntervalMonths .strategicProjects == 3
-- Art. 38(2): delegation until 24 June 2032, report by 24 September 2031.
#guard delegationEnd == ⟨2032, 6, 24⟩
#guard delegationReportDue == ⟨2031, 9, 24⟩
#guard objectionMonths true == 4
-- Art. 45(1): reports 2026, 2027, ...
#guard memberStateReportDue 1 == ⟨2027, 5, 24⟩
-- Art. 49: in force 23 May 2024; Arts. 40 and 41 from 24 May 2029.
#guard inForce == ⟨2024, 5, 23⟩
#guard applicationDate 41 == ⟨2029, 5, 24⟩
#guard applicationDate 28 == ⟨2024, 5, 23⟩

end EuLaw.InternalMarket.CriticalRawMaterialsTests
