import EuLawLean.Regional.ESFPlus

/-!
# Tests for Regulation (EU) 2021/1057 (ESF+)

Realistic scenarios; amounts in euros, percentages in basis points. Programme and allocation
figures are hypothetical and only illustrate the rules; whether a Member State is above the Union
average or a region borders Russia, Belarus or Ukraine is an input.
-/

namespace EuLaw.Regional.ESFPlus.Tests

open EuLaw.Time
open EuLaw.Regional.ESFPlus

/-! ## Dates (Arts. 41, 42) -/

#guard inForce == ⟨2021, 7, 1⟩
#guard easiApplies == ⟨2021, 1, 1⟩
#guard Amendment.step.inForce == ⟨2024, 3, 1⟩
#guard Amendment.restore.inForce == ⟨2024, 12, 24⟩
#guard Amendment.midTerm.inForce == ⟨2025, 9, 20⟩

/-! ## Definitions and objectives (Arts. 2, 4, 13) -/

-- a 9-person firm with EUR 1,8 million turnover and EUR 2,5 million balance sheet
#guard isMicroenterprise 9 1800000 2500000
#guard !isMicroenterpriseBoth 9 1800000 2500000
-- 10 employees is not "fewer than 10"
#guard !isMicroenterprise 10 500000 500000
-- participant leaving an operation on Monday 2 March 2026: immediate results until 30 March,
-- longer-term results measured on 2 September 2026
#guard Date.ofDays (immediateResultEnd ⟨2026, 3, 2⟩) == ⟨2026, 3, 30⟩
#guard longerTermResultDate ⟨2026, 3, 2⟩ == ⟨2026, 9, 2⟩
-- end of month: 31 August + 6 months is the last day of February
#guard longerTermResultDate ⟨2026, 8, 31⟩ == ⟨2027, 2, 28⟩
#guard SO.l.socialInclusion && SO.l.mostDeprived
#guard SO.f.childPoverty && !SO.f.socialInclusion
#guard !SO.m.general
#guard SO.g.skillsPriority && !SO.h.skillsPriority
-- temporary short-time work authorised from 1 April 2026 runs until 30 September 2027
#guard Date.ofDays (temporarySupportEnd ⟨2026, 4, 1⟩) == ⟨2027, 9, 30⟩

/-! ## Mid-term review (Art. 5a) -/

-- a regional programme of EUR 800 million covering a region on the Russian border, 12 %
-- reallocated to Art. 12c and 12d priorities, request of 15 November 2025
def eastern : Programme := ⟨800000000, 96000000, ⟨2025, 11, 15⟩, true, false, false, false⟩
#guard meetsThreshold eastern
#guard additionalPreFinancingBp eastern == 950
#guard ERDF.preFinancing (additionalPreFinancingBp eastern) 800000000 == 76000000
#guard countsAsPaidIn2025 eastern
#guard extended eastern
#guard eligibilityEnd eastern == ⟨2030, 12, 31⟩
#guard finalAccountingYear eastern == (⟨2030, 7, 1⟩, ⟨2031, 6, 30⟩)
#guard coFinancingUplift eastern
-- the same programme without the border: 1,5 %
#guard additionalPreFinancingBp { eastern with bordersRuByUa := false } == 150
-- a national programme covering a bordering region also covered by a regional programme: 1,5 %
#guard additionalPreFinancingBp { eastern with wholeTerritory := true } == 150
-- unless the bordering regions are only in national programmes: 9,5 %
#guard additionalPreFinancingBp
  { eastern with wholeTerritory := true, borderOnlyInNationalProgrammes := true } == 950
