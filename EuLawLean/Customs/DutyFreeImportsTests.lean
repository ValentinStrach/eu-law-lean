import EuLawLean.Customs.DutyFreeImports

/-!
# Tests: Regulation (EU) 2026/1461 on the non-application of customs duties

Concrete cases for the zero duty (Art. 1), the suspension (Art. 2), the reimbursement window
(Art. 4) and the application dates (Art. 6).
-/

namespace EuLaw.Customs.DutyFreeImports

open EuLaw.Time

/-! ## Arts. 1 and 2: zero duty and suspension -/

#guard applicableRate true { tariffRate := 12 } == 0
#guard applicableRate false { tariffRate := 12 } == 12
#guard suspensionEnds false == true
#guard suspensionEnds true == false

/-! ## Art. 4: reimbursement -/

#guard reimbursable (⟨2025, 8, 1⟩ : Date) true == true
#guard reimbursable (⟨2026, 6, 30⟩ : Date) true == true
#guard reimbursable (⟨2025, 7, 31⟩ : Date) true == false
#guard reimbursable (⟨2026, 7, 1⟩ : Date) true == false

/-! ## Arts. 5 and 6: dates -/

#guard assessmentDeadline.toDays < applicationEnd.toDays
#guard applicationStart.toDays < published.toDays

end EuLaw.Customs.DutyFreeImports
