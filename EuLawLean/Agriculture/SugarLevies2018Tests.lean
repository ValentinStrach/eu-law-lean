import EuLawLean.Agriculture.SugarLevies2018

namespace EuLaw.Agriculture.SugarLevies2018Tests

open EuLaw.Agriculture.SugarLevies2018
open EuLaw.Time

/-! Worked cases for Council Regulation (EU) 2018/264. Amounts in thousandths of a euro. -/

/-! ### Art. 1(1): the Annex point (1) table -/

#guard levies .y1999_2000 == ⟨12638, 236963, 5330, 99425, 12638, 236963⟩
#guard levies .y2000_2001 == ⟨12638, 111114, 5330, 46636, 12638, 111114⟩

/-! ### Recital (9): maximum levies and the beet sellers' share -/

#guard maxBasicLevy == 12638
#guard maxBLevy == 236963
#guard marketingYears.map belowMaximum == [false, true]
#guard beetSellerShareOfBGap .y2000_2001 == 75509

/-! ### Levy due: a factory with 40 000 t of A sugar and 5 000 t of B sugar -/

-- 1999/2000: 12,638 x 45 000 + 236,963 x 5 000 = 568 710 + 1 184 815 = EUR 1 753 525.
#guard sugarLevyDue .y1999_2000 ⟨40000, 5000⟩ == 1753525000
-- 2000/2001: 12,638 x 45 000 + 111,114 x 5 000 = 568 710 + 555 570 = EUR 1 124 280.
#guard sugarLevyDue .y2000_2001 ⟨40000, 5000⟩ == 1124280000
-- A factory producing only A sugar pays the basic levy alone.
#guard sugarLevyDue .y2000_2001 ⟨40000, 0⟩ == 505520000

/-! ### Art. 1(2): additional levy, coefficient 0,10034 -/

#guard additionalLevyCoefficient .y1999_2000 == some 10034
#guard additionalLevyCoefficient .y2000_2001 == none
-- 0,10034 x EUR 1 753 525 = EUR 175 948,7 (truncated to the thousandth).
#guard additionalLevy .y1999_2000 ⟨40000, 5000⟩ == 175948698
#guard additionalLevy .y2000_2001 ⟨40000, 5000⟩ == 0

/-! ### Art. 1(3): amount for B beet sellers -/

#guard bBeetAmount .y2000_2001 == some 9816
#guard bBeetAmount .y1999_2000 == none
-- 2 000 t of B beet of standard quality in 2000/2001: EUR 19 632.
#guard beetPayment .y2000_2001 2000 == 19632000
#guard beetPayment .y1999_2000 2000 == 0

/-! ### Art. 2(1): date of establishment -/

#guard establishmentInTime ⟨2018, 7, 1⟩ false == true
#guard establishmentInTime ⟨2018, 9, 30⟩ false == true
#guard establishmentInTime ⟨2018, 10, 1⟩ false == false
-- Late, but national law on the recovery of sums not due prevented the deadline.
#guard establishmentInTime ⟨2019, 3, 1⟩ true == true

/-! ### Art. 2(2): reimbursement of the difference -/

-- Old 2000/2001 levy paid EUR 1 300 000, new levy EUR 1 124 280: EUR 175 720 back.
#guard reimbursement 1300000000 1124280000 true == 175720000
#guard reimbursement 1300000000 1124280000 false == 0

/-! ### Art. 3: entry into force and application -/

#guard publicationDate == ⟨2018, 2, 23⟩
#guard entryDate == ⟨2018, 2, 24⟩
#guard article1Applies .y1999_2000 == ⟨2000, 10, 13⟩
#guard article1Applies .y2000_2001 == ⟨2001, 10, 12⟩

end EuLaw.Agriculture.SugarLevies2018Tests
