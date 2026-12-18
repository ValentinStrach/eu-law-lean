import EuLawLean.Trade.RussiaSteelDoubleChecking2003

namespace EuLaw.Trade.RussiaSteelDoubleChecking2003Tests

open EuLaw.Trade.RussiaSteelDoubleChecking2003
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 1500/2003. -/

/-! ### Art. 1: period and shipments -/

#guard presentationDeadline 2003 == ⟨2004, 3, 31⟩
#guard coveredByDoubleChecking true == false
#guard coveredByDoubleChecking false == true
#guard periodEndDate == ⟨2004, 12, 31⟩

/-! ### Art. 2: surveillance document -/

-- Application on Monday 1 September 2003: five working days later is Monday 8 September.
#guard issueDeadline ⟨2003, 9, 1⟩ == (⟨2003, 9, 8⟩ : Date).toDays
-- Deemed receipt: three working days, Thursday 4 September.
#guard deemedReceipt ⟨2003, 9, 1⟩ == (⟨2003, 9, 4⟩ : Date).toDays
#guard applicationElements.length == 10
#guard surveillanceValidityMonths == 4

/-! ### Art. 3: the tolerance -/

#guard withinTolerance 0 == true
#guard withinTolerance 499 == true
#guard withinTolerance 500 == false
#guard withinTolerance 501 == false

/-! ### Art. 4 and Art. 4a -/

#guard withinFirstTenDays 10 == true
#guard withinFirstTenDays 11 == false
#guard accedingStates2004.length == 10
#guard accessionDate == ⟨2004, 5, 1⟩
#guard needsImportDocument true == false
#guard needsImportDocument false == true

/-! ### Art. 7: entry into force -/

-- 28 August 2003 (a Thursday) plus 15 days is Friday 12 September 2003.
#guard entryDay == (⟨2003, 9, 12⟩ : Date).toDays

end EuLaw.Trade.RussiaSteelDoubleChecking2003Tests
