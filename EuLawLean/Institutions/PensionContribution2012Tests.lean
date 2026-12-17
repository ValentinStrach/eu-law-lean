import EuLawLean.Institutions.PensionContribution2012

/-!
# Regulation (EU, Euratom) No 1331/2013: tests

Worked cases for `PensionContribution2012.lean`.
-/

namespace EuLaw.Institutions.PensionContribution2012Tests

open EuLaw.Time EuLaw.Institutions.PensionContribution2012

#guard contributionRateBps == 1060
#guard rate2013 < contributionRateBps && contributionRateBps < rate2008
#guard (⟨2008, 7, 1⟩ : Date) < contributionFrom
#guard contributionFrom < (⟨2013, 7, 1⟩ : Date)
#guard publication == (⟨2013, 12, 14⟩ : Date)
#guard entryOn publication == (⟨2013, 12, 15⟩ : Date)
#guard contributionFrom.addMonths 17 < entryOn publication

end EuLaw.Institutions.PensionContribution2012Tests
