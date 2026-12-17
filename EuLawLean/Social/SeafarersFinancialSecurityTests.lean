import EuLawLean.Social.SeafarersFinancialSecurity

/-!
# Directive (EU) 2018/131: tests

Worked cases for `SeafarersFinancialSecurity.lean`.
-/

namespace EuLaw.Social.SeafarersFinancialSecurityTests

open EuLaw.Time EuLaw.Social.SeafarersFinancialSecurity

#guard !abandonedByUnpaidWages 1
#guard abandonedByUnpaidWages 2
#guard abandonedByUnpaidWages 6
#guard abandonmentSituations.length == 3
#guard coveredWagesMonths == 4
#guard coveredWages 2000 3 == 6000
#guard coveredWages 2000 4 == 8000
#guard coveredWages 2000 6 == 8000
#guard coveredWages 0 6 == 0
#guard publication == ⟨2018, 1, 26⟩
#guard entryOn publication == ⟨2018, 2, 15⟩
#guard entryOn publication < transpositionDeadline

end EuLaw.Social.SeafarersFinancialSecurityTests
