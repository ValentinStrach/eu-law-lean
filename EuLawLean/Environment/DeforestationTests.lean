import EuLawLean.Environment.Deforestation

/-! Tests for Regulation (EU) 2023/1115 on deforestation-free products, consolidated
02023R1115-20260918 (with Regulations 2024/3234 and 2025/2650 and Delegated Regulation
2026/2102). -/

namespace EuLaw.Environment.Deforestation

open EuLaw.Time EuLaw.Company.Accounting

-- Art. 38: dates.
#guard inForce == ⟨2023, 6, 29⟩
#guard appliesFrom "3" false false == ⟨2026, 12, 30⟩
#guard appliesFrom "3" true false == ⟨2027, 6, 30⟩
-- Timber of the EUTR Annex gets no small-operator delay.
#guard appliesFrom "3" true true == ⟨2026, 12, 30⟩
#guard appliesFrom "4a" true false == ⟨2027, 6, 30⟩
#guard appliesFrom "16" false false == ⟨2026, 12, 30⟩
-- Articles outside Art. 38(2) apply from entry into force.
#guard appliesFrom "29" false false == inForce
#guard appliesFrom "25" false false == inForce
#guard delegationEnd == ⟨2028, 6, 29⟩
#guard objectionMonths true == 4

-- Art. 38(3): a micro-undertaking founded in 2024 qualifies; one founded in 2025 does not.
def microFigures : Figures := ⟨300000, 600000, 5⟩
def largeFigures : Figures := ⟨80000000, 200000000, 900⟩
#guard smallAt38 false microFigures ⟨2024, 3, 1⟩
#guard !smallAt38 false microFigures ⟨2025, 1, 1⟩
#guard smallAt38 true largeFigures ⟨2010, 1, 1⟩
#guard !smallAt38 false largeFigures ⟨2010, 1, 1⟩

-- Annex I: products.
def cocoaBeans : Product := ⟨18010000, [.cocoa], [], false, false, false⟩
def palmOil : Product := ⟨15111090, [.oilPalm], [], false, false, false⟩
def sunflowerOil : Product := ⟨15121191, [], [], false, false, false⟩
def palmSoap : Product := ⟨34011100, [.oilPalm], [], false, false, false⟩
def tallowSoap : Product := ⟨34011100, [], [], false, false, false⟩
def sawnOak : Product := ⟨44079190, [.wood], [], false, false, false⟩
def usedOak : Product := ⟨44079190, [.wood], [.usedOrSecondHand], false, false, false⟩
def bambooFloor : Product := ⟨44189100, [.wood], [], false, false, true⟩
def soyaForSowing : Product := ⟨12011000, [.soya], [], false, false, false⟩
def soyaBeans : Product := ⟨12019000, [.soya], [], false, false, false⟩
def tyres : Product := ⟨40111000, [.rubber], [], false, false, false⟩
def coffeeExtract : Product := ⟨21011100, [.coffee], [], false, false, false⟩
def recycledPaper : Product := ⟨48025690, [.wood], [.recovered], false, false, false⟩
def woodPallet : Product := ⟨44152020, [.wood], [.reusablePacking], false, false, false⟩
def cocoaSample : Product := ⟨18010000, [.cocoa], [], false, true, false⟩
def chair : Product := ⟨94016100, [.wood], [], false, false, false⟩

def d2027 : Date := ⟨2027, 1, 15⟩
def d2028 : Date := ⟨2028, 1, 15⟩

