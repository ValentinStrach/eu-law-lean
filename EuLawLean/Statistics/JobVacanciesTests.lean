import EuLawLean.Statistics.JobVacancies

/-!
# Regulation (EC) No 453/2008: tests

Worked cases for `JobVacancies.lean`.
-/

namespace EuLaw.Statistics.JobVacanciesTests

open EuLaw.Time EuLaw.Statistics.JobVacancies

#guard !coveredUnit 0
#guard coveredUnit 1
#guard coveredUnit 250
#guard excludedSections.length == 2
#guard "T" ∈ excludedSections
#guard "C" ∉ excludedSections
#guard "A" ∈ optionalSections
#guard sourceAllowed true false
#guard sourceAllowed false true
#guard !sourceAllowed false false
#guard backDataQuarters == 4
#guard qualityDimensions.length == 6
#guard qualityDimensions.contains .coherence
#guard financedYears == 3
#guard voteCount 27 1 == 27
#guard publication == ⟨2008, 6, 4⟩
#guard entryOn publication == ⟨2008, 6, 24⟩

end EuLaw.Statistics.JobVacanciesTests
