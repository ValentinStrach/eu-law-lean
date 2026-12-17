import EuLawLean.Social.NoiseAtWork

/-!
# Directive 2003/10/EC: tests

Worked cases for `NoiseAtWork.lean`: the values, the exceedance boundaries, the protectors and
the dates.
-/

namespace EuLaw.Social.NoiseAtWorkTests

open EuLaw.Time EuLaw.Social.NoiseAtWork

#guard lowerActionDb == 80
#guard upperActionDb == 85
#guard exposureLimitDb == 87
#guard lowerActionPa == 112
#guard upperActionPa == 140
#guard exposureLimitPa == 200
#guard !exceeds upperActionDb 85
#guard exceeds upperActionDb 86
#guard !exceeds exposureLimitDb 87
#guard exceeds exposureLimitDb 88
#guard assessed 90 10 true == 80
#guard assessed 90 10 false == 90
#guard !exceeds exposureLimitDb (assessed 90 10 true)
#guard exceeds upperActionDb (assessed 90 10 false)
#guard weeklyAverageAllowed 87
#guard !weeklyAverageAllowed 88
#guard publication == ⟨2003, 2, 15⟩
#guard transpositionDeadline == ⟨2006, 2, 15⟩
#guard entryOn publication == ⟨2003, 2, 15⟩

end EuLaw.Social.NoiseAtWorkTests