#guard relevantProduct d2027 cocoaBeans
#guard relevantProduct d2027 palmOil
#guard !relevantProduct d2027 sunflowerOil
-- Palm-based soap is added from 30 December 2027 only; tallow soap never.
#guard !relevantProduct d2027 palmSoap
#guard relevantProduct d2028 palmSoap
#guard !relevantProduct d2028 tallowSoap
#guard relevantProduct ⟨2027, 12, 30⟩ coffeeExtract
#guard !relevantProduct ⟨2027, 12, 29⟩ coffeeExtract
#guard relevantProduct d2027 sawnOak
#guard !relevantProduct d2027 usedOak
#guard !relevantProduct d2027 bambooFloor
-- Annex I: 1201 90 00 covers soya beans other than seed for sowing.
#guard !relevantProduct d2027 soyaForSowing
#guard relevantProduct d2027 soyaBeans
#guard relevantProduct d2027 tyres
#guard !relevantProduct d2027 recycledPaper
#guard !relevantProduct d2027 woodPallet
#guard !relevantProduct d2027 cocoaSample
#guard relevantProduct d2027 chair

-- Arts. 1(2), 37: timber produced in 2022.
#guard eutrApplies ⟨2022, 5, 1⟩ ⟨2028, 1, 1⟩
#guard !producedInScope true ⟨2022, 5, 1⟩ ⟨2028, 1, 1⟩
#guard producedInScope true ⟨2022, 5, 1⟩ ⟨2030, 1, 1⟩
#guard !eutrApplies ⟨2022, 5, 1⟩ ⟨2030, 1, 1⟩
-- On 31 December 2029 both regimes apply (doubt on Art. 37(2) and (3)).
#guard eutrApplies ⟨2022, 5, 1⟩ ⟨2029, 12, 31⟩ && producedInScope true ⟨2022, 5, 1⟩ ⟨2029, 12, 31⟩
-- Cocoa harvested before 29 June 2023 is never in scope.
#guard !producedInScope false ⟨2023, 6, 28⟩ ⟨2030, 1, 1⟩
#guard producedInScope false ⟨2023, 6, 29⟩ ⟨2027, 1, 1⟩

-- Art. 2(4) and (12): land.
def forestLand : Land := ⟨20000, 1500, 4000, 0, false, false, false⟩
def halfHectare : Land := ⟨5000, 1500, 4000, 0, false, false, false⟩
def sparseLand : Land := ⟨20000, 800, 700, 0, false, false, false⟩
def youngStand : Land := ⟨20000, 200, 300, 0, true, false, false⟩
def oilPalmEstate : Land := ⟨5000000, 1500, 8000, 0, false, false, true⟩
#guard forestLand.isForest
#guard !halfHectare.isForest
#guard !sparseLand.isForest && sparseLand.isOtherWooded
#guard youngStand.isForest
#guard !oilPalmEstate.isForest

-- Art. 2(3), (7), (13): plots.
def cleared2021 : Plot := ⟨30000, .point, 6, [⟨⟨2021, 3, 1⟩, .primary, .agricultural⟩]⟩
def cleared2019 : Plot := ⟨30000, .point, 6, [⟨⟨2019, 3, 1⟩, .primary, .agricultural⟩]⟩
def degraded2022 : Plot := ⟨30000, .point, 6, [⟨⟨2022, 3, 1⟩, .primary, .plantation⟩]⟩
def cleanPlot : Plot := ⟨30000, .point, 6, []⟩
#guard !deforestationFree false [cleared2021]
#guard deforestationFree false [cleared2019]
-- Degradation counts only for wood.
#guard deforestationFree false [degraded2022]
#guard !deforestationFree true [degraded2022]
-- One bad plot disqualifies the whole product (Art. 9(1)(d)).
#guard !deforestationFree false [cleanPlot, cleared2021]
#guard isDeforestation .plantation .agricultural
#guard !isDeforestation .otherWooded .agricultural

-- Art. 2(28) and Art. 4a(5): geolocation.
def bigPointPlot : Plot := ⟨50000, .point, 6, []⟩
def bigPolygonPlot : Plot := ⟨50000, .polygon, 6, []⟩
def coarsePlot : Plot := ⟨10000, .point, 4, []⟩
def postalPlot : Plot := ⟨10000, .postal, 0, []⟩
#guard !locationOK false .soya bigPointPlot
#guard locationOK false .soya bigPolygonPlot
#guard locationOK false .cattle bigPointPlot
#guard !locationOK false .coffee coarsePlot
#guard !locationOK false .coffee postalPlot
#guard locationOK true .coffee postalPlot

