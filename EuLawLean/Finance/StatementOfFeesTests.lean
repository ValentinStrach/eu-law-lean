import EuLawLean.Finance.StatementOfFees

/-! # Worked statement-of-fees cases under Regulation 2018/33 -/

namespace EuLaw.Finance.StatementOfFees.Tests

-- Arts. 10(3)-(6) and 11: seven transfers were made, five charged. A branch transfer has a
-- separate fee from an online transfer. The latter changed price in February and went back
-- to its original price in March: three unit-fee lines survive, including the repeated price.
def online : FeeType := ⟨"Online transfer", ["above the threshold"],
  [⟨⟨2026, 1, 1⟩, 100, 1⟩, ⟨⟨2026, 2, 1⟩, 200, 1⟩, ⟨⟨2026, 3, 1⟩, 100, 2⟩]⟩
def branch : FeeType := ⟨"Branch transfer", [], [⟨⟨2026, 1, 1⟩, 350, 1⟩]⟩
def transfers : Service := ⟨"Credit transfer", 7, [online, branch]⟩
#guard transfers.countCells true == .counts 7 5
#guard transfers.totalCents == 850
#guard online.lines.1 == [.leftAligned "Online transfer", .rightIndented "above the threshold"]
#guard online.lines.2 == [(⟨2026, 1, 1⟩, 100), (⟨2026, 2, 1⟩, 200), (⟨2026, 3, 1⟩, 100)]
#guard (transfers.types.map (fun t => t.lines.1)).length == 2
-- One order can trigger two distinct fees (setup and execution): no artificial cap at uses.
#guard (Service.countCells ⟨"Standing order", 1, [⟨"Setup", [], [⟨⟨2026, 1, 1⟩, 150, 1⟩]⟩,
  ⟨"Execution", [], [⟨⟨2026, 1, 1⟩, 50, 1⟩]⟩]⟩ true) == .counts 1 2
-- Four free uses. Only a permitted/required national disclosure invokes the blank/not-charged
-- cells. A row for a service used zero times does not meet the statutory trigger.
def freeService : Service := ⟨"Debit card payments", 4, [⟨"Online", [], [⟨⟨2026, 1, 1⟩, 0, 4⟩]⟩]⟩
#guard freeService.countCells true == .blankUsesAndFeeNotCharged
#guard freeService.countCells false == .counts 4 0
#guard ({ freeService with uses := 0 }).countCells true == .counts 0 0

-- Arts. 12-13: twelve withdrawals, ten covered by a period allowance. The two excess uses
-- cost EUR 1 and EUR 2 respectively. The separate package has been billed EUR 5 three times.
def withdrawals : PackageService := ⟨"Withdrawals above the allowance", [⟨some 10, 12⟩],
  [⟨"Cash withdrawal", [], [⟨⟨2026, 1, 1⟩, 100, 1⟩, ⟨⟨2026, 3, 1⟩, 200, 1⟩]⟩]⟩
def monthly : Package := ⟨"Everyday account", .separateRegular "monthly" 12, 500, 7, 3, [withdrawals]⟩
#guard monthly.entry == .separate 500 1500 3 (some ("monthly", 6000))
#guard monthly.excessRows.map (fun s => s.countCells true) == [.counts 2 2]
#guard !monthly.mustDeleteExcessNotice
#guard monthly.totals == ⟨300, 1500⟩
#guard monthly.totals.summaryCents == 1800
#guard (statementTables? [] [monthly]).map (fun t =>
  (t.generalPackageRows.length, t.separatelyChargedPackages.length, t.serviceRows.length,
   t.totals.summaryCents)) == some (0, 1, 1, 1800)

-- If the package is part of the general account fee, its seven uses and three charges go
-- on its row. There is no separate package table. Moving that fee leaves the summary intact.
def bundled : Package := { monthly with billing := .generalAccountFee }
#guard bundled.entry == .general 7 500 3
#guard bundled.totals == ⟨1800, 0⟩
#guard (statementTables? [transfers] [bundled]).map (fun t =>
  (t.generalPackageRows.length, t.separatelyChargedPackages.length, t.serviceRows.length,
   t.totals.summaryCents)) == some (1, 0, 2, 2650)
#guard (statementTables? [] []).map (fun t => t.separatelyChargedPackages.length) == some 0

def otherPackage : Package := { monthly with description := "Travel", billing := .separateIrregular, unitCents := 700 }
#guard mustUseDistinctTables monthly otherPackage true true
#guard !mustUseDistinctTables bundled otherPackage true true
#guard !mustUseDistinctTables monthly otherPackage true false
#guard otherPackage.entry == .separate 700 2100 3 none

-- Compare allowances within each window. One spare withdrawal in February cannot absorb
-- January's excess. If the bank waived that excess, there is no actual fee to list.
def waived : PackageService := ⟨"Withdrawal", [⟨some 3, 4⟩, ⟨some 3, 2⟩], []⟩
#guard waived.excessService.uses == 1
#guard ({ monthly with services := [waived] }).excessRows.isEmpty
#guard !({ monthly with services := [waived] }).mustDeleteExcessNotice
-- Exactly at the cap and unlimited usage both trigger deletion of the excess notice.
def within : PackageService := ⟨"Withdrawal", [⟨some 3, 3⟩, ⟨none, 30⟩], []⟩
#guard ({ monthly with services := [within] }).mustDeleteExcessNotice
#guard !({ monthly with services := [within, waived] }).mustDeleteExcessNotice
-- A charge labelled excess when all withdrawals were covered requires correction.
#guard (statementTables? [] [{ monthly with services := [{ withdrawals with windows := [⟨none, 12⟩] }] }]).isNone

-- Art. 9(2)-(4): the summary can distinguish a non-interest-bearing account from a period
-- of no earnings on an interest-bearing account. No fee is added to either interest amount.
#guard summaryInterest none true == .interestNotApplicable
#guard summaryInterest (some 0) true == .amount 0
#guard summaryInterest none false == .noSpecialEntrySpecified
#guard summaryInterest (some 0) false == .noSpecialEntrySpecified
#guard summaryInterest (some 285) false == .amount 285
-- Art. 15(4)-(5): the separate detail column for interest earned has no national proviso.
#guard earnedInterestDetailCell none == .interestNotApplicable
#guard earnedInterestDetailCell (some 0) == .amount 0
#guard comprehensiveIndicator false 5100 == none
#guard comprehensiveIndicator true 5100 == some 5100

-- A EUR 18 fee summary stays EUR 18 when overdraft interest is EUR 2.85 and the account
-- pays no credit interest. The comprehensive indicator is omitted unless required.
#guard (statementTables? [] [monthly]).map (fun t => t.summary (some 285) none true true false 999) ==
  some ⟨1800, .amount 285, .interestNotApplicable, none⟩

end EuLaw.Finance.StatementOfFees.Tests