-- 9 % reallocated: no pre-financing, no extension
#guard additionalPreFinancingBp { eastern with reallocated := 72000000 } == 0
#guard eligibilityEnd { eastern with reallocated := 72000000 } == ⟨2029, 12, 31⟩
-- request filed in January 2026: extension yes, pre-financing and co-financing uplift no
#guard extended { eastern with submitted := ⟨2026, 1, 15⟩ }
#guard additionalPreFinancingBp { eastern with submitted := ⟨2026, 1, 15⟩ } == 0
#guard !coFinancingUplift { eastern with submitted := ⟨2026, 1, 15⟩ }
-- counting the reallocations of Art. 5a(2): disaster and pre-2025 water reallocations are left out
def reallocations : List Reallocation :=
  [⟨.esfDedicated, 50000000, ⟨2025, 12, 10⟩⟩, ⟨.erdfMidTerm, 30000000, ⟨2025, 12, 10⟩⟩,
   ⟨.stepBeforeReview, 10000000, ⟨2024, 6, 3⟩⟩, ⟨.erdfWater, 8000000, ⟨2024, 11, 5⟩⟩,
   ⟨.erdfWater, 6000000, ⟨2025, 2, 3⟩⟩, ⟨.disaster, 40000000, ⟨2025, 3, 1⟩⟩,
   ⟨.other, 5000000, ⟨2025, 12, 10⟩⟩]
#guard countedReallocations reallocations == 96000000

/-! ## Thematic concentration (Arts. 7, 9, 10, 11) -/

-- a Member State with EUR 1 billion ESF+ resources, above the average for both child poverty
-- and NEETs; EUR 40 million technical assistance and EUR 60 million Art. 12c priorities leave a
-- base of EUR 900 million
def ms : Concentration :=
  ⟨1000000000, 40000000, 0, 60000000, 50000000, 230000000, 27000000, 0, 120000000, true, true⟩
#guard ms.base == 900000000
#guard ms.complies
-- 25,6 % of the base for social inclusion, but only 23,96 % if the Art. 12c priorities were
-- put back in the base (EUR 960 million)
#guard !atLeast 2500 ms.socialInclusion 960000000
-- excluded amounts above the resources: not well formed, hence not compliant
#guard !(⟨100, 60, 30, 20, 0, 0, 0, 0, 0, true, true⟩ : Concentration).complies
-- 11,1 % youth: fails with the NEET condition, fine without it
#guard !({ ms with youth := 100000000 } : Concentration).complies
#guard ({ ms with youth := 100000000, neetAboveAverage := false } : Concentration).complies
-- most deprived 2,9 %: fails Art. 7(5)
#guard !({ ms with deprivedM := 26000000 } : Concentration).deprivedOk
-- point (l) used for the most deprived in a duly justified case counts for Art. 7(5)
#guard ({ ms with deprivedM := 20000000, deprivedL := 7000000 } : Concentration).deprivedOk
-- an outermost region with EUR 120 million, NEET condition met, 15 million for youth
#guard outermostYouthOk 15000000 120000000 true
#guard !outermostYouthOk 14000000 120000000 true
-- Art. 9(2): 0,25 % capacity building of EUR 1 billion is EUR 2,5 million
#guard capacityBuildingOk 2500000 1000000000 true
#guard !capacityBuildingOk 2499999 1000000000 true
#guard capacityBuildingOk 0 1000000000 false
#guard youthPriorityOk [.a, .f]
#guard !youthPriorityOk [.f, .l]
#guard !youthPriorityOk [.a, .h]
#guard mostDeprivedPriorityOk [.m]
#guard mostDeprivedPriorityOk [.l, .m]
#guard !mostDeprivedPriorityOk [.k, .m]

/-! ## Dedicated priorities (Arts. 12a to 12d) -/

