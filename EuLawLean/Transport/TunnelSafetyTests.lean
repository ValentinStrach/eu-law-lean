import EuLawLean.Transport.TunnelSafety

/-! Concrete cases for Directive 2004/54/EC. -/

open EuLaw.Transport.TunnelSafety
open EuLaw.Time

-- Art. 1: the 500 m boundary.
#guard inScope 500 == false
#guard inScope 501 == true
#guard protectedObjects.length == 3

-- Art. 3 and 4: alternative measures and the authority.
#guard alternativeAccepted true false == true
#guard alternativeAccepted true true == false
#guard crossBorderArrangement false false == false
#guard maySuspend false == true

-- Arts. 5 to 7: roles.
#guard incidentRecipients.length == 3
#guard independent true == false
#guard mayInspect .tunnelManager == false
#guard mayInspect .inspectionEntity == true

-- Art. 11: the timetable.
#guard openBy.addDays 1 == designCutoff
#guard mayExtend 101 100 == true
#guard mayExtend 100 100 == false
#guard transpositionDeadline.addMonths 6 == assessmentDeadline

-- Arts. 12 to 19: inspections, derogation, reporting, publication.
#guard overdue 6 == false
#guard overdue 7 == true
#guard derogationGranted false == true
#guard reportingDeadline 2020 == ⟨2021, 9, 30⟩
#guard publishedOn.addMonths 24 == transpositionDeadline
