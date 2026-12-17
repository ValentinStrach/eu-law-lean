import EuLawLean.Institutions.PensionContribution2005b

/-!
# Regulation (EC, Euratom) No 1972/2005: tests

Worked cases for `PensionContribution2005b.lean`.
-/

namespace EuLaw.Institutions.PensionContribution2005bTests

open EuLaw.Time EuLaw.Institutions.PensionContribution2005b

#guard contributionRateBps == 1025
#guard 1000 < contributionRateBps
#guard contributionRateBps - previousRateBps == 50
#guard publication == (⟨2005, 12, 3⟩ : Date)
#guard entryOn publication == (⟨2005, 12, 4⟩ : Date)
#guard contributionFrom < entryOn publication

end EuLaw.Institutions.PensionContribution2005bTests