#guard stepPreFinancingBp ⟨2025, 3, 31⟩ == 3000
#guard stepPreFinancingBp ⟨2025, 4, 1⟩ == 2000
#guard stepPreFinancingBp ⟨2026, 1, 2⟩ == 0
#guard skillsPreFinancingBp ⟨2025, 12, 31⟩ == 2000
-- decision of Monday 3 November 2025: payment by 2 January 2026
#guard Date.ofDays (preFinancingPaymentDue ⟨2025, 11, 3⟩) == ⟨2026, 1, 2⟩
-- floods of 14 September 2024 above the Solidarity Fund thresholds
def floods : Disaster := ⟨⟨2024, 9, 14⟩, true, none⟩
#guard disasterQualifies floods
#guard Date.ofDays (disasterSubmissionDeadline floods) == ⟨2025, 6, 25⟩
-- wildfire of 10 March 2025 below the thresholds: recognition within 12 weeks (by 2 June)
def fire : Disaster := ⟨⟨2025, 3, 10⟩, false, some ⟨2025, 5, 20⟩⟩
#guard disasterQualifies fire
#guard !disasterQualifies { fire with recognised := some ⟨2025, 6, 20⟩ }
#guard !disasterQualifies { fire with recognised := none }
#guard Date.ofDays (disasterSubmissionDeadline fire) == ⟨2025, 9, 10⟩
-- Art. 3(4) of Regulation 1182/71: a disaster on Saturday 14 June 2025 gives a deadline on
-- Sunday 14 December 2025, moved to Monday 15 December
def storm : Disaster := ⟨⟨2025, 6, 14⟩, true, none⟩
#guard Date.ofDays (disasterSubmissionDeadline storm) == ⟨2025, 12, 14⟩
#guard Date.ofDays (disasterSubmissionDeadlineWorking [] storm) == ⟨2025, 12, 15⟩
-- a landslide on Saturday 15 March 2025 recognised on Monday 9 June: the 12 weeks end on
-- Saturday 7 June, so the recognition is in time only with Art. 3(4); where Whit Monday 9 June
-- is a public holiday, even a recognition on Tuesday 10 June is in time
def landslide : Disaster := ⟨⟨2025, 3, 15⟩, false, some ⟨2025, 6, 9⟩⟩
#guard !disasterQualifies landslide
#guard disasterQualifiesWorking [] landslide
#guard disasterQualifiesWorking [⟨2025, 6, 9⟩] { landslide with recognised := some ⟨2025, 6, 10⟩ }
#guard !disasterQualifiesWorking [] { landslide with recognised := some ⟨2025, 6, 10⟩ }
-- a storm in January 2026 is outside the window
#guard !disasterQualifies ⟨⟨2026, 1, 20⟩, true, none⟩
-- food without accompanying measures after the fire: until 10 September 2025
#guard !accompanyingRequired (some fire) ⟨2025, 5, 1⟩
#guard !accompanyingRequired (some fire) ⟨2025, 9, 10⟩
#guard accompanyingRequired (some fire) ⟨2025, 9, 11⟩
-- a delivery before the fire is not a response to it
#guard accompanyingRequired (some fire) ⟨2025, 1, 5⟩
#guard !accompanyingRequired (some fire) ⟨2025, 3, 10⟩
#guard Date.ofDays (disasterTemporaryEnd fire) == ⟨2026, 9, 10⟩
-- shared 10 % ceiling on an initial ESF+ and ERDF allocation of EUR 2 billion
#guard disasterCeilingOk 80000000 120000000 2000000000
#guard !disasterCeilingOk 80000001 120000000 2000000000
#guard ERDF.preFinancing disasterPreFinancingBp 80000000 == 20000000
#guard disasterDeclarable 1000000 150000 == 850000
#guard completedOperationSelectable floods
-- an event in the window that is neither above the thresholds nor recognised is no disaster
#guard !completedOperationSelectable ⟨⟨2025, 3, 10⟩, false, none⟩
#guard !operationDataPublished true true

/-! ## Co-financing -/

#guard maxRateBp false .general .moreDeveloped == 4000
#guard maxRateBp false .mostDeprived .moreDeveloped == 9000
#guard maxRateBp false .socialInnovation .transition == 9500
#guard maxRateBp false .step .moreDeveloped == 10000
#guard maxRateBp false .disaster .lessDeveloped == 9500
#guard maxRateBp false .civilDefence .transition == 7000
#guard maxRateBp false .decarbonisation .lessDeveloped == 9500
-- in a bordering programme meeting the threshold
#guard maxRateBp (coFinancingUplift eastern) .general .transition == 7000
#guard maxRateBp (coFinancingUplift eastern) .civilDefence .transition == 8000
#guard maxRateBpSingle (coFinancingUplift eastern) .civilDefence .transition == 7000
-- Art. 10 in a bordering programme: 100 % if Art. 5a(8) raises the 90 %, 90 % otherwise
#guard maxRateBp (coFinancingUplift eastern) .mostDeprived .moreDeveloped == 10000
#guard maxRateBpSingle (coFinancingUplift eastern) .mostDeprived .moreDeveloped == 9000
#guard maxRateBpSingle (coFinancingUplift eastern) .general .transition == 7000
-- Art. 14(4): 95 % on EUR 50 million of EUR 1 billion is fine, on EUR 60 million not
#guard innovationCapOk 50000000 1000000000
#guard !innovationCapOk 60000000 1000000000

