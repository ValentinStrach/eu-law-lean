import EuLawLean.Banking.LiquidityFlows

/-! Eligibility and allocation cases under Articles 20, 32 and 33. -/

namespace EuLaw.Banking.LiquidityFlows.Tests

-- Art. 32(1)-(3). One cent of principal can give half a cent of cash flow.
private def cash : Claim := { kind := .standard, cents := 100, days := 30 }
#guard cash.weighted == 1000000
#guard { cash with days := 31 }.weighted == 0
#guard { cash with contractual := false }.weighted == 0
#guard { cash with pastDue := true }.weighted == 0
#guard { cash with performanceDoubt := true }.weighted == 0
#guard { cash with alreadyInBuffer := true }.weighted == 0
#guard { cash with newObligation := true }.weighted == 0
#guard { cash with kind := .nonFinancialPrincipal, cents := 1 }.weighted == 5000
#guard { cash with kind := .openEndedLoan }.weighted == 200000
#guard { cash with kind := .ordinaryUndrawnFacility }.weighted == 0
-- Art. 32(8). The same matching outflows cannot be used once per receipt.
#guard receipts [cash, cash] (some 1200000) == 1200000
#guard receipts [cash, cash] none == 2000000
#guard receipts [cash] (some 0) == 0

-- Art. 33(2). Approve part of a qualifying inflow. Preserve the rest in
-- its own class and reject an over-allocation.
private def part : Flow := {
  amount := 100, link := .qualifyingGroupDeposit, approvedExemption := some 35 }
#guard part.allocate .ordinary == some ⟨35, 0, 65⟩
#guard part.allocate .higher == some ⟨35, 65, 0⟩
#guard part.allocate .exempt == some ⟨100, 0, 0⟩
#guard { part with approvedExemption := none }.allocate .ordinary == some ⟨0, 0, 100⟩
#guard { part with approvedExemption := some 101 }.allocate .ordinary == none
#guard { part with link := .unrelated }.allocate .ordinary == none
#guard { part with link := .qualifyingPassThrough }.allocate .ordinary == some ⟨35, 0, 65⟩
#guard { part with link := .linkedUndertaking }.allocate .ordinary == some ⟨35, 0, 65⟩

-- Art. 33(3)-(5). Exactly 80% fails. Check the distinct exemptions.
private def lender : Specialisation := {
  business := .motorFinance, mainActivity := 8001, balanceSheet := 10000
  matchingTiming := true, significantRetailFunding := false, lowRisk := true
  annualDisclosure := true, priorApproval := true }
#guard lender.cap == .higher
#guard { lender with mainActivity := 4500 + 3800 }.cap == .higher
#guard { lender with mainActivity := 8000 }.cap == .ordinary
#guard { lender with business := .consumerCredit }.cap == .higher
#guard { lender with business := .leasingFactoring }.cap == .exempt
#guard { lender with business := .other }.cap == .ordinary
#guard { lender with lowRisk := false }.cap == .ordinary
#guard { lender with priorApproval := false }.cap == .ordinary
#guard { lender with annualDisclosure := false }.cap == .ordinary
#guard { lender with significantRetailFunding := true }.cap == .ordinary
#guard { lender with matchingTiming := false }.cap == .ordinary
#guard specialistDisclosure true true true true
#guard !specialistDisclosure true false true true

-- Arts. 2(3)(e), 33(6). Consolidation cannot transfer a surplus to another
-- group member or reclassify restricted inflows as exempt.
#guard acceptsOnConsolidation ⟨10, 100, 0⟩ ⟨10, 90, 0⟩ 100
#guard !acceptsOnConsolidation ⟨10, 100, 0⟩ ⟨10, 91, 0⟩ 100
#guard !acceptsOnConsolidation ⟨10, 100, 0⟩ ⟨11, 89, 0⟩ 100

-- Annex II. An exempt amount is deducted first. The higher-cap amount
-- uses up part of the denominator for applying the 75% cap.
#guard (Inflows.mk 0 0 200).net60 100 == 25 * 60
#guard (Inflows.mk 0 200 200).net60 100 == 10 * 60
#guard (Inflows.mk 120 90 200).net60 100 == 0
#guard (Inflows.mk 20 45 100).net60 120 == 1050
#guard (Inflows.mk 0 1 100).net60 100 == 1490
#guard (Inflows.mk 0 0 0).net60 100 == 100 * 60
#guard (Inflows.mk 0 0 0).net60 0 == 0
#guard (Inflows.mk 3 2 1).add ⟨1, 0, 2⟩ == ⟨4, 2, 3⟩

end EuLaw.Banking.LiquidityFlows.Tests
