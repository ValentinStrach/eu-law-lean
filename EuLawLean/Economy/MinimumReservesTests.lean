import EuLawLean.Economy.MinimumReserves

/-!
# Minimum reserves (Council Regulation (EC) No 2531/98): tests

Worked cases for `MinimumReserves.lean`, checked against the consolidated text
01998R2531-20020126, Regulation 134/2002 and the original text of Regulation 2532/98. Amounts in
euro cents, ratios and rates in basis points. The ECB choices (exclusion shares, ratios,
marginal lending rate, day-count basis) below are hypothetical figures.
-/

namespace EuLaw.Economy.MinimumReservesTests

open EuLaw.Time EuLaw.Economy EuLaw.Economy.MinimumReserves

/-! ## Arts. 1, 2 and 8: who is subject -/

-- Features: is the entity being wound up? Hypothetical ECB criterion: exempt if so.
def windingUp : ExemptionCriteria Bool := fun w => w

def frenchBank : Institution Bool := ⟨some .france, true, false⟩
def bulgarianBank : Institution Bool := ⟨some .bulgaria, true, false⟩
def danishBank : Institution Bool := ⟨none, true, false⟩
def bankInLiquidation : Institution Bool := ⟨some .germany, true, true⟩

-- Art. 8: the reserve rules apply from 1 January 1999, not in December 1998.
#guard !subject windingUp frenchBank ⟨1998, 12, 31⟩
#guard subject windingUp frenchBank ⟨1999, 1, 1⟩
-- Art. 1(1): Bulgaria adopted the euro on 1 January 2026.
#guard !subject windingUp bulgarianBank ⟨2025, 12, 31⟩
#guard subject windingUp bulgarianBank ⟨2026, 1, 1⟩
-- Art. 1(1): Denmark does not participate.
#guard !subject windingUp danishBank ⟨2026, 12, 11⟩
-- Art. 2: exemption.
#guard !subject windingUp bankInLiquidation ⟨2026, 12, 11⟩
-- Art. 8: Art. 5 applies from 27 November 1998, Art. 4 from 1 January 1999.
#guard appliesFrom .art5 == ⟨1998, 11, 27⟩
#guard appliesFrom .art4 == ⟨1999, 1, 1⟩
#guard regulatoryPowerCovers .art3 && !regulatoryPowerCovers .art7

/-! ## Art. 3: the basis -/

-- ECB choices: interbank liabilities fully excluded, the Art. 3(2) alternative not chosen,
-- deduction of assets allowed from category 1.
def rules : BaseRules := ⟨10000, false, 0, fun c => c == 1⟩

-- Category 1: overnight deposits; category 2: long-term debt.
def deposits : Liability := ⟨.acceptanceOfFunds, .other, false, 1, 500000000⟩
def interbank : Liability := ⟨.acceptanceOfFunds, .institution, false, 1, 200000000⟩
def ncbLoan : Liability := ⟨.acceptanceOfFunds, .centralBank, false, 1, 300000000⟩
def guarantee : Liability := ⟨.offBalanceSheet, .other, false, 1, 50000000⟩
def bonds : Liability := ⟨.acceptanceOfFunds, .other, true, 2, 400000000⟩

def book : List Liability := [deposits, interbank, ncbLoan, guarantee, bonds]

-- Art. 3(1)(iii), (iv): interbank and central bank liabilities excluded; (ii) the
-- off-balance-sheet item counts.
#guard categoryBase rules book 1 == 550000000
#guard categoryBase rules book 2 == 400000000
#guard categories book == [1, 2]
#guard totalBase rules book [] == 950000000

-- Art. 3(1)(iii): partial exclusion of 30 %.
def rules30 : BaseRules := { rules with interbankExclusionBp := 3000 }
#guard contribution rules30 interbank == 140000000

-- Art. 3(3): EUR 100 000 of assets deducted from category 1 is allowed, from category 2 not.
def assetsCat1 : Deduction := ⟨.assets, 1, 10000000⟩
def assetsCat2 : Deduction := ⟨.assets, 2, 10000000⟩
#guard totalBase rules book [assetsCat1] == 940000000
#guard totalBase rules book [assetsCat2] == 950000000

-- Art. 3(2): with the alternative, negotiable interbank debt stays with the debtor and the
-- holder deducts 100 % of its holdings.
def rulesHolder : BaseRules := ⟨10000, true, 10000, fun _ => false⟩
def interbankCD : Liability := ⟨.acceptanceOfFunds, .institution, true, 1, 200000000⟩
#guard contribution rules interbankCD == 0
#guard contribution rulesHolder interbankCD == 200000000
#guard allowedDeduction rulesHolder ⟨.holdingsOfNegotiableDebt, 1, 80000000⟩ == 80000000
#guard allowedDeduction rules ⟨.holdingsOfNegotiableDebt, 1, 80000000⟩ == 0
-- A deduction larger than the category basis gives zero, not a negative basis.
#guard netBase rules book [⟨.assets, 1, 900000000⟩] 1 == 0

