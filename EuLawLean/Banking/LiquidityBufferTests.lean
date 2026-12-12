import EuLawLean.Banking.LiquidityBuffer

/-! # Current buffer, post-unwind excess, statutory haircuts and asset classification -/

namespace EuLaw.Banking.LiquidityBuffer.Tests

open EuLaw.Time

private def admitted : Eligibility := ⟨true, true⟩
private def l1 (cents : Nat) : Stock := { level1 := cents * 10000 }
private def l2b (cents : Nat) : Stock := { level2B := cents * 10000 }

-- One cent of market value with a minimum 15% haircut retains exactly 0.85 cents.
#guard directHolding admitted .level2A 1 1500 == some { level2A := 8500 }
#guard directHolding admitted .level2A 1 1499 == none
#guard directHolding ⟨true, false⟩ .ordinaryLevel1 100 0 == none
#guard directHolding admitted .corporateLevel2B 101 5000 == some { level2B := 505000 }
#guard directHolding admitted .coveredLevel1 100 700 == some { level1Covered := 930000 }
#guard corporateDebtClass 1 25_000_000_000 ⟨2020, 3, 5⟩ ⟨2030, 3, 5⟩ == some .level2A
#guard corporateDebtClass 3 25_000_000_000 ⟨2020, 3, 5⟩ ⟨2030, 3, 5⟩ == some .corporateLevel2B
#guard corporateDebtClass 2 24_999_999_999 ⟨2020, 3, 5⟩ ⟨2025, 3, 5⟩ == none
#guard corporateDebtClass 1 25_000_000_000 ⟨2020, 3, 5⟩ ⟨2030, 3, 6⟩ == none

-- EUR 500m, step 1 and 2% excess cover give level 1. Just below EUR 500m, the
-- step-1 exception retains level 2A with 2% rather than 7% cover.
private def euroBond : UnionCoveredBond :=
  ⟨⟨2022, 7, 7⟩, false, true, true, 50_000_000_000, .rated 1, 200⟩
#guard euroBond.classify == some .coveredLevel1
#guard { euroBond with issueSizeCents := 49_999_999_999 }.classify == some .level2A
#guard { euroBond with credit := .rated 2, minimumExcessCoverBP := 699 }.classify == none
#guard { euroBond with credit := .rated 2, minimumExcessCoverBP := 700 }.classify == some .level2A
#guard { euroBond with credit := .unrated 1000 }.classify == some .coveredLevel1
#guard { euroBond with credit := .unrated 2000, minimumExcessCoverBP := 700 }.classify == some .level2A
#guard { euroBond with issueDate := ⟨2022, 7, 8⟩ }.classify == none
#guard { euroBond with issueDate := ⟨2022, 7, 8⟩, directive2019CoveredBond := true }.classify == some .coveredLevel1

-- The portfolio has 60 cents in non-covered level 1 and 40 cents in level 2A.
-- On day 30 the bank gets level 2B collateral back and returns level 1. The
-- adjusted 20/40/40 mix is limited by the 60% level 1 floor, to 100/3 cents.
private def nowStock : Stock := { level1 := 600000, level2A := 400000 }
private def swap (cents : Nat) : Unwind :=
  { kind := .collateralSwap, daysToMaturity := 30
    receivedAtMaturity := .liquid (l2b cents), deliveredAtMaturity := .liquid (l1 cents) }
#guard computedBufferCents nowStock [] == some 100
#guard computedBufferCents nowStock [swap 40] == some (100 / 3)
#guard computedBufferCents nowStock [{ swap 40 with daysToMaturity := 31 }] == some 100
#guard computedBufferCents nowStock [{ swap 40 with kind := .other }] == some 100
#guard computedBufferCents nowStock [swap 61] == none

-- One liquid leg suffices. Incoming level 1 increases the adjusted stock but creates no
-- excess: it does not increase the actual buffer. Large incoming level 2B can produce
-- an excess exceeding the actual stock, in which case the reported buffer is zero.
private def incoming (asset : Stock) : Unwind :=
  { kind := .securedLending, daysToMaturity := 3
    receivedAtMaturity := .liquid asset, deliveredAtMaturity := .nonLiquid }
#guard computedBufferCents (l1 100) [incoming (l1 100)] == some 100
#guard computedBufferCents (l1 2) [incoming (l2b 100)] == some 0
#guard !(Unwind.mk .securedFunding 10 .nonLiquid .nonLiquid .other none).required

-- A case-specific waiver for a Eurosystem NCB requires prior consultation with the
-- counterparty and the ECB. A valid waiver of half the swap leaves the other half to unwind.
private def granted : Waiver := ⟨true, true, true, true⟩
private def waived (amount : Nat) : Unwind :=
  { swap amount with counterparty := .eurosystemNationalCentralBank, waiver := some granted }
#guard computedBufferCents nowStock [waived 40] == some 100
#guard computedBufferCents nowStock [waived 20, swap 20] == some (200 / 3)
#guard computedBufferCents nowStock [{ waived 40 with waiver := some { granted with consultedECBBeforeGrant := false } }] ==
  some (100 / 3)
#guard computedBufferCents nowStock [{ waived 40 with counterparty := .other }] == some (100 / 3)
#guard { granted with consultedECBBeforeGrant := false }.applies .otherMemberStateCentralBank

-- In isolation each of the Annex I(4)(f)-(h) bounds can determine the buffer.
private def coveredHeavy : Stock := { level1 := 30000, level1Covered := 140000 }
private def level2AHeavy : Stock := { level1 := 30000, level2A := 120000 }
private def level2BHeavy : Stock := { level1 := 170000, level2B := 200000 }
#guard computedBufferCents coveredHeavy [] == some 10
#guard computedBufferCents level2AHeavy [] == some 5
#guard computedBufferCents level2BHeavy [] == some 20

end EuLaw.Banking.LiquidityBuffer.Tests
