import EuLawLean.Agriculture.PlantProtectionReview1992

/-! Concrete cases for Regulation 3600/92. -/

open EuLaw.Agriculture.PlantProtectionReview1992
open EuLaw.Time

-- Art. 4: notification and possible exclusion.
#guard mayProceed .producer == true
#guard mayProceed .nobody == false
#guard exclusionPossible .nobody == true
#guard (⟨1992, 12, 15⟩ : Date).toDays ≤ (notificationDeadline ⟨1992, 12, 15⟩).toDays

-- Art. 5: the assessment.
#guard dossierMonths == 12
#guard mayGroup false == false
#guard entryElements.length == 3
