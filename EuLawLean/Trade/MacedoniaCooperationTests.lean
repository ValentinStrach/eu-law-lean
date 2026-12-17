import EuLawLean.Trade.MacedoniaCooperation

/-!
# Regulation (EC) No 77/98: tests

Worked cases for `MacedoniaCooperation.lean`: the deferral window, the committee questions, the
year end, the 80 % threshold, the 5 % increase and the two dates.
-/

namespace EuLaw.Trade.MacedoniaCooperationTests

open EuLaw.Time EuLaw.Trade.MacedoniaCooperation

/-! ## Art. 2: deferral and questions -/

#guard maxDeferralMonths == 1
#guard councilWindowMonths == maxDeferralMonths
-- Communication on Friday 1 May 2026: one month later is Monday 1 June 2026.
#guard deferralEnd [] ⟨2026, 5, 1⟩ == (⟨2026, 6, 1⟩ : Date).toDays
#guard !questionRaised false false
#guard questionRaised true false
#guard questionRaised false true

/-! ## Art. 3(1): the year end -/

#guard endOfYear ⟨2026, 6, 15⟩ == ⟨2026, 12, 31⟩
#guard endOfYear ⟨1998, 1, 14⟩ == ⟨1998, 12, 31⟩
#guard (⟨2026, 6, 15⟩ : Date) ≤ endOfYear ⟨2026, 6, 15⟩

/-! ## Art. 3(2): the 80 % threshold -/

#guard belowEighty 7999
#guard !belowEighty 8000
#guard !belowEighty 8500
#guard suspensionAllowed 7999 true
#guard !suspensionAllowed 8000 true
#guard !suspensionAllowed 7999 false

/-! ## Art. 3(3): the 5 % increase -/

#guard annualIncreasePct == 5
#guard increasedVolume 1000 == 1050
#guard increasedVolume 333 == 349
#guard increasedVolume 0 == 0

/-! ## Art. 4: entry into force and application -/

#guard publication == ⟨1998, 1, 14⟩
#guard entryOn publication == ⟨1998, 1, 15⟩
#guard !applies ⟨1998, 11, 1⟩ ⟨1998, 2, 1⟩
#guard applies ⟨1998, 11, 1⟩ ⟨1998, 11, 1⟩
#guard applies ⟨1998, 11, 1⟩ ⟨1999, 1, 1⟩

end EuLaw.Trade.MacedoniaCooperationTests
