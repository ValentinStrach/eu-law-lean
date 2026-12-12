import EuLawLean.Banking.LiquidityCoverage

/-! Liquidity coverage and restoration tests for Regulation 2015/61. -/

namespace EuLaw.Banking.LiquidityCoverage.Tests

open EuLaw.Time LiquidityBuffer LiquidityFlows

-- Arts. 38 and 39. The commencement and binding dates differ.
#guard entry == ⟨2015, 2, 6⟩
#guard floorBP ⟨2015, 9, 30⟩ 0 == none
#guard floorBP ⟨2015, 10, 1⟩ 0 == some 6000
#guard floorBP ⟨2016, 1, 1⟩ 0 == some 7000
#guard floorBP ⟨2017, 1, 1⟩ 0 == some 8000
#guard floorBP ⟨2017, 12, 31⟩ 9000 == some 9000
#guard floorBP ⟨2018, 1, 1⟩ 0 == some 10000
#guard floorBP ⟨2018, 1, 1⟩ 10100 == some 10000

-- Art. 2. A local rule may increase stressed outflows and reduce inflows.
#guard individualDuty true false
#guard !individualDuty true true
#guard !individualDuty false false
#guard consolidatedRates 500 1000 5000 4000 == (1000, 4000)
#guard consolidatedRates 500 300 5000 10000 == (500, 5000)
#guard recognisedAbroad 110 75 true true true == 110
#guard recognisedAbroad 110 75 true true false == 75
#guard recognisedAbroad 110 75 false true true == 0
#guard recognisedAbroad 110 75 true false true == 0

-- Art. 4(5). Neither 3% currency individually reaches the threshold, but
-- together they trigger separate monitoring of the reporting-currency subset.
#guard !monitorOther 30 1000 false
#guard monitorOther 50 1000 false
#guard monitorOther 30 1000 true
#guard separateDomestic [30, 30] 1000
#guard separateDomestic [49, 1] 1000
#guard !separateDomestic [25, 24] 1000

#guard currencyDuties true true true 1000 [(30, false, false), (30, false, false)]
#guard !currencyDuties true true false 1000 [(30, false, false), (30, false, false)]
#guard !currencyDuties true true true 1000 [(50, false, false)]
#guard !currencyDuties true true true 1000 [(10, true, false)]
#guard !currencyDuties false true true 1000 []
#guard !currencyDuties true false true 1000 []

-- Art. 5. The listed downgrade illustration stops at three notches.
#guard (Indicator.downgrade 3 true).listed
#guard !(Indicator.downgrade 4 true).listed
#guard !(Indicator.downgrade 1 false).listed
#guard Indicator.unscheduledDraws.listed

-- Arts. 4, 17, 20, 24 and 33. A stable EUR 100,000 deposit generates EUR
-- 5,000 of outflows. EUR 4,000 of ordinary inflows are capped at EUR 3,750.
-- An unencumbered EUR 1,250 level 1 buffer meets the requirement exactly.
private def day : Date := ⟨2026, 12, 12⟩
private def account : RetailOutflows.Slice := {
  cents := 10000000, risk := { totalClientBalance := 10000000 }
  relationship := { activeMonths := 12 }, guarantee := .covered }
private def bank : Portfolio := {
  current := {level1 := 125000 * 10000}
  retail := [account]
  inflows := { ordinary := (Claim.mk .standard 400000 30 true false false false false).weighted }
  reconciledWithoutDuplicates := true }
private def assess (p : Portfolio) (use : Bool := false) : Option Position :=
  (p.calculate day).map (fun c => c.position use)
private def ratio (p : Portfolio) : Option Rat := (p.calculate day).bind Calculation.percent
#guard (bank.calculate day).map Calculation.requirement == some 125000
#guard ratio bank == some 100
#guard assess bank == some .covered
#guard (bank.calculate ⟨2022, 7, 7⟩).isNone
#guard (bank.calculate ⟨2022, 7, 8⟩).isSome
#guard ({ bank with reconciledWithoutDuplicates := false } : Portfolio).calculate day |>.isNone
#guard assess { bank with retail := [{ account with cents := 10000001 }] } == none
-- Losing the stability condition doubles outflows and leaves the full
-- EUR 4,000 of inflows below the new cap.
#guard (({ bank with retail := [{ account with relationship := {} }] } : Portfolio).calculate day).map
  Calculation.requirement == some 600000
-- A one-cent deficit is not rounded away.
private def short : Portfolio := { bank with current := { level1 := 124999 * 10000 } }
#guard assess short == some .belowMinimum
#guard assess short true == some .stressDrawdown
#guard ratio short == some (124999 / 1250)
#guard (short.calculate day).map (fun c => c.trigger false) == some true
#guard (bank.calculate day).map (fun c => c.trigger true) == some true
#guard (bank.calculate day).map (fun c => c.trigger false) == some false
-- Inconsistent deliveries invalidate the calculation, even with ample inflows.
private def missingCollateral : Unwind := {
  kind := .collateralSwap, daysToMaturity := 30, receivedAtMaturity := .nonLiquid
  deliveredAtMaturity := .liquid { level2B := 10000 } }
#guard assess { bank with transactions := [missingCollateral] } == none
#guard assess { bank with transactions := [{ missingCollateral with daysToMaturity := 31 }] } ==
  some .covered

-- A fully matched amount has no finite percentage. The comparison remains defined.
private def offset : Portfolio := { bank with inflows := { exempt := 500000 * 10000 } }
#guard ratio offset == none
#guard assess offset == some .covered

-- Art. 4(4), CRR Art. 414. A permitted stress drawdown can still trigger reports.
#guard followUp true false false == .daily
#guard followUp true false true == .authorisedSchedule
#guard followUp true true false == .ordinary
#guard followUp false false false == .ordinary

-- Art. 17(5). A favourable report need not propose alternatives.
private def report : UnwindReport := {
  sent := ⟨2020, 11, 19⟩, assessedSuitability := true, assessedBusinessAndRisk := true
  assessedMarkets := true, assessedEconomy := true, assessedMonetaryTransmission := true
  assessedChange := true, adverseFinding := false, alternativesRecommended := false
  alternativesEvaluated := false }
#guard report.followsProvision false false
#guard !report.followsProvision true false
#guard !{ report with sent := ⟨2020, 11, 20⟩ }.followsProvision false false
#guard !{ report with adverseFinding := true }.followsProvision true true
#guard { report with
  adverseFinding := true, alternativesRecommended := true, alternativesEvaluated := true }.followsProvision true true

end EuLaw.Banking.LiquidityCoverage.Tests
