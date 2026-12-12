import EuLawLean.Environment.NatureRestoration

/-! Tests for Regulation (EU) 2024/1991 on nature restoration (original text 32024R1991, no
amendments recorded). -/

namespace EuLaw.Environment.NatureRestoration

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

-- Art. 28: published 29 July 2024, in force 18 August 2024.
#guard entryIntoForce == ⟨2024, 8, 18⟩

-- Art. 1(2): the Union target of 20 % of land and 20 % of sea areas by 2030.
#guard unionTarget2030Met 2000 2100
#guard !unionTarget2030Met 1999 2500

-- Art. 2: scope.
#guard inScope (some .coastalWaters) true
#guard inScope (some .maritimeJurisdiction) true
#guard !inScope none true
#guard !inScope (some .territory) false

-- Art. 3(11), (17) to (19).
#guard veryCommonAndWidespread 2 10001
#guard !veryCommonAndWidespread 2 10000
#guard !veryCommonAndWidespread 1 50000
#guard classifyLAU 6000 9000 == .city
#guard classifyLAU 5000 0 == .city
#guard classifyLAU 4000 6000 == .townsAndSuburbs
#guard classifyLAU 4000 4000 == .other
#guard certainlyPeriUrban 1000 true
#guard !certainlyPeriUrban 1001 true

-- Art. 4(1)(a): 30 % of the total area not in good condition by 2030 (1 800 of 6 000 ha).
def landGroups : List GroupArea := [⟨1000, 350⟩, ⟨2000, 500⟩, ⟨3000, 950⟩]
#guard improvementMet .y2030 landGroups
-- Art. 4(1)(b): the same figures miss the 2040 per-group target.
#guard !improvementMet .y2040 landGroups
#guard improvementMet .y2040 [⟨1000, 600⟩, ⟨2000, 1200⟩]
#guard !improvementMet .y2040 [⟨1000, 600⟩, ⟨2000, 1199⟩]
#guard improvementMet .y2050 [⟨1000, 900⟩]
#guard !improvementMet .y2050 [⟨1000, 899⟩]
-- Art. 4(1), second subparagraph: Natura 2000 priority until 2030.
#guard natura2000Priority 2030
#guard !natura2000Priority 2031

-- Art. 4(2): exclusion of a very common habitat type covering more than 3 % of the territory.
#guard art4_2ExclusionAllowed 3 50000 450 true true
#guard !art4_2ExclusionAllowed 3 50000 300 true true
#guard !art4_2ExclusionAllowed 3 50000 450 false true
#guard !art4_2ExclusionAllowed 3 50000 450 true false
-- With 80 % chosen on 900 ha: 240 ha by 2030, 480 by 2040, 720 by 2050.
#guard art4_2Met 8000 .y2030 ⟨900, 240⟩
#guard !art4_2Met 8000 .y2030 ⟨900, 239⟩
#guard art4_2Met 8000 .y2040 ⟨900, 480⟩
#guard art4_2Met 8000 .y2050 ⟨900, 720⟩
#guard !art4_2Met 8000 .y2050 ⟨900, 719⟩
-- A percentage below 80 % is not allowed.
#guard !art4_2Met 7000 .y2050 ⟨900, 900⟩

-- Art. 4(4): re-establishment on 30 %, 60 % and 100 % of the additional surface.
#guard reestablishMet none .y2030 1000 300
#guard reestablishMet none .y2040 1000 600
#guard reestablishMet none .y2050 1000 1000
#guard !reestablishMet none .y2050 1000 999
-- Art. 4(5): a lower 2050 percentage of 90 %: 900 ha by 2050, 270 ha by 2030.
#guard reestablishMet (some 9000) .y2050 1000 900
#guard reestablishMet (some 9000) .y2030 1000 270
#guard !reestablishMet (some 9000) .y2030 1000 269
-- Below 90 % is not allowed.
#guard !reestablishMet (some 8900) .y2050 1000 1000

-- Art. 4(9) and Art. 5(7): knowledge of condition.
#guard conditionKnownBp .annexI .y2030 == 9000
#guard conditionKnownBp .annexI .y2040 == 10000
#guard conditionKnownBp .marine1to6 .y2030 == 5000
#guard conditionKnownBp .marine7 .y2030 == 0
#guard conditionKnownBp .marine7 .y2040 == 5000
#guard conditionKnownBp .marine7 .y2050 == 10000

-- Art. 14(2): known areas only for 2030, plus areas to be known for 2040 and 2050.
#guard quantifiedNotGood .y2030 800 200 == 800
#guard quantifiedNotGood .y2040 800 200 == 1000

