import EuLawLean.Regional.ESF2014

/-!
# Tests for Regulation (EU) No 1304/2013 (European Social Fund 2014-2020)

Amounts and rates of regions and programmes are hypothetical unless a source is named.
-/

namespace EuLaw.Regional.ESF2014.Tests

open EuLaw.Time
open EuLaw.Regional.ESF2014

/-! ## Dates and versions -/

#guard inForce == ⟨2013, 12, 21⟩
#guard yeiAmendmentInForce == ⟨2015, 5, 22⟩
#guard versionAt ⟨2014, 6, 1⟩ == .original
#guard versionAt ⟨2016, 6, 1⟩ == .yei2015
#guard versionAt ⟨2026, 12, 11⟩ == .omnibus2018
#guard repealOf1081 == ⟨2014, 1, 1⟩
#guard reviewDeadline == ⟨2020, 12, 31⟩
#guard governingAct .p2007_2013 == "Regulation (EC) No 1081/2006"
#guard governingAct .p2014_2020 == "Regulation (EU) No 1304/2013"
-- the ESF+ Regulation points back to this one for 2014-2020 programmes
#guard ESFPlus.sharedManagementRules .p2014_2020 ==
  "Regulation (EU) No 1304/2013 and Regulation (EU) No 223/2014"
#guard applicationValid ⟨2013, 11, 30⟩ true && !applicationValid ⟨2014, 2, 1⟩ true

/-! ## Missions and investment priorities (Arts. 2 and 3) -/

#guard Beneficiary.disadvantaged .migrant && !Beneficiary.disadvantaged .enterprise
#guard Priority.objective .a2 == .t8
#guard Priority.objective .b2 == .t9
#guard Priority.objective .c1 == .t10
#guard Priority.objective .d2 == .t11
-- Art. 3(1)(d)(i): a more developed Member State without Cohesion Fund support and without a
-- less developed region cannot use it; (d)(ii) stays open
#guard !Priority.available .d1 false false
#guard Priority.available .d1 true false && Priority.available .d1 false true
#guard Priority.available .d2 false false

/-! ## Thematic concentration (Art. 4) -/

-- a programme for a more developed region: EUR 100 million, EUR 82 million on five priorities
def alloc1 : Alloc := fun
  | .a1 => 30000000 | .a5 => 12000000 | .b1 => 20000000 | .c3 => 10000000 | .c4 => 10000000
  | .b4 => 8000000 | .d2 => 10000000 | _ => 0

#guard alloc1.total == 100000000
#guard concentrationOk .moreDeveloped alloc1 [.a1, .a5, .b1, .c3, .c4]
-- moving EUR 3 million from one of the five to another priority leaves 79 %: below 80 %
#guard !concentrationOk .moreDeveloped
  (fun p => if p == .a1 then 27000000 else if p == .b4 then 11000000 else alloc1 p)
  [.a1, .a5, .b1, .c3, .c4]
-- six priorities are too many, a repeated one does not count twice
#guard !concentrationOk .lessDeveloped alloc1 [.a1, .a5, .b1, .c3, .c4, .b4]
#guard !concentrationOk .lessDeveloped alloc1 [.a1, .a1, .b1]
-- 70 % in a transition region, 60 % in a less developed one
#guard concentrationOk .transition alloc1 [.a1, .b1, .a5, .d2]
#guard !concentrationOk .moreDeveloped alloc1 [.a1, .b1, .a5, .d2]
-- Art. 4(2): EUR 28 million of 100 for objective 9 (b1 and b4): at least 20 %
#guard alloc1.socialInclusion == 28000000
#guard socialInclusionOk alloc1.socialInclusion alloc1.total
#guard !socialInclusionOk 19999999 100000000
-- Art. 4(4) and Art. 17: axes of Art. 11(1) and the YEI allocation are left out
#guard countedForConcentration 120000000 5000000 15000000 == 100000000

/-! ## Indicators (Art. 5, Annexes I and II) -/

#guard targetYear == 2023 && outputBaseline == 0
#guard (participantIndicatorsOf .original).length == 17
#guard (participantIndicatorsOf .omnibus2018).length == 14
-- reports on 2014 data already use the 2018 list (retroactive application)
#guard (participantIndicatorsApplicable ⟨2014, 3, 1⟩).length == 14
#guard sampledIndicators.length == 2
#guard (indicatorCounts.map (·.2)).sum == 39

/-! ## Partners, cooperation and co-financing (Arts. 6 to 11) -/

#guard capacityBuildingRequired .lessDeveloped false
#guard capacityBuildingRequired .transition false
#guard !capacityBuildingRequired .moreDeveloped false
#guard capacityBuildingRequired .moreDeveloped true
#guard grounds.length == 6
#guard transnationalOk ["DE", "AT"] && !transnationalOk ["DE", "DE"]
#guard !mustSupportTransnational true true && mustSupportTransnational true false
-- Art. 11(2): 85 % in a less developed region of a Member State below 85 % of EU GDP, 95 % for a
-- social innovation axis; 50 % in a more developed region, 60 %
#guard axisMaxRate { category := .lessDeveloped, msLowGdp := true } true == 95
#guard axisMaxRate { category := .moreDeveloped } true == 60
#guard axisMaxRate { category := .moreDeveloped } false == 50

/-! ## Territorial tools and eligibility (Arts. 12 and 13) -/

