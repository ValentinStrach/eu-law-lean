import EuLawLean.Trade.TungstenElectrodeReview151

/-!
# Tests for the tungsten electrodes review

Concrete cases for Council Implementing Regulation (EU) No 151/2010, checked with `#guard`.
-/

namespace EuLaw.Trade.TungstenElectrodeReview151

open EuLaw.Time

-- Art. 2: entry into force on 26 February 2010, the day after the OJ of 25 February 2010.
#guard entryDate == ⟨2010, 2, 26⟩

-- Art. 1, recital 1: the individual duty band and the residual duty.
#guard individualDutyBand 170 == true
#guard individualDutyBand 388 == true
#guard individualDutyBand 389 == false
#guard residualDuty == 635

-- Art. 1, recital 5: the product scope at the tungsten boundary.
#guard inProductScope 93 false == false
#guard inProductScope 94 false == true

-- Art. 1: the investigation period ends on 30 September 2008, the withdrawal comes later.
#guard periodStart.addMonths 12 == ⟨2008, 10, 1⟩
#guard periodEndDate.toDays < withdrawn.toDays

end EuLaw.Trade.TungstenElectrodeReview151
