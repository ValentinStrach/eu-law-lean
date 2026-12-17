import EuLawLean.Programmes.FP6Participation

/-!
# Regulation (EC) No 2321/2002: tests

Worked cases for `FP6Participation.lean`.
-/

namespace EuLaw.Programmes.FP6ParticipationTests

open EuLaw.Programmes.FP6Participation

#guard consortiumEligible [⟨1, .memberState⟩, ⟨2, .memberState⟩, ⟨3, .associatedState⟩]
#guard !consortiumEligible [⟨1, .memberState⟩, ⟨2, .memberState⟩]
#guard !consortiumEligible [⟨1, .memberState⟩, ⟨1, .memberState⟩, ⟨2, .memberState⟩]
#guard !consortiumEligible [⟨1, .memberState⟩, ⟨2, .associatedState⟩, ⟨3, .associatedState⟩]
#guard consortiumEligible [⟨1, .memberState⟩, ⟨2, .associatedCandidate⟩, ⟨3, .associatedState⟩]
#guard singleEntityAllowed true false
#guard !singleEntityAllowed true true
#guard !singleEntityAllowed false false

end EuLaw.Programmes.FP6ParticipationTests