/-! ## Material deprivation (Arts. 16, 21, 22, 23, 24) -/

#guard !generalCostEligible .landRealEstateInfrastructure true
#guard generalCostEligible .equipment true
#guard !generalCostEligible .equipment false
#guard inKindEligible 12000 10000 == 10000
#guard distributionOk 0 && !distributionOk 1
-- EUR 1 million of food purchased, flat rates, EUR 5 000 of donation logistics
def food : FoodCosts := ⟨1000000, 0, false, none, 0, 5000, true⟩
#guard food.transport == 10000
#guard food.administrative == 70000
#guard food.accompanying == 70000
#guard food.eligible == 1155000
-- EUR 100 000 of point (a) cut for a procurement breach: (c) and (e) unchanged
#guard ({ food with reduction := 100000 } : FoodCosts).eligible == 1054000
-- transport already in the purchase price, and EUR 200 000 of intervention stock food
#guard ({ food with transportInPurchase := true, interventionFood := 200000 } : FoodCosts).eligible ==
  1000000 + 84000 + 5000 + 70000
-- disaster delivery under Art. 12b(5) without accompanying measures: no point (e)
#guard ({ food with transportInPurchase := true, donations := 0, accompanyingMeasures := false } :
  FoodCosts).eligible == 1070000
#guard surveyReports == [⟨2025, 6, 30⟩, ⟨2028, 6, 30⟩]
#guard !endRecipientControlAllowed false

/-! ## EaSI and final provisions (Arts. 27, 29, 34, 37, 39, 41) -/

#guard entityEligible .associatedThird false
#guard entityEligible .listedThird true && !entityEligible .listedThird false
#guard !entityEligible .otherThird true
#guard bearsOwnCost .listedThird && bearsOwnCost .otherThird && !bearsOwnCost .associatedThird
#guard !otherAgreementOk true true false true
-- delegated act notified on 15 January 2027: objection until 15 March, or 15 May if extended
#guard Date.ofDays (objectionEnd ⟨2027, 1, 15⟩ false) == ⟨2027, 3, 15⟩
#guard Date.ofDays (objectionEnd ⟨2027, 1, 15⟩ true) == ⟨2027, 5, 15⟩
-- 27 votes cast: 14 needed
#guard opinionAdopted 14 27 && !opinionAdopted 13 27
#guard midTermEvaluation < finalEvaluation
#guard easiCostEligibleFrom true ⟨2021, 3, 1⟩ ⟨2021, 9, 1⟩
#guard !easiCostEligibleFrom false ⟨2021, 3, 1⟩ ⟨2021, 9, 1⟩
#guard !easiCostEligibleFrom true ⟨2020, 12, 1⟩ ⟨2021, 9, 1⟩

/-! ## Strands, principles and programming (Arts. 1, 3, 6, 8, 12, 14, 16, 28, 30) -/

#guard Strand.sharedManagement.modes == [.shared]
#guard Strand.easi.modes.contains .indirect && !Strand.easi.modes.contains .shared
#guard Strand.easi.hasOperationalObjectives && !Strand.sharedManagement.hasOperationalObjectives
#guard Strand.easi.envelope == 675731573
#guard FundingForm.blending.underInvestEURules && !FundingForm.grant.underInvestEURules
#guard FundingForm.grant.externalExpertsAllowed && !FundingForm.procurement.externalExpertsAllowed
#guard Ground.all.length == 6
#guard easiHorizontalDuty .evaluation
#guard targetedActionOk true true && !targetedActionOk true false
#guard charterOk true true && !charterOk true false
#guard complaintChannels.length == 2
#guard appropriateAmount 1 && !appropriateAmount 0
-- country-specific recommendations under two objectives and one multi-fund priority
#guard csrProgrammingOk [.a, .e] 1
#guard !csrProgrammingOk [] 1 && !csrProgrammingOk [.a] 0
#guard innovationProgrammingOk [[.b, .h]]
#guard !innovationProgrammingOk []
#guard additionalAllocationObjectiveOk .m
#guard staffCostEligible false true && !staffCostEligible false false