-- Art. 5(1)(c) and (d): group 7 with a 60 % percentage set by the Member State.
#guard marine7Met 6000 .y2030 ⟨1000, 0⟩
#guard marine7Met 6000 .y2040 ⟨1000, 400⟩
#guard !marine7Met 6000 .y2040 ⟨1000, 399⟩
#guard marine7Met 6000 .y2050 ⟨1000, 600⟩
#guard !marine7Met 6000 .y2050 ⟨1000, 599⟩
#guard art5_1Met .y2030 [⟨1000, 300⟩, ⟨500, 150⟩] 6000 ⟨1000, 0⟩
#guard !art5_1Met .y2040 [⟨1000, 600⟩] 6000 ⟨1000, 0⟩

-- Arts. 4(14) to (16), 6 and 7: non-deterioration.
def wadden : Natura2000.Site :=
  { name := "Wadden Sea SAC", status := .sac, hostsPriority := false, objectivesAdopted := true }
def proposedSite : Natura2000.Site :=
  { name := "Proposed SCI", status := .proposedSCI, hostsPriority := false, objectivesAdopted := false }
def noOptions : NationalOptions := ⟨false, false, false⟩
def allOptions : NationalOptions := ⟨true, true, true⟩
def windFarm : Plan := ⟨.renewable, false, false, false, true, false⟩
def restrictedWind : Plan := ⟨.renewable, false, false, false, true, true⟩
def depot : Plan := ⟨.defence, false, false, false, false, false⟩
def bypass : Plan := ⟨.other, true, true, false, false, false⟩
def bypassWithAlternative : Plan := ⟨.other, true, false, false, false, false⟩
def okDerogation : Natura2000.Derogation :=
  { noAlternative := true, reasons := [.otherIROPI], commissionOpinion := false,
    compensatoryMeasures := true, damageIdentifiedByAssessment := true }
def det (g : Ground) (p : Plan) : Deterioration := ⟨g, p, okDerogation⟩

-- Force majeure and climate transformation excuse everywhere.
#guard excused noOptions none (det .forceMajeure bypass)
#guard excused noOptions (some wadden) (det .climateTransformation bypass)
-- Overriding public interest: outside only, and only without less damaging alternatives.
#guard excused noOptions none (det .overridingPublicInterest bypass)
#guard !excused noOptions none (det .overridingPublicInterest bypassWithAlternative)
#guard !excused noOptions (some wadden) (det .overridingPublicInterest bypass)
-- Art. 6(1): wind farm with an EIA, exemption used; not without the exemption, nor where restricted.
#guard excused allOptions none (det .overridingPublicInterest windFarm)
#guard !excused noOptions none (det .overridingPublicInterest windFarm)
#guard !excused allOptions none (det .overridingPublicInterest restrictedWind)
-- Art. 7(2): defence only if the Member State opts in, and then mitigation is required.
#guard excused allOptions none (det .overridingPublicInterest depot)
#guard !excused noOptions none (det .overridingPublicInterest depot)
#guard defenceMitigationRequired allOptions depot
#guard !defenceMitigationRequired noOptions depot
-- Third countries: outside only. A proposed SCI is not in the Natura 2000 network.
#guard excused noOptions none (det .thirdCountry bypass)
#guard !excused noOptions (some wadden) (det .thirdCountry bypass)
#guard excused noOptions (some proposedSite) (det .thirdCountry bypass)
-- Art. 4(16)(c): an Art. 6(4) authorisation inside a site.
#guard excused noOptions (some wadden) (det .habitatsArt6_4 bypass)
#guard !excused noOptions (some { wadden with objectivesAdopted := false }) (det .habitatsArt6_4 bypass)
#guard !excused noOptions none (det .habitatsArt6_4 bypass)

-- Art. 4(13): notification by 19 February 2025.
#guard art4_13Available false (some ⟨2025, 2, 19⟩) true
#guard !art4_13Available false (some ⟨2025, 2, 20⟩) true
#guard !art4_13Available true (some ⟨2025, 1, 10⟩) true
#guard !art4_13Available false none true
#guard !art4_13Available false (some ⟨2025, 1, 10⟩) false

-- Art. 4(17)(a): the increase duty ends at 90 % in good condition with the FRA reached.
#guard increaseDutyEnded 9000 true
#guard !increaseDutyEnded 8999 true
#guard !increaseDutyEnded 9500 false

-- Art. 7(1): defence areas.
#guard defenceAreaExemptible true true
#guard !defenceAreaExemptible true false

