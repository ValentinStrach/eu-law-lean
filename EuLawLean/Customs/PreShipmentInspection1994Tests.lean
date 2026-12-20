import EuLawLean.Customs.PreShipmentInspection1994

namespace EuLaw.Customs.PreShipmentInspection1994Tests

open EuLaw.Customs.PreShipmentInspection1994
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 3287/94. -/

/-! ### Art. 4 and Art. 5 -/

-- Documents received on Monday 6 March 2000: five working days later is Monday 13 March.
#guard reportDeadline ⟨2000, 3, 6⟩ == (⟨2000, 3, 13⟩ : Date).toDays
#guard excludedInformation.length == 5
#guard priceComparisonBasis.length == 4

/-! ### Art. 7: the panel -/

#guard panelSize == 3
#guard majority 2 1 == true
#guard majority 1 2 == false
#guard majority 1 0 == true
-- Grievances on Monday 6 March 2000: the earliest start is Wednesday 8 March.
#guard earliestStart ⟨2000, 3, 6⟩ == (⟨2000, 3, 8⟩ : Date).toDays
-- Eight working days from the same Monday: Thursday 16 March.
#guard reviewDeadline ⟨2000, 3, 6⟩ == (⟨2000, 3, 16⟩ : Date).toDays

end EuLaw.Customs.PreShipmentInspection1994Tests
