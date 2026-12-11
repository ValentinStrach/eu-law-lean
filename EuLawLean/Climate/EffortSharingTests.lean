import EuLawLean.Climate.EffortSharing

/-!
# Tests for Regulation (EU) 2018/842 (Effort Sharing Regulation)

The Member State inputs below are illustrative round figures, not the values of the Commission
implementing acts under Art. 4(3).
-/

namespace EuLaw.Climate.EffortSharingTests

open EuLaw.Time
open EuLaw.Climate.EffortSharing

-- Art. 1: the Union target after Reg 2023/857, and before.
#guard unionTargetPct == 40 && unionTargetPctOriginal == 30

-- Art. 2: scope.
#guard counted .agriculture 5 == 5
#guard counted .etsActivity 5 == 0
#guard counted .civilAviationCO2 5 == 0
#guard counted .maritimeTransport 5 == 5

-- Annex I, both columns.
#guard annexICol1 .BG == 0 && annexICol2 .BG == 100
#guard annexICol1 .EL == 160 && annexICol2 .EL == 227
#guard annexICol2 .DE == 500 && annexICol2 .SE == 500 && annexICol2 .MT == 190

-- Annexes II to IV.
#guard annexIIPct .MT == 7 && annexIIPct .IE == 4 && annexIIPct .DE == 0
#guard annexIII .LU == 250 && annexIII .FR == 58200
#guard annexIV .RO == 10932743 && annexIV .DE == 0

-- Art. 4: illustrative Member State with 2005 emissions of 1 000 000 t.
def deInputs : Inputs := ⟨1000000, 900000, 850000⟩

#guard limit 1000000 (annexICol1 .DE) == 620000
#guard limit 1000000 (annexICol2 .DE) == 500000
-- Art. 4(2)(a): the 2019 5/12 start gives the lower AEA in 2021 and 2022.
#guard trajA1 deInputs .DE 2021 == 858110 && trajA2 deInputs .DE 2021 == 872000
#guard aea deInputs .DE 2021 == 858110
#guard aea deInputs .DE 2022 == 831653
-- Art. 4(2)(b), (c).
#guard aea deInputs .DE 2025 == 707283
#guard aea deInputs .DE 2026 == 724000
#guard aea deInputs .DE 2030 == 500000
-- Counterexample: the 2026 reset on the 2021-2023 average can raise the AEA above 2025's.
#guard aea deInputs .DE 2025 < aea deInputs .DE 2026
-- Non-vacuity of `aea_antitone_2026_2030`: its hypothesis holds here.
#guard limit deInputs.e2005 (annexICol2 .DE) ≤ deInputs.avg2123
#guard aea deInputs .DE 2027 ≤ aea deInputs .DE 2026 && aea deInputs .DE 2030 ≤ aea deInputs .DE 2029

-- Art. 4(2)(a) with a 0 % target (Bulgaria): the trajectory rises if 2016-2018 emissions were
-- below 2005.
def bgInputs : Inputs := ⟨1000000, 900000, 950000⟩
#guard aea bgInputs .BG 2022 > aea bgInputs .BG 2021
#guard aea bgInputs .BG 2030 == 900000

-- Art. 10(2): Malta's 2021 AEA increased by the Annex IV amount.
def mtInputs : Inputs := ⟨1000000, 950000, 900000⟩
#guard adjustedAEA mtInputs .MT 2021 == aea mtInputs .MT 2021 + 774000
#guard adjustedAEA mtInputs .MT 2022 == aea mtInputs .MT 2022
#guard adjust 1000 50 20 == 1030

-- Art. 5(1), (2): borrowing.
#guard maxBorrow 2025 1000000 == 75000
#guard maxBorrow 2026 1000000 == 50000
#guard maxBorrow 2030 1000000 == 0

-- Art. 5(3): banking.
def flatAEAs : Nat → Nat := fun _ => 1000
#guard bankLevel flatAEAs 2021 == 750
#guard bankLevel flatAEAs 2023 == 750
#guard bankLevel flatAEAs 2029 == 2250
#guard bankable flatAEAs 2023 700 200 == 50
#guard bankable flatAEAs 2030 0 200 == 0