/-! ## Art. 4: ratios -/

-- 1 % on category 1, 0 % on category 2 (both lawful).
def ratios : Ratios := fun c => if c == 1 then 100 else 0
#guard ratiosLawfulOn (categories book) ratios
#guard requirement rules ratios book [] == 5500000
-- The ceiling: 10 % is lawful, 10.01 % is not.
#guard ratiosLawfulOn [1] (fun _ => 1000)
#guard !ratiosLawfulOn [1] (fun _ => 1001)
#guard requirement rules (fun _ => 1000) book [] == 95000000

/-! ## Art. 6: verification -/

#guard verificationLawful ⟨.ecb, false, true, [.examineBooks]⟩
#guard verificationLawful ⟨.nationalCentralBank, true, true, verificationPowers⟩
#guard !verificationLawful ⟨.nationalCentralBank, false, true, [.requireDocuments]⟩
#guard !verificationLawful ⟨.ecb, false, false, [.obtainExplanations]⟩
#guard memberStateMustAssist true

/-! ## Art. 7(1): sanctions -/

-- Required EUR 55 000, held EUR 40 000 on average: shortfall EUR 15 000 over 30 days.
#guard shortfall 5500000 4000000 == 1500000
def sf : Shortfall := ⟨1500000, 30⟩

-- Marginal lending rate 2.40 %: caps 7.40 % (plus five points) or 4.80 % (twice).
#guard penaltyRateCap 240 .plusFivePoints == 740
#guard penaltyRateCap 240 .twiceRate == 480
-- 7.40 % for 30 days on EUR 15 000 with a 360-day basis: EUR 92.50.
#guard penaltyPayment sf 740 360 == 9250
#guard sanctionLawful 240 360 sf (.penaltyInterest .plusFivePoints 740 9250)
#guard !sanctionLawful 240 360 sf (.penaltyInterest .twiceRate 740 9250)
#guard !sanctionLawful 240 360 sf (.penaltyInterest .plusFivePoints 741 9250)
-- Deposit: up to EUR 45 000, maturity up to 30 days.
#guard sanctionLawful 240 360 sf (.deposit 4500000 30)
#guard !sanctionLawful 240 360 sf (.deposit 4500001 30)
#guard !sanctionLawful 240 360 sf (.deposit 4500000 31)
-- No shortfall, no sanction.
#guard !sanctionLawful 240 360 ⟨0, 30⟩ (.deposit 0 0)

/-! ## Art. 7(2): procedure -/

-- Decision notified (received) on Monday 2 March 2026: last day to request a review is
-- Tuesday 17 March 2026.
#guard reviewRequestDeadline [] ⟨2026, 3, 2⟩ == ⟨2026, 3, 17⟩
-- Notified on Friday 13 March 2026: the period ends on Saturday 28 March, extended to Monday
-- 30 March (Art. 3(4) of Regulation 1182/71).
#guard reviewRequestDeadline [] ⟨2026, 3, 13⟩ == ⟨2026, 3, 30⟩
-- No review: enforceable from the day after the deadline.
#guard !enforceable [] ⟨2026, 3, 2⟩ none none ⟨2026, 3, 17⟩
#guard enforceable [] ⟨2026, 3, 2⟩ none none ⟨2026, 3, 18⟩
-- Review requested on 10 March 2026: Governing Council has two months (to 11 May 2026,
-- 10 May being a Sunday).
#guard governingCouncilDeadline [] ⟨2026, 3, 10⟩ == ⟨2026, 5, 11⟩
#guard !enforceable [] ⟨2026, 3, 2⟩ (some ⟨2026, 3, 10⟩) none ⟨2026, 4, 30⟩
#guard enforceable [] ⟨2026, 3, 2⟩ (some ⟨2026, 3, 10⟩) (some ⟨2026, 4, 20⟩) ⟨2026, 4, 30⟩
#guard enforceable [] ⟨2026, 3, 2⟩ (some ⟨2026, 3, 10⟩) none ⟨2026, 5, 12⟩
-- Before Regulation 134/2002: a request received on 7 January 2002 (Monday) gave the
-- Governing Council fifteen days, to 22 January 2002.
#guard governingCouncilDeadline [] ⟨2002, 1, 7⟩ == ⟨2002, 1, 22⟩
-- Art. 7(2): Art. 3(1) to (4) and Art. 2(1), (3) of Regulation 2532/98 disapplied.
#guard disapplied (.art3 3) && disapplied (.art2 3) && !disapplied (.art3 5)

/-! ## Art. 7(3): other failures -/

-- Late reporting (Art. 6): a fine of EUR 500 000 is within the limits, EUR 500 001 is not.
#guard otherFineLawful limits1998 50000000
#guard !otherFineLawful limits1998 50000100
#guard periodicLawful limits1998 1000000 6
#guard !periodicLawful limits1998 1000000 7
#guard availableSanctions .otherObligation == [.fine, .periodicPenaltyPayment]

end EuLaw.Economy.MinimumReservesTests
