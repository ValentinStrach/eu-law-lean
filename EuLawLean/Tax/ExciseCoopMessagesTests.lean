import EuLawLean.Tax.ExciseCoopMessages

/-! Tests for Implementing Regulation (EU) 2016/323 on excise cooperation documents. -/

namespace EuLaw.Tax.ExciseCoopMessages

open EuLaw.Time

-- Annex I: the table numbering.
#guard tableNumber .movementDownloadRequest == 1
#guard tableNumber .manualClosureResponse == 16
#guard tableNumber .adminCoopResults == 10
#guard downloadResponseKnowsARC.length == 2
#guard arcUnknownStatus == "None"

-- Art. 5: the search acceptance boundaries.
#guard arcSearchMax == 99
#guard !(searchAccepted 0)
#guard searchAccepted 99
#guard !(searchAccepted 100)

-- Art. 6: the requested operators.
#guard requestedOperatorsValid 1
#guard !(requestedOperatorsValid 2)

-- Arts. 8 to 13: the deadlines.
#guard mandatoryDeadline .adminCoopResults == some 7
#guard mandatoryDeadline .controlReport == some 7
#guard mandatoryDeadline .eventReport == some 7
#guard mandatoryDeadline .interruptionOfMovement == some 1
#guard mandatoryDeadline .alertRejection == some 1
#guard mandatoryDeadline .commonRequest == none
#guard refusalDeadlineMonths == 3

-- Art. 15: the unavailability causes and the 48-hour notice.
#guard unavailabilityCauses.length == 4
#guard maintenanceNoticeOk 48
#guard !(maintenanceNoticeOk 47)
#guard resendOnRestoration true
#guard !(resendOnRestoration false)

-- Art. 17: entry into force.
#guard entryDate == ⟨2016, 3, 31⟩
#guard entryDate.toDays == published.toDays + 20

end EuLaw.Tax.ExciseCoopMessages
