import EuLawLean.Statistics.DemographicStatistics

/-!
# Regulation (EU) No 1260/2013: tests

Worked cases for `DemographicStatistics.lean`.
-/

namespace EuLaw.Statistics.DemographicStatisticsTests

open EuLaw.Time EuLaw.Statistics.DemographicStatistics

#guard !inReferenceRange 2012
#guard inReferenceRange 2013
#guard inReferenceRange 2027
#guard !inReferenceRange 2028
#guard referenceDate 2026 == ⟨2026, 12, 31⟩
#guard populationDeadline [] ⟨2026, 12, 31⟩ == (⟨2027, 8, 31⟩ : Date).toDays
#guard firstReviewDate == ⟨2018, 12, 31⟩
#guard secondReviewDate == ⟨2023, 12, 31⟩
#guard firstReviewDate < secondReviewDate
#guard publication == ⟨2013, 12, 10⟩
#guard entryOn publication == ⟨2013, 12, 30⟩
#guard entryOn publication < cessationDate
#guard referenceDate 2013 == (entryOn publication).addDays 1
#guard referenceDate 2027 < cessationDate

end EuLaw.Statistics.DemographicStatisticsTests
