import EuLawLean.Institutions.PensionContribution2008

/-!
# Regulation (EC, Euratom) No 1324/2008: tests

Worked cases for `PensionContribution2008.lean`.
-/

namespace EuLaw.Institutions.PensionContribution2008Tests

open EuLaw.Time EuLaw.Institutions.PensionContribution2008

#guard contributionRateBps == 1090
#guard 1000 < contributionRateBps
#guard contributionRateBps - previousRateBps == 65
#guard interestRateBps == 310
#guard interestRateBps < contributionRateBps
#guard interestProvisions.length == 4
#guard contributionFrom < interestFrom
#guard publication == (⟨2008, 12, 23⟩ : Date)
#guard entryOn publication == (⟨2008, 12, 24⟩ : Date)
#guard contributionFrom < entryOn publication
#guard entryOn publication < interestFrom

end EuLaw.Institutions.PensionContribution2008Tests
