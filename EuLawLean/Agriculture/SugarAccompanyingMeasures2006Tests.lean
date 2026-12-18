import EuLawLean.Agriculture.SugarAccompanyingMeasures2006

namespace EuLaw.Agriculture.SugarAccompanyingMeasures2006Tests

open EuLaw.Agriculture.SugarAccompanyingMeasures2006
open EuLaw.Time

/-! Concrete cases for Regulation (EC) No 266/2006. -/

/-! ### Art. 2 and Art. 4: lists -/

#guard sugarKinds == [.rawCane, .whiteCane]
#guard strategyObjectives.length == 3

/-! ### Art. 8 and Art. 9: amounts -/

#guard overallAmountCents == 4000000000
#guard strategyAmountCents == 30000000
#guard administrationShareBp == 300
#guard administrationReserve == 120000000
#guard withinAdministrationShare 300 == true
#guard withinAdministrationShare 301 == false
#guard withinAdministrationShare 0 == true

/-! ### Art. 11: dates -/

-- 21 February 2006 was a Tuesday: the seventh day is Tuesday 28 February 2006.
#guard entryDay == (⟨2006, 2, 28⟩ : Date).toDays
#guard entryDay < (⟨2006, 4, 29⟩ : Date).toDays
#guard extendsUntilNewInstrument false == true
#guard extendsUntilNewInstrument true == false

end EuLaw.Agriculture.SugarAccompanyingMeasures2006Tests
