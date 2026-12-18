import EuLawLean.ExternalRelations.LebanonProtectiveMeasures1974

namespace EuLaw.ExternalRelations.LebanonProtectiveMeasures1974Tests

open EuLaw.ExternalRelations.LebanonProtectiveMeasures1974
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 154/74. -/

/-! ### Art. 1 and Art. 2: deadlines -/

-- Request on Monday 7 January 1974: three working days later is Thursday 10 January.
#guard requestDecisionDeadline ⟨1974, 1, 7⟩ == (⟨1974, 1, 10⟩ : Date).toDays
-- Five working days: Monday 14 January.
#guard urgencyDecisionDeadline ⟨1974, 1, 7⟩ == (⟨1974, 1, 14⟩ : Date).toDays
#guard requestDecisionDeadline ⟨1974, 1, 7⟩ ≤ urgencyDecisionDeadline ⟨1974, 1, 7⟩

/-! ### Art. 1(2) and Art. 2(3): referral and suspension -/

-- Ten working days from Monday 7 January: Monday 21 January.
#guard referralDeadline ⟨1974, 1, 7⟩ == (⟨1974, 1, 21⟩ : Date).toDays
#guard urgencyDecisionDeadline ⟨1974, 1, 7⟩ ≤ referralDeadline ⟨1974, 1, 7⟩
-- A referral on 1 December 1974 suspends until 31 December 1974.
#guard suspensionEnd ⟨1974, 12, 1⟩ == (⟨1974, 12, 31⟩ : Date).toDays

/-! ### Art. 7: entry into force and sunset -/

-- 22 January 1974 was a Tuesday: the third day is Friday 25 January.
#guard entryDay == (⟨1974, 1, 25⟩ : Date).toDays
#guard entryDay < urgencySunset.toDays

end EuLaw.ExternalRelations.LebanonProtectiveMeasures1974Tests
