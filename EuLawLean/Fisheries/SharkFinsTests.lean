import EuLawLean.Fisheries.SharkFins

/-!
# Tests for Regulation (EC) No 1185/2003: shark fins

Concrete cases: the prohibited actions, the trading rule, the slicing rule and the dates.
-/

namespace EuLaw.Fisheries.SharkFins

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 3: the actions.
#guard prohibitedActions.length == 4
#guard isProhibited "land" == true
#guard isProhibited "buy" == false
#guard tradingProhibited true == true
#guard tradingProhibited false == false

-- Art. 3(1a): the slicing.
#guard mayRemove true == false
#guard mayRemove false == true

-- Arts. 6 and 7: the dates.
#guard (reportDate 2015).toDays < commissionReportDeadline.toDays
#guard entryRule ⟨2003, 7, 4⟩ == ⟨2003, 9, 2⟩

end EuLaw.Fisheries.SharkFins
