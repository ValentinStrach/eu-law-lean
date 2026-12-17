import EuLawLean.Social.SCEInvolvement

/-!
# Directive 2003/72/EC: tests

Worked cases for `SCEInvolvement.lean`.
-/

namespace EuLaw.Social.SCEInvolvementTests

open EuLaw.Social.SCEInvolvement

#guard involvementApplies 50 2
#guard !involvementApplies 49 2
#guard !involvementApplies 50 1
#guard involvementApplies 200 27
#guard oneThirdRequest 10 30
#guard !oneThirdRequest 9 30
#guard oneThirdRequest 3 9
#guard reopened true false
#guard reopened false true
#guard !reopened false false
#guard !absoluteMajority 5 10
#guard absoluteMajority 6 10
#guard absoluteMajority 4 7
#guard decisionValid 6 10 6 10
#guard !decisionValid 6 10 5 10
#guard !decisionValid 5 10 6 10
#guard twoThirds 6 9
#guard !twoThirds 5 9
#guard decide (participationThresholdBp true ≤ 3000) = true
#guard decide (participationThresholdBp false ≤ 3000) = false

end EuLaw.Social.SCEInvolvementTests
