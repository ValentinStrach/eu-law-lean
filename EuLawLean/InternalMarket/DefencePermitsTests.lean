import EuLawLean.InternalMarket.DefencePermits

/-! Tests for Regulation (EU) 2026/2381 on defence readiness permits. -/

namespace EuLaw.InternalMarket.DefencePermits

open EuLaw.Time

-- Arts. 7 and 8: deadlines.
#guard completenessWorkingDays == 14
#guard grantingWorkingDays == 42
#guard completenessWorkingDays < grantingWorkingDays
#guard startsOnNotification true == true
#guard scheduleAtStart true == true

-- Arts. 4, 13 and 14: dates.
#guard contactLimit == ⟨2027, 2, 24⟩
#guard covered ⟨2027, 2, 24⟩ == true
#guard covered ⟨2027, 2, 23⟩ == false
#guard evaluationLimit == ⟨2028, 12, 31⟩
#guard evaluationPeriodYears == 4
#guard publication == ⟨2026, 11, 3⟩

-- Arts. 3, 6, 10, 11 and 12.
#guard prioritised "project" == true
#guard unecEConcerns "Aarhus" == true
#guard qualifying "project" == true
#guard supported true == true
#guard annualReport 2027 == true

end EuLaw.InternalMarket.DefencePermits
