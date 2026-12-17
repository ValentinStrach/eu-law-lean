import EuLawLean.Regional.ManMadeFibres

/-!
# Regulation (EEC) No 2914/79: tests

Worked cases for `ManMadeFibres.lean`: the premiums, the dates, the recovery and the lists.
-/

namespace EuLaw.Regional.ManMadeFibresTests

open EuLaw.Time EuLaw.Regional.ManMadeFibres

#guard aidedInvestments.length == 3
#guard !agreementRequired false
#guard agreementRequired true
#guard entryOn publication == ⟨1979, 12, 22⟩
#guard entryOn publication < decisionCutOff
#guard standardRateBp == 577
#guard raisedRateBp == 975
#guard premium 1000000 false == 57700
#guard premium 1000000 true == 97500
#guard premium 0 true == 0
#guard !recoverable true true
#guard recoverable false true
#guard recoverable true false
#guard checkObjectives.length == 3
#guard decisionCutOff < reportBy

end EuLaw.Regional.ManMadeFibresTests
