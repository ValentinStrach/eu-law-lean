import EuLawLean.Agriculture.ControlPosts1997

namespace EuLaw.Agriculture.ControlPosts1997Tests

open EuLaw.Agriculture.ControlPosts1997
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 1255/97. -/

/-! ### Art. 1: the 12-hour rest -/

#guard minimumRestHours == 12
#guard sufficientRest 11 == false
#guard sufficientRest 12 == true
#guard sufficientRest 24 == true

/-! ### Art. 3: approval -/

#guard ApprovalRequirements.met ⟨true, true, true, true⟩ == true
#guard ApprovalRequirements.met ⟨true, true, true, false⟩ == false
#guard ApprovalRequirements.met ⟨false, true, true, true⟩ == false
#guard minimumInspectionsPerYear == 2
#guard mayLiftSuspension true == true
#guard mayLiftSuspension false == false
#guard commissionMaySuspend true == true
#guard commissionMaySuspend false == false

/-! ### Art. 4: functions and coexistence -/

#guard exclusiveFunctions.length == 7
#guard exclusiveFunctions.contains .rest == true
#guard CoexistenceConditions.allowed ⟨true, true, true⟩ == true
#guard CoexistenceConditions.allowed ⟨true, false, true⟩ == false
#guard CoexistenceConditions.allowed ⟨false, true, true⟩ == false
#guard CoexistenceConditions.allowed ⟨true, true, false⟩ == false

/-! ### Art. 5: notification and records -/

#guard recordRetentionYears == 3
-- Departure on Friday 4 July 1997: the next working day is Monday 7 July.
#guard notificationDeadline ⟨1997, 7, 4⟩ == (⟨1997, 7, 7⟩ : Date).toDays
-- Departure on Monday 7 July 1997: the next working day is Tuesday 8 July.
#guard notificationDeadline ⟨1997, 7, 7⟩ == (⟨1997, 7, 8⟩ : Date).toDays

/-! ### Art. 6 and Art. 6b -/

#guard mayContinueJourney true == true
#guard mayContinueJourney false == false
#guard penaltyNotificationDate == ⟨2004, 5, 1⟩

/-! ### Art. 7: entry into force and application -/

#guard entryDate == ⟨1997, 7, 2⟩
#guard entryDate == publicationDate
#guard entryDate.toDays < applicationDate.toDays

/-! ### Annex I: temporal figures -/

#guard maxUseDays == 6
#guard clearPeriodHours == 24
#guard inspectionIntervalHours == 12

end EuLaw.Agriculture.ControlPosts1997Tests