-- Art. 2(15a): micro or small primary operators.
def ghanaFarmer : Producer := ⟨true, ⟨0, 0, 0⟩, ⟨0, 0, 0⟩, .standard, true⟩
def lowRiskCoop : Producer := ⟨false, microFigures, microFigures, .low, true⟩
def bigButSmallPart : Producer := ⟨false, largeFigures, microFigures, .low, true⟩
def lowRiskImporter : Producer := ⟨false, microFigures, microFigures, .low, false⟩
#guard !ghanaFarmer.microSmallPrimary
#guard lowRiskCoop.microSmallPrimary
#guard bigButSmallPart.microSmallPrimary
#guard !lowRiskImporter.microSmallPrimary
#guard isSME microFigures && !isSME largeFigures

-- Art. 2(15), (15b), (17) and Art. 7: roles.
def importer : Activity := ⟨true, true, false, false, false, true⟩
def chocolatier : Activity := ⟨true, true, true, true, false, true⟩
def chocolatierUncovered : Activity := ⟨true, true, true, false, false, true⟩
def retailer : Activity := ⟨true, false, false, false, false, true⟩
def firstEUBuyer : Activity := ⟨true, false, false, false, true, true⟩
def privateBuyer : Activity := ⟨false, true, false, false, false, true⟩
#guard importer.role == .operator
#guard chocolatier.role == .downstreamOperator
#guard chocolatierUncovered.role == .operator
#guard retailer.role == .trader
#guard firstEUBuyer.role == .operator
#guard privateBuyer.role == .outside

-- Art. 3.
#guard mayCirculate true true true
#guard !mayCirculate true false true

-- Art. 4 and 4a.
def goodFile : OperatorFile := ⟨false, false, true, true, false⟩
def mspFile : OperatorFile := ⟨false, false, false, false, true⟩
def riskyFile : OperatorFile := ⟨false, true, true, true, true⟩
#guard goodFile.mayPlace false
#guard !goodFile.mayPlace true
#guard mspFile.mayPlace true
#guard !mspFile.mayPlace false
#guard !riskyFile.mayPlace false && !riskyFile.mayPlace true
#guard statementRequired false && !statementRequired true
#guard simplifiedDeclarationRequired true false && !simplifiedDeclarationRequired true true
#guard retentionEnd ⟨2027, 2, 1⟩ == ⟨2032, 2, 1⟩

-- Arts. 5 and 6.
#guard mustRegister false && !mustRegister true
#guard referencesCollected .operator && !referencesCollected .trader
#guard mayMandateNext true false && !mayMandateNext true true

-- Arts. 8 to 13.
def fullInfo : Information := ⟨true, true, true, [cleanPlot], true, true, true, true, true⟩
def noPlots : Information := ⟨true, true, true, [], true, true, true, true, true⟩
#guard fullInfo.complete false .cocoa
#guard !noPlots.complete false .cocoa
def lowCase : DDCase := ⟨[.low, .low], true, false, false, true, .nonNegligible, .nonNegligible⟩
def mixedCase : DDCase := ⟨[.low, .standard], true, false, false, true, .nonNegligible, .negligible⟩
def concernCase : DDCase := ⟨[.low], true, true, false, true, .nonNegligible, .nonNegligible⟩
def bannedCase : DDCase := ⟨[.low], true, false, true, true, .negligible, .negligible⟩
#guard lowCase.simplified && lowCase.concludes
#guard !mixedCase.simplified && mixedCase.concludes
#guard !concernCase.simplified && !concernCase.concludes
#guard !bannedCase.simplified && bannedCase.concludes
#guard legalityDeemed true false
#guard complianceOfficerAndAudit false && !complianceOfficerAndAudit true
#guard publicReporting false false && !publicReporting false true

