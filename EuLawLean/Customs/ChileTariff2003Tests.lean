import EuLawLean.Customs.ChileTariff2003

namespace EuLaw.Customs.ChileTariff2003Tests

open EuLaw.Customs.ChileTariff2003
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 312/2003. -/

/-! ### Art. 1: rounding and exemption -/

#guard toTenths 537 == 5
#guard toTenths 500 == 5
#guard fullExemptionAdValorem 100 == true
#guard fullExemptionAdValorem 101 == false
#guard fullExemptionAdValorem 0 == true
#guard fullExemptionSpecific 200 == true
#guard fullExemptionSpecific 201 == false

/-! ### Art. 2: the twelfths -/

#guard reducedVolume 1200 0 == 1200
#guard reducedVolume 1200 6 == 600
#guard reducedVolume 1200 12 == 0
#guard reducedVolume 1200 9 == 300

/-! ### Art. 3 and Art. 4 -/

#guard tenPercentOrders.length == 4
#guard fivePercentOrders.length == 7
#guard fivePercentFrom2005Orders == ["09.1941"]
#guard managedUnderCustomsCode "09.4181" == false
#guard managedUnderCustomsCode "09.1921" == true
#guard managedUnderCustomsCode "09.1941" == true

/-! ### Art. 8: entry into force -/

-- 20 February 2003 was a Thursday: the third day is a Sunday, so the period ends Monday
-- 24 February 2003.
#guard entryDay == (⟨2003, 2, 24⟩ : Date).toDays

end EuLaw.Customs.ChileTariff2003Tests
