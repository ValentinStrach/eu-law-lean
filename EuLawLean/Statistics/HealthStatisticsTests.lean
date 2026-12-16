import EuLawLean.Statistics.HealthStatistics

/-!
# Tests for Regulation (EC) No 1338/2008: health statistics

Concrete cases: the five domains and Annexes, the sources, the quality dimensions and the
entry rule.
-/

namespace EuLaw.Statistics.HealthStatistics

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 2: the domains and Annexes.
#guard domains.length == 5
#guard annexes == ["I", "II", "III", "IV", "V"]
#guard domainAnnex[4]?.map (·.2) == some "V"

-- Arts. 4 and 7: the sources and transmission.
#guard sourceKinds.length == 2
#guard transmissionForms.length == 2

-- Art. 8: the quality dimensions.
#guard qualityDimensions.length == 7
#guard qualityDimensions.eraseDups.length == 7

end EuLaw.Statistics.HealthStatistics
