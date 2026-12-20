import EuLawLean.Banking.SRBContributions

/-! Concrete cases for Regulation 2017/2361. -/

open EuLaw.Banking.SRBContributions
open EuLaw.Time

-- Arts. 2 and 3: provisional period and balanced total.
#guard provisionalStart.toDays < provisionalEnd.toDays
#guard balanced 100 100 == true
#guard balanced 101 100 == false

-- Art. 4: the 95/5 allocation.
#guard significantShareBp + lessSignificantShareBp == 10000
#guard significantShareBp > lessSignificantShareBp

-- Art. 4a: advance instalments.
#guard advanceWithinCap 7500 10000 == true
#guard advanceWithinCap 7501 10000 == false

-- Art. 5: correction limit and recalculation.
#guard withinCorrectionLimit 2015 2020 == true
#guard withinCorrectionLimit 2015 2021 == false
#guard increased 100 150 == true

-- Arts. 6 and 7: data and month counting.
#guard latestDataDate 2025 == ⟨2025, 7, 7⟩
#guard dataSources.length == 4
#guard monthsInYear 12 == true
#guard monthsInYear 13 == false
