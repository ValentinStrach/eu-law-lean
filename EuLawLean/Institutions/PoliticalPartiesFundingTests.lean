import EuLawLean.Institutions.PoliticalPartiesFunding

/-!
# Tests for Regulation (EU, Euratom) 2025/2445: party funding

Concrete cases: the donation caps, the publication bands, the reporting threshold and the
sanction scale.
-/

namespace EuLaw.Institutions.PoliticalPartiesFunding

-- Art. 25: the caps.
#guard acceptDonation 18000 == true
#guard acceptDonation 18001 == false
#guard memberContributionCap == donationCap

-- Art. 25: the publication bands.
#guard publicationFor 1500 == .notPublished
#guard publicationFor 1501 == .withConsent
#guard publicationFor 3000 == .withConsent
#guard publicationFor 3001 == .published
#guard reportImmediately 12000 == false
#guard reportImmediately 12001 == true

-- Art. 32: the sanction scale.
#guard sanctionPct 50000 == 100
#guard sanctionPct 50001 == 150
#guard sanctionPct 100001 == 200
#guard sanctionPct 150001 == 250
#guard sanctionAmount 60000 == 90000
#guard finalSanction 10000 1000000 == 10000
#guard finalSanction 200000 1000000 == 100000

end EuLaw.Institutions.PoliticalPartiesFunding