/-! ## Indicators (Arts. 17, 23, 32) -/

#guard indicatorAnnex .a false == .annexI
#guard indicatorAnnex .l false == .annexI
#guard indicatorAnnex .l true == .annexII
#guard indicatorAnnex .m false == .annexIII
#guard easiIndicatorAnnex == .annexIV
-- 1 200 participants by 2024 and 5 000 by 2029, from a zero baseline
#guard outputIndicatorOk ⟨0, 1200, 5000⟩
#guard !outputIndicatorOk ⟨300, 1200, 5000⟩
#guard !outputIndicatorOk ⟨0, 5000, 1200⟩
#guard resultTargetFormOk true .percentage && !resultTargetFormOk true .qualitative
#guard resultTargetFormOk false .qualitative
#guard !participantDataTransmissible false
#guard referenceValuesOk true

/-! ## Material deprivation principles (Arts. 19, 20, 22(2)) -/

-- food parcels handed out directly
#guard (⟨true, true, false, false, true⟩ : Delivery).ok
-- electronic cards usable only for food and hygiene goods
#guard (⟨true, true, true, true, true⟩ : Delivery).ok
-- a card that also buys anything else, or aid replacing a social benefit
#guard !(⟨true, true, true, false, true⟩ : Delivery).ok
#guard !(⟨true, true, false, false, false⟩ : Delivery).ok
#guard interventionProductsOk true true && !interventionProductsOk true false
#guard availableWithProceeds 2000000 150000 == 2150000
#guard priorityContentOk true true true false false
#guard !priorityContentOk true true true true false
#guard priorityContentOk true true true true true
#guard voucherCostsUnderTechnicalAssistance true false
#guard !voucherCostsUnderTechnicalAssistance false false

/-! ## EaSI strand (Arts. 25, 26, 29, 31, 33, 35, 36) and committees (Arts. 38, 39, 41) -/

#guard OperationalObjective.all.length == 10
#guard transnationalObjective == .i
#guard ActionCategory.analytical.listed == 3
#guard actionEligible .capacityBuilding true && !actionEligible .capacityBuilding false
-- an EEA EFTA State with an agreement; a candidate country without one
#guard participationOk .eeaEfta true false false false false
#guard !participationOk .candidate false true true true true
-- another third country whose agreement would give it a say on the strand
#guard !participationOk .other true true true false true
#guard participationOk .other true true true true true
#guard contributionsAssignedRevenue .other && !contributionsAssignedRevenue .eeaEfta
#guard workProgrammeOk true true false false true
#guard !workProgrammeOk true true true false true
#guard !workProgrammeOk true true true true false
#guard thirdCountryAccessOk [.olaf, .courtOfAuditors, .authorisingOfficer]
#guard !thirdCountryAccessOk [.authorisingOfficer, .courtOfAuditors]
#guard auditCountsForAssurance false
#guard visibilityOk true true && !visibilityOk true false
#guard corporateCommunicationOk true
-- the survey model goes through the advisory procedure: adoptable even if every member votes
-- against
#guard surveyModelOutcome [(1, .against), (2, .against)] == .mayAdopt
-- 27 Member States and four Union-level organisations (a hypothetical number)
#guard committeeSize 27 4 == 85
#guard workingGroupsOk 1 1 && !workingGroupsOk 2 0
#guard consultsEasiWorkingGroup .easiWorkProgramme && !consultsEasiWorkingGroup .technicalAssistanceUse
#guard transitionAssistanceCovered
#guard isCrossBorderPartnership 2 && !isCrossBorderPartnership 1

end EuLaw.Regional.ESFPlus.Tests
