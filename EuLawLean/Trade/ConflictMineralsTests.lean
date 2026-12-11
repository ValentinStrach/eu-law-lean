import EuLawLean.Trade.ConflictMinerals

/-!
# Tests for Regulation (EU) 2017/821 (conflict minerals)

Realistic cases on the Annex I lines and thresholds, the Union importer, recycled metals and
stocks, the audit exemption, compliance and ex-post checks, and the dates of the Regulation.
-/

namespace EuLaw.Trade.ConflictMineralsTests

open EuLaw.Time
open EuLaw.Customs
open EuLaw.Trade.ConflictMinerals

-- Annex I: 5 mineral lines, 18 metal lines.
#guard partA.length == 5
#guard partB.length == 18
#guard annexI.length == 23

-- Annex I thresholds inserted by Delegated Regulation 2020/1588 (M1).
#guard (partA.map (·.thresholdKg)) == [5000, 250000, 100000, 4000000, 100]
#guard ((partB.filter (fun l => l.description == "Tin oxides and hydroxides")).map (·.thresholdKg)) == [3600]
#guard ((partB.filter (fun l => l.description == "Tantalates")).map (·.thresholdKg)) == [30]
#guard ((partB.filter (fun l => l.description == "Carbides of tantalum")).map (·.thresholdKg)) == [770]
#guard ((partB.filter (fun l => l.element == .gold)).map (·.thresholdKg)) == [100]

-- Goods.
def tinOre : Goods := ⟨Nomenclature.taric (Nomenclature.cn 2609 0 0) 0, 0, false⟩
def tantalumOre : Goods := ⟨Nomenclature.taric (Nomenclature.cn 2615 90 0) 10, 0, false⟩
def niobiumOre : Goods := ⟨Nomenclature.taric (Nomenclature.cn 2615 90 0) 90, 0, false⟩
def tinUnwrought : Goods := ⟨Nomenclature.taric (Nomenclature.cn 8001 10 0) 0, 0, false⟩
def tinFoil : Goods := ⟨Nomenclature.taric (Nomenclature.cn 8007 0 80) 0, 0, false⟩
def goldBar : Goods := ⟨Nomenclature.taric (Nomenclature.cn 7108 12 0) 0, 9999, true⟩
def goldDore : Goods := ⟨Nomenclature.taric (Nomenclature.cn 7108 12 0) 0, 9000, false⟩
def copperCathode : Goods := ⟨Nomenclature.taric (Nomenclature.cn 7403 11 0) 0, 0, false⟩

-- Line identification.
#guard (lineOf tinOre).map (·.thresholdKg) == some 5000
#guard (lineOf tantalumOre).map (·.description) == some "Tantalum or niobium ores and concentrates"
-- TARIC subdivision 90 of 2615 90 00 (niobium only) is not listed.
#guard inMaterialScope niobiumOre == false
#guard (lineOf tinUnwrought).map (·.description) == some "Tin, unwrought"
#guard (lineOf tinFoil).map (·.description) == some "Tin, other articles"
#guard (lineOf goldBar).map (·.part) == some .metals
#guard (lineOf goldDore).map (·.part) == some .minerals
#guard inMaterialScope copperCathode == false

-- Gold lines.
def goldLineB : Line := ⟨"Gold, 99,5 % or higher, refined", .metals, .gold, .heading 7108, .refined995OrMore, 100⟩
def tinLine : Line := ⟨"Tin, unwrought", .metals, .tin, .heading 8001, .none, 100000⟩