-- Art. 8(1): two urban ecosystem areas; the second is excludable (50 % green, 12 % canopy).
def cityA : UrbanArea := ⟨1000, 990, 200, 205, 3000, 800⟩
def cityB : UrbanArea := ⟨500, 515, 100, 100, 5000, 1200⟩
#guard cityB.excludable
#guard !cityA.excludable
-- Both thresholds must be exceeded strictly.
#guard !(UrbanArea.mk 0 0 0 0 4500 1100).excludable
#guard !(UrbanArea.mk 0 0 0 0 4600 1000).excludable
-- National totals: green 1 500 to 1 505 ha, canopy 300 to 305 ha.
#guard noNetLoss false [cityA, cityB]
-- Excluding cityB leaves cityA's loss of green space.
#guard !noNetLoss true [cityA, cityB]
#guard art8_1Deadline == ⟨2030, 12, 31⟩
#guard art8MeasurementDate 0 == ⟨2031, 1, 1⟩
#guard art8MeasurementDate 1 == ⟨2037, 1, 1⟩
-- Art. 8(2) and (3): trend.
#guard trendOk 100 80 85
#guard !trendOk 100 80 80
#guard trendOk 100 100 90

-- Art. 9: 25 000 km Union objective and obsolete barriers first.
#guard unionRiverObjectiveMet [10000, 8000, 7000]
#guard !unionRiverObjectiveMet [10000, 8000, 6999]
def oldWeir : Barrier := ⟨false, false, false, false, false⟩
def hydroDam : Barrier := ⟨true, false, false, false, false⟩
#guard oldWeir.obsolete
#guard !hydroDam.obsolete
#guard oldWeir.removalRank < hydroDam.removalRank

-- Art. 10: pollinators.
#guard pollinatorDutyMet 2027 50 100 90
#guard pollinatorDutyMet 2030 50 100 100
#guard !pollinatorDutyMet 2030 50 100 90
#guard pollinatorDutyMet 2036 150 100 105
#guard !pollinatorDutyMet 2036 150 100 100
#guard pollinatorDutyMet 2036 90 100 95
#guard pollinatorMethodDeadline == ⟨2025, 8, 19⟩
#guard pollinatorMonitoringStart ⟨2025, 9, 15⟩ == ⟨2026, 9, 15⟩

-- Art. 11(2): two of three indicators.
#guard art11_2Met (fun i => i != .croplandOrganicCarbon)
#guard !art11_2Met (fun i => i == .grasslandButterflyIndex)
#guard trendPeriod 0 == (⟨2024, 8, 18⟩, ⟨2030, 12, 31⟩)
#guard trendPeriod 1 == (⟨2031, 1, 1⟩, ⟨2036, 12, 31⟩)
#guard trendPeriod 2 == (⟨2037, 1, 1⟩, ⟨2042, 12, 31⟩)

-- Art. 11(3) and Annex V: farmland bird index.
#guard annexV .finland == .more
#guard annexV .sweden == .less
#guard birdIndexTargetOf .france .y2030 == 110
#guard birdIndexTargetOf .germany .y2050 == 130
#guard birdIndexTargetOf .ireland .y2050 == 115
#guard birdIndexTargetOf .poland .y2040 == 110
#guard birdIndexBaseDate == ⟨2025, 9, 1⟩

-- Art. 11(4): 10 000 ha of drained agricultural peatland.
-- 2030: 3 000 ha under measures, 750 ha rewetted.
def peat1 : Peatland := ⟨10000, 2800, 700, 200, 50, 0⟩
#guard peatMet .y2030 peat1 none false
-- One hectare too little rewetting.
def peat2 : Peatland := ⟨10000, 2800, 690, 200, 50, 0⟩
#guard !peatMet .y2030 peat2 none false
-- With a justified reduction to 700 ha of rewetting it complies.
#guard reductionJustified true true
#guard !reductionJustified true false
#guard peatMet .y2030 peat2 (some 700) true
-- An unjustified reduction does not help.
#guard !peatMet .y2030 peat2 (some 700) false
-- The 2040 target (4 000 ha) is not met by the 2030 figures.
#guard !peatAreaMet .y2040 peat1
-- Other land uses count for at most 40 % of the target (1 200 ha of 3 000 ha).
def peat3 : Peatland := ⟨10000, 1500, 750, 0, 0, 1500⟩
def peat4 : Peatland := ⟨10000, 1800, 750, 0, 0, 1500⟩
#guard !peatAreaMet .y2030 peat3
#guard peatAreaMet .y2030 peat4
#guard peatRewetMet .y2030 peat4
-- 2040: a third of 4 000 ha must be rewetted.
#guard peatRewetMet .y2040 ⟨10000, 4000, 1334, 0, 0, 0⟩
#guard !peatRewetMet .y2040 ⟨10000, 4000, 1333, 0, 0, 0⟩

