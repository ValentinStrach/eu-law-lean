import EuLawLean.Transport.EMSA2025

/-!
# Regulation (EU) 2025/2434: tests

Worked cases for `EMSA2025.lean`.
-/

namespace EuLaw.Transport.EMSA2025Tests

open EuLaw.Time EuLaw.Transport.EMSA2025

#guard votingMembers 27 == 31
#guard boardMembers 27 == 35
#guard boardMembers 27 - votingMembers 27 == 4
#guard votingMembers 0 == 4
#guard termYears == 4
#guard twoThirds 21 31
#guard !twoThirds 20 31
#guard simpleMajority 16 31
#guard !simpleMajority 15 31
#guard nextEvaluation ⟨2031, 1, 19⟩ == ⟨2036, 1, 19⟩

end EuLaw.Transport.EMSA2025Tests
