import EuLawLean.Institutions.TerminationOfService1995

/-!
# Regulation (EC, Euratom, ECSC) No 2688/95: tests

Worked cases for `TerminationOfService1995.lean`.
-/

namespace EuLaw.Institutions.TerminationOfService1995Tests

open EuLaw.Time EuLaw.Institutions.TerminationOfService1995

#guard !ageEligible 54
#guard ageEligible 55
#guard quota == 70
#guard periods.foldl (· + ·) 0 == 70
#guard 5 * perPeriod == 70
#guard windowStart.addMonths 60 == windowEnd.addDays 1
#guard !seniorityOk 9
#guard seniorityOk 10
#guard withConsent true
#guard !withConsent false
#guard allowance 500000 == 350000
#guard allowance 0 == 0
#guard netAllowance 100000 350000 500000 == 350000
#guard netAllowance 300000 350000 500000 == 200000
#guard netAllowance 600000 350000 500000 == 0
#guard weighting true 115 == 115
#guard weighting false 115 == 100

end EuLaw.Institutions.TerminationOfService1995Tests
