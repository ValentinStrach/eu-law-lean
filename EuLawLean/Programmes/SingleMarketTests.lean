import EuLawLean.Programmes.SingleMarket

/-!
# Single Market Programme: tests

Worked cases for `SingleMarket.lean` (Regulation (EU) 2021/690, OJ version, no amending act
recorded by CELLAR). Amounts are in euro cents, rates in basis points; the entities, countries
and amounts are illustrative.
-/

namespace EuLaw.Programmes.SingleMarket.Tests

open EuLaw.Time EuLaw.Programmes.SingleMarket
open EuLaw.Programmes.CERV (Country Agreement Contribution Proposal)

/-! ## Dates (Arts. 1 and 25) -/

#guard entryIntoForce == ⟨2021, 5, 3⟩
#guard inPeriod ⟨2021, 1, 1⟩
#guard inPeriod ⟨2026, 12, 11⟩
#guard !inPeriod ⟨2028, 1, 1⟩
#guard !inPeriod ⟨2020, 12, 31⟩

/-! ## Objectives and budget (Arts. 3 and 4) -/

#guard objectives.length == 9
#guard Objective.statistics.general == .statistics
#guard Objective.foodChain.general == .internalMarket
#guard Objective.reportingStandards.budgetLine == .standards
#guard Objective.financialEndUsers.budgetLine == .consumers

#guard envelope == 420804100000
#guard allocation .internalMarket == 45156950000
#guard allocation .marketSurveillance == 10546100000
#guard allocation .smes == 100000000000
#guard allocation .standards == 22051050000
#guard allocation .consumers == 19850000000
#guard allocation .foodChain == 168000000000
#guard allocation .statistics == 55200000000
#guard (budgetLines.map allocation).sum == envelope

-- Art. 4(3): EUR 210 402 050 of support is within 5 %, one more euro is not.
#guard adminSupportOk 21040205000
#guard !adminSupportOk 21040205100

-- Art. 4(7): EUR 10 million transferred, EUR 7 million committed: EUR 3 million may go back,
-- EUR 3,5 million may not; nothing goes back without the Member State's request.
#guard mayTransferBack true 1000000000 700000000 300000000
#guard !mayTransferBack true 1000000000 700000000 350000000
#guard !mayTransferBack false 1000000000 700000000 100000000
#guard transferUseOk "PT" "PT"
#guard !transferUseOk "PT" "ES"

/-! ## Third countries (Art. 5) -/

def goodAgreement : Agreement := ⟨true, true, true, true⟩
def powerAgreement : Agreement := ⟨true, true, false, true⟩
def norway : Country := ⟨.eeaEfta, true, none⟩
def ukraine : Country := ⟨.neighbourhood, true, none⟩
def otherWithAgreement : Country := ⟨.other, false, some goodAgreement⟩
def otherWithPower : Country := ⟨.other, false, some powerAgreement⟩
def otherWithout : Country := ⟨.other, false, none⟩

#guard associated norway
#guard associated ukraine
#guard associated otherWithAgreement
#guard !associated otherWithPower
#guard !associated otherWithout
#guard contributionIsAssignedRevenue otherWithAgreement
#guard !contributionIsAssignedRevenue norway

/-! ## Forms of funding (Art. 6) -/

#guard managementOk .direct
#guard !managementOk .other
#guard fundingFormOk .financialInstrument true
#guard !fundingFormOk .financialInstrument false
#guard fundingFormOk .prize false

/-! ## Eligible entities (Art. 9) -/

def smeAction : Action := { objective := .smes, implementsObjective := true }
def standardsAction : Action := { objective := .europeanStandards, implementsObjective := true }
def statsAction : Action := { objective := .statistics, implementsObjective := true }
def statsNetwork : Action :=
  { objective := .statistics, implementsObjective := true, collaborativeNetwork := true }
