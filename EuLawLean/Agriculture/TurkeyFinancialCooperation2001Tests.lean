import EuLawLean.Agriculture.TurkeyFinancialCooperation2001

namespace EuLaw.Agriculture.TurkeyFinancialCooperation2001Tests

open EuLaw.Agriculture.TurkeyFinancialCooperation2001
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 257/2001. -/

/-! ### Art. 2 to Art. 4 -/

#guard budgetCents == 13500000000
#guard beneficiarySample.length == 4
#guard indicativeAreas.length == 13

/-! ### Art. 5 and Art. 6 -/

#guard mayFinanceInvestment true == false
#guard mayFinanceInvestment false == true
#guard inKindAllowed true == true
#guard inKindAllowed false == false
#guard needsCommittee 200000000 == false
#guard needsCommittee 200000001 == true
#guard needsCommittee 199999999 == false
#guard withinTwentyPercent 200 1000 == true
#guard withinTwentyPercent 201 1000 == false
#guard withinTwentyPercent 0 1000 == true

/-! ### Art. 11 and Art. 12 -/

#guard assessmentDate == ⟨2002, 7, 1⟩
-- 9 February 2001 was a Friday: the third day is Monday 12 February, but the second working
-- day is Tuesday 13 February, so the Reg 1182/71 period ends there.
#guard entryDay == (⟨2001, 2, 13⟩ : Date).toDays

end EuLaw.Agriculture.TurkeyFinancialCooperation2001Tests
