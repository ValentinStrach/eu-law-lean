import EuLawLean.Social.OELValues1991

/-!
# Directive 91/322/EEC: tests

Worked cases for `OELValues1991.lean`.
-/

namespace EuLaw.Social.OELValues1991Tests

open EuLaw.Time EuLaw.Social.OELValues1991

#guard publication < transpositionDeadline
#guard addressedToAllMemberStates
#guard rows.length == 6
#guard (rows.filter (·.ppm == 0)).length == 3
#guard (rows.map (·.mgm3Tenths)).foldl max 0 == 500
#guard (rows.map (·.ppm)).foldl max 0 == 10
#guard (rows.map (·.agent)).eraseDups.length == 6
#guard referencePeriodHours == 8

end EuLaw.Social.OELValues1991Tests
