import EuLawLean.Institutions.PensionContribution2013

/-!
# Regulation (EU, Euratom) No 1415/2013: tests

Worked cases for `PensionContribution2013.lean`.
-/

namespace EuLaw.Institutions.PensionContribution2013Tests

open EuLaw.Time EuLaw.Institutions.PensionContribution2013

#guard contributionRateBps == 1030
#guard contributionRateBps < previousRateBps
#guard previousRateBps - contributionRateBps == 60
#guard publication == (⟨2013, 12, 28⟩ : Date)
#guard entryOn publication == (⟨2013, 12, 29⟩ : Date)
#guard contributionFrom < entryOn publication

end EuLaw.Institutions.PensionContribution2013Tests
