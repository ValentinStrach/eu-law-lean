import EuLawLean.Tax.ExciseDocumentMessages

/-! Tests for Implementing Regulation (EU) 2022/1637 on excise document messages. -/

namespace EuLaw.Tax.ExciseDocumentMessages

open EuLaw.Time

-- Arts. 2 and 6: the seven-day rule.
#guard sevenDays == 7
#guard submittedInTime ⟨2026, 1, 15⟩ ⟨2026, 1, 8⟩ == true
#guard submittedInTime ⟨2026, 1, 15⟩ ⟨2026, 1, 7⟩ == false
#guard submittedInTime ⟨2026, 1, 15⟩ ⟨2026, 1, 16⟩ == true
#guard submittedInTime ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ == true

-- Arts. 3 to 5: verification and splitting.
#guard validatedAfterVerification true true == true
#guard validatedAfterVerification false true == false
#guard eadUpdated true == true
#guard splittingMessages ["A", "B", "C"] == 3
#guard splittingMessages [] == 0
#guard notifiedToDispatch true == true

-- Arts. 7a, 8 and 9.
#guard fallbackUsed true == true
#guard repealedRegulation == "31/96"
#guard applicationDate == ⟨2023, 2, 13⟩

end EuLaw.Tax.ExciseDocumentMessages
