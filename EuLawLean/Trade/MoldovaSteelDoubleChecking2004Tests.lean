import EuLawLean.Trade.MoldovaSteelDoubleChecking2004

namespace EuLaw.Trade.MoldovaSteelDoubleChecking2004Tests

open EuLaw.Trade.MoldovaSteelDoubleChecking2004
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 1762/2004. -/

/-! ### Art. 1: the period -/

#guard applicationStart == ⟨2004, 10, 29⟩
#guard applicationEnd == ⟨2006, 12, 31⟩
#guard covered ⟨2004, 10, 28⟩ == false
#guard covered ⟨2004, 10, 29⟩ == true
#guard presentationDeadline 2004 == ⟨2005, 3, 31⟩

/-! ### Art. 2: surveillance document -/

-- Application on Monday 1 November 2004: five working days later is Monday 8 November.
#guard issueDeadline ⟨2004, 11, 1⟩ == (⟨2004, 11, 8⟩ : Date).toDays
#guard deemedReceipt ⟨2004, 11, 1⟩ == (⟨2004, 11, 4⟩ : Date).toDays
#guard applicationElements.length == 10
#guard surveillanceValidityMonths == 4

/-! ### Art. 3 and Art. 4 -/

#guard withinTolerance 499 == true
#guard withinTolerance 500 == false
#guard withinFirstTenDays 10 == true
#guard withinFirstTenDays 11 == false

/-! ### Art. 7: entry into force coincides with the start of the period -/

#guard publicationDate == ⟨2004, 10, 14⟩
#guard entryDay == (⟨2004, 10, 29⟩ : Date).toDays

end EuLaw.Trade.MoldovaSteelDoubleChecking2004Tests