#guard toolAllowed .integratedTerritorialInvestment false
#guard !toolAllowed .sustainableUrbanDevelopment false
#guard outsideAreaOk true true && !outsideAreaOk false true
-- 2018 pro rata rule: EUR 90 000, 2/3 for the programme area
#guard allocatedToProgramme .omnibus2018 90000 2 1 == 60000
#guard allocatedToProgramme .yei2015 90000 2 1 == 90000
-- Art. 13(3): 3 % of a EUR 200 million programme is EUR 6 million, for objectives 8 or 10
#guard outsideUnionOk 6000000 200000000 .c3 true
#guard !outsideUnionOk 6000001 200000000 .c3 true
#guard !outsideUnionOk 1000000 200000000 .b1 true
#guard !outsideUnionOk 1000000 200000000 .a1 false
#guard !purchaseEligible .realEstate && purchaseEligible .equipment
#guard inKindOk 1200 1500 true && !inKindOk 1600 1500 true

/-! ## Simplified cost options (Art. 14) -/

#guard remainingFlatMax .original 50000 == 20000
#guard remainingFlatMax .omnibus2018 50000 == 20000
#guard draftBudgetAllowed 100000 && !draftBudgetAllowed 100001
-- State aid: before 2018 any aid scheme was exempt, after 2018 only aid that is not de minimis
#guard !scoMandatory ⟨2017, 3, 1⟩ ⟨40000, false, true, true, false, false⟩
#guard !scoMandatory ⟨2019, 3, 1⟩ ⟨60000, false, false, true, false, false⟩
-- EUR 60 000 outside State aid: mandatory after 2 August 2018 unless the opt-out is running
#guard !scoMandatory ⟨2017, 3, 1⟩ ⟨60000, false, false, false, false, false⟩
#guard scoMandatory ⟨2019, 3, 1⟩ ⟨60000, false, false, false, false, false⟩
#guard !scoMandatory ⟨2019, 3, 1⟩ ⟨60000, false, false, false, true, false⟩
-- the opt-out ended on 1 August 2019 unless extended
#guard scoMandatory ⟨2019, 8, 2⟩ ⟨60000, false, false, false, true, false⟩
#guard !scoMandatory ⟨2019, 8, 2⟩ ⟨60000, false, false, false, true, true⟩
-- fully procured operations are outside both rules
#guard !scoMandatory ⟨2020, 1, 1⟩ ⟨10000, true, false, false, false, false⟩

/-! ## Youth Employment Initiative (Arts. 16 to 23) -/

#guard yeiEligibleRegion 251 false && !yeiEligibleRegion 250 false
#guard yeiEligibleRegion 201 true && !yeiEligibleRegion 200 true
#guard referenceYear 2014 2018 == 2012 && referenceYear 2017 2015 == 2015
#guard yeiTarget 24 true true false
#guard !yeiTarget 27 true true false && yeiTarget 27 true true true
#guard !yeiTarget 30 true true true
#guard !yeiTarget 20 false true false
-- sub-regions: EUR 10 million of EUR 100 million at most
#guard subRegionsOk 10000000 100000000 true && !subRegionsOk 10000001 100000000 true
#guard !subRegionsOk 1 100000000 false && subRegionsOk 0 100000000 false
#guard firstEvaluation == ⟨2015, 12, 31⟩ && secondEvaluation == ⟨2018, 12, 31⟩
#guard matchingOk 50000000 50000000 && !matchingOk 49999999 50000000
-- a YEI axis over a less developed (80 %) and a transition region (60 %): 80 % for the ESF
#guard yeiAxisEsfRate [80, 60] == 80 && yeiAxisEsfRate [] == 0
#guard nationalCofinancing 80000000 80 == 20000000
#guard overallRateBp 80000000 80000000 80 == 8888
#guard technicalAssistanceBase 1000 200 true == 1200 && technicalAssistanceBase 1000 200 false == 1000
-- Art. 22a: EUR 100 million of YEI, EUR 1 million paid under Art. 134(1)(b)
#guard prefinancingTarget 100000000 == 30000000
#guard additionalPrefinancing 100000000 1000000 == 29000000
-- by 23 May 2016 the YEI contribution claimed must reach half of it, EUR 14,5 million
#guard additionalReimbursed 14500000 29000000 == 0
#guard additionalReimbursed 14499999 29000000 == 29000000
-- Art. 23: EUR 10 million reimbursed, EUR 3 million of YEI left
#guard splitReimbursement 10000000 20000000 == (5000000, 5000000)
#guard splitReimbursement 10000000 3000000 == (7000000, 3000000)
#guard splitReimbursement 7 10 == (4, 3)
-- ESF part split 2:1 between less developed and transition regions
#guard categorySplit 9000000 [2, 1] == [6000000, 3000000]
-- the YEI specific allocation in Art. 91(1) of Regulation 1303/2013
#guard CPR2014.yeiAllocation == 4166933076

/-! ## Delegation and committee (Arts. 24 and 25) -/

#guard objectionPeriodEnd ⟨2014, 3, 10⟩ false == ⟨2014, 5, 10⟩
#guard objectionPeriodEnd ⟨2014, 3, 10⟩ true == ⟨2014, 7, 10⟩
-- 28 Member States in 2014 and, say, two Union-level organisations: 86 members; 27 now: 83
#guard committeeMembers 28 2 == 86 && committeeMembers 27 2 == 83
#guard termOk ⟨2014, 1, 15⟩ ⟨2021, 1, 15⟩ && !termOk ⟨2014, 1, 15⟩ ⟨2021, 1, 16⟩
#guard opinionAdopted 42 83 && !opinionAdopted 41 82

end EuLaw.Regional.ESF2014.Tests
