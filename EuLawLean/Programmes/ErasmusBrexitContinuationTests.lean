import EuLawLean.Programmes.ErasmusBrexitContinuation

/-! Tests for Regulation (EU) 2019/499 on Erasmus+ continuation for the United Kingdom. -/

namespace EuLaw.Programmes.ErasmusBrexitContinuation

open EuLaw.Time

-- Art. 1: scope.
#guard startedInTime ⟨2020, 1, 1⟩ ⟨2020, 1, 31⟩ == true
#guard startedInTime ⟨2020, 1, 31⟩ ⟨2020, 1, 31⟩ == true
#guard startedInTime ⟨2020, 2, 1⟩ ⟨2020, 1, 31⟩ == false
#guard activityArticles.length == 2
#guard ukLinks.length == 3

-- Art. 2: eligibility and treatment.
#guard remainsEligible true == true
#guard treatedAsMemberState true == true
#guard committeeMember == false

-- Art. 3: controls.
#guard agreed true true == true
#guard agreed false true == false
#guard seriousDeficiency false == true
#guard seriousDeficiency true == false

-- Art. 4: application.
#guard applies true == false
#guard applies false == true

end EuLaw.Programmes.ErasmusBrexitContinuation
