import EuLawLean.Institutions.EUOSHA2019

/-!
# Regulation (EU) 2019/126: tests

Worked cases for `EUOSHA2019.lean`.
-/

namespace EuLaw.Institutions.EUOSHA2019Tests

open EuLaw.Institutions.EUOSHA2019

#guard memberStates == 27
#guard votingMembers 27 == 84
#guard boardMembers 27 == 85
#guard boardMembers 27 - votingMembers 27 == 1
#guard votingMembers 0 == 3
#guard termYears == 4
#guard simpleMajority 43 84
#guard !simpleMajority 42 84
#guard twoThirds 56 84
#guard !twoThirds 55 84
#guard simpleMajority 14 27
#guard !simpleMajority 13 27

end EuLaw.Institutions.EUOSHA2019Tests
