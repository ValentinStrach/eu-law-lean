import EuLawLean.Transport.RoadHaulageCrisis

/-!
# Regulation (EEC) No 3916/90: tests

Worked cases for `RoadHaulageCrisis.lean`: scope, crisis, the 30-day decision, the measure
durations, the Council cap and the dates.
-/

namespace EuLaw.Transport.RoadHaulageCrisisTests

open EuLaw.Time EuLaw.Transport.RoadHaulageCrisis

/-! ## Scope (Art. 1) -/

#guard inScope ⟨true, true, true⟩
#guard !inScope ⟨true, true, false⟩
#guard !inScope ⟨false, true, true⟩
#guard !inScope ⟨true, false, true⟩

/-! ## Crisis (Art. 2) -/

#guard isCrisis true true true false
#guard !isCrisis true true true true
#guard !isCrisis false true true false
#guard !isCrisis true true false false

/-! ## Data (Art. 3) -/

#guard dataObtainable true false
#guard dataObtainable false true
#guard !dataObtainable false false

/-! ## Decision deadline (Art. 4(4)) -/

-- A request on Friday 1 May 2026: thirty days later is Sunday 31 May, moved to Monday
-- 1 June 2026.
#guard decisionDeadline [] ⟨2026, 5, 1⟩ == (⟨2026, 6, 1⟩ : Date).toDays

/-! ## Durations (Art. 4(4)) -/

#guard measuresMonths == 6
#guard maxMeasuresMonths == 12

/-! ## Council cap (Art. 4(6)) -/

#guard councilDecisionDays 30 == 30
#guard councilDecisionDays 10 == 10
#guard councilDecisionDays 45 == 30
#guard councilDecisionDays 0 == 0

/-! ## Dates (Arts. 7, 8) -/

#guard entryDate == ⟨1991, 1, 1⟩
#guard reportBy == ⟨1995, 12, 31⟩
#guard adoptionDate < entryDate
#guard entryDate < reportBy

end EuLaw.Transport.RoadHaulageCrisisTests
