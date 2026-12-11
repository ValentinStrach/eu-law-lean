import EuLawLean.Budget.MFF

/-!
# Regulation (EU, Euratom) 2020/2093 (MFF 2021-2027): tests

The Annex I and II figures are those of the consolidated text; every scenario (fines revenue,
draws on reserves, interest costs, GNI) is invented. Amounts are in EUR million at 2018 prices
unless stated otherwise.
-/

namespace EuLaw.Budget.MFFTests

open EuLaw.Time EuLaw.Budget.MFF

/-! ## Art. 1 and Annex I -/

#guard covered 2021 && covered 2027 && !covered 2028 && !covered 2020
#guard ceiling .h1 2021 == 19712
#guard ceiling .h2a 2026 == 48302
#guard ceiling .h3Market 2027 == 33886
#guard ceiling .h7Admin 2024 == 7997
#guard ceiling .totalCommitments 2022 == 166070
#guard ceiling .totalPayments 2021 == 154065
#guard ceiling .h4 2028 == 0
-- The 2021 commitment total is low because cohesion (2a) starts in 2022.
#guard ceiling .h2a 2021 * 30 < ceiling .h2a 2022
#guard (row .totalCommitments).sum == 1079523
#guard (row .totalPayments).sum == 1065558
#guard headingSum 2025 == 164377
#guard toCents 1 == 100000000

/-! ## Art. 2: compliance and special instruments -/

/-- Art. 2: a 2024 heading 5 budget at the ceiling, with an EGF case and a Ukraine Facility
    guarantee on top. -/
def h5Budget2024 : List (Funding × Nat) :=
  [(.underCeilings, 2112), (.instrument .egf, 25), (.guarantee .ukraineFacility, 500)]
#guard charged h5Budget2024 == 2112
#guard complies h5Budget2024 (ceiling .h5 2024)
-- One million more under the ceiling breaks it.
#guard !complies ((.underCeilings, 1) :: h5Budget2024) (ceiling .h5 2024)
#guard Guarantee.ukraineFacility.loanCap == some 33000
#guard Guarantee.ukraineSupportLoan.years == some (2026, 2027)
#guard Instrument.flexibility.article == "12" && !Instrument.flexibility.thematic
#guard Instrument.ukraineSupportLoan.thematic

/-! ## Art. 3: own resources ceiling -/

-- Payments of 1,0 % of GNI under an assumed ceiling of 1,40 %: compliant; 1,5 %: not.
#guard respectsOwnResources 170 17000 140
#guard !respectsOwnResources 255 17000 140
#guard lowered 151175 150000 == 150000

/-! ## Art. 4: technical adjustment -/

#guard revalue 1000 2018 == 1000
-- 1,02 ^ 3 = 1,061208: EUR 1 000 million of 2018 is EUR 1 061 million at 2021 prices.
#guard revalue 1000 2021 == 1061
-- The European Solidarity Reserve at 2027 prices: 1 016 x 1,02 ^ 9 = 1 214,2.
#guard revalue solidarityReserveMax 2027 == 1214
#guard revalue (ceiling .totalCommitments 2027) 2027 == 186161
#guard !furtherAdjustmentAllowed false

/-! ## Art. 5 and Annex II -/

-- Fines revenue of EUR 2 500 million in n-1, minus EUR 150 million under Art. 141(1) WA.
#guard finesAvailable 2500 150 == 2350
#guard decide evenSchedule.valid
-- 2022 below the floor: invalid.
#guard !decide (Schedule.valid ⟨1400, 1800, 1800, 1800, 1800, 1555⟩)
-- 2026 above the cap: invalid.
#guard !decide (Schedule.valid ⟨1500, 1500, 1500, 1500, 2100, 2055⟩)
-- Floors met but the total is wrong: invalid.
#guard !decide (Schedule.valid ⟨1500, 1500, 1500, 1500, 1500, 1500⟩)
-- 2027 may exceed EUR 2 000 million.
#guard decide (Schedule.valid ⟨1500, 1500, 1500, 1500, 1500, 2655⟩)
#guard Programme.horizonEurope.key 2023 == 2727 && Programme.horizonEurope.key 2026 == 3134
-- Horizon Europe share of a EUR 1 700 million allocation for 2023: 27,27 %.
#guard programmeAllocation .horizonEurope 2023 1700 == 463
#guard programmeAllocation .eu4Health 2026 1700 == 261
#guard headingKey .h2 2025 == 4776
#guard adjustedCommitmentCeiling .h1 2023 1700 == 19678 + 618
#guard adjustedCommitmentCeiling .h3 2023 1700 == 51893
#guard adjustedCommitmentCeiling .h1 2021 1700 == 19712
#guard adjustedPaymentCeiling 2026 1700 == 152875
#guard adjustedPaymentCeiling 2021 1700 == 154065

/-! ## Arts. 6 and 7 -/

#guard suspendedEntryAllowed 2023 2025
#guard !suspendedEntryAllowed 2023 2026
#guard !suspendedEntryAllowed 2023 2023
#guard art7Applies ⟨2021, 6, 24⟩
#guard !art7Applies ⟨2021, 1, 1⟩
-- EUR 1 000 000 003 cents not used in 2021.
#guard art7Transfer 100000000003 == [25000000003, 25000000000, 25000000000, 25000000000]