def eccAction : Action := { objective := .consumers, implementsObjective := true, eccNetwork := true }
def foodAction : Action := { objective := .foodChain, implementsObjective := true }
def offTopic : Action := { objective := .smes, implementsObjective := false }

def frenchCluster : Entity := ⟨.memberState, .other, false⟩
def usChamber : Entity := ⟨.nonAssociatedThirdCountry, .other, false⟩
def usConsultancy : Entity := ⟨.nonAssociatedThirdCountry, .other, true⟩
def cen : Entity := ⟨.memberState, .standardisationBody, false⟩
def destatis : Entity := ⟨.memberState, .statisticalAuthority, false⟩
def university : Entity := ⟨.memberState, .otherStatisticsBody, false⟩
def eccIreland : Entity := ⟨.memberState, .designatedEcc, false⟩

#guard eligible frenchCluster smeAction false
#guard !eligible frenchCluster offTopic false
-- Art. 9(2)(c) and (3): a US chamber of commerce exceptionally in an SME action, not in a food
-- chain action, and not at all without the exceptional conditions.
#guard eligible usChamber smeAction true
#guard !eligible usChamber smeAction false
#guard !eligible usChamber foodAction true
-- Art. 9(3), second subparagraph: funding only if essential, never for profit-making entities.
#guard mayReceiveContribution usChamber true
#guard !mayReceiveContribution usChamber false
#guard !mayReceiveContribution usConsultancy true
#guard mayReceiveContribution frenchCluster false
-- Art. 9(4): only the standardisation bodies.
#guard eligible cen standardsAction false
#guard !eligible frenchCluster standardsAction false
-- Art. 9(7): a university only for collaborative networks.
#guard eligible destatis statsAction false
#guard !eligible university statsAction false
#guard eligible university statsNetwork false
-- Art. 9(5): ECC network actions only for the designated entity.
#guard eligible eccIreland eccAction false
#guard !eligible frenchCluster eccAction false
#guard eccDesignationOk .memberState true false true
#guard eccDesignationOk .eeaEfta true true false
#guard !eccDesignationOk .memberState false true true
#guard !eccDesignationOk .neighbourhood true true true
-- Art. 9(6).
#guard thirdCountryFoodChainEligible true false
#guard !thirdCountryFoodChainEligible false false
#guard financesOwnParticipation false false
#guard !financesOwnParticipation false true

/-! ## Designated beneficiaries (Art. 10) -/

def beucFacts : DesignationFacts := { memberStatesRepresented := 27 }
def thinFacts : DesignationFacts := { memberStatesRepresented := 17 }
def fwFacts : DesignationFacts := { independentNonProfit := true, representsEndUsers := true }
def labFacts : DesignationFacts := { unionAddedValue := true, fundingAvailable := true }

#guard withoutCall .beuc .consumers beucFacts
#guard !withoutCall .anec .consumers thinFacts
#guard !withoutCall .beuc .smes beucFacts
#guard twoThirdsOfMemberStates 18
#guard !twoThirdsOfMemberStates 17
#guard withoutCall .financeWatch .financialEndUsers fwFacts
#guard !withoutCall .betterFinance .financialEndUsers {}
#guard withoutCall .nationalReferenceLab .foodChain labFacts
#guard !withoutCall .nationalReferenceLab .foodChain {}
#guard withoutCall .piob .reportingStandards {}
#guard withoutCall .statisticalAuthority .statistics {}
#guard !withoutCall .thirdCountryAuthority .foodChain {}

/-! ## Co-financing (Art. 12) -/