-- Entries: a refiner (id 7) imports gold bars, a customs broker (id 9) declares on behalf of 7.
def bar1 : Entry := { declarant := 7, date := ⟨2022, 2, 10⟩, goods := goldBar, grams := 60000 }
def bar2 : Entry := { declarant := 9, onBehalfOf := some 7, date := ⟨2022, 9, 1⟩, goods := goldBar, grams := 40000 }
def bar3 : Entry := { declarant := 7, date := ⟨2023, 1, 5⟩, goods := goldBar, grams := 99999 }
def barWarehouse : Entry := { declarant := 7, procedure := .customsWarehousing, date := ⟨2022, 3, 1⟩, goods := goldBar, grams := 500000 }
def barScrap : Entry := { declarant := 7, date := ⟨2022, 3, 1⟩, goods := goldBar, grams := 500000, origin := .postConsumer }
def barStock : Entry := { declarant := 7, date := ⟨2022, 4, 1⟩, goods := goldBar, grams := 500000, stock := some (⟨2012, 6, 30⟩, .inventoryList) }
def barStockLate : Entry := { declarant := 7, date := ⟨2022, 4, 1⟩, goods := goldBar, grams := 1000, stock := some (⟨2013, 2, 1⟩, .physicalDateStamp) }

-- Art. 2(l): the broker is not the Union importer.
#guard bar2.importer == 7
#guard annualVolume [bar1, bar2] 9 goldLineB 2022 == 0
-- Art. 1(3): exactly 100 kg is not below the threshold.
#guard annualVolume [bar1, bar2] 7 goldLineB 2022 == 100000
#guard subject [bar1, bar2] 7 goldLineB 2022 == true
#guard subject [bar1] 7 goldLineB 2022 == false
-- 99,999 kg in 2023 stays below.
#guard subject [bar1, bar2, bar3] 7 goldLineB 2023 == false
-- Art. 2(l): customs warehousing does not count; Art. 1(6): recycled; Art. 1(7): old stock.
#guard subject [bar1, barWarehouse] 7 goldLineB 2022 == false
#guard subject [bar1, barScrap] 7 goldLineB 2022 == false
#guard subject [bar1, barStock] 7 goldLineB 2022 == false
-- A stock created on 1 February 2013 is not excluded.
#guard annualVolume [barStockLate] 7 goldLineB 2022 == 1000
#guard stockExcluded ⟨2013, 1, 31⟩ .physicalDateStamp == true
#guard stockExcluded ⟨2013, 1, 31⟩ .otherEvidence == false

-- Art. 1(3): 120 t of unwrought tin.
def tinEntry : Entry := { declarant := 3, date := ⟨2021, 5, 1⟩, goods := tinUnwrought, grams := 120000000 }
#guard subject [tinEntry] 3 tinLine 2021 == true
#guard subject [tinEntry] 3 tinLine 2020 == false

-- Art. 20.
#guard inForce == ⟨2017, 6, 8⟩
#guard appliesFrom .art6 == ⟨2021, 1, 1⟩
#guard appliesFrom .other == ⟨2017, 7, 9⟩
-- Art. 19(6): two months from 30 June 2020 is Sunday 30 August, extended to Monday 31 August.
#guard Date.ofDays (objectionEnd [] ⟨2020, 6, 30⟩ false) == ⟨2020, 8, 31⟩
#guard Date.ofDays (objectionEnd [] ⟨2020, 6, 30⟩ true) == ⟨2020, 10, 30⟩
#guard tacitlyExtended .art1_4 == false
#guard tacitlyExtended .art8_2 == true
#guard thresholdReview 1 == ⟨2024, 1, 1⟩
#guard memberStateReportDue 2025 == ⟨2025, 6, 30⟩

-- Art. 9: list of global responsible smelters and refiners.
def refinerA : Smelter := ⟨"Refiner A", "Zurich"⟩
def refinerB : Smelter := ⟨"Refiner B", "Dubai"⟩
def euList : List ListEntry := [⟨refinerA, false⟩]
#guard listed euList refinerA == true
#guard listed (removeFromList euList refinerA) refinerA == false

-- Art. 6(2).
#guard auditRequired .metals euList [refinerA] false == false
#guard auditRequired .metals euList [refinerA, refinerB] false == true
#guard auditRequired .metals euList [refinerA, refinerB] true == false
#guard auditRequired .metals euList [] false == true
#guard auditRequired .minerals euList [refinerA] true == true

