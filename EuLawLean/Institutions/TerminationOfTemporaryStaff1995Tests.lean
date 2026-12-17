import EuLawLean.Institutions.TerminationOfTemporaryStaff1995

/-!
# Regulation (EC, Euratom, ECSC) No 2689/95: tests

Worked cases for `TerminationOfTemporaryStaff1995.lean`.
-/

namespace EuLaw.Institutions.TerminationOfTemporaryStaff1995Tests

open EuLaw.Institutions.TerminationOfTemporaryStaff1995

#guard !ageOk 49
#guard ageOk 50
#guard !serviceOk 14
#guard serviceOk 15
#guard eligible 50 15
#guard !eligible 50 14
#guard !eligible 49 15
#guard periodShares.foldl (· + ·) 0 == 30
#guard periodShares.foldl max 0 == 9
#guard periodShares.foldl min 100 == 2
#guard withConsent true
#guard !withConsent false
#guard allowance 500000 == 350000
#guard allowance 1000000 == 700000
#guard weighting true 115 == 115
#guard weighting false 115 == 100

end EuLaw.Institutions.TerminationOfTemporaryStaff1995Tests
