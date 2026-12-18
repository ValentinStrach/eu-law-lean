import EuLawLean.Trade.KoreaSafeguard2011

namespace EuLaw.Trade.KoreaSafeguard2011Tests

open EuLaw.Trade.KoreaSafeguard2011
open EuLaw.Time

/-! Concrete cases for Regulation (EU) No 511/2011. -/

/-! ### Art. 2: the duty cap -/

#guard measureRate 3 6 == 3
#guard measureRate 6 3 == 3
#guard measureRate 4 4 == 4
#guard measureRate 0 5 == 0

/-! ### Art. 4, 7 and 11: working-day deadlines -/

-- Request on Monday 4 March 2013: eight working days later is Thursday 14 March.
#guard consultationDeadline ⟨2013, 3, 4⟩ == (⟨2013, 3, 14⟩ : Date).toDays
-- Five working days: Monday 11 March.
#guard provisionalDecisionDeadline ⟨2013, 3, 4⟩ == (⟨2013, 3, 11⟩ : Date).toDays
-- Ten working days: Monday 18 March.
#guard originReportDeadline ⟨2013, 3, 4⟩ == (⟨2013, 3, 18⟩ : Date).toDays

/-! ### Art. 5, 6, 7 and 10: durations -/

#guard investigationMaxMonths == 9
#guard surveillanceValidityMonths == 12
#guard provisionalMaxDays == 200
#guard safeguardMaxYears == 4
#guard transitionYears == 10
#guard drawbackMonitoringYears == 5
#guard mayApplyBeyondTransition true == true
#guard mayApplyBeyondTransition false == false

/-! ### Art. 11: significance -/

#guard isSignificant 999 == false
#guard isSignificant 1000 == true
#guard isSignificant 1500 == true

/-! ### Art. 14 and Art. 15 -/

#guard committeeProcedures.length == 3
#guard publicationDate == ⟨2011, 5, 31⟩
#guard entryDate == ⟨2011, 6, 1⟩

end EuLaw.Trade.KoreaSafeguard2011Tests
