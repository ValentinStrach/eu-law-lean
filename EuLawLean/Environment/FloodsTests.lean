import EuLawLean.Environment.Floods

/-! Tests for Directive 2007/60/EC (Floods Directive), original text 32007L0060. -/

namespace EuLaw.Environment.Floods

open EuLaw.Time

-- Arts. 17 and 18: entry into force on 26 November 2007, transposition before 26 November 2009.
#guard entryIntoForce == ⟨2007, 11, 26⟩
#guard transposedInTime ⟨2009, 11, 25⟩
#guard !transposedInTime ⟨2009, 11, 26⟩

-- Art. 2(1): definition of flood.
#guard isFlood true true .river false
#guard isFlood true true .mountainTorrent true
#guard isFlood true true .sewerage false
#guard !isFlood true true .sewerage true
#guard isFlood true true .other true
#guard !isFlood false true .river false

-- Art. 3(2): notification by 26 May 2010 only if the Member State used 3(2)(a) or (b).
#guard unitNotificationDue false false == none
#guard unitNotificationDue false true == some ⟨2010, 5, 26⟩
-- Three months from 30 November 2025 end on Saturday 28 February 2026, so on Monday 2 March.
#guard unitChangeDeadline [] ⟨2025, 11, 30⟩ == ⟨2026, 3, 2⟩

-- Arts. 4(4), 6(8), 7(5) and 14: the cycle.
#guard (List.range 4).map (cycleDeadline .assessment) == [⟨2011, 12, 22⟩, ⟨2018, 12, 22⟩, ⟨2024, 12, 22⟩, ⟨2030, 12, 22⟩]
#guard (List.range 4).map (cycleDeadline .maps) == [⟨2013, 12, 22⟩, ⟨2019, 12, 22⟩, ⟨2025, 12, 22⟩, ⟨2031, 12, 22⟩]
#guard (List.range 4).map (cycleDeadline .plans) == [⟨2015, 12, 22⟩, ⟨2021, 12, 22⟩, ⟨2027, 12, 22⟩, ⟨2033, 12, 22⟩]
#guard reviewDeadline .plans 1 == ⟨2027, 12, 22⟩
#guard mapsDeadline == ⟨2013, 12, 22⟩
#guard plansDeadline == ⟨2015, 12, 22⟩
-- A plan for the third cycle published on 20 December 2027 is on time; on 3 January 2028 it is late.
#guard onTime .plans 2 ⟨2027, 12, 20⟩
#guard !onTime .plans 2 ⟨2028, 1, 3⟩
#guard onTime .assessment 0 ⟨2011, 12, 22⟩
#guard climateChangeRequired .assessment && climateChangeRequired .plans && !climateChangeRequired .maps

-- Art. 15(1): three months after the dates; 22 March 2014 is a Saturday, so Monday 24 March.
#guard reportingDeadline [] .assessment 0 == ⟨2012, 3, 22⟩
#guard reportingDeadline [] .maps 0 == ⟨2014, 3, 24⟩
#guard reportingDeadline [] .plans 0 == ⟨2016, 3, 22⟩
-- 22 March 2020 is a Sunday: the maps review report is due on Monday 23 March 2020.
#guard reportingDeadline [] .maps 1 == ⟨2020, 3, 23⟩
-- Art. 15(2): Art. 13(1), (2), (3) decisions reported by 2011, 2013, 2015.
#guard art13DecisionReportDeadline .maps == ⟨2013, 12, 22⟩

-- Art. 16: Commission reports 2018, 2024.
#guard commissionReportDeadline 0 == ⟨2018, 12, 22⟩
#guard commissionReportDeadline 1 == ⟨2024, 12, 22⟩

-- Art. 11(1): formats should be adopted by 22 December 2009, 2011 and 2013.
#guard technicalFormatTarget .assessment == ⟨2009, 12, 22⟩
#guard technicalFormatTarget .plans == ⟨2013, 12, 22⟩

-- Art. 4(2): contents of the preliminary assessment.
def fullPfra : PreliminaryAssessment := ⟨true, true, true, true⟩
def pfraNoD : PreliminaryAssessment := ⟨true, true, true, false⟩
#guard fullPfra.complete true
#guard pfraNoD.complete false
#guard !pfraNoD.complete true
#guard !(PreliminaryAssessment.mk true false true true).complete false

-- Arts. 5, 6(1), 7(1): areas.
def riverArea : Area := ⟨true, false, false, false, false⟩
def danubeArea : Area := ⟨true, true, false, false, false⟩
def dykedCoast : Area := ⟨true, false, true, false, false⟩
def karstArea : Area := ⟨true, false, false, true, false⟩
def area13b : Area := ⟨false, false, false, false, true⟩
#guard riverArea.mapsRequired && riverArea.planRequired
#guard !riverArea.coordinationNeeded
#guard danubeArea.coordinationNeeded
#guard !area13b.mapsRequired && area13b.planRequired

