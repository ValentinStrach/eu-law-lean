import EuLawLean.Institutions.EuropeanPoliticalParties2025

/-!
# Regulation (EU, Euratom) 2025/2445: tests

Worked cases for `EuropeanPoliticalParties2025.lean`.
-/

namespace EuLaw.Institutions.EuropeanPoliticalParties2025Tests

open EuLaw.Institutions.EuropeanPoliticalParties2025

#guard quarterCeil 27 == 7
#guard 27 ≤ 4 * quarterCeil 27
#guard 4 * 6 < 27
#guard meetsVoteCondition 300 7
#guard !meetsVoteCondition 299 7
#guard !meetsVoteCondition 300 6
#guard meetsVoteCondition 350 10
#guard !inConsentBand 1500
#guard inConsentBand 1501
#guard inConsentBand 3000
#guard !inConsentBand 3001
#guard !represents 0
#guard represents 1

end EuLaw.Institutions.EuropeanPoliticalParties2025Tests