-- A complete file of a gold refiner importing metals in 2022.
def mgmt : Management := ⟨true, true, true, ⟨2021, 1, 1⟩, ⟨2027, 1, 1⟩, true, .collaborative⟩
def mtrace : MineralTrace := ⟨true, true, true, false, false, false, false⟩
def gtrace : MetalTrace := ⟨true, true, true, true, true, false, false, false⟩
def mrisk : MineralRisk := ⟨true, false, false, none, false, false, false, false, false, false, false⟩
def grisk : MetalRisk := ⟨true, true, false, true, true⟩
def goodAudit : Audit := ⟨"Auditor X", true, true, true, true, true, true⟩
def report22 : AnnualReport := ⟨2022, true, true, true, true⟩
def disc : Disclosure := ⟨true, false, true, [report22]⟩
def file : DueDiligence :=
  { naturalPerson := false, part := .metals, management := mgmt, mineralTrace := mtrace,
    metalTrace := gtrace, mineralRisk := mrisk, metalRisk := grisk, chain := [refinerA, refinerB],
    substantiveEvidence := false, audit := some goodAudit, disclosure := disc, documentation := true }

#guard file.compliant euList 2022 == true
#guard exPostCheck euList 2022 file == .compliant
-- No public report for 2023: notice of remedial action for Art. 7.
#guard exPostCheck euList 2023 file == .noticeOfRemedialAction [7]
-- Records kept only four years (Art. 4(c)) and no audit although one smelter is unlisted.
def fileShort : DueDiligence := { file with management := { mgmt with recordsUntil := ⟨2025, 1, 1⟩ }, audit := none }
#guard exPostCheck euList 2022 fileShort == .noticeOfRemedialAction [4, 6]

-- Art. 5(4) last sentence: without smelter audit reports, other evidence does not exempt.
def fileNoReports : DueDiligence := { file with metalRisk := { grisk with smelterAuditReports := false, ownRiskManagement := true }, substantiveEvidence := true, audit := none }
#guard exPostCheck euList 2022 fileNoReports == .noticeOfRemedialAction [6]
def fileReports : DueDiligence := { file with substantiveEvidence := true, audit := none }
#guard exPostCheck euList 2022 fileReports == .compliant

-- Arts. 1(3) and 20(3): no notice in 2020, nor for a 60 kg gold importer in 2022.
#guard scopedCheck [bar1, bar2] 7 goldLineB 2022 euList (file) == .compliant
#guard scopedCheck [bar1, bar2] 7 goldLineB 2022 euList fileShort == .noticeOfRemedialAction [4, 6]
#guard scopedCheck [bar1] 7 goldLineB 2022 euList fileShort == .compliant
def bar2020 : Entry := { declarant := 7, date := ⟨2020, 2, 10⟩, goods := goldBar, grams := 900000 }
#guard scopedCheck [bar2020] 7 goldLineB 2020 euList fileShort == .compliant
-- Art. 7(4): recycled-sources importer.
#guard recycledCheck 2022 ⟨true, false⟩ == .noticeOfRemedialAction [7]
#guard recycledCheck 2022 ⟨true, true⟩ == .compliant

-- Art. 5(1)(b)(ii): disengagement only after failed mitigation.
#guard Response.disengage.valid true false false == true
#guard Response.suspendWithMitigation.valid false true true == true

-- Art. 11(2), (3), Art. 12.
#guard checkWarranted false true == true
#guard checkComplete [.documentation, .onTheSpot] == false
#guard (CheckRecord.mk ⟨2022, 5, 1⟩ true none ⟨2027, 5, 1⟩).ok == true
#guard (CheckRecord.mk ⟨2022, 5, 1⟩ true none ⟨2027, 4, 30⟩).ok == false

-- Art. 18: importers of 600, 300, 60, 30, 10 kg (total 1 000): a 60 kg threshold covers 960.
#guard art18Threshold [600, 300, 60, 30, 10] == 60
#guard coveredVolume [600, 300, 60, 30, 10] 300 == 900
#guard covers95 [600, 300, 60, 30, 10] 300 == false

-- Art. 8(7).
#guard withdrawalRequired true true false true == true
#guard withdrawalRequired true true false false == false

end EuLaw.Trade.ConflictMineralsTests