-- Art. 16: 1 000 operators in a high-risk origin need 90 checks; 1 001 need 91.
def pop : Population := ⟨700, 200, 100⟩
#guard pop.total == 1000
#guard minChecks (checkRateBp .high) 1000 == 90
#guard minChecks (checkRateBp .high) 1001 == 91
#guard minChecks (checkRateBp .standard) 1000 == 30
#guard minChecks (checkRateBp .low) 50 == 1
#guard checksMet .high pop 90 10000 900
#guard !checksMet .high pop 90 10000 899
#guard checksMet .standard pop 30 10000 0
#guard !checksMet .standard pop 29 0 0
#guard countsAsChecked .operator true true false && !countsAsChecked .operator true false true
#guard countsAsChecked .trader false false true
#guard checkRecordsEnd ⟨2027, 3, 1⟩ == ⟨2037, 3, 1⟩

-- Art. 17(3): identified on Thursday 7 January 2027: three working days end Tuesday 12 January.
#guard suspensionEnd [] ⟨2027, 1, 7⟩ 0 == (⟨2027, 1, 12⟩ : Date).toDays
#guard suspensionEnd [] ⟨2027, 1, 7⟩ 1 == (⟨2027, 1, 15⟩ : Date).toDays
-- 72 hours from 10:30 run to the end of the hour 72 hours after 11:00.
#guard perishableSuspensionEnd 630 == 660 + 72 * 60

-- Art. 22.
#guard memberStateReportBy 2028 == ⟨2028, 4, 30⟩
#guard unionOverviewBy 2028 == ⟨2028, 10, 30⟩

-- Art. 25: Union turnover of EUR 1 billion (cents): the national maximum must reach EUR 40 million.
#guard maxFineCompliant 4000000000 100000000000 0
#guard !maxFineCompliant 3999999999 100000000000 0
-- The maximum must also exceed the economic benefit.
#guard !maxFineCompliant 4000000000 100000000000 5000000000
#guard (Penalty.exclusion 12).allowed false && !(Penalty.exclusion 13).allowed true
#guard !Penalty.marketBan.allowed false && Penalty.marketBan.allowed true
#guard Penalty.fine.allowed false
-- Final judgment on Friday 5 March 2027: 30 days end Sunday 4 April, moved to Monday 5 April.
#guard judgmentNoticeBy [] ⟨2027, 3, 5⟩ == (⟨2027, 4, 5⟩ : Date).toDays

-- Art. 26.
#guard referenceToCustoms .operator true && !referenceToCustoms .downstreamOperator true
#guard referenceToCustoms .downstreamOperator false
#guard customsRelease true true true true true false
#guard !customsRelease true true true true false false
#guard customsRelease false true true true false false

-- Art. 29.
def benchmark : List (String × RiskLevel) := [("NO", .low), ("XX", .high)]
#guard classify benchmark "NO" == .low
#guard classify benchmark "XX" == .high
#guard classify benchmark "BR" == .standard

-- Art. 31(3).
#guard concernReplyBy [] ⟨2027, 2, 1⟩ == (⟨2027, 3, 3⟩ : Date).toDays

-- Combined.
#guard !prohibitionApplies ⟨2026, 12, 29⟩ ⟨2025, 1, 1⟩ cocoaBeans false false
#guard prohibitionApplies ⟨2026, 12, 30⟩ ⟨2025, 1, 1⟩ cocoaBeans false false
#guard !prohibitionApplies ⟨2027, 3, 1⟩ ⟨2025, 1, 1⟩ cocoaBeans true false
#guard prohibitionApplies ⟨2027, 6, 30⟩ ⟨2025, 1, 1⟩ cocoaBeans true false
#guard !prohibitionApplies ⟨2027, 3, 1⟩ ⟨2025, 1, 1⟩ palmSoap false false

end EuLaw.Environment.Deforestation
