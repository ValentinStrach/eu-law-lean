import EuLawLean.Agriculture.AgriculturalTraining

/-!
# Directive 72/161/EEC: tests

Worked cases for `AgriculturalTraining.lean`: the age, the refund amounts, the periods and the
deadlines.
-/

namespace EuLaw.Agriculture.AgriculturalTrainingTests

open EuLaw.Time EuLaw.Agriculture.AgriculturalTraining

/-! ## Art. 5(1): age -/

#guard !isAdult 17
#guard isAdult 18
#guard isAdult 40

/-! ## Art. 9: estimate and duration -/

#guard estimatedContribution == 110000000
#guard measuresEnd == ⟨1985, 9, 30⟩

/-! ## Arts. 10(3), 11(3): periods -/

-- Draft on Tuesday 1 September 2026: two months later 1 November 2026 is a Sunday, so the
-- deadline is Monday 2 November 2026.
#guard opinionDeadline [] ⟨2026, 9, 1⟩ == (⟨2026, 11, 2⟩ : Date).toDays
#guard councilWindowMonths == 1

/-! ## Art. 12(2): refunds -/

#guard refundRatePct == 25
#guard refund 9068 == 2267
#guard refund 5441 == 1360
#guard refund 2902 == 725
#guard refund 0 == 0
#guard counsellorTrainingCap < counsellorFirstAppointment
#guard farmerTrainingCap == followUpCourseCap

/-! ## Arts. 14(1), 16: deadlines -/

#guard applicationDeadline 2026 == ⟨2027, 7, 1⟩
#guard reportDeadline 2026 == ⟨2026, 8, 1⟩
#guard (⟨2026, 12, 31⟩ : Date) < applicationDeadline 2026
#guard applicationDeadline 2025 < reportDeadline 2026

end EuLaw.Agriculture.AgriculturalTrainingTests
