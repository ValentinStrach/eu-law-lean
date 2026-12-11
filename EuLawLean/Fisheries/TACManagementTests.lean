import EuLawLean.Fisheries.TACManagement

/-!
# Tests for Regulation (EC) No 847/96 (year-to-year management of TACs and quotas)

Realistic cases for `EuLaw.Fisheries.TACManagement`. Quantities are in kilograms; the stocks and
tonnages are illustrative, not taken from a particular TAC and quota Regulation.
-/

namespace EuLaw.Fisheries.TACManagement.Tests

open EuLaw.Time EuLaw.Fisheries.TACManagement

-- Fixtures: Council decisions under Art. 2
def precautionaryStock : CouncilDecision := ⟨.precautionary, false, false, false⟩
def analyticalStock : CouncilDecision := ⟨.analytical, false, false, false⟩
def analyticalNoArt4 : CouncilDecision := ⟨.analytical, false, true, false⟩
def analyticalArt5_2 : CouncilDecision := ⟨.analytical, false, false, true⟩
def precautionaryNoArt3 : CouncilDecision := ⟨.precautionary, true, false, false⟩

-- Art. 1(1): kind of TAC
#guard tacKind true == .analytical
#guard tacKind false == .precautionary
#guard analyticalStock.consistent true
#guard !precautionaryStock.consistent true

-- Art. 1(2): 2 000 t quota, 150 t received, 50 t given, 100 t carried in, 180 t withheld, 30 t deducted
def account : QuotaAccount := ⟨2000000, 150000, 50000, 0, 0, 100000, 180000, 30000⟩
#guard account.permitted == 1990000
-- Art. 21(4) of Reg 2847/93: 40 t received in compensation, or 40 t taken to compensate others
def compensated : QuotaAccount := { account with compensationIn := 40000 }
def charged : QuotaAccount := { account with compensationOut := 40000 }
#guard compensated.permitted == 2030000
#guard charged.permitted == 1950000

-- Art. 3(1): precautionary TAC of 10 000 t, 7 600 t used by 15 September 2026
def tacRequest : TacIncreaseRequest := ⟨2026, 10000000, 7600000, ⟨2026, 9, 15⟩, true, true, true⟩
def tacAt75 : TacIncreaseRequest := { tacRequest with utilised := 7500000 }
def tacLate : TacIncreaseRequest := { tacRequest with asOf := ⟨2026, 10, 31⟩ }
def tacOct30 : TacIncreaseRequest := { tacRequest with asOf := ⟨2026, 10, 30⟩ }
def tacNoQuota : TacIncreaseRequest := { tacRequest with hasQuota := false }
#guard mayRequestTacIncrease precautionaryStock tacRequest
#guard !mayRequestTacIncrease precautionaryStock tacAt75
#guard !mayRequestTacIncrease precautionaryStock tacLate
#guard mayRequestTacIncrease precautionaryStock tacOct30
#guard !mayRequestTacIncrease precautionaryStock tacNoQuota
#guard !mayRequestTacIncrease analyticalStock tacRequest
#guard !mayRequestTacIncrease precautionaryNoArt3 tacRequest
#guard tacRequest.complete
#guard !({ tacRequest with biologicalInformation := false }).complete

-- Arts. 3(1) and 3(3): 20 working days from Monday 14 September 2026 end on Monday 12 October
#guard commissionDeadline [] ⟨2026, 9, 14⟩ == (⟨2026, 10, 12⟩ : Date).toDays
-- one Commission holiday on 1 October pushes it to Tuesday 13 October
#guard commissionDeadline [⟨2026, 10, 1⟩] ⟨2026, 9, 14⟩ == (⟨2026, 10, 13⟩ : Date).toDays

-- Art. 3(2): 5 % margin on 1 000 t of permitted landings
#guard withinMargin 1000000 1050000
#guard !withinMargin 1000000 1050001
#guard excess 1000000 1050000 == 50000
#guard catchesAllowed analyticalStock 1000000 1040000
#guard !catchesAllowed analyticalNoArt4 1000000 1040000
#guard !catchesAllowed precautionaryNoArt3 1000000 1000001
#guard catchesAllowed precautionaryNoArt3 1000000 1000000

