import EuLawLean.Transport.UnfairPricing

/-!
# Regulation (EEC) No 4057/86: tests

Worked cases for `UnfairPricing.lean`: the injury gate, the six-month boundaries, the duty
ceiling, the retroactive window, the notice window and the dates.
-/

namespace EuLaw.Transport.UnfairPricingTests

open EuLaw.Time EuLaw.Transport.UnfairPricing

/-! ## Art. 2: injury -/

#guard dutyAllowed true
#guard !dutyAllowed false

/-! ## Art. 3: unfair pricing -/

#guard !isUnfairPricing true 5 true
#guard isUnfairPricing true 6 true
#guard isUnfairPricing true 9 true
#guard !isUnfairPricing true 6 false
#guard !isUnfairPricing false 6 true
#guard normalRate (some 120) 100 20 == 120
#guard normalRate none 100 20 == 120
#guard normalRate none 90 10 == 100

/-! ## Art. 4: injury indicators -/

#guard injuryIndicators.length == 9
#guard injuryIndicators.contains .marketShare
#guard !attributableToPractices true
#guard attributableToPractices false

/-! ## Arts. 5, 6: complaint and consultation -/

#guard complaintAdmissible true true
#guard !complaintAdmissible true false
#guard !complaintAdmissible false true
#guard consultationMatters.length == 4
#guard consultationMatters.contains .causalLink

/-! ## Art. 7 and Art. 9 -/

#guard !investigationPeriodOk 5
#guard investigationPeriodOk 6
#guard staysTerminated false
#guard !staysTerminated true

/-! ## Art. 11: two months -/

#guard councilDecisionDeadline [] ⟨2026, 5, 1⟩ == (⟨2026, 7, 1⟩ : Date).toDays

/-! ## Art. 13: duty -/

#guard dutyCeiling 100 150 == 50
#guard actualDuty 100 150 30 == 30
#guard actualDuty 100 150 100 == 50
#guard actualDuty 100 150 50 == 50
#guard withinRetroWindow 1000 910
#guard !withinRetroWindow 1000 909
#guard !withinRetroWindow 1000 1001

/-! ## Art. 14: review -/

#guard !reviewAllowed 0
#guard reviewAllowed 1
#guard reviewAllowed 3

/-! ## Art. 15: notice window -/

#guard inNoticeWindow ⟨2026, 6, 1⟩ ⟨2026, 1, 1⟩
#guard inNoticeWindow ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩
#guard !inNoticeWindow ⟨2026, 6, 1⟩ ⟨2025, 11, 30⟩
#guard !inNoticeWindow ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩

/-! ## Art. 16: refund -/

-- Determination on Tuesday 1 September 2026: three months later is Tuesday 1 December.
#guard refundDeadline [] ⟨2026, 9, 1⟩ == (⟨2026, 12, 1⟩ : Date).toDays

/-! ## Art. 18: entry into force -/

#guard entryDate == ⟨1987, 7, 1⟩
#guard adoptionDate < entryDate

end EuLaw.Transport.UnfairPricingTests
