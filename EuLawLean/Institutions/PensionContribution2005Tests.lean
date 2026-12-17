import EuLawLean.Institutions.PensionContribution2005

/-!
# Regulation (EC, Euratom) No 23/2005: tests

Worked cases for `PensionContribution2005.lean`.
-/

namespace EuLaw.Institutions.PensionContribution2005Tests

open EuLaw.Time EuLaw.Institutions.PensionContribution2005

#guard contributionRateBps == 975
#guard contributionRateBps < 1000
#guard interestRateBps == 390
#guard interestRateBps < contributionRateBps
#guard interestProvisions.length == 4
#guard contributionFrom < interestFrom
#guard publication == (⟨2005, 1, 8⟩ : Date)
#guard entryOn publication == (⟨2005, 1, 9⟩ : Date)
#guard interestFrom < entryOn publication
#guard contributionFrom < entryOn publication

end EuLaw.Institutions.PensionContribution2005Tests
