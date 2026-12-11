import EuLawLean.Climate.ClimateLaw

/-!
# European Climate Law (Regulation (EU) 2021/1119): tests

Concrete checks of all fourteen articles using stylised Union and Member State scenarios,
including the 2026/667 amendments for the 2040 target, biennial reporting and natural-removals
shortfall limits.
-/

namespace EuLaw.Climate.ClimateLaw.Tests

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Institutions
open EuLaw.Climate.ClimateLaw

/-! ## Art. 1 and Art. 2: Scope and 2050 climate neutrality -/

#guard allGreenhouseGases.length == 7
#guard inScope ⟨true, true, .co2⟩
#guard !inScope ⟨false, true, .ch4⟩
#guard !inScope ⟨true, false, .n2o⟩

#guard climateNeutralityYear == 2050
#guard isClimateNeutral 280000000 300000000
#guard isNetNegative 280000000 300000000
#guard isClimateNeutral 250000000 250000000
#guard !isNetNegative 250000000 250000000
#guard !isClimateNeutral 310000000 300000000
#guard satisfiesArt2_2 ⟨true, true, true, true⟩
#guard !satisfiesArt2_2 ⟨true, true, false, true⟩

/-! ## Art. 3 and Art. 12: Advisory Board composition and national bodies -/

#guard allAdvisoryBoardTasks.length == 5
#guard meetsArt3_3 ⟨true, true, true⟩
#guard nationalBodyCompliant ⟨false, false⟩
#guard !nationalBodyCompliant ⟨true, false⟩
#guard nationalBodyCompliant ⟨true, true⟩

#guard maxMemberYears == 8

/-- Valid 15-member Advisory Board spanning 8 distinct Member States (7 pairs + 1 single). -/
def validBoard : List MemberState :=
  [.germany, .germany, .france, .france, .italy, .italy, .spain, .spain,
   .poland, .poland, .netherlands, .netherlands, .belgium, .belgium, .sweden]

#guard boardCompositionValid validBoard
#guard (representedStates validBoard).length == 8
#guard advisoryBoardGovernanceValid ⟨validBoard, 4, 2, true, true, true, true, true⟩

-- A 14-member board or a board with 3 members from the same Member State is invalid.
#guard !boardCompositionValid validBoard.tail
#guard !boardCompositionValid
  [.germany, .germany, .germany, .france, .italy, .spain, .poland, .netherlands,
   .belgium, .sweden, .denmark, .finland, .ireland, .austria, .greece]

/-! ## Art. 4: 2030 and 2040 targets, removals cap, international credits, biennial reports -/

-- 2030 target (Art. 4(1)): stylised 4 800 Mt CO2e 1990 baseline -> ceiling 2 160 Mt CO2e.
#guard creditedRemovals2030 200000000 == 200000000
#guard creditedRemovals2030 310000000 == 225000000
#guard countedNet2030 2380000000 310000000 == 2155000000
#guard meets2030Target 4800000000 2380000000 310000000
-- 2 450 Mt gross with 310 Mt removals gives 2 140 Mt uncapped, but 2 225 Mt after the 225 Mt cap.
#guard !meets2030Target 4800000000 2450000000 310000000
#guard review2030Deadline == ⟨2021, 6, 30⟩
#guard legislativeCorrectiveActionNeeded false

-- 2040 target (Art. 4(3) and Art. 4(5)(a), Regulation 2026/667): 4 800 Mt 1990 baseline.
-- Pure 90 % domestic reduction (480 Mt net, 0 international credits): compliant.
#guard meets2040Target 4800000000 480000000 0
-- 85 % domestic reduction (720 Mt net) plus 5 % international credits (240 Mt): compliant.
#guard maxIntlCredits2040 4800000000 == 240000000
#guard meets2040Target 4800000000 720000000 240000000
#guard meets2040DomesticFloor 4800000000 720000000
-- 84 % domestic reduction (768 Mt net) fails even with 350 Mt international credits (capped at 240 Mt).
#guard !meets2040Target 4800000000 768000000 350000000
#guard !meets2040DomesticFloor 4800000000 768000000
-- No international credit contribution before 2036; 2031-2035 is pilot period only.
#guard intlCreditPeriod 2030 == .prePilot
#guard intlCreditPeriod 2033 == .pilotMayBeConsidered
#guard intlCreditPeriod 2036 == .contributionFrom2036
#guard creditedIntl2040 2035 4800000000 200000000 == 0
#guard creditedIntl2040 2036 4800000000 200000000 == 200000000
#guard allArt4_5Elements.length == 20
#guard satisfiesCreditSafeguards ⟨true, true, true, true, true, true, true, true, true, true, true⟩

-- Art. 4(8): biennial implementation reports from 6 March 2027.
#guard biennialImplementationReportDate 0 == ⟨2027, 3, 6⟩
#guard biennialImplementationReportDate 1 == ⟨2029, 3, 6⟩
#guard biennialImplementationReportDate 2 == ⟨2031, 3, 6⟩

