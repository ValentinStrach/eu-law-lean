import EuLawLean.Customs.ConsignmentMonitoring

namespace EuLaw.Customs.ConsignmentMonitoringTests

open EuLaw.Customs.ConsignmentMonitoring
open EuLaw.Time EuLaw.Time.Reg1182_71

/-! Concrete cases for Commission Delegated Regulation (EU) 2019/1666. -/

/-! ### Art. 1: scope -/

#guard inScope true true true == true
#guard inScope true true false == false
#guard inScope true false true == false
#guard inScope false true true == false

/-! ### Art. 2: transport -/

#guard mayAuthoriseTransport true == true
#guard mayAuthoriseTransport false == false

#guard (⟨true, true, true⟩ : TransportConditions).met == true
#guard (⟨false, true, true⟩ : TransportConditions).met == false
#guard (⟨true, false, true⟩ : TransportConditions).met == false
#guard (⟨true, true, false⟩ : TransportConditions).met == false

#guard notifiesOnAuthorisation true == true
#guard notifiesOnAuthorisation false == false

/-! ### Art. 3: arrival and the Reg 1182/71 deadlines -/

-- Arrival on Monday 2 December 2019: one day ends on Tuesday 3 December.
#guard arrivalReportDeadline ⟨2019, 12, 2⟩ == (⟨2019, 12, 3⟩ : Date).toDays
-- Arrival on Friday 6 December 2019: one day would be Saturday, moved to Monday 9 December.
#guard arrivalReportDeadline ⟨2019, 12, 6⟩ == (⟨2019, 12, 9⟩ : Date).toDays
-- The 15-day trigger is later than the one-day report for the same date.
#guard arrivalReportDeadline ⟨2019, 12, 2⟩ < investigationDeadline ⟨2019, 12, 2⟩

#guard Ched.arrivalNotified ⟨true⟩ == true
#guard Ched.arrivalNotified ⟨false⟩ == false

#guard enforcementDue true == false
#guard enforcementDue false == true

/-! ### Art. 4: entry into force and application -/

#guard entryDate == ⟨2019, 10, 24⟩
#guard entryDate.toDays < applicationDate.toDays

end EuLaw.Customs.ConsignmentMonitoringTests