-- Art. 6(3), 6(6), 6(7): scenarios.
#guard requiredScenarios riverArea false false == [.low, .medium]
#guard requiredScenarios riverArea false true == [.low, .medium, .high]
#guard requiredScenarios dykedCoast true true == [.low]
#guard requiredScenarios karstArea true false == [.low]
#guard requiredScenarios dykedCoast false false == [.low, .medium]
-- A limitation decision for an ordinary river area has no effect.
#guard requiredScenarios riverArea true false == [.low, .medium]

-- Art. 6(3)(b): the medium scenario needs a likely return period of at least 100 years.
#guard mediumReturnPeriodOk 100
#guard mediumReturnPeriodOk 200
#guard !mediumReturnPeriodOk 99

-- Art. 6(4): layers of a hazard map.
def lowLayer : HazardLayer := ⟨.low, true, true, false, some 1000⟩
def medLayer : HazardLayer := ⟨.medium, true, true, false, some 100⟩
def med50 : HazardLayer := ⟨.medium, true, true, false, some 50⟩
def medNoDepth : HazardLayer := ⟨.medium, true, false, false, some 100⟩
#guard hazardMapCompliant riverArea false false false [lowLayer, medLayer]
#guard !hazardMapCompliant riverArea false false false [lowLayer, med50]
#guard !hazardMapCompliant riverArea false false false [lowLayer, medNoDepth]
#guard !hazardMapCompliant riverArea false false false [lowLayer]
-- Velocity required where appropriate.
#guard !hazardMapCompliant riverArea false false true [lowLayer, medLayer]
-- Adequately protected coast with a limitation decision: the low scenario suffices.
#guard hazardMapCompliant dykedCoast true false false [lowLayer]
-- High scenario appropriate but missing.
#guard !hazardMapCompliant riverArea false true false [lowLayer, medLayer]

-- Art. 6(5): risk maps.
def riskLow : RiskLayer := ⟨.low, true, true, true, false⟩
def riskMed : RiskLayer := ⟨.medium, true, true, true, true⟩
def riskMedNoInhabitants : RiskLayer := ⟨.medium, false, true, true, true⟩
#guard riskMapCompliant riverArea false false [riskLow, riskMed]
#guard !riskMapCompliant riverArea false false [riskLow, riskMedNoInhabitants]
#guard riskMapCompliant karstArea true false [riskLow]

-- Art. 7(3), Annex: plan components.
#guard (requiredComponents 0 false).length == 7
#guard (requiredComponents 0 true).length == 8
#guard (requiredComponents 1 false).length == 11
#guard planComponentsComplete 0 false (partA false)
#guard !planComponentsComplete 1 false (partA false)
#guard planComponentsComplete 2 true (partA true ++ partB)
#guard (PlanFocus.mk true true true).complete
#guard !(PlanFocus.mk true true false).complete

-- Art. 7(4): solidarity.
#guard (Measure.mk false false false).allowed
#guard !(Measure.mk true false false).allowed
#guard (Measure.mk true true true).allowed

-- Art. 8: international districts.
#guard arrangementAcceptable .national .singlePlan false
#guard arrangementAcceptable .national .coordinatedSet false
#guard !arrangementAcceptable .internationalWithinUnion .nationalPart false
#guard arrangementAcceptable .internationalWithinUnion .nationalPart true
#guard arrangementAcceptable .internationalBeyondUnion .singlePlan false
#guard coordinationDuty .internationalBeyondUnion == .endeavour
#guard coordinationDuty .internationalWithinUnion == .ensure
#guard subBasinPlanRequired .internationalWithinUnion true
#guard !subBasinPlanRequired .internationalBeyondUnion false
#guard !subBasinPlanRequired .national true
-- Art. 8(5): six months from 15 January 2026 end on Wednesday 15 July 2026.
#guard commissionResponseDeadline [] ⟨2026, 1, 15⟩ == ⟨2026, 7, 15⟩

-- Art. 9: coincidence with the Water Framework Directive.
#guard cycleDeadline .maps 2 == WaterFramework.characterisationReview 2
#guard cycleDeadline .plans 0 == WaterFramework.planDeadline .general 1
#guard cycleDeadline .plans 3 == WaterFramework.planDeadline .general 4

-- Art. 10: public documents.
#guard (PublicDocuments.mk true true true true).complete
#guard !(PublicDocuments.mk true true false true).complete

-- Art. 13: transitional measures.
def earlyAssessment : EarlierWork := ⟨some ⟨2008, 3, 1⟩, true, none⟩
def notIdentified : EarlierWork := ⟨some ⟨2008, 3, 1⟩, false, none⟩
def lateDecision : EarlierWork := ⟨none, false, some ⟨2011, 1, 10⟩⟩
#guard mayOmitAssessment earlyAssessment
#guard !mayOmitAssessment notIdentified
#guard !mayOmitAssessment lateDecision
#guard !assessmentRequired earlyAssessment true
#guard assessmentRequired earlyAssessment false
#guard assessmentRequired lateDecision true
#guard existingMapsUsable ⟨2010, 12, 21⟩ true
#guard !existingMapsUsable ⟨2010, 12, 22⟩ true
#guard !existingPlanUsable ⟨2009, 5, 1⟩ false
#guard assessmentReviewDeadline earlyAssessment true 0 == ⟨2018, 12, 22⟩

end EuLaw.Environment.Floods