/-! ## Arts. 5, 6 and 7: Adaptation, five-year assessments, and recommendations -/

#guard physicalRiskGuidelinesDeadline == ⟨2022, 7, 30⟩
#guard satisfiesUnionAdaptationDuty ⟨true, true, true, true, true⟩
#guard satisfiesArt5_4 ⟨true, true, true, true, true, true, true, true⟩

#guard fiveYearAssessmentDeadline 0 == ⟨2023, 9, 30⟩
#guard fiveYearAssessmentDeadline 1 == ⟨2028, 9, 30⟩
#guard fiveYearAssessmentDeadline 2 == ⟨2033, 9, 30⟩

#guard !unionActionRequired ⟨true, true, true, true⟩
#guard unionActionRequired ⟨true, true, false, true⟩
#guard draftMeasureCompliant ⟨true, true, true, true, true, true, true, false⟩
#guard draftMeasureCompliant ⟨true, true, true, true, true, true, false, true⟩
#guard !draftMeasureCompliant ⟨true, true, true, true, true, true, false, false⟩

-- Art. 7(2) and (3): recommendation issued in 2028, received 1 October 2028.
-- Six months later is Sunday 1 April 2029 -> Regulation 1182/71 rolls over to Monday 2 April 2029.
#guard mayIssueRecommendation ⟨true, false, true⟩
#guard Date.weekday ⟨2029, 4, 1⟩ == .sunday
#guard memberStateNotificationDeadline [] ⟨2028, 10, 1⟩ == ⟨2029, 4, 2⟩
-- If Easter Monday falls on 2 April 2029 as a Member State holiday, it rolls to Tuesday 3 April 2029.
#guard memberStateNotificationDeadline [⟨2029, 4, 2⟩] ⟨2028, 10, 1⟩ == ⟨2029, 4, 3⟩
#guard memberStateProgressReportYear 2028 == 2029
#guard followUpCompliant ⟨true, true, true, false, true, true⟩
#guard !followUpCompliant ⟨true, true, true, false, false, true⟩

/-! ## Art. 8: Linear trajectories and evidence sources -/

#guard assessmentTrajectoryRegime 0 == .twoSegment2030_2040_2050
#guard assessmentTrajectoryRegime 1 == .twoSegment2030_2040_2050
#guard assessmentTrajectoryRegime 2 == .post2040Segment

#guard trajectoryBp 2030 == 4500
#guard trajectoryBp 2035 == 2750
#guard trajectoryBp 2040 == 1000
#guard trajectoryBp 2045 == 500
#guard trajectoryBp 2050 == 0
-- Pre-2026 single linear trajectory gave 22.5 % in 2040 vs 10.0 % after Regulation 2026/667.
#guard pre2026TrajectoryBp 2040 == 2250
#guard pre2026TrajectoryBp 2040 - trajectoryBp 2040 == 1250
#guard allAssessmentEvidenceSources.length == 5
#guard eeaAssistsAssessments true

/-! ## Arts. 9, 10 and 11: Public participation, roadmaps, and global stocktake review -/

#guard satisfiesArt9 ⟨true, true, true, true⟩
#guard sectoralRoadmapCompliant ⟨false, false, false, false⟩
#guard sectoralRoadmapCompliant ⟨true, true, true, true⟩
#guard !sectoralRoadmapCompliant ⟨true, false, true, true⟩

-- Six months from 12 December 2028 (Tuesday) is 12 June 2029 (Tuesday).
#guard stocktakeReviewDeadline [] ⟨2028, 12, 12⟩ == ⟨2029, 6, 12⟩
#guard allReviewFactors.length == 9
-- Art. 11(g): expected 2040 net removals 300 Mt, actual 260 Mt -> max 40 Mt adjustment.
#guard naturalRemovalsShortfall 300000000 260000000 == 40000000
#guard shortfallAdjustmentLawful 300000000 260000000 40000000 false
#guard !shortfallAdjustmentLawful 300000000 260000000 45000000 false
#guard !shortfallAdjustmentLawful 300000000 260000000 20000000 true

/-! ## Art. 13 and Art. 14: Governance amendments and entry into force -/

#guard allGovernanceAmendments.length == 11
#guard projectionYears 2026 == [2030, 2035, 2040, 2045, 2050, 2055]
#guard projectionYears 2030 == [2035, 2040, 2045, 2050, 2055, 2060]
#guard longTermStrategyHorizonYears == 30
#guard longTermStrategyUpdateYears == 5
#guard longTermStrategyDeadline 0 == ⟨2020, 1, 1⟩
#guard longTermStrategyDeadline 1 == ⟨2029, 1, 1⟩
#guard longTermStrategyDeadline 2 == ⟨2039, 1, 1⟩

example : entryIntoForceDate = ⟨2021, 7, 29⟩ := by decide
example : reg2026_667EntryIntoForceDate = ⟨2026, 4, 7⟩ := by decide
#guard bindingAndDirectlyApplicable

end EuLaw.Climate.ClimateLaw.Tests