-- Art. 12: six of seven forest indicators plus the forest bird index.
#guard art12Met true (fun i => i != .lyingDeadwood) none
#guard !art12Met true (fun i => i != .lyingDeadwood && i != .standingDeadwood) none
#guard !art12Met false (fun _ => true) none
#guard art12Met false (fun _ => false) (some .largeScaleForceMajeure)

-- Art. 13.
#guard threeBillionTrees == 3000000000
#guard treeSpeciesAcceptable true false
#guard !treeSpeciesAcceptable false false

-- Art. 15(2) and (3).
#guard strategicOverviewSuffices false ⟨2032, 7, 1⟩
#guard !strategicOverviewSuffices false ⟨2032, 6, 30⟩
#guard !strategicOverviewSuffices true ⟨2035, 1, 1⟩
#guard strategicOverviewSuffices true ⟨2042, 7, 1⟩
def basicFacts : PlanFacts := ⟨false, false, false, false, false, false⟩
def islandFacts : PlanFacts := ⟨false, false, false, false, true, false⟩
def basicElements : List Element := Element.all.filter (Element.required basicFacts)
#guard planComplete basicFacts basicElements
#guard !planComplete islandFacts basicElements
#guard planComplete islandFacts (.o :: basicElements)

-- Arts. 16 and 17: draft received 1 September 2026 (Tuesday), assessment by 1 March 2027
-- (Monday), final plan six months after observations.
#guard draftDeadline == ⟨2026, 9, 1⟩
#guard assessmentDeadline [] ⟨2026, 9, 1⟩ == ⟨2027, 3, 1⟩
-- Received Sunday 6 September 2026: six months end on Saturday 6 March 2027, moved to Monday.
#guard assessmentDeadline [] ⟨2026, 9, 6⟩ == ⟨2027, 3, 8⟩
#guard finalPlanDeadline [] (some ⟨2027, 3, 1⟩) == some (⟨2027, 9, 1⟩ : Date)
#guard finalPlanDeadline [] none == none

-- Art. 18(3): 18 months before the end of 2030.
#guard jointRecommendationDeadline .y2030 == ⟨2029, 6, 30⟩
#guard jointRecommendationDeadline .y2040 == ⟨2039, 6, 30⟩

-- Art. 19.
#guard reviewDeadline 0 == ⟨2032, 6, 30⟩
#guard reviewDeadline 1 == ⟨2042, 6, 30⟩
#guard reviewDeadline 2 == ⟨2052, 6, 30⟩
#guard decide (revisedPlanDeadline [] ⟨2033, 2, 1⟩ false < revisedPlanDeadline [] ⟨2033, 2, 1⟩ true)

-- Art. 20.
#guard monitoringIntervalYears .d == 1
#guard monitoringIntervalYears .g == 1
#guard monitoringIntervalYears .j == 3
#guard monitoringIntervalYears .h == 6
#guard monitoringFixedStart .a == none
#guard monitoringFixedStart .b == some (⟨2024, 8, 18⟩ : Date)
#guard guidingFrameworkDeadline == ⟨2028, 12, 31⟩

-- Art. 21.
#guard report21_1 0 == ⟨2028, 6, 30⟩
#guard report21_1 1 == ⟨2031, 6, 30⟩
#guard report21_2 0 == ⟨2031, 6, 30⟩
#guard report21_2 1 == ⟨2037, 6, 30⟩
#guard eeaOverview 0 == ⟨2028, 12, 31⟩
#guard eeaUnionReport 0 == ⟨2032, 6, 30⟩
#guard commissionReport 1 == ⟨2035, 8, 19⟩
#guard fundingReportDeadline == ⟨2025, 8, 19⟩

-- Art. 23.
#guard delegationEnd == ⟨2029, 8, 18⟩
#guard delegationReportDeadline.addMonths 9 == delegationEnd
#guard extensionOppositionDeadline.addMonths 3 == delegationEnd
#guard objectionPeriodMonths false == 2
#guard objectionPeriodMonths true == 4

-- Art. 26.
#guard evaluationDeadline == ⟨2033, 12, 31⟩

-- Art. 27: emergency brake.
def landCrisis : Emergency := ⟨true, true, true, true, true⟩
def provokedCrisis : Emergency := ⟨true, true, false, true, true⟩
#guard suspensionLawful landCrisis 11 12
#guard !suspensionLawful landCrisis 11 13
#guard !suspensionLawful landCrisis 12 6
#guard !suspensionLawful provokedCrisis 11 6
-- Adopted Wednesday 24 December 2025: 25 and 26 December are holidays, then a weekend; the
-- second working day is Tuesday 30 December 2025.
#guard informDeadline christmas2025 ⟨2025, 12, 24⟩ == (⟨2025, 12, 30⟩ : Date).toDays

end EuLaw.Environment.NatureRestoration