/-! ## Arts. 8 to 10 -/

#guard egfAnnualMax == 30 && brexitReserveMax == 4491
#guard octoberQuarterOk 1016 254
#guard !octoberQuarterOk 1016 253
#guard usableBeforeOctober 1016 == 762
#guard solidarityAdvanceAllowed true true 400
#guard !solidarityAdvanceAllowed true true 401
#guard !solidarityAdvanceAllowed false true 100

/-! ## Carry-over (Arts. 9 and 12) -/

-- Emergency Aid Reserve: EUR 100 million carried from 2024, EUR 508 million for 2025, a draw of
-- EUR 300 million takes the 2024 portion first.
#guard drawOldestFirst [100, 508] 300 == [0, 308]
-- A small draw only touches the oldest tranche.
#guard drawOldestFirst [100, 508] 40 == [60, 508]
-- At the end of 2025 the remaining 2024 portion lapses (window n+1).
#guard yearEnd reserveWindow [60, 508] == (60, [508])
-- Flexibility Instrument: tranches of 2023, 2024 and 2025 (window n+2): 2023 lapses.
#guard yearEnd flexibilityWindow [100, 200, 1346] == (100, [200, 1346])
#guard yearEnd flexibilityWindow [200, 1346] == (0, [200, 1346])
#guard flexibilityBase 2023 == 915 && flexibilityBase 2024 == 1346 && flexibilityBase 2028 == 0
-- 2026: EUR 60 million of the Emergency Aid Reserve lapsed in 2025.
#guard flexibilityAnnual 2026 0 60 == 1406

/-! ## Art. 10a: EURI -/

#guard euriCoverable 2024 5000 == 0
#guard euriCoverable 2025 3000 == 668
#guard euriCoverable 2026 3000 == 0
#guard euriCoverable 2027 5000 == 832
#guard euriSplit 832 500 == (500, 332)
#guard euriSplit 832 1000 == (832, 0)
#guard euriMobilisable 2025 3000 600 true
#guard !euriMobilisable 2025 3000 600 false
#guard !euriMobilisable 2025 3000 700 true

/-! ## Arts. 10b and 10c: Ukraine -/

#guard ukraineScheduleValid [5000, 5000, 5000, 2000]
#guard !ukraineScheduleValid [5000, 5000, 5000, 5000]
#guard !ukraineScheduleValid [3000, 8000]
#guard ukraineScheduleValid [3000, 7000]
#guard !ukraineScheduleValid [1000, 1000, 1000, 1000, 1000]
#guard ukraineSupportLoanMobilisable true true .enhancedCooperationDebtService
#guard !ukraineSupportLoanMobilisable true false .enhancedCooperationDebtService

/-! ## Art. 11: Single Margin Instrument -/

-- An invented GNI of EUR 17 000 000 million: caps of EUR 6 800 and 5 100 million.
#guard smiCommitmentCap 17000000 == 6800
#guard smiPaymentCap 17000000 == 5100
/-- Art. 11(1)(a): margins of n-1 used within what is available. -/
def ordinary : SmiRecourse := ⟨1200, 1500, 0, 0, false, false⟩
#guard ordinary.lawful 17000000
/-- Art. 11(1)(c): offset amounts while margins of point (a) are still unused. -/
def premature : SmiRecourse := ⟨1200, 1500, 500, 0, true, true⟩
#guard !premature.lawful 17000000
/-- Art. 11(1)(c): offset amounts as a last resort after exhausting point (a). -/
def lastResortCase : SmiRecourse := ⟨1500, 1500, 500, 300, true, true⟩
#guard lastResortCase.lawful 17000000
-- Above 0,04 % of GNI: unlawful.
#guard !lastResortCase.lawful 4000000
#guard paymentAdjustmentCap 2024 0 0 == none
#guard paymentAdjustmentCap 2025 1700 0 == some 9700
#guard paymentAdjustmentCap 2026 1700 5000 == some 17700
#guard paymentAdjustmentCap 2027 0 0 == some 15000
#guard offsetAdjustment 151175 151175 3000 == (148175, 154175)

/-! ## Arts. 13 to 18 -/

#guard RevisionGround.enlargement.mandatory && !RevisionGround.unforeseen.mandatory
#guard unforeseenRevisionAllowed true true && !unforeseenRevisionAllowed true false
#guard spaceMax == 13202 && iterMax == 5000

/-! ## Arts. 20 to 22 -/

#guard unityRespected [⟨true, false⟩, ⟨true, true⟩]
#guard !unityRespected [⟨true, false⟩, ⟨false, true⟩]
#guard proposalInTime ⟨2025, 6, 30⟩
#guard !proposalInTime ⟨2025, 7, 1⟩
#guard entryIntoForce == ⟨2020, 12, 25⟩
#guard applicationDate == ⟨2021, 1, 1⟩

end EuLaw.Budget.MFFTests