#guard marketSurveillanceRate true == some 10000
#guard marketSurveillanceRate false == none
#guard smeRate .financialSupportToThirdParties == 10000
#guard smeRate .otherFinancialSupport == 9000
#guard smeRate .eenCoordination == 10000
#guard smeRate .eenOther == 6000
-- EEN grant: EUR 400 000 direct costs, of which EUR 40 000 subcontracting: indirect EUR 90 000.
#guard indirectFlatRate 40000000 4000000 == 9000000
-- 60 % of EUR 490 000 of other EEN costs.
#guard maxGrant 49000000 (smeRate .eenOther) == 29400000
-- Art. 12(3): IFAC gives EUR 1,4 million of EUR 2 million (70 %): capped at EUR 0,5 million.
#guard piobContribution 70000000 50000000 140000000 200000000 == 50000000
#guard piobContribution 70000000 50000000 120000000 200000000 == 70000000
#guard anecRate == 9500
#guard statisticsNetworkRate == 9500

def emergencyBasic : FoodChainAction := { annexIPoint1or2 := true }
def crossBorder : FoodChainAction := { annexIPoint1or2 := true, crossBorderStates := 2 }
def oneStateOnly : FoodChainAction := { annexIPoint1or2 := true, crossBorderStates := 1 }
-- GNI 85 against an average of 100: below 90 %.
def poorerState : FoodChainAction :=
  { annexIPoint1or2 := true, gniPerInhabitant := 85, unionAverageGni := 100 }
def atNinety : FoodChainAction :=
  { annexIPoint1or2 := true, gniPerInhabitant := 90, unionAverageGni := 100 }
def seriousCasualties : FoodChainAction :=
  { annexIPoint1or2 := true, seriousRisk := true, avoidsCasualtiesOrDisruption := true }
def seriousOnly : FoodChainAction := { annexIPoint1or2 := true, seriousRisk := true }
def inThirdCountry : FoodChainAction :=
  { annexIPoint1or2 := true, seriousRisk := true, inThirdCountry := true }
def reduced : FoodChainAction :=
  { annexIPoint1or2 := true, crossBorderStates := 3, reducedRate := some 4000 }
def welfareAction : FoodChainAction := { annexIPoint1or2 := false, reducedRate := some 4000 }

#guard foodChainRate emergencyBasic == 5000
#guard foodChainRate crossBorder == 7500
#guard foodChainRate oneStateOnly == 5000
#guard foodChainRate poorerState == 7500
#guard foodChainRate atNinety == 5000
#guard foodChainRate seriousCasualties == 10000
#guard foodChainRate seriousOnly == 5000
#guard foodChainRate inThirdCountry == 10000
#guard foodChainRate reduced == 4000
#guard foodChainRate welfareAction == 10000

/-! ## Emergency costs (Art. 13) -/

-- Suspected outbreak on 10 March 2026, confirmed: costs from that day.
#guard emergencyCostEligible ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ true
#guard !emergencyCostEligible ⟨2026, 3, 9⟩ ⟨2026, 3, 10⟩ true
#guard !emergencyCostEligible ⟨2026, 3, 12⟩ ⟨2026, 3, 10⟩ false
#guard emergencyApplicationOk ⟨2026, 3, 11⟩ ⟨2026, 4, 1⟩
#guard !emergencyApplicationOk ⟨2026, 4, 2⟩ ⟨2026, 4, 1⟩

/-! ## Cumulative funding (Art. 14) -/

def fromSmp : Contribution := ⟨"Single Market Programme", 60000, [1, 2]⟩
def fromHorizon : Contribution := ⟨"Horizon Europe", 30000, [3]⟩
def overlapping : Contribution := ⟨"Digital Europe", 10000, [2]⟩

#guard cumulativeOk 100000 [fromSmp, fromHorizon]
#guard !cumulativeOk 100000 [fromSmp, overlapping]
#guard !cumulativeOk 80000 [fromSmp, fromHorizon]
#guard sealOfExcellence ⟨true, true, true⟩
#guard !sealOfExcellence ⟨true, false, true⟩

/-! ## Work programmes and committees (Arts. 16, 21, 24(5), Annex I point 2.1) -/