-- Art. 5(4), (5a) and 9(1)(b): transfers.
#guard maxAdvanceTransfer 2025 1000 == 100
#guard maxAdvanceTransfer 2026 1000 == 150
#guard mayTransfer true 0 && !mayTransfer true 5 && !mayTransfer false 0

-- Art. 4(4): pro rata reduction.
#guard proRata 100 [60, 60] == [50, 50]
#guard proRata 100 [30, 40] == [30, 40]
-- Rounding down can leave part of the cap unused.
#guard proRata 2 [1, 1, 1] == [0, 0, 0]
#guard proRata etsCollectiveCap [70000000, 70000000] == [50000000, 50000000]

-- Art. 6: ETS flexibility.
#guard validNotification .MT 7 && !validNotification .MT 8 && !validNotification .DE 1
#guard etsRequested 10000000 2 10 == 2000000
#guard annualCancellation 600 true 2024 == 0 && annualCancellation 600 true 2025 == 100
#guard annualCancellation 600 false 2021 == 60 && annualCancellation 600 false 2031 == 0
#guard revisionDeadline 2024 == some ⟨2024, 12, 31⟩ && revisionDeadline 2025 == none
#guard revisionFirstYear 2024 == some 2026 && revisionFirstYear 2027 == some 2028

-- Art. 7: LULUCF flexibility.
#guard halfCap .FR == 29100000 && halfCap .MT == 15000
def mtLulucf : LulucfUse := ⟨100000, 50000, 0, true, true, true⟩
#guard lulucfCredit .MT mtLulucf == 15000
#guard lulucfCredit .MT { mtLulucf with usedInHalf := 15000 } == 0
#guard lulucfCredit .MT { mtLulucf with described := false } == 0
#guard lulucfCredit .FR mtLulucf == 50000

-- Art. 9: compliance check and the 1.08 factor.
def y2025 : YearAccount := { aea := 1000, emissions := 1100 }
def y2026 : YearAccount := { aea := 1000, emissions := 950 }
def y2026Penalised : YearAccount := applyPenalty y2026 (excess y2025)
#guard excess y2025 == 100 && !compliant y2025
#guard compliant y2026 && surplus y2026 == 50
#guard y2026Penalised.emissions == 1058
#guard excess y2026Penalised == 58 && !compliant y2026Penalised
#guard position y2026 == 50 && position y2026Penalised == -58
-- A large surplus absorbs the penalty: the position worsens but the year stays compliant.
def y2026Rich : YearAccount := { aea := 1500, emissions := 950 }
#guard compliant (applyPenalty y2026Rich 100) && surplus (applyPenalty y2026Rich 100) == 442
-- Flexibilities cover an excess; transfers out reduce what is available.
def y2025Flex : YearAccount := { aea := 1000, emissions := 1100, lulucf := 60, ets := 40 }
#guard compliant y2025Flex
#guard !compliant { y2025Flex with transferredOut := 1 }
#guard checkYear 2023 == some 2027 && checkYear 2028 == some 2032

-- Art. 11: the safety reserve.
def claimA : ReserveClaim := ⟨true, 1000000, 300000, true, true⟩
def claimB : ReserveClaim := ⟨false, 1000000, 300000, true, true⟩
#guard firstClaim claimA == 200000 && firstClaim claimB == 0
#guard firstRound true [claimA, claimB] == [200000, 0]
#guard reserveTotal true [claimA, claimB] == 300000
#guard reserveTotal false [claimA] == 0
def claimBig : ReserveClaim := ⟨true, 400000000, 80000000, true, true⟩
#guard firstRound true [claimBig, claimBig] == [52500000, 52500000]
#guard reserveTotal true [claimBig, claimBig] == 105000000

-- Art. 8: corrective action plan deadlines (31 January 2027 is a Sunday).
#guard planDue [] ⟨2026, 10, 31⟩ == ⟨2027, 2, 1⟩
#guard opinionDue [] ⟨2027, 2, 1⟩ == ⟨2027, 6, 1⟩
#guard (Plan.complete ⟨true, true, true, false⟩) == false

-- Arts. 13, 15 and 17.
#guard inForce == ⟨2018, 7, 9⟩
#guard objectionMonths true == 4
#guard reviewReportDue [] ⟨2028, 12, 1⟩ == ⟨2029, 6, 1⟩

end EuLaw.Climate.EffortSharingTests