-- Art. 3(3) and 4(1): 1 000 t quota, 800 t used on 1 September, 100 t more requested
def addRequest : AdditionalLandingRequest := ⟨2026, 1000000, 800000, ⟨2026, 9, 1⟩, 100000⟩
def addTooMuch : AdditionalLandingRequest := { addRequest with additional := 100001 }
def addLowUse : AdditionalLandingRequest := { addRequest with utilised := 750000 }
#guard mayRequestAdditional precautionaryStock addRequest
#guard mayRequestAdditional analyticalStock addRequest
#guard !mayRequestAdditional analyticalNoArt4 addRequest
#guard !mayRequestAdditional precautionaryStock addTooMuch
#guard !mayRequestAdditional precautionaryStock addLowUse

-- Art. 4(2): carry-over of up to 10 % of a 2 000 t quota, requested before 31 October
def carry : WithholdRequest := ⟨2026, 2000000, 200000, ⟨2026, 10, 30⟩⟩
def carryTooMuch : WithholdRequest := { carry with withheld := 200001 }
def carryLate : WithholdRequest := { carry with requestDate := ⟨2026, 10, 31⟩ }
def carryWrongYear : WithholdRequest := { carry with requestDate := ⟨2027, 1, 15⟩ }
#guard mayWithhold analyticalStock carry
#guard !mayWithhold analyticalStock carryTooMuch
#guard !mayWithhold analyticalStock carryLate
#guard !mayWithhold analyticalStock carryWrongYear
#guard !mayWithhold precautionaryStock carry
#guard !mayWithhold analyticalNoArt4 carry
#guard !mayWithhold analyticalArt5_2 carry
#guard nextYearQuota 1800000 200000 == 2000000

-- Art. 5(1) (1998 to 2009): ordinary stocks, one for one
#guard art5Kg false 150000 1000000 0 == 150000
-- Art. 5(2): 150 t over 1 000 t (15 %): 100 t x 1.00 + 50 t x 1.10 = 155 t
#guard art5Kg true 150000 1000000 0 == 155000
-- third successive year over 10 %: plus 2 x 3 % of 150 t = 9 t
#guard art5Kg true 150000 1000000 2 == 164000
-- 600 t over 1 000 t (60 %): 100 + 110 + 240 + 280 = 730 t
#guard art5Kg true 600000 1000000 0 == 730000
-- 100-tonne rule: 80 t over 200 t (40 %) is deducted one for one, no surcharge
#guard art5Kg true 80000 200000 3 == 80000
-- within the first 10 %: no surcharge even after successive years
#guard art5Kg true 101000 1500000 4 == 101000

-- Regime by date of the deduction (Art. 6; Reg 1224/2009 Arts. 121(1) and 124)
def noAggravation : EuLaw.Fisheries.Quotas.Aggravation := ⟨false, false, false⟩
def repeated : EuLaw.Fisheries.Quotas.Aggravation := ⟨true, false, false⟩
#guard !inForce ⟨1996, 12, 31⟩
#guard inForce ⟨1997, 1, 1⟩
#guard deductionKg ⟨1997, 6, 1⟩ true 150000 1000000 0 noAggravation == none
#guard deductionKg ⟨2005, 3, 1⟩ true 150000 1000000 0 noAggravation == some 155000
-- from 2010, the current Art. 105 table applies the band factor to the whole quantity
#guard deductionKg ⟨2026, 3, 1⟩ true 150000 1000000 0 noAggravation == some 180000
#guard deductionKg ⟨2026, 3, 1⟩ true 600000 1000000 0 noAggravation == some 1200000
#guard deductionKg ⟨2026, 3, 1⟩ true 600000 1000000 0 repeated == some 1800000

end EuLaw.Fisheries.TACManagement.Tests