#guard wpProcedure .smes == some .examination
#guard wpProcedure .consumers == some .advisory
#guard wpProcedure .foodChain == some .examinationPaff
#guard wpProcedure .statistics == none
#guard writtenProcedureWithoutResult true 0 27
#guard writtenProcedureWithoutResult false 14 27
#guard !writtenProcedureWithoutResult false 13 27

#guard foodChainWpDeadline 2027 == some ⟨2026, 4, 30⟩
#guard foodChainWpDeadline 2022 == none
#guard foodChainWpTimely 2027 ⟨2026, 4, 30⟩ true
#guard !foodChainWpTimely 2027 ⟨2026, 5, 4⟩ true
#guard foodChainWpTimely 2027 ⟨2026, 5, 4⟩ false
#guard foodChainWpTimely 2022 ⟨2022, 3, 1⟩ true

#guard programmeCalendar 2027 ==
  some ⟨⟨2026, 5, 31⟩, ⟨2026, 11, 30⟩, ⟨2027, 1, 31⟩, ⟨2027, 8, 31⟩⟩
#guard programmeCalendar 2021 == none

/-! ## Evaluation (Art. 18) -/

#guard interimDeadline == ⟨2025, 1, 1⟩
#guard finalDeadline == ⟨2031, 12, 31⟩
#guard interimDeadline < finalDeadline
#guard addressees .ifrsAnnual == [.parliament, .council]
#guard (addressees .final).length == 4
#guard essCommitteeConsulted .interim true
#guard !essCommitteeConsulted .interim false
#guard esacConsulted .final true
#guard !esacConsulted .interim true

/-! ## Delegated acts (Art. 20) -/

#guard delegationPeriodEnd 0 == ⟨2027, 12, 31⟩
#guard delegationPeriodEnd 1 == ⟨2034, 12, 31⟩
-- Nine months and three months before the end, counted forward from the day after.
#guard ((delegationReportDeadline 0).addDays 1).addMonths 9 == ⟨2028, 1, 1⟩
#guard ((oppositionDeadline 0).addDays 1).addMonths 3 == ⟨2028, 1, 1⟩
#guard delegationActive none none ⟨2030, 6, 1⟩
#guard delegationActive (some 0) none ⟨2027, 12, 31⟩
#guard !delegationActive (some 0) none ⟨2028, 1, 1⟩
#guard !delegationActive none (some ⟨2026, 7, 1⟩) ⟨2026, 7, 1⟩
#guard !delegationActive none none ⟨2020, 12, 31⟩
-- Notified on 16 March 2026: in force after two months without objection.
#guard delegatedInForce [] ⟨2026, 3, 16⟩ false false false ⟨2026, 5, 19⟩
#guard !delegatedInForce [] ⟨2026, 3, 16⟩ false true false ⟨2026, 6, 1⟩

/-! ## Repeal and transition (Arts. 23 and 24) -/

#guard repealDate .reg1287_2013 == some ⟨2021, 1, 1⟩
#guard repealDate .reg258_2014 == none
#guard predecessors.length == 6
#guard governingAct (some .reg652_2014) == some .reg652_2014
#guard governingAct none == none
#guard appropriationBeyond2027Ok true false
#guard !appropriationBeyond2027Ok true true
-- Operating grant applied for on 1 June 2021: costs from 1 January 2021 to 3 May 2021 eligible
-- where continuity requires it, costs on 4 May 2021 not.
#guard operatingGrantCostEligible ⟨2021, 2, 1⟩ ⟨2021, 6, 1⟩ true
#guard operatingGrantCostEligible ⟨2021, 5, 3⟩ ⟨2021, 6, 1⟩ true
#guard !operatingGrantCostEligible ⟨2021, 5, 4⟩ ⟨2021, 6, 1⟩ true
#guard !operatingGrantCostEligible ⟨2021, 2, 1⟩ ⟨2021, 6, 1⟩ false
#guard operatingGrantCostEligible ⟨2021, 7, 1⟩ ⟨2021, 6, 1⟩ false

end EuLaw.Programmes.SingleMarket.Tests
